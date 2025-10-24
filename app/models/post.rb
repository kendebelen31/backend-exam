class Post
  include MongoMapper::Document  
  
  key :author, String
  key :title, String
  key :content, String
end