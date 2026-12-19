package Box2D.Collision
{
   import Box2D.Common.Math.b2Mat22;
   import Box2D.Common.Math.b2Vec2;
   
   public class b2OBB
   {
      
      public var R:b2Mat22;
      
      public var center:b2Vec2;
      
      public var extents:b2Vec2;
      
      public function b2OBB()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               this.R = new b2Mat22();
               while(true)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     this.center = new b2Vec2();
                     if(!(_loc1_ || Boolean(this)))
                     {
                        break;
                     }
                  }
                  this.extents = new b2Vec2();
                  if(!(_loc2_ && Boolean(_loc2_)))
                  {
                     break;
                  }
                  break loop0;
               }
            }
            super();
            break;
         }
      }
   }
}

