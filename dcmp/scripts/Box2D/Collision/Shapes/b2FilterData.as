package Box2D.Collision.Shapes
{
   public class b2FilterData
   {
      
      public var categoryBits:uint = 1;
      
      public var maskBits:uint = 65535;
      
      public var groupIndex:int = 0;
      
      public function b2FilterData()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_ || Boolean(this))
         {
            super();
         }
      }
      
      public function Copy() : b2FilterData
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:b2FilterData = new b2FilterData();
         while(true)
         {
            if(_loc2_)
            {
               _loc1_.categoryBits = this.categoryBits;
               if(!_loc3_)
               {
                  _loc1_.maskBits = this.maskBits;
                  if(!(_loc2_ || Boolean(_loc1_)))
                  {
                     break;
                  }
               }
            }
            _loc1_.groupIndex = this.groupIndex;
            break;
         }
         return _loc1_;
      }
   }
}

