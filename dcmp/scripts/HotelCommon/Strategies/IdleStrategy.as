package HotelCommon.Strategies
{
   public class IdleStrategy extends PersonStrategy
   {
      
      private var m_time:Number;
      
      public function IdleStrategy(param1:Number)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || Boolean(param1))
         {
            super();
            if(!_loc2_)
            {
               this.m_time = param1;
            }
         }
      }
      
      override public function Init() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && Boolean(this)))
         {
            super.Init();
            if(_loc2_ || Boolean(this))
            {
               m_person.SetAnimation("PersonStay");
            }
         }
      }
      
      override public function Update(param1:Number) : int
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!_loc3_)
            {
               §§push(this);
               §§push(this.m_time);
               if(!_loc3_)
               {
                  §§push(§§pop() - param1);
               }
               §§pop().m_time = §§pop();
               if(_loc3_)
               {
                  break;
               }
            }
            if(this.m_time <= 0)
            {
               break;
            }
            addr0074:
            §§push(StrategyResult.ACTIVE);
            if(!(_loc3_ && Boolean(this)))
            {
               return int(§§pop());
            }
         }
         while(true)
         {
            §§push(StrategyResult.FINISHED);
            if(_loc2_)
            {
               §§push(int(§§pop()));
               if(_loc3_)
               {
                  break;
               }
            }
            break;
         }
         §§goto(addr0074);
      }
   }
}

