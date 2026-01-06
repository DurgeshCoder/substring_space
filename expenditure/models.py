import os

from django.db import models
from django.contrib.auth.models import User
from django.dispatch import receiver
from common.utils import TimestampedUploadTo


# Create your models here.

# Expense Category 
class ExpenseCategory(models.Model):
    name = models.CharField(max_length=100, unique=True)
    description = models.TextField(blank=True, null=True)

    def __str__(self):
        return self.name
    class Meta:
        verbose_name_plural = "Categories"
    

# Vendor Model
class Vendor(models.Model):
    name = models.CharField(max_length=150)
    contact_person = models.CharField(max_length=100, blank=True, null=True)
    phone = models.CharField(max_length=20, blank=True, null=True)
    email = models.EmailField(blank=True, null=True)
    address = models.TextField(blank=True, null=True)

    def __str__(self):
        return self.name

# payment method

class PaymentMethod(models.Model):
    name = models.CharField(max_length=100)

    def __str__(self):
        return self.name
    
# Expense Model
class Expense(models.Model):
    title = models.CharField(max_length=200)
    amount = models.DecimalField(max_digits=12, decimal_places=2)
    category = models.ForeignKey(ExpenseCategory, on_delete=models.PROTECT)
    vendor = models.ForeignKey(Vendor, on_delete=models.SET_NULL, blank=True, null=True)
    description = models.TextField(blank=True, null=True)
    date = models.DateField()
    created_by = models.ForeignKey(User, on_delete=models.SET_NULL, null=True, blank=True, related_name='created_expenses')
    created_at = models.DateTimeField(auto_now_add=True)
    payment_method = models.ForeignKey(PaymentMethod, on_delete=models.SET_NULL, blank=True, null=True)
    invoice = models.FileField(upload_to=TimestampedUploadTo('expenditure_invoices/'), blank=True, null=True)  # ✅ Added invoice field
    paid_by=models.ForeignKey(User, on_delete=models.SET_NULL, null=True, blank=True, related_name='paid_expenses')    

    def __str__(self):
        return f"{self.title} - {self.amount} INR"
    

# ✅ Delete old invoice file when expense updates invoice
@receiver(models.signals.pre_save, sender=Expense)
def auto_delete_old_invoice_on_update(sender, instance, **kwargs):
    """Deletes old invoice file from filesystem when updating with new one."""
    if not instance.pk:
        return False  # Skip if this is a new object

    try:
        old_invoice = Expense.objects.get(pk=instance.pk).invoice
    except Expense.DoesNotExist:
        return False

    new_invoice = instance.invoice
    if old_invoice and old_invoice != new_invoice:
        if os.path.isfile(old_invoice.path):
            os.remove(old_invoice.path)

            if not new_invoice:
                if os.path.isfile(old_invoice.path):
                    os.remove(old_invoice.path)


@receiver(models.signals.post_delete, sender=Expense)
def auto_delete_photo_on_delete(sender, instance, **kwargs):
    """Deletes photo file from filesystem when Employee is deleted."""
    if instance.invoice and os.path.isfile(instance.invoice.path):
        os.remove(instance.invoice.path)