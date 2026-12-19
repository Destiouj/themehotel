package HotelCommon
{
   import flash.errors.IllegalOperationError;
   
   public class CafeBehaviour extends TableBasedServiceBehaviour
   {
      
      private var m_waiters:Vector.<WaiterBehaviour>;
      
      public function CafeBehaviour()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_ || _loc1_)
            {
               this.m_waiters = new Vector.<WaiterBehaviour>();
               if(_loc1_ && Boolean(this))
               {
                  break;
               }
            }
            super();
            break;
         }
      }
      
      override public function GetServiceSpeed() : Number
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         §§push(5);
         §§push(2.5);
         if(_loc2_ || _loc1_)
         {
            §§push(§§pop() * this.m_waiters.length);
         }
         return §§pop() + §§pop();
      }
      
      override public function IsEnterAllowed() : Boolean
      {
         return this.m_waiters.length > 0;
      }
      
      public function HasWaiters() : Boolean
      {
         return this.m_waiters.length > 0;
      }
      
      public function AddWaiter(param1:WaiterBehaviour) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            this.m_waiters.push(param1);
            if(_loc2_)
            {
               ProcessQueue();
            }
         }
      }
      
      public function RemoveWaiter(param1:WaiterBehaviour) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:int = this.m_waiters.indexOf(param1);
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ == -1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  throw new IllegalOperationError();
               }
            }
            else
            {
               this.m_waiters.splice(_loc2_,1);
            }
         }
      }
   }
}

