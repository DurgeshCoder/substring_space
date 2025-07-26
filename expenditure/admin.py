from django.contrib import admin
from django.utils.html import format_html
# Register your models here.
from django.contrib import admin
from .models import ExpenseCategory, PaymentMethod, Vendor, Expense
from django.db.models import Sum
from django.urls import path
from django.template.response import TemplateResponse
from datetime import date
from django.db.models import Sum

from dateutil.relativedelta import relativedelta

from rangefilter.filters import (
    DateRangeFilterBuilder,
    DateTimeRangeFilterBuilder,
    NumericRangeFilterBuilder,
    DateRangeQuickSelectListFilterBuilder,
)


@admin.register(ExpenseCategory)
class ExpenseCategoryAdmin(admin.ModelAdmin):
    list_display = ('name', 'description')
    search_fields = ('name',)


@admin.register(Vendor)
class VendorAdmin(admin.ModelAdmin):
    list_display = ('name', 'contact_person', 'phone', 'email')
    search_fields = ('name', 'contact_person', 'phone', 'email')


@admin.register(PaymentMethod)
class PaymentMethodAdmin(admin.ModelAdmin):
    list_display = ('name',)
    search_fields = ('name',)


@admin.register(Expense)
class ExpenseAdmin(admin.ModelAdmin):
    list_display = ('title', 'amount', 'category', 'vendor', 'date', 'created_by', 'invoice_link')
    list_filter = ('category', 'vendor', 'created_by', 'paid_by', ('date', DateRangeFilterBuilder()))
    search_fields = ('title', 'description', 'vendor__name', 'category__name', 'created_by__username')
    readonly_fields = ('created_at', 'created_by', 'invoice_preview')
    list_per_page = 100

    fieldsets = (
        (None, {
            'fields': ('title', 'amount', 'category', 'vendor', 'description', 'payment_method', 'invoice',
                       'invoice_preview', 'date')
        }),
        ('Meta Information', {
            'fields': ('created_by', 'paid_by', 'created_at'),
            'classes': ('collapse',),
        }),
    )
    change_list_template = 'admin/expenses/expense/change_list.html'  # Custom template

    def changelist_view(self, request, extra_context=None):
        response = super().changelist_view(request, extra_context=extra_context)

        try:
            qs = response.context_data['cl'].queryset
            today = date.today()

            # current month expenses
            current_month_expenses = qs.filter(date__year=today.year, date__month=today.month)
            total_amount = current_month_expenses.aggregate(total=Sum('amount'))['total'] or 0

            # Calculate previous month
            prev_month_date = today - relativedelta(months=1)
            previous_month_expenses = qs.filter(date__year=prev_month_date.year, date__month=prev_month_date.month)
            previous_month_total = previous_month_expenses.aggregate(total=Sum('amount'))['total'] or 0

            if extra_context is None:
                extra_context = {}
            extra_context['total_amount'] = total_amount
            extra_context['previous_month_total'] = previous_month_total
            response.context_data.update(extra_context)
        except (AttributeError, KeyError):
            pass

        return response

    def invoice_link(self, obj):
        if obj.invoice:
            return format_html('<a href="{}" target="_blank">View Invoice</a>', obj.invoice.url)
        return '-'

    invoice_link.allow_tags = True
    invoice_link.short_description = 'Invoice'

    def invoice_preview(self, obj):
        if obj.invoice:
            return format_html('<a href="{}" target="_blank">Download/View Invoice</a>', obj.invoice.url)
        return 'No invoice uploaded'

    invoice_preview.allow_tags = True
    invoice_preview.short_description = 'Invoice Preview'

    def save_model(self, request, obj, form, change):
        if not obj.pk:  # Only set created_by on first save
            obj.created_by = request.user
        super().save_model(request, obj, form, change)
