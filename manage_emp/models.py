import os

from django.core.validators import RegexValidator
from django.db import models
from django.dispatch import receiver
from django.utils import timezone
from decimal import Decimal
from common.utils import TimestampedUploadTo


class PositionChoices(models.TextChoices):
    INTERN = "INTERN", "Intern"
    JUNIOR = "JUNIOR", "Junior Developer"
    SENIOR = "SENIOR", "Senior Developer"
    LEAD = "LEAD", "Team Lead"
    MANAGER = "MANAGER", "Manager"
    SR_MANAGER = "SR_MANAGER", "Senior Manager"
    DIRECTOR = "DIRECTOR", "Director"
    VP = "VP", "Vice President"
    CEO = "CEO", "Chief Executive Officer"


class Department(models.Model):
    """Department of the employee (HR, Sales, IT, etc.)"""
    name = models.CharField(max_length=100, unique=True)

    def __str__(self):
        return self.name


class Employee(models.Model):
    """Basic Employee Info with Salary & Bank Details + Aadhaar + Photo"""
    employee_id = models.CharField(max_length=20, unique=True)
    first_name = models.CharField(max_length=50)
    last_name = models.CharField(max_length=50)
    email = models.EmailField(unique=True)
    phone = models.CharField(max_length=15)

    # Aadhaar Number Validation (12 digits)
    aadhaar_number = models.CharField(
        max_length=12,
        unique=True,
        validators=[
            RegexValidator(
                regex=r'^\d{12}$',
                message="Aadhaar number must be 12 digits"
            )
        ],
        help_text="12-digit Aadhaar number",
        null=True
    )

    # Job Info
    department = models.ForeignKey(Department, on_delete=models.SET_NULL, null=True)
    position = models.CharField(max_length=100, choices=PositionChoices.choices, blank=True, null=True)
    Position_other_information = models.CharField(max_length=200, blank=True, null=True)

    # Salary Info
    monthly_salary = models.DecimalField(max_digits=10, decimal_places=2, help_text="Monthly salary amount")
    bank_account_number = models.CharField(max_length=50, blank=True, null=True)
    ifsc_code = models.CharField(max_length=20, blank=True, null=True)

    # ✅ Photo Field (Upload to media/employees/photos/)
    photo = models.ImageField(upload_to=TimestampedUploadTo("employees/photos/"), blank=True, null=True)

    # System fields
    is_active = models.BooleanField(default=True)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    def __str__(self):
        return f"{self.first_name} {self.last_name} ({self.employee_id})"


class Payslip(models.Model):
    """Monthly payslip for employees"""
    employee = models.ForeignKey(Employee, on_delete=models.CASCADE, related_name='payslips')
    month = models.DateField(help_text="Month of salary (e.g. 2025-07-01 for July 2025)")
    basic_salary = models.DecimalField(max_digits=10, decimal_places=2)
    deductions = models.DecimalField(max_digits=10, decimal_places=2, default=0)
    net_salary = models.DecimalField(max_digits=10, decimal_places=2)
    is_paid = models.BooleanField(default=False)

    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        unique_together = ('employee', 'month')  # Only one payslip per month per employee
        ordering = ['-month']

    def __str__(self):
        return f"{self.employee.first_name} {self.employee.last_name} - {self.month.strftime('%B %Y')}"

    def save(self, *args, **kwargs):
        """Auto-calculate net salary"""
        self.net_salary = self.basic_salary - self.deductions
        super().save(*args, **kwargs)


# ✅ Delete old photo file when employee updates photo
@receiver(models.signals.pre_save, sender=Employee)
def auto_delete_old_photo_on_update(sender, instance, **kwargs):
    """Deletes old photo file from filesystem when updating with new one."""
    if not instance.pk:
        return False  # Skip if this is a new object

    try:
        old_photo = Employee.objects.get(pk=instance.pk).photo
    except Employee.DoesNotExist:
        return False

    new_photo = instance.photo
    if old_photo and old_photo != new_photo:
        if os.path.isfile(old_photo.path):
            os.remove(old_photo.path)


# ✅ Delete photo file when employee is deleted
@receiver(models.signals.post_delete, sender=Employee)
def auto_delete_photo_on_delete(sender, instance, **kwargs):
    """Deletes photo file from filesystem when Employee is deleted."""
    if instance.photo and os.path.isfile(instance.photo.path):
        os.remove(instance.photo.path)
