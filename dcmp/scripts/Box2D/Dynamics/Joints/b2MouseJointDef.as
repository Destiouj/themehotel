package Box2D.Dynamics.Joints
{
   import Box2D.Common.Math.b2Vec2;
   
   public class b2MouseJointDef extends b2JointDef
   {
      
      public var target:b2Vec2;
      
      public var maxForce:Number;
      
      public var frequencyHz:Number;
      
      public var dampingRatio:Number;
      
      public var timeStep:Number;
      
      public function b2MouseJointDef()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!_loc1_)
         {
            this.target = new b2Vec2();
            if(!_loc1_)
            {
               super();
            }
            type = b2Joint.e_mouseJoint;
            this.maxForce = 0;
            this.frequencyHz = 5;
            if(!(_loc1_ && _loc1_))
            {
               this.dampingRatio = 0.7;
               this.timeStep = 1 / 60;
            }
         }
      }
   }
}

