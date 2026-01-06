from django.contrib import admin
from django.utils.html import format_html
from .models import Department, Employee, Payslip


@admin.register(Department)
class DepartmentAdmin(admin.ModelAdmin):
    list_display = ("name",)
    search_fields = ("name",)


@admin.register(Employee)
class EmployeeAdmin(admin.ModelAdmin):
    # Show a preview image column in list view
    def photo_tag(self, obj):
        if obj.photo:
            return format_html('<img src="{}"  style="border-radius:50%; width:50px;height:50px;object-fit:cover" />',
                               obj.photo.url)
        return "❌ No Photo"

    photo_tag.short_description = 'Photo'

    list_display = (
        "photo_tag", "employee_id", "first_name", "last_name", "email",
        "phone", "aadhaar_number", "department", "monthly_salary",
        "is_active"
    )
    list_display_links = ("employee_id", "first_name", "last_name")
    # Filter options
    list_filter = ("department", "is_active",'position')
    search_fields = ("employee_id", "first_name", "last_name", "email", "aadhaar_number")
    readonly_fields = ("created_at", "updated_at", "photo_preview")  # Adds readonly preview of photo
    ordering = ("department", "first_name")

    # Group fields neatly in the form
    fieldsets = (
        ("Basic Info", {
            "fields": ("employee_id", "first_name", "last_name", "email", "phone", "aadhaar_number", "department")
        }),
        (
            "Position Info",
            {
                "fields": ("position", "Position_other_information")
            }
        ),
        ("Salary Info", {
            "fields": ("monthly_salary", "bank_account_number", "ifsc_code")
        }),
        ("Photo", {
            "fields": ("photo", "photo_preview")
        }),
        ("Status & Timestamps", {
            "fields": ("is_active", "created_at", "updated_at")
        }),
    )

    # ✅ Preview image inside admin form (detail page)
    def photo_preview(self, obj):
        if obj.photo:
            return format_html('<img src="{}" width="120" style="border-radius:10px;" />', obj.photo.url)
        return "❌ No Photo Uploaded"

    photo_preview.short_description = 'Current Photo'


@admin.register(Payslip)
class PayslipAdmin(admin.ModelAdmin):
    list_display = (
        "employee", "month", "basic_salary", "deductions",
        "net_salary", "is_paid"
    )
    list_filter = ("is_paid", "month", "employee__department")
    search_fields = ("employee__first_name", "employee__last_name", "employee__employee_id", "employee__aadhaar_number")
    readonly_fields = ("created_at", "updated_at", "net_salary")  # Auto-calculated
    ordering = ("-month",)

    fieldsets = (
        ("Payslip Details", {
            "fields": ("employee", "month", "basic_salary", "deductions", "net_salary", "is_paid")
        }),
        ("System Info", {
            "fields": ("created_at", "updated_at")
        }),
    )
