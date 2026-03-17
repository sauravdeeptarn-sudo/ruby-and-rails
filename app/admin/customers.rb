ActiveAdmin.register Customer do
  permit_params :full_name, :phone_number, :email, :notes, :photo

  remove_filter :photo_attachment
  remove_filter :photo_blob

  index do
    selectable_column
    id_column
    column :full_name
    column :phone_number
    column :email
    actions
  end

  form do |f|
    f.inputs do
      f.input :full_name
      f.input :phone_number
      f.input :email
      f.input :notes
      f.input :photo, as: :file
    end
    f.actions
  end

  show do
    attributes_table do
      row :full_name
      row :phone_number
      row :email
      row :notes
      row :photo do |customer|
        image_tag(customer.photo, width: 150) if customer.photo.attached?
      end
    end
  end
end