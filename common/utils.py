import os
from django.utils.timezone import now
from django.utils.deconstruct import deconstructible

@deconstructible
class TimestampedUploadTo:
    """
    Callable for FileField upload_to argument that appends a timestamp to the filename.
    Designed to be reusable across different models and fields.
    """
    def __init__(self, sub_folder):
        self.sub_folder = sub_folder

    def __call__(self, instance, filename):
        """
        Renames the file to: <original_name>_<timestamp>.<extension>
        and places it in the specified sub_folder.
        """
        ext = filename.split('.')[-1]
        name = os.path.splitext(filename)[0]
        # sanitize name slightly just in case? Maybe simpler is better as requested.
        
        current_time = now().strftime("%Y%m%d_%H%M%S")
        new_filename = f"{name}_{current_time}.{ext}"
        return os.path.join(self.sub_folder, new_filename)
