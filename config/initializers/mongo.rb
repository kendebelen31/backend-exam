require 'mongo_mapper'

MongoMapper.setup(
  { 'development' => { 'uri' => 'mongodb://127.0.0.1:27017/posts_api_development' } },
  'development'
)
