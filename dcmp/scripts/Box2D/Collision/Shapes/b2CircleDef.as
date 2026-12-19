package Box2D.Collision.Shapes
{
   import Box2D.Common.Math.b2Vec2;
   
   public class b2CircleDef extends b2ShapeDef
   {
      
      public var localPosition:b2Vec2;
      
      public var radius:Number;
      
      public function b2CircleDef()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_ || Boolean(this))
            {
               this.localPosition = new b2Vec2(0,0);
               if(!_loc2_)
               {
                  break;
               }
            }
            super();
            if(!_loc1_)
            {
               type = b2Shape.e_circleShape;
               if(_loc2_ || Boolean(this))
               {
                  this.radius = 1;
               }
            }
            break;
         }
      }
   }
}

