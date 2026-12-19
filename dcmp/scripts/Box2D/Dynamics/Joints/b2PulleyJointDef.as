package Box2D.Dynamics.Joints
{
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Dynamics.b2Body;
   
   public class b2PulleyJointDef extends b2JointDef
   {
      
      public var groundAnchor1:b2Vec2;
      
      public var groundAnchor2:b2Vec2;
      
      public var localAnchor1:b2Vec2;
      
      public var localAnchor2:b2Vec2;
      
      public var length1:Number;
      
      public var maxLength1:Number;
      
      public var length2:Number;
      
      public var maxLength2:Number;
      
      public var ratio:Number;
      
      public function b2PulleyJointDef()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(_loc1_)
            {
               this.groundAnchor1 = new b2Vec2();
               this.groundAnchor2 = new b2Vec2();
               if(_loc2_)
               {
                  break;
               }
               this.localAnchor1 = new b2Vec2();
               this.localAnchor2 = new b2Vec2();
               super();
            }
            type = b2Joint.e_pulleyJoint;
            this.groundAnchor1.Set(-1,1);
            this.groundAnchor2.Set(1,1);
            this.localAnchor1.Set(-1,0);
            if(!_loc2_)
            {
               this.localAnchor2.Set(1,0);
            }
            this.length1 = 0;
            while(true)
            {
               if(!_loc2_)
               {
                  this.maxLength1 = 0;
                  if(_loc2_ && _loc1_)
                  {
                     break;
                  }
                  this.length2 = 0;
               }
               this.maxLength2 = 0;
               break;
            }
            this.ratio = 1;
            break;
         }
         collideConnected = true;
      }
      
      public function Initialize(param1:b2Body, param2:b2Body, param3:b2Vec2, param4:b2Vec2, param5:b2Vec2, param6:b2Vec2, param7:Number) : void
      {
         var _temp_1:* = true;
         var _loc13_:Boolean = false;
         var _loc14_:Boolean = _temp_1;
         body1 = param1;
         while(true)
         {
            if(!(_loc13_ && Boolean(param3)))
            {
               body2 = param2;
               if(!(_loc14_ || Boolean(this)))
               {
                  break;
               }
               this.groundAnchor1.SetV(param3);
            }
            this.groundAnchor2.SetV(param4);
            this.localAnchor1 = body1.GetLocalPoint(param5);
            this.localAnchor2 = body2.GetLocalPoint(param6);
            break;
         }
         while(true)
         {
            §§push(param5.x);
            if(_loc14_ || Boolean(this))
            {
               §§push(§§pop() - param3.x);
               if(!(_loc14_ || Boolean(param1)))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc8_:* = §§pop();
         §§push(param5.y);
         if(_loc14_ || Boolean(param2))
         {
            §§push(§§pop() - param3.y);
            if(!(_loc13_ && Boolean(param3)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc9_:* = §§pop();
         if(_loc14_ || Boolean(param3))
         {
            this.length1 = Math.sqrt(_loc8_ * _loc8_ + _loc9_ * _loc9_);
         }
         while(true)
         {
            §§push(param6.x);
            if(_loc14_)
            {
               §§push(§§pop() - param4.x);
               if(!_loc14_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc10_:* = §§pop();
         §§push(param6.y);
         if(_loc14_)
         {
            §§push(§§pop() - param4.y);
            if(!_loc13_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc11_:* = §§pop();
         if(!(_loc13_ && Boolean(param3)))
         {
            this.length2 = Math.sqrt(_loc10_ * _loc10_ + _loc11_ * _loc11_);
            if(_loc14_)
            {
               this.ratio = param7;
            }
         }
         while(true)
         {
            §§push(this.length1);
            if(!(_loc13_ && Boolean(param3)))
            {
               §§push(this.ratio);
               if(!(_loc13_ && Boolean(param1)))
               {
                  §§push(§§pop() * this.length2);
               }
               §§push(§§pop() + §§pop());
               if(!(_loc14_ || Boolean(param2)))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc12_:* = §§pop();
         while(true)
         {
            if(_loc14_)
            {
               §§push(this);
               §§push(_loc12_);
               if(_loc14_)
               {
                  §§push(this.ratio);
                  if(!(_loc13_ && Boolean(param3)))
                  {
                     §§push(§§pop() * b2PulleyJoint.b2_minPulleyLength);
                  }
                  §§push(§§pop() - §§pop());
               }
               §§pop().maxLength1 = §§pop();
               if(_loc13_ && Boolean(param2))
               {
                  break;
               }
            }
            §§push(this);
            §§push(_loc12_);
            if(_loc14_)
            {
               while(true)
               {
                  §§push(b2PulleyJoint.b2_minPulleyLength);
                  if(!(_loc13_ && Boolean(param1)))
                  {
                     §§push(§§pop() - §§pop());
                     if(!(_loc14_ || Boolean(this)))
                     {
                        break;
                     }
                     §§push(this.ratio);
                  }
                  §§push(§§pop() / §§pop());
                  break;
               }
            }
            §§pop().maxLength2 = §§pop();
            break;
         }
      }
   }
}

