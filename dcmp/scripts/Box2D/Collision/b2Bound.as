package Box2D.Collision
{
   public class b2Bound
   {
      
      public var value:uint;
      
      public var proxyId:uint;
      
      public var stabbingCount:uint;
      
      public function b2Bound()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && _loc2_))
         {
            super();
         }
      }
      
      public function IsLower() : Boolean
      {
         return (this.value & 1) == 0;
      }
      
      public function IsUpper() : Boolean
      {
         return (this.value & 1) == 1;
      }
      
      public function Swap(param1:b2Bound) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         §§push(this.value);
         if(_loc5_ || Boolean(_loc2_))
         {
            §§push(uint(§§pop()));
         }
         var _loc2_:* = §§pop();
         §§push(this.proxyId);
         if(!_loc6_)
         {
            §§push(uint(§§pop()));
         }
         var _loc3_:* = §§pop();
         §§push(this.stabbingCount);
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            §§push(uint(§§pop()));
         }
         var _loc4_:* = §§pop();
         this.value = param1.value;
         if(_loc5_)
         {
            this.proxyId = param1.proxyId;
            this.stabbingCount = param1.stabbingCount;
            while(true)
            {
               if(!_loc6_)
               {
                  param1.value = _loc2_;
                  if(_loc6_ && Boolean(this))
                  {
                     break;
                  }
               }
               param1.proxyId = _loc3_;
               if(_loc5_ || Boolean(_loc2_))
               {
                  param1.stabbingCount = _loc4_;
               }
               break;
            }
         }
      }
   }
}

