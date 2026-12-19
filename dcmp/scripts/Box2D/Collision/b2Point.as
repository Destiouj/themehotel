package Box2D.Collision
{
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Common.Math.b2XForm;
   
   public class b2Point
   {
      
      public var p:b2Vec2;
      
      public function b2Point()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_ || Boolean(this))
            {
               this.p = new b2Vec2();
               if(!_loc2_)
               {
                  break;
               }
            }
            super();
            break;
         }
      }
      
      public function Support(param1:b2XForm, param2:Number, param3:Number) : b2Vec2
      {
         return this.p;
      }
      
      public function GetFirstVertex(param1:b2XForm) : b2Vec2
      {
         return this.p;
      }
   }
}

