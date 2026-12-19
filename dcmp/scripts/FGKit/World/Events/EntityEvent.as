package FGKit.World.Events
{
   import FGKit.World.Entity;
   import flash.events.Event;
   
   public class EntityEvent extends Event
   {
      
      private var m_entity:Entity;
      
      public function EntityEvent(param1:String, param2:Entity, param3:Boolean = false, param4:Boolean = false)
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         while(true)
         {
            if(_loc5_ || param3)
            {
               super(param1,param3,param4);
               if(!(_loc5_ || param3))
               {
                  break;
               }
            }
            this.m_entity = param2;
            break;
         }
      }
      
      public function GetEntity() : Entity
      {
         return this.m_entity;
      }
   }
}

