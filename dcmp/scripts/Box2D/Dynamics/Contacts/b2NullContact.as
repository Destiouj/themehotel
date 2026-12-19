package Box2D.Dynamics.Contacts
{
   import Box2D.Dynamics.b2ContactListener;
   
   public class b2NullContact extends b2Contact
   {
      
      public function b2NullContact()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_ || _loc2_)
         {
            super();
         }
      }
      
      override public function Evaluate(param1:b2ContactListener) : void
      {
      }
      
      override public function GetManifolds() : Array
      {
         return null;
      }
   }
}

