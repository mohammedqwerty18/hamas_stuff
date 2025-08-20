#email:String 
#password_digest:string 
#
#password:string virtual
#password_confirmation:string virtual


class User < ApplicationRecord
    has_secure_password 
    #does both the pass and pass confirm 
    validates:email , presence: true 


end
