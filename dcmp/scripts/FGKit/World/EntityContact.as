package FGKit.World
{
   import FGKit.Shapes.ShapeContact;
   
   public class EntityContact
   {
      
      public var contact:ShapeContact;
      
      public var collision:Collision;
      
      public var entity:Entity;
      
      public function EntityContact()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_ || Boolean(this))
         {
            super();
         }
      }
   }
}

