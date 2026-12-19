package FGKit.Shapes
{
   import flash.geom.Point;
   
   public class ShapeContact
   {
      
      public var position:Point;
      
      public var worldPosition:Point = null;
      
      public var normal:Point;
      
      public var depth:Number;
      
      public function ShapeContact()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || Boolean(_loc2_))
         {
            this.position = new Point();
            if(_loc1_ || _loc1_)
            {
               this.normal = new Point();
               if(_loc1_ || Boolean(this))
               {
                  super();
               }
            }
         }
      }
   }
}

