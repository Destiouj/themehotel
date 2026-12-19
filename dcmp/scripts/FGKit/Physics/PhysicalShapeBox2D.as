package FGKit.Physics
{
   import Box2D.Collision.Shapes.b2Shape;
   
   public class PhysicalShapeBox2D extends PhysicalShape
   {
      
      private var m_shape:b2Shape;
      
      public function PhysicalShapeBox2D(param1:b2Shape)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
               this.m_shape = param1;
            }
         }
      }
      
      override public function Dispose() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || Boolean(this))
         {
            this.m_shape.GetBody().DestroyShape(this.m_shape);
         }
      }
   }
}

