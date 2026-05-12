#!/usr/bin/env python
"""Django's command-line utility for administrative tasks."""
import os
import sys


def main():
    """Run administrative tasks."""
    sys.path.append(os.path.dirname(os.path.dirname(__file__))) 
    os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'HStore.settings')
    import django
    django.setup()
    try:
        from accounts.models import Users, CustomerProfile
        from cart.models import Cart, CartItem
        from orders.models import  Order, OrderItem, payement, ShippingAddress
        from products.models import  Brand, Category, Product, ProductImage
        from reviews.models import  Review
        from faker import Faker
        from django.core.files.uploadedfile import SimpleUploadedFile
        import random
        from django.utils.text import slugify
        
        fake = Faker()
        
        
        def create_users(max = 10):
            for _ in range(max):
                Users.objects.create(username = fake.unique.user_name(),
                                     first_name = fake.first_name(), 
                                     last_name = fake.last_name(), 
                                     email = fake.email(), 
                                     phone = fake.phone_number(), 
                                     gender = random.choice(['M', 'F', 'O']), 
                                     birth_date = fake.date_of_birth()
                                     )
                
        '''def create_custumer(max = 5):
            #u = list(Users.objects.all())
            u = list(Users.objects.exclude(customerprofile__isnull=False))

            for _ in range(max):
                CustomerProfile.objects.create(user = user, 
                                     address = fake.address() , 
                                     city = fake.city(), 
                                     postal_code = fake.postalcode(), 
                                     country = fake.country()
                                     )'''
        def create_custumer(max=5):
            u = list(Users.objects.exclude(customerprofile__isnull=False))  # Users sans profil
            for user in u[:max]:  # on prend jusqu'à max users sans profil
                CustomerProfile.objects.create(
                user=user,
                address=fake.address(),
                city=fake.city(),
                postal_code=fake.postcode(),
                country=fake.country()
                )
                             
                                     
        '''def create_brand(max = 5):
            for _ in range(max):
                Brand.objects.create(name = fake.unique.word(), 
                                     logo = fake.image()
                                     )'''
                                     
       

        def create_brand(max=5):
            for _ in range(max):
                image_content = fake.image()
                image_file = SimpleUploadedFile(
                name=f"{fake.word()}.png",
                content=image_content,
                content_type='image/png'
                )
                Brand.objects.create(
                name=fake.unique.word(),
                logo=image_file
        )
                             
                
        def create_category(max = 7):
            for _ in range(max):
                Category.objects.create(name = fake.unique.word(), 
                                     slug = fake.slug(), 
                                     description = fake.sentence()
                                     )
                
        def create_product(max = 20):
            categories = list(Category.objects.all())
            brands = list(Brand.objects.all())

            if not categories:
                print(" Aucun Category trouvé.")
                return
            
            for _ in range(max):
                name = fake.unique.word()
                base_slug = slugify(name)
        
                # Vérifie si le slug existe déjà
                slug = base_slug
                i = 1
                while Product.objects.filter(slug=slug).exists():
                    slug = f"{base_slug}-{i}"
                    i += 1
                Product.objects.create( name = fake.unique.word(), 
                                     slug = slug, 
                                     description = fake.text(), 
                                     price = fake.random_int(min=1000, max=100000), 
                                     stock = fake.random_int(min=1, max=50),
                                     category = random.choice(categories), 
                                     brand = random.choice(brands) if brands else None ) 
          
        def create_P_Image(max = 4):
            products = list(Product.objects.all())
            for _ in range(max):
                image_content = fake.image()
                image_file = SimpleUploadedFile(
                    name=f"{fake.word()}.png",
                    content=image_content,
                    content_type='image/png'
                    )
                ProductImage.objects.create(product = random.choice(products), 
                                     image = image_file, 
                                     is_main = fake.boolean()
                                     )                           
            
        def create_review(max = 1):
            users = list(Users.objects.all())
            products = list(Product.objects.all())
            for _ in range(max):
                Review.objects.create(
                                     user = random.choice(users), 
                                     product = random.choice(products), 
                                     rating=random.randint(1, 5),  
                                     comment=fake.sentence()
                                     
                                     )
        create_users(20)        
        create_custumer(10)        
        create_brand(10)        
        create_category(5)        
        create_product(30)        
        create_P_Image(20)   
        create_review(5)
        print(" Données générées avec succès.")    
    except Exception as err:
       print("Loading error", err)

if __name__ == '__main__':
    main()
