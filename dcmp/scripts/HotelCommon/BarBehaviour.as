package HotelCommon
{
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.PointProperty;
   import flash.errors.IllegalOperationError;
   
   public class BarBehaviour extends ServiceBehaviour implements ITableBasedService
   {
      
      private var m_usersCount:int = 0;
      
      private var m_queue:Vector.<ITableBasedServiceUser>;
      
      public function BarBehaviour()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            if(_loc2_)
            {
               this.m_queue = new Vector.<ITableBasedServiceUser>();
               if(_loc2_ || _loc1_)
               {
                  super();
                  if(!(_loc2_ || _loc2_))
                  {
                     break;
                  }
               }
            }
            AddProperty(PointProperty.Create("queueRange",0,50));
            while(true)
            {
               if(_loc2_)
               {
                  break loop0;
               }
               addr0085:
               AddProperty(IntProperty.Create("maxUsers",20));
               break;
            }
            §§goto(addr0095);
         }
         AddProperty(PointProperty.Create("stageRange",150,450));
         if(_loc2_)
         {
            §§goto(addr0085);
         }
         addr0095:
      }
      
      private function ProcessQueue() : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc1_:ITableBasedServiceUser = null;
         while(true)
         {
            if(_loc5_)
            {
               while(true)
               {
                  §§push(this.m_queue.length > 0);
                  if(!(_loc4_ && Boolean(_loc1_)))
                  {
                     var _temp_3:* = §§pop();
                     §§push(_temp_3);
                     if(!_temp_3)
                     {
                        break;
                     }
                     if(_loc4_ && Boolean(_loc2_))
                     {
                        break;
                     }
                  }
                  §§pop();
                  if(!(_loc4_ && Boolean(_loc3_)))
                  {
                     §§push(this.m_usersCount < GetIntPropertyValue("maxUsers"));
                     break;
                  }
               }
               if(!§§pop())
               {
                  break;
               }
            }
            _loc1_ = this.m_queue.shift();
            if(_loc5_ || Boolean(this))
            {
               _loc1_.StartUsing(0,false);
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  var _loc2_:BarBehaviour = this;
                  §§push(_loc2_.m_usersCount);
                  if(!(_loc4_ && Boolean(_loc3_)))
                  {
                     §§push(§§pop() + 1);
                  }
                  var _loc3_:* = §§pop();
                  if(_loc5_)
                  {
                     _loc2_.m_usersCount = _loc3_;
                  }
               }
            }
            break;
         }
      }
      
      public function AddRequest(param1:ITableBasedServiceUser) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && _loc2_))
         {
            this.m_queue.push(param1);
            if(!_loc3_)
            {
               this.ProcessQueue();
            }
         }
      }
      
      public function GetQueueLength() : int
      {
         return this.m_queue.length;
      }
      
      public function CancelRequest(param1:ITableBasedServiceUser) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:int = 0;
         while(_loc2_ < this.m_queue.length)
         {
            if(this.m_queue[_loc2_] == param1)
            {
               if(!_loc4_)
               {
                  this.m_queue.splice(_loc2_,1);
                  if(_loc3_)
                  {
                     this.ProcessQueue();
                     if(!_loc4_)
                     {
                        return;
                     }
                     break;
                  }
               }
            }
            else
            {
               _loc2_++;
               if(!(_loc3_ || Boolean(param1)))
               {
                  break;
               }
            }
         }
         throw new IllegalOperationError();
      }
      
      public function FinishedUse(param1:ITableBasedServiceUser) : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc4_)
            {
               var _loc2_:BarBehaviour = this;
               §§push(_loc2_.m_usersCount);
               if(_loc5_ || Boolean(param1))
               {
                  §§push(§§pop() - 1);
               }
               var _loc3_:* = §§pop();
               if(_loc5_)
               {
                  _loc2_.m_usersCount = _loc3_;
               }
               if(_loc4_)
               {
                  break;
               }
            }
            this.ProcessQueue();
            break;
         }
      }
      
      public function GetServiceSpeed() : Number
      {
         return 3;
      }
      
      override protected function GetLoad() : Number
      {
         return Number(this.m_usersCount + this.m_queue.length) / GetIntPropertyValue("maxUsers");
      }
   }
}

