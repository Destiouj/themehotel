package Box2D.Collision
{
   import Box2D.Collision.Shapes.b2Shape;
   import Box2D.Common.Math.b2Vec2;
   
   public class b2ContactPoint
   {
      
      public var shape1:b2Shape;
      
      public var shape2:b2Shape;
      
      public var position:b2Vec2;
      
      public var velocity:b2Vec2;
      
      public var normal:b2Vec2;
      
      public var separation:Number;
      
      public var friction:Number;
      
      public var restitution:Number;
      
      public var id:b2ContactID;
      
      public function b2ContactPoint()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc1_)
               {
                  this.position = new b2Vec2();
                  if(!(_loc1_ && _loc1_))
                  {
                     this.velocity = new b2Vec2();
                     if(_loc1_ && Boolean(this))
                     {
                        break;
                     }
                  }
                  this.normal = new b2Vec2();
                  if(_loc1_ && _loc2_)
                  {
                     break loop0;
                  }
               }
               this.id = new b2ContactID();
               if(!_loc1_)
               {
                  break loop0;
               }
               break;
            }
            return;
         }
         super();
         break loop1;
      }
   }
}

