package Box2D.Dynamics.Joints
{
   import Box2D.Dynamics.b2Body;
   
   public class b2JointDef
   {
      
      public var type:int;
      
      public var userData:*;
      
      public var body1:b2Body;
      
      public var body2:b2Body;
      
      public var collideConnected:Boolean;
      
      public function b2JointDef()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         super();
         while(true)
         {
            if(!_loc2_)
            {
               this.type = b2Joint.e_unknownJoint;
               if(_loc2_)
               {
                  break;
               }
               this.userData = null;
            }
            this.body1 = null;
            this.body2 = null;
            if(!(_loc2_ && Boolean(_loc2_)))
            {
               break;
            }
            §§goto(addr005b);
         }
         this.collideConnected = false;
         addr005b:
      }
   }
}

