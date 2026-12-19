package FGKit.Physics
{
   import Box2D.Collision.b2ContactPoint;
   import Box2D.Dynamics.Contacts.b2ContactResult;
   import FGKit.World.Behaviour;
   
   public class ContactListener
   {
      
      public function ContactListener()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && _loc1_))
         {
            super();
         }
      }
      
      public function Add(param1:Behaviour, param2:Behaviour, param3:b2ContactPoint) : void
      {
      }
      
      public function Persist(param1:Behaviour, param2:Behaviour, param3:b2ContactPoint) : void
      {
      }
      
      public function Result(param1:Behaviour, param2:Behaviour, param3:b2ContactResult) : void
      {
      }
   }
}

