package FGKit.Physics
{
   import Box2D.Dynamics.Joints.b2RevoluteJoint;
   
   public class PhysicalRevoluteJointBox2D extends PhysicalRevoluteJoint
   {
      
      private var m_joint:b2RevoluteJoint;
      
      public function PhysicalRevoluteJointBox2D(param1:b2RevoluteJoint)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
            if(!_loc2_)
            {
               this.m_joint = param1;
            }
         }
      }
      
      override public function SetMotorEnabled(param1:Boolean) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || param1)
         {
            this.m_joint.EnableMotor(param1);
         }
      }
      
      override public function SetMotorSpeed(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            this.m_joint.SetMotorSpeed(param1);
         }
      }
      
      override public function SetMotorTorque(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            this.m_joint.SetMaxMotorTorque(param1);
         }
      }
      
      public function SetLimitsEnabled(param1:Boolean) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            this.m_joint.EnableLimit(param1);
         }
      }
      
      public function SetLimits(param1:Number, param2:Number) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(_loc4_ || _loc3_)
         {
            this.m_joint.SetLimits(param1,param2);
         }
      }
      
      override public function Dispose() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_ || _loc1_)
         {
            this.m_joint.GetBody1().GetWorld().DestroyJoint(this.m_joint);
         }
      }
   }
}

