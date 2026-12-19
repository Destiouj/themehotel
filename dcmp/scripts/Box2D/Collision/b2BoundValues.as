package Box2D.Collision
{
   public class b2BoundValues
   {
      
      public var lowerValues:Array;
      
      public var upperValues:Array;
      
      public function b2BoundValues()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!_loc2_)
         {
            this.lowerValues = [0,0];
            if(!(_loc2_ && Boolean(this)))
            {
               this.upperValues = [0,0];
               if(_loc1_)
               {
                  super();
               }
            }
         }
      }
   }
}

