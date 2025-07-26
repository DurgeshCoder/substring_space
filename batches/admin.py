from django.contrib import admin

# Register your models here.
from django.contrib import admin
from django.utils.html import format_html

from .models import Course, Batch, Student, Enrollment, FeePayment


@admin.register(Course)
class CourseAdmin(admin.ModelAdmin):
    list_display = ['title', 'duration', 'total_fee']
    search_fields = ['title']


@admin.register(Batch)
class BatchAdmin(admin.ModelAdmin):
    list_display = ['name', 'course', 'start_date', 'end_date', 'trainer_name', 'timing']
    list_filter = ['course']
    search_fields = ['name', 'trainer_name']
    autocomplete_fields = ['course']


@admin.register(Student)
class StudentAdmin(admin.ModelAdmin):
    list_display = ['student_id', 'name', 'email', 'phone', 'registration_date']
    search_fields = ['name', 'email', 'phone']

    def student_id(self, obj):
        return obj.student_id

    student_id.short_description = "Student ID"


@admin.register(Enrollment)
class EnrollmentAdmin(admin.ModelAdmin):
    list_per_page = 30
    list_display = ['student', 'batch', 'status', 'enrollment_date', 'fee_agreed', 'total_paid', 'due_amount']
    list_filter = ['status', 'batch']
    search_fields = ['student__name', 'batch__name', 'student__email', 'student__phone', 'enrollment_date']
    autocomplete_fields = ['student', 'batch']


@admin.register(FeePayment)
class FeePaymentAdmin(admin.ModelAdmin):
    list_per_page = 30
    list_display = ['enrollment', 'amount', 'payment_date', 'mode', 'print_receipt_link']
    list_filter = ['payment_date', 'mode']
    search_fields = ['enrollment__student__name', 'enrollment__student__email', 'enrollment__student__phone']
    autocomplete_fields = ['enrollment']

    def print_receipt_link(self, obj):
        return format_html(f'<a target="_blank" href="{'/admin/fee-receipt/' + str(obj.id) + '/print/'}">🧾 Receipt</a>')

    print_receipt_link.short_description = 'Print Receipt'
