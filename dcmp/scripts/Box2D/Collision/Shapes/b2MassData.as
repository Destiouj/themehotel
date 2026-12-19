package Box2D.Collision.Shapes
{
   import Box2D.Common.Math.b2Vec2;
   
   public class b2MassData
   {
      
      public var mass:Number = 0;
      
      public var center:b2Vec2;
      
      public var I:Number = 0;
      
      public function b2MassData()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!_loc2_)
         {
            this.center = new b2Vec2(0,0);
            if(!(_loc2_ && Boolean(_loc2_)))
            {
               super();
            }
         }
      }
   }
}

