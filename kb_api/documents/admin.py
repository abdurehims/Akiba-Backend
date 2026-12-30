from django.contrib import admin
from .models import Category, Document, Tag


@admin.register(Category)
class CategoryAdmin(admin.ModelAdmin):
    list_display = ("name",)
    search_fields = ("name",)
    ordering = ("name",)


@admin.register(Tag)
class TagAdmin(admin.ModelAdmin):
    list_display = ("name",)
    search_fields = ("name",)
    ordering = ("name",)


@admin.register(Document)
class DocumentAdmin(admin.ModelAdmin):
    list_display = (
        "title",
        "category",
        "tag_list",
        "created_at",
    )
    list_filter = (
        "category",
        "tags",
        ("created_at", admin.DateFieldListFilter),
    )
    search_fields = (
        "title",
        "category__name",
        "tags__name",
    )
    ordering = ("-created_at", "title")
    date_hierarchy = "created_at"
    autocomplete_fields = ("category", "tags")
    list_select_related = ("category",)

    @admin.display(description="Tags")
    def tag_list(self, obj):
        return ", ".join(tag.name for tag in obj.tags.all())