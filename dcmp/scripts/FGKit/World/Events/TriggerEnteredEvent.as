package FGKit.World.Events
{
   import FGKit.World.Entity;
   import flash.events.Event;
   
   public class TriggerEnteredEvent extends Event
   {
      
      private var m_entity:Entity;
      
      private var m_trigger:Entity;
      
      public function TriggerEnteredEvent(param1:Entity, param2:Entity)
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc3_ && _loc3_))
            {
               super("triggerEntered",false,false);
               if(_loc3_ && Boolean(param2))
               {
                  break;
               }
            }
            this.m_entity = param2;
            if(!_loc3_)
            {
               this.m_trigger = param1;
            }
            break;
         }
      }
      
      public function GetEntity() : Entity
      {
         return this.m_entity;
      }
      
      public function GetTrigger() : Entity
      {
         return this.m_trigger;
      }
   }
}

