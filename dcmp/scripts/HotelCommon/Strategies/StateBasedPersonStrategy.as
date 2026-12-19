package HotelCommon.Strategies
{
   import flash.utils.Dictionary;
   
   public class StateBasedPersonStrategy extends PersonStrategy
   {
      
      private var m_currentState:String;
      
      protected var m_starters:Dictionary;
      
      private var m_handlers:Dictionary;
      
      public function StateBasedPersonStrategy()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               this.m_starters = new Dictionary();
               if(_loc2_)
               {
                  break;
               }
               this.m_handlers = new Dictionary();
               if(_loc2_ && Boolean(this))
               {
                  break;
               }
            }
            super();
            break;
         }
      }
      
      override public function Update(param1:Number) : int
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(_loc4_)
         {
            if(this.m_currentState != null)
            {
               if(!_loc3_)
               {
                  return this.m_handlers[this.m_currentState](param1);
               }
            }
         }
         return StrategyResult.ACTIVE;
      }
      
      protected function AddState(param1:String, param2:Function, param3:Function) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         if(!(_loc5_ && Boolean(param1)))
         {
            this.m_starters[param1] = param2;
            if(!_loc5_)
            {
               this.m_handlers[param1] = param3;
            }
         }
      }
      
      protected function SetState(param1:String) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc3_)
            {
               this.m_currentState = param1;
               if(_loc3_ && Boolean(param1))
               {
                  break;
               }
               if(this.m_starters[param1] == null)
               {
                  break;
               }
               if(!(_loc4_ || _loc3_))
               {
                  break;
               }
            }
            this.m_starters[param1]();
            break;
         }
      }
      
      public function GetState() : String
      {
         return this.m_currentState;
      }
   }
}

