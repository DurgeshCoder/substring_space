from decimal import Decimal

from django.core.exceptions import ValidationError
from django.db import models
from ckeditor.fields import RichTextField


# -----------------------------------
# Course Model
# -----------------------------------
class Course(models.Model):
    title = models.CharField(max_length=100)
    description = RichTextField()
    duration = models.PositiveIntegerField(help_text="Duration in days")
    total_fee = models.DecimalField(max_digits=10, decimal_places=2)

    def __str__(self):
        return self.title


# -----------------------------------
# Batch Model
# -----------------------------------
class Batch(models.Model):
    STATUS = (
        ('ongoing', 'Ongoing'),
        ('completed', 'Completed'),
        ('dropped', 'Dropped'),
        ('coming_soon', 'Coming soon'),
    )

    course = models.ForeignKey(Course, on_delete=models.CASCADE, related_name='batches')
    code = models.CharField(max_length=10, unique=True, default='')
    name = models.CharField(max_length=100)
    trainer_name = models.CharField(max_length=100)
    start_date = models.DateField()
    end_date = models.DateField()
    timing = models.CharField(max_length=100)
    admission_open = models.BooleanField(default=True)
    status = models.CharField(max_length=20, choices=STATUS, default='coming_soon')

    def __str__(self):
        return f"{self.name} ({self.course.title})"

    class Meta:
        verbose_name_plural = 'Batches'


# -----------------------------------
# Student Model
# -----------------------------------
class Student(models.Model):
    name = models.CharField(max_length=100)
    email = models.EmailField(unique=True)
    phone = models.CharField(max_length=15)
    aadhar = models.CharField(max_length=12, unique=True)
    address = models.TextField(blank=True)
    college = models.TextField()
    registration_date = models.DateField(auto_now_add=True)

    @property
    def student_id(self):
        return f"SUBST{self.pk:03d}"  # e.g., SUBST001, SUBST045

    def __str__(self):
        return self.name


# -----------------------------------
# Enrollment (M2M Through Model)
# -----------------------------------
class Enrollment(models.Model):
    STATUS_CHOICES = (
        ('active', 'Active'),
        ('completed', 'Completed'),
        ('dropped', 'Dropped'),
        ('enrolled', 'Enrolled'),
    )

    student = models.ForeignKey(Student, on_delete=models.CASCADE, related_name='enrollments')
    batch = models.ForeignKey(Batch, on_delete=models.CASCADE, related_name='enrollments')
    enrollment_date = models.DateField(auto_now_add=True)
    status = models.CharField(max_length=20, choices=STATUS_CHOICES, default='enrolled')
    fee_agreed = models.DecimalField(max_digits=10, decimal_places=2)
    additional_information=models.TextField(blank=True)


    class Meta:
        unique_together = ('student', 'batch')  # Prevent duplicate enrollments

    def __str__(self):
        return f"{self.student.name} in {self.batch.name}"

    def total_paid(self):
        return self.payments.aggregate(total=models.Sum('amount'))['total'] or 0

    def due_amount(self):
        return self.fee_agreed - self.total_paid()


# -----------------------------------
# FeePayment Model
# -----------------------------------
class FeePayment(models.Model):
    MODE_CHOICES = (
        ('cash', 'Cash'),
        ('upi', 'UPI'),
        ('bank', 'Bank Transfer'),
        ('card', 'Card'),
    )

    enrollment = models.ForeignKey(Enrollment, on_delete=models.CASCADE, related_name='payments')
    amount = models.DecimalField(max_digits=10, decimal_places=2)
    payment_date = models.DateField()
    mode = models.CharField(max_length=20, choices=MODE_CHOICES)
    remarks = models.TextField(blank=True)

    def clean(self):
        # Get total paid excluding this payment (if updating existing one)
        total_paid = self.enrollment.payments.exclude(pk=self.pk).aggregate(
            total=models.Sum('amount')
        )['total'] or Decimal('0.00')
        # Calculate due
        due = self.enrollment.fee_agreed - total_paid
        if self.amount > due:
            raise ValidationError(f"Payment exceeds due amount. Remaining due: ₹{due}")

    def __str__(self):
        return f"{self.enrollment.student.name} - ₹{self.amount} on {self.payment_date}"
