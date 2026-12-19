package Box2D.Collision.Shapes
{
   import Box2D.Collision.b2AABB;
   import Box2D.Collision.b2BroadPhase;
   import Box2D.Collision.b2Pair;
   import Box2D.Collision.b2Segment;
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Common.Math.b2XForm;
   import Box2D.Dynamics.b2Body;
   
   public class b2Shape
   {
      
      private static var s_syncAABB:b2AABB;
      
      private static var s_resetAABB:b2AABB;
      
      public static const e_unknownShape:int = -1;
      
      public static const e_circleShape:int = 0;
      
      public static const e_polygonShape:int = 1;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      
      private static var s_proxyAABB:b2AABB = new b2AABB();
      
      loop0:
      while(true)
      {
         if(_loc2_ || Boolean(b2Shape))
         {
            s_syncAABB = new b2AABB();
            while(true)
            {
               if(_loc2_)
               {
                  s_resetAABB = new b2AABB();
                  if(_loc1_ && _loc1_)
                  {
                     break;
                  }
               }
               e_unknownShape = -1;
               if(_loc2_ || Boolean(b2Shape))
               {
                  break;
               }
               break loop0;
            }
            e_circleShape = 0;
         }
         e_polygonShape = 1;
         break;
      }
      
      public static const e_shapeTypeCount:int = 2;
      
      public var m_type:int;
      
      public var m_next:b2Shape;
      
      public var m_body:b2Body;
      
      public var m_sweepRadius:Number;
      
      public var m_density:Number;
      
      public var m_friction:Number;
      
      public var m_restitution:Number;
      
      public var m_proxyId:uint;
      
      public var m_filter:b2FilterData;
      
      public var m_isSensor:Boolean;
      
      public var m_userData:*;
      
      public function b2Shape(param1:b2ShapeDef)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || Boolean(param1))
         {
            super();
            this.m_userData = param1.userData;
            this.m_friction = param1.friction;
            if(_loc3_)
            {
               this.m_restitution = param1.restitution;
               loop0:
               while(true)
               {
                  if(!_loc2_)
                  {
                     this.m_density = param1.density;
                     while(true)
                     {
                        if(_loc3_)
                        {
                           this.m_body = null;
                           if(!_loc3_)
                           {
                              break;
                           }
                           this.m_sweepRadius = 0;
                           if(_loc2_ && Boolean(this))
                           {
                              break loop0;
                           }
                        }
                        this.m_next = null;
                        this.m_proxyId = b2Pair.b2_nullProxy;
                        this.m_filter = param1.filter.Copy();
                        if(_loc3_)
                        {
                           break;
                        }
                        break loop0;
                     }
                  }
                  this.m_isSensor = param1.isSensor;
                  break;
               }
            }
         }
      }
      
      public static function Create(param1:b2ShapeDef, param2:*) : b2Shape
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         §§push(param1.type);
         if(_loc5_ || Boolean(_loc3_))
         {
            var _loc3_:* = §§pop();
            loop0:
            while(true)
            {
               if(_loc5_)
               {
                  §§push(e_circleShape);
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     while(true)
                     {
                        §§push(_loc3_);
                        if(!_loc4_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc5_ || Boolean(_loc3_)))
                              {
                                 break;
                              }
                              §§push(0);
                              if(!(_loc4_ && Boolean(param2)))
                              {
                                 addr0097:
                                 break loop0;
                              }
                           }
                           else
                           {
                              §§push(e_polygonShape);
                              if(!_loc5_)
                              {
                                 break loop0;
                              }
                           }
                           §§push(_loc3_);
                        }
                        if(§§pop() === §§pop())
                        {
                           break;
                        }
                        §§push(2);
                        break loop0;
                     }
                     addr00b5:
                     §§push(1);
                     if(_loc5_)
                     {
                     }
                     break;
                  }
                  §§goto(addr0097);
               }
               §§goto(addr00b5);
            }
         }
         switch(§§pop())
         {
            case 0:
               return new b2CircleShape(param1);
            case 1:
               return new b2PolygonShape(param1);
            default:
               return null;
         }
      }
      
      public static function Destroy(param1:b2Shape, param2:*) : void
      {
      }
      
      public function GetType() : int
      {
         return this.m_type;
      }
      
      public function IsSensor() : Boolean
      {
         return this.m_isSensor;
      }
      
      public function SetFilterData(param1:b2FilterData) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(param1))
         {
            this.m_filter = param1.Copy();
         }
      }
      
      public function GetFilterData() : b2FilterData
      {
         return this.m_filter.Copy();
      }
      
      public function GetBody() : b2Body
      {
         return this.m_body;
      }
      
      public function GetNext() : b2Shape
      {
         return this.m_next;
      }
      
      public function GetUserData() : *
      {
         return this.m_userData;
      }
      
      public function SetUserData(param1:*) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(_loc3_))
         {
            this.m_userData = param1;
         }
      }
      
      public function TestPoint(param1:b2XForm, param2:b2Vec2) : Boolean
      {
         return false;
      }
      
      public function TestSegment(param1:b2XForm, param2:Array, param3:b2Vec2, param4:b2Segment, param5:Number) : Boolean
      {
         return false;
      }
      
      public function ComputeAABB(param1:b2AABB, param2:b2XForm) : void
      {
      }
      
      public function ComputeSweptAABB(param1:b2AABB, param2:b2XForm, param3:b2XForm) : void
      {
      }
      
      public function ComputeMass(param1:b2MassData) : void
      {
      }
      
      public function GetSweepRadius() : Number
      {
         return this.m_sweepRadius;
      }
      
      public function GetFriction() : Number
      {
         return this.m_friction;
      }
      
      public function GetRestitution() : Number
      {
         return this.m_restitution;
      }
      
      public function CreateProxy(param1:b2BroadPhase, param2:b2XForm) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc3_:b2AABB = s_proxyAABB;
         if(_loc6_)
         {
            this.ComputeAABB(_loc3_,param2);
         }
         §§push(param1.InRange(_loc3_));
         if(!_loc5_)
         {
            §§push(Boolean(§§pop()));
         }
         var _loc4_:* = §§pop();
         if(_loc4_)
         {
            while(true)
            {
               if(_loc6_ || Boolean(param2))
               {
                  this.m_proxyId = param1.CreateProxy(_loc3_,this);
                  if(!(_loc6_ || Boolean(this)))
                  {
                     break;
                  }
               }
               break;
            }
         }
         else
         {
            this.m_proxyId = b2Pair.b2_nullProxy;
         }
      }
      
      public function DestroyProxy(param1:b2BroadPhase) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(param1)))
         {
            if(this.m_proxyId != b2Pair.b2_nullProxy)
            {
               while(true)
               {
                  if(_loc3_)
                  {
                     param1.DestroyProxy(this.m_proxyId);
                     if(_loc2_ && _loc3_)
                     {
                        break;
                     }
                  }
                  this.m_proxyId = b2Pair.b2_nullProxy;
                  break;
               }
            }
         }
      }
      
      public function Synchronize(param1:b2BroadPhase, param2:b2XForm, param3:b2XForm) : Boolean
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         if(_loc6_ || Boolean(param1))
         {
            if(this.m_proxyId == b2Pair.b2_nullProxy)
            {
               if(!_loc5_)
               {
                  return false;
               }
            }
         }
         var _loc4_:b2AABB = s_syncAABB;
         while(true)
         {
            if(_loc6_ || Boolean(param3))
            {
               this.ComputeSweptAABB(_loc4_,param2,param3);
               if(!(_loc6_ || Boolean(param2)))
               {
                  break;
               }
            }
            §§push(param1.InRange(_loc4_));
            if(!(_loc5_ && Boolean(this)))
            {
               if(!§§pop())
               {
                  break;
               }
               if(_loc6_ || Boolean(param3))
               {
                  param1.MoveProxy(this.m_proxyId,_loc4_);
                  if(_loc5_)
                  {
                     break;
                  }
               }
               §§push(true);
               if(_loc5_)
               {
                  §§goto(addr00c0);
               }
            }
            return §§pop();
         }
         addr00c0:
         return §§pop();
      }
      
      public function RefilterProxy(param1:b2BroadPhase, param2:b2XForm) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         if(!(_loc5_ && Boolean(this)))
         {
            if(this.m_proxyId == b2Pair.b2_nullProxy)
            {
               if(!(_loc5_ && Boolean(param2)))
               {
                  return;
               }
            }
            else
            {
               param1.DestroyProxy(this.m_proxyId);
            }
         }
         var _loc3_:b2AABB = s_resetAABB;
         if(_loc6_)
         {
            this.ComputeAABB(_loc3_,param2);
         }
         §§push(param1.InRange(_loc3_));
         if(_loc6_ || Boolean(param2))
         {
            §§push(Boolean(§§pop()));
         }
         var _loc4_:* = §§pop();
         if(_loc4_)
         {
            while(true)
            {
               if(_loc6_)
               {
                  this.m_proxyId = param1.CreateProxy(_loc3_,this);
                  if(!_loc6_)
                  {
                     break;
                  }
               }
               break;
            }
         }
         else
         {
            this.m_proxyId = b2Pair.b2_nullProxy;
         }
      }
      
      public function UpdateSweepRadius(param1:b2Vec2) : void
      {
      }
   }
}

