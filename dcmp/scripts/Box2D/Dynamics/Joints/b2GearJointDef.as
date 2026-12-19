package Box2D.Dynamics.Joints
{
   public class b2GearJointDef extends b2JointDef
   {
      
      public var joint1:b2Joint;
      
      public var joint2:b2Joint;
      
      public var ratio:Number;
      
      public function b2GearJointDef()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(_loc1_)
            {
               super();
               if(!(_loc2_ && _loc1_))
               {
                  type = b2Joint.e_gearJoint;
                  if(_loc2_)
                  {
                     break;
                  }
                  this.joint1 = null;
                  if(!(_loc1_ || _loc1_))
                  {
                     break;
                  }
               }
            }
            this.joint2 = null;
            if(!_loc2_)
            {
               this.ratio = 1;
            }
            break;
         }
      }
   }
}

