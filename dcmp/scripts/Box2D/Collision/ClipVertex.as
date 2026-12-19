package Box2D.Collision
{
   import Box2D.Common.Math.b2Vec2;
   
   public class ClipVertex
   {
      
      public var v:b2Vec2;
      
      public var id:b2ContactID;
      
      public function ClipVertex()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc1_ && Boolean(this)))
            {
               this.v = new b2Vec2();
               if(!_loc1_)
               {
                  this.id = new b2ContactID();
                  if(_loc1_)
                  {
                     break;
                  }
               }
            }
            super();
            break;
         }
      }
   }
}

