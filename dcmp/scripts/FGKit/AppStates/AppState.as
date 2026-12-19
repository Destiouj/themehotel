package FGKit.AppStates
{
   import flash.errors.IllegalOperationError;
   
   public class AppState
   {
      
      private var m_manager:StateManager;
      
      public function AppState()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || Boolean(this))
         {
            super();
         }
      }
      
      public function OnAttachedToManager(param1:StateManager) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            if(this.m_manager != null)
            {
               if(_loc3_)
               {
                  throw new IllegalOperationError("AppState is already attached to a manager");
               }
            }
            this.m_manager = param1;
         }
      }
      
      public function OnDetachedFromManager(param1:StateManager) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(_loc2_)
            {
               if(this.m_manager != param1)
               {
                  if(_loc2_)
                  {
                     throw new IllegalOperationError("AppState is already attached to a manager");
                  }
                  break;
               }
            }
            this.m_manager = null;
            break;
         }
      }
      
      protected function GetManager() : StateManager
      {
         return this.m_manager;
      }
      
      public function OnEnter(param1:Object) : void
      {
      }
      
      public function OnLeave() : void
      {
      }
   }
}

