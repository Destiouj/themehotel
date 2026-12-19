package FGKit.AppStates
{
   public class StateManager
   {
      
      private var m_currentState:AppState;
      
      private var m_states:Object;
      
      public function StateManager()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!_loc2_)
         {
            this.m_states = new Object();
            if(!(_loc2_ && Boolean(_loc2_)))
            {
               super();
            }
         }
      }
      
      public function AddState(param1:String, param2:AppState) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         while(true)
         {
            if(_loc3_ || Boolean(param2))
            {
               if(this.m_states[param1] != null)
               {
                  if(!_loc4_)
                  {
                     throw new ArgumentError("State with this name already added: " + param1);
                  }
               }
               else
               {
                  this.m_states[param1] = param2;
                  if(_loc4_)
                  {
                     break;
                  }
               }
            }
            param2.OnAttachedToManager(this);
            break;
         }
      }
      
      public function SetCurrentState(param1:String, param2:Object) : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:AppState = this.m_states[param1];
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(_loc3_ == null)
                  {
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        throw new ArgumentError("State with this name does not exist: " + param1);
                     }
                     addr006b:
                     §§push(this.m_currentState);
                     if(!_loc5_)
                     {
                        break loop0;
                     }
                  }
                  else
                  {
                     §§push(this.m_currentState);
                     if(_loc5_)
                     {
                        if(§§pop() == null)
                        {
                           break;
                        }
                        if(!(_loc5_ || Boolean(_loc3_)))
                        {
                           break loop1;
                        }
                        §§goto(addr006b);
                     }
                  }
                  §§pop().OnLeave();
                  if(_loc5_)
                  {
                     break;
                  }
                  §§goto(addr00a7);
               }
               this.m_currentState = _loc3_;
               if(!(_loc4_ && Boolean(_loc3_)))
               {
                  break;
               }
               §§goto(addr00a7);
            }
            §§push(this.m_currentState);
            break;
         }
         §§pop().OnEnter(param2);
         addr00a7:
      }
   }
}

