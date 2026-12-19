package HotelCommon.Events
{
   import FGKit.World.Entity;
   import flash.events.Event;
   
   public class IncomeEvent extends Event
   {
      
      public var entity:Entity;
      
      public var service:Entity;
      
      public var amount:int;
      
      public function IncomeEvent(param1:Entity, param2:Entity, param3:int, param4:Boolean = false, param5:Boolean = false)
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc6_)
            {
               super("income",param4,param5);
               if(_loc6_)
               {
                  break;
               }
            }
            this.entity = param1;
            if(_loc7_)
            {
               break;
            }
            §§goto(addr0066);
         }
         this.service = param2;
         if(_loc7_ || Boolean(param3))
         {
            this.amount = param3;
         }
         addr0066:
      }
   }
}

