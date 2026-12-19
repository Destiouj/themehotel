package Box2D.Dynamics
{
   import Box2D.Collision.Shapes.b2MassData;
   import Box2D.Common.Math.b2Vec2;
   
   public class b2BodyDef
   {
      
      public var massData:b2MassData;
      
      public var userData:*;
      
      public var position:b2Vec2;
      
      public var angle:Number;
      
      public var linearDamping:Number;
      
      public var angularDamping:Number;
      
      public var allowSleep:Boolean;
      
      public var isSleeping:Boolean;
      
      public var fixedRotation:Boolean;
      
      public var isBullet:Boolean;
      
      public function b2BodyDef()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  loop3:
                  while(true)
                  {
                     while(true)
                     {
                        if(_loc2_)
                        {
                           this.massData = new b2MassData();
                           if(!(_loc2_ || Boolean(this)))
                           {
                              break;
                           }
                           this.position = new b2Vec2();
                           if(!(_loc2_ || Boolean(this)))
                           {
                              break loop3;
                           }
                           super();
                           §§push(this.massData);
                           if(!(_loc1_ && _loc1_))
                           {
                              §§pop().center.SetZero();
                              §§push(this.massData);
                              if(_loc1_)
                              {
                                 break loop2;
                              }
                           }
                           §§push(0);
                           if(!_loc2_)
                           {
                              break loop1;
                           }
                           §§pop().mass = §§pop();
                           if(!(_loc2_ || _loc2_))
                           {
                              break loop0;
                           }
                        }
                        §§push(this.massData);
                        break loop2;
                     }
                     §§goto(addr00bc);
                  }
                  §§goto(addr00a6);
               }
               §§push(0);
               break;
            }
            §§pop().I = §§pop();
            this.userData = null;
            this.position.Set(0,0);
            break;
         }
         this.angle = 0;
         addr00a6:
         this.linearDamping = 0;
         if(!_loc1_)
         {
            this.angularDamping = 0;
            this.allowSleep = true;
         }
         addr00bc:
         this.isSleeping = false;
         this.fixedRotation = false;
         if(!(_loc1_ && _loc1_))
         {
            this.isBullet = false;
         }
      }
   }
}

