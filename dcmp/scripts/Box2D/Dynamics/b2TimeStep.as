package Box2D.Dynamics
{
   public class b2TimeStep
   {
      
      public var dt:Number;
      
      public var inv_dt:Number;
      
      public var dtRatio:Number;
      
      public var maxIterations:int;
      
      public var warmStarting:Boolean;
      
      public var positionCorrection:Boolean;
      
      public function b2TimeStep()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            super();
         }
      }
   }
}

