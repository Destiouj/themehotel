package FGKit.World
{
   import FGKit.Camera.Camera;
   import FGKit.Graphics.Helper;
   import FGKit.Shapes.Shape;
   import FGKit.Shapes.ShapeCollider;
   import FGKit.Shapes.ShapeContact;
   import FGKit.Utils;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextFormat;
   
   public class WorldCollider
   {
      
      private static var s_tempPoint:Point;
      
      private static var s_tempRect:Rectangle;
      
      private static var s_tempMatrix:Matrix;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      while(true)
      {
         if(!(_loc1_ && _loc1_))
         {
            s_tempPoint = new Point();
            if(!_loc1_)
            {
               s_tempRect = new Rectangle();
               if(_loc1_)
               {
                  break;
               }
            }
         }
         s_tempMatrix = new Matrix();
         break;
      }
      
      private var s_rayCastNormal:Point;
      
      private var m_world:World;
      
      private var m_foundContacts:Array;
      
      public var IsRenderContacts:Boolean = false;
      
      public function WorldCollider(param1:World)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!_loc3_)
            {
               this.s_rayCastNormal = new Point();
               if(!(_loc2_ || Boolean(param1)))
               {
                  break;
               }
            }
            this.m_foundContacts = new Array();
            if(_loc2_)
            {
               super();
               if(!(_loc3_ && Boolean(param1)))
               {
                  this.m_world = param1;
               }
            }
            break;
         }
      }
      
      private function GetShapeVSEntityContacts(param1:Shape, param2:Matrix, param3:Entity, param4:int, param5:Array) : void
      {
         var _temp_1:* = true;
         var _loc17_:Boolean = false;
         var _loc18_:Boolean = _temp_1;
         var _loc12_:Collision = null;
         var _loc13_:* = 0;
         var _loc14_:int = 0;
         var _loc15_:ShapeContact = null;
         var _loc16_:EntityContact = null;
         var _loc6_:Vector.<ShapeContact> = new Vector.<ShapeContact>();
         var _loc7_:Matrix = param3.GetTransform();
         var _loc8_:Vector.<Collision> = param3.GetCollisions();
         var _loc9_:int = int(_loc8_.length);
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         loop0:
         for(; _loc11_ < _loc9_; _loc11_++)
         {
            loop2:
            while(true)
            {
               _loc12_ = _loc8_[_loc11_];
               §§push(_loc12_.enabled);
               if(!_loc17_)
               {
                  §§push(!§§pop());
                  if(!_loc18_)
                  {
                     break;
                  }
                  var _temp_4:* = §§pop();
                  §§push(_temp_4);
                  if(_temp_4)
                  {
                     break;
                  }
                  if(!(_loc18_ || Boolean(this)))
                  {
                     break;
                  }
               }
               §§pop();
               §§push(_loc12_.typeMask);
               if(!(_loc17_ && Boolean(param1)))
               {
                  loop3:
                  while(true)
                  {
                     while(true)
                     {
                        addr018f:
                        §§push(param4);
                        if(!(_loc17_ && Boolean(param3)))
                        {
                           §§push(§§pop() & §§pop());
                           §§push(0);
                           if(!_loc17_)
                           {
                              §§push(§§pop() == §§pop());
                              break loop2;
                           }
                        }
                        if(§§pop() < §§pop())
                        {
                           _loc15_ = _loc6_[_loc14_];
                           _loc15_.worldPosition = param2.transformPoint(_loc15_.position);
                           _loc16_ = new EntityContact();
                           _loc16_.collision = _loc12_;
                           if(!_loc17_)
                           {
                              _loc16_.entity = param3;
                              if(_loc18_ || Boolean(this))
                              {
                                 _loc16_.contact = _loc15_;
                                 if(!_loc17_)
                                 {
                                    param5.push(_loc16_);
                                    if(_loc18_)
                                    {
                                       addr0183:
                                       _loc14_++;
                                    }
                                 }
                              }
                              while(true)
                              {
                                 §§push(_loc14_);
                                 if(_loc17_)
                                 {
                                    break loop3;
                                 }
                                 §§goto(addr018f);
                                 §§push(_loc13_);
                              }
                              break loop0;
                              addr0185:
                           }
                           §§goto(addr0183);
                        }
                        §§push(_loc13_);
                        if(_loc18_ || Boolean(param3))
                        {
                           break;
                        }
                        break loop3;
                     }
                     addr01b0:
                     §§push(int(§§pop()));
                     break;
                  }
               }
               break loop3;
            }
            if(§§pop())
            {
               if(_loc18_ || Boolean(param3))
               {
                  continue;
               }
            }
            else
            {
               ShapeCollider.Collide(param1,param2,_loc12_.GetShape(),_loc7_,_loc6_);
            }
            §§push(int(_loc6_.length));
            if(_loc18_ || Boolean(param1))
            {
               _loc13_ = §§pop();
               _loc14_ = _loc10_;
               if(!(_loc18_ || Boolean(param3)))
               {
                  continue;
               }
               §§goto(addr0185);
            }
            §§goto(addr01b0);
         }
      }
      
      private function GetShapeVsEntitiesContacts(param1:Entity, param2:Shape, param3:Matrix, param4:Array, param5:int, param6:Array) : void
      {
         §§push(false);
         var _loc10_:Boolean = true;
         var _loc11_:* = §§pop();
         var _loc7_:Entity = null;
         for each(_loc7_ in param4)
         {
            if(_loc7_ == param1)
            {
               if(_loc10_ || Boolean(param1))
               {
               }
            }
            else
            {
               this.GetShapeVSEntityContacts(param2,param3,_loc7_,param5,param6);
            }
         }
      }
      
      private function _GetMovingEntityContacts(param1:Entity, param2:Point, param3:Collision, param4:Array, param5:Array) : Number
      {
         var _temp_1:* = true;
         var _loc13_:Boolean = false;
         var _loc14_:Boolean = _temp_1;
         var _loc8_:Point = null;
         var _loc9_:EntityContact = null;
         var _loc10_:EntityContact = null;
         var _loc6_:Shape = param3.GetShape();
         var _loc7_:* = 1;
         if(!_loc13_)
         {
            s_tempMatrix = param1.GetTransform();
         }
         loop0:
         while(true)
         {
            _loc8_ = s_tempPoint;
            while(true)
            {
               if(_loc14_ || Boolean(param3))
               {
                  s_tempMatrix.tx = param1.GetX() + param2.x * _loc7_;
                  s_tempMatrix.ty = param1.GetY() + param2.y * _loc7_;
                  this.GetShapeVsEntitiesContacts(param1,_loc6_,s_tempMatrix,param4,4294967295,param5);
                  §§push(param5);
                  if(_loc13_ && Boolean(param1))
                  {
                     break;
                  }
                  if(§§pop().length <= 0)
                  {
                     while(true)
                     {
                        §§push(_loc7_);
                        if(_loc14_ || Boolean(param2))
                        {
                           if(§§pop() == 1)
                           {
                              §§push(_loc7_);
                              if(_loc14_ || Boolean(param3))
                              {
                                 return §§pop();
                              }
                           }
                           else
                           {
                              §§push(_loc7_);
                              if(!(_loc14_ || Boolean(param3)))
                              {
                                 break;
                              }
                           }
                           §§push(_loc7_);
                           if(_loc14_)
                           {
                              §§push(§§pop() * 0.5);
                           }
                           §§push(§§pop() + §§pop());
                           if(!_loc14_)
                           {
                              break;
                           }
                        }
                        §§push(Number(§§pop()));
                        break;
                     }
                     _loc7_ = §§pop();
                     continue loop0;
                  }
               }
               §§push(param5);
               break;
            }
            _loc9_ = §§pop()[0];
            if(!_loc14_)
            {
               break;
            }
            var _loc11_:int = 0;
            if(_loc14_)
            {
               for each(_loc10_ in param5)
               {
                  if(_loc10_.contact.depth > _loc9_.contact.depth)
                  {
                     _loc9_ = _loc10_;
                  }
               }
            }
            if(!(_loc13_ && Boolean(this)))
            {
               §§push(_loc9_.contact.depth);
               if(!(_loc14_ || Boolean(param3)))
               {
                  return §§pop();
               }
               if(§§pop() < 5)
               {
                  if(_loc14_ || Boolean(param2))
                  {
                     break;
                  }
               }
               addr014b:
               continue;
               addr014a:
            }
            §§goto(addr014b);
         }
         §§goto(addr014a);
         §§push(_loc7_);
      }
      
      public function GetMovingEntityContacts(param1:Entity, param2:Point, param3:Collision, param4:Array) : Number
      {
         var _temp_1:* = true;
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = _temp_1;
         var _loc9_:EntityContact = null;
         var _loc5_:Rectangle = param1.GetWorldBounds();
         loop1:
         while(true)
         {
            loop2:
            while(true)
            {
               if(!(_loc12_ && Boolean(this)))
               {
                  s_tempRect.left = _loc5_.left;
                  while(true)
                  {
                     if(!_loc12_)
                     {
                        s_tempRect.right = _loc5_.right;
                        s_tempRect.bottom = _loc5_.bottom;
                        s_tempRect.top = _loc5_.top;
                        if(param2.x <= 0)
                        {
                           s_tempRect.left += param2.x;
                           if(_loc13_ || Boolean(this))
                           {
                              break;
                           }
                           break loop1;
                        }
                        if(!_loc13_)
                        {
                           break loop2;
                        }
                     }
                     s_tempRect.right += param2.x;
                     break;
                  }
               }
               if(param2.y > 0)
               {
                  break;
               }
               s_tempRect.top += param2.y;
               break loop1;
            }
            s_tempRect.bottom += param2.y;
            if(_loc12_ && Boolean(this))
            {
            }
            break;
         }
         var _loc6_:int = param1.GetLayer();
         var _loc7_:Array = this.m_world.GetEntitiesInRect(s_tempRect,int.MIN_VALUE,int.MAX_VALUE);
         §§push(this._GetMovingEntityContacts(param1,param2,param3,_loc7_,param4));
         if(_loc13_ || Boolean(param1))
         {
            §§push(Number(§§pop()));
         }
         var _loc8_:* = §§pop();
         while(true)
         {
            if(_loc13_ || Boolean(this))
            {
               if(!this.IsRenderContacts)
               {
                  break;
               }
            }
            for each(_loc9_ in param4)
            {
               if(_loc13_)
               {
                  this.m_foundContacts.push(_loc9_);
               }
            }
            break;
         }
         return _loc8_;
      }
      
      public function GetShapeContacts(param1:Shape, param2:Matrix, param3:int, param4:Array) : void
      {
         §§push(false);
         var _loc10_:Boolean = true;
         var _loc11_:* = §§pop();
         var _loc7_:EntityContact = null;
         var _loc5_:Rectangle = s_tempRect;
         if(_loc10_ || Boolean(this))
         {
            Utils.TransformAABB(param1.GetLocalBounds(),param2,s_tempRect);
         }
         var _loc6_:Array = this.m_world.GetEntitiesInRect(_loc5_,int.MIN_VALUE,int.MAX_VALUE);
         while(true)
         {
            if(!(_loc11_ && Boolean(param1)))
            {
               this.GetShapeVsEntitiesContacts(null,param1,param2,_loc6_,param3,param4);
               if(_loc11_)
               {
                  break;
               }
            }
            if(this.IsRenderContacts)
            {
               break;
            }
            §§goto(addr00d1);
         }
         for each(_loc7_ in param4)
         {
            if(_loc10_ || Boolean(param1))
            {
               this.m_foundContacts.push(_loc7_);
            }
         }
         addr00d1:
      }
      
      public function GetEntityContacts(param1:Entity, param2:Collision, param3:int, param4:Array) : void
      {
         var _temp_1:* = true;
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = _temp_1;
         var _loc8_:EntityContact = null;
         var _loc5_:Shape = param2.GetShape();
         var _loc6_:Rectangle = param1.GetWorldBounds();
         var _loc7_:Array = this.m_world.GetEntitiesInRect(_loc6_,int.MIN_VALUE,int.MAX_VALUE);
         while(true)
         {
            if(_loc12_)
            {
               this.GetShapeVsEntitiesContacts(param1,param2.GetShape(),param1.GetTransform(),_loc7_,param3,param4);
               if(_loc11_)
               {
                  break;
               }
            }
            if(this.IsRenderContacts)
            {
               break;
            }
            §§goto(addr00c6);
         }
         for each(_loc8_ in param4)
         {
            if(_loc12_ || Boolean(param3))
            {
               this.m_foundContacts.push(_loc8_);
            }
         }
         addr00c6:
      }
      
      public function TestPoint(param1:Point, param2:int, param3:Entity, param4:Array) : void
      {
         §§push(false);
         var _loc12_:Boolean = true;
         var _loc13_:* = §§pop();
         var _loc6_:Entity = null;
         var _loc7_:Collision = null;
         while(true)
         {
            if(!(_loc13_ && Boolean(this)))
            {
               s_tempRect.x = param1.x;
               if(_loc13_ && Boolean(this))
               {
                  break;
               }
               s_tempRect.y = param1.y;
               if(_loc13_ && Boolean(param3))
               {
                  break;
               }
            }
            s_tempRect.width = 1;
            if(_loc12_ || Boolean(param2))
            {
               s_tempRect.height = 1;
            }
            break;
         }
         var _loc5_:Array = this.m_world.GetEntitiesInRect(s_tempRect,int.MIN_VALUE,int.MAX_VALUE);
         loop0:
         for each(_loc6_ in _loc5_)
         {
            if(_loc6_ == param3)
            {
               continue;
            }
            var _loc10_:int = 0;
            var _loc11_:* = _loc6_.GetCollisions();
            loop1:
            while(true)
            {
               for each(_loc7_ in _loc11_)
               {
                  while(true)
                  {
                     §§push(_loc7_.IsEnabled());
                     if(_loc12_)
                     {
                        §§push(!§§pop());
                        if(!(_loc12_ || Boolean(param2)))
                        {
                           break;
                        }
                     }
                     var _temp_8:* = §§pop();
                     §§push(_temp_8);
                     if(_temp_8)
                     {
                        break;
                     }
                     if(_loc12_)
                     {
                        §§pop();
                        if(!_loc13_)
                        {
                           while(true)
                           {
                              §§push(_loc7_.GetTypeMask());
                              if(_loc12_)
                              {
                                 §§push(param2);
                                 if(_loc13_)
                                 {
                                    break;
                                 }
                                 §§push(§§pop() & §§pop());
                              }
                              §§push(0);
                              break;
                           }
                           §§push(§§pop() == §§pop());
                           if(_loc12_)
                           {
                              break;
                           }
                           addr0146:
                           if(§§pop())
                           {
                              if(_loc12_ || Boolean(param2))
                              {
                                 param4.push(_loc6_);
                              }
                              break loop1;
                           }
                        }
                        addr012e:
                        continue loop1;
                     }
                     §§goto(addr0146);
                  }
                  if(§§pop())
                  {
                     if(!(_loc12_ || Boolean(this)))
                     {
                        break loop1;
                     }
                     §§goto(addr012e);
                  }
                  else
                  {
                     §§goto(addr0146);
                     §§push(ShapeCollider.TestPoint(_loc7_.GetShape(),_loc6_.GetTransform(),param1));
                  }
               }
               addr0177:
               continue loop0;
            }
            §§goto(addr0177);
         }
      }
      
      public function CastRay(param1:Point, param2:Point, param3:int, param4:Entity, param5:Point = null) : Number
      {
         §§push(false);
         var _loc15_:Boolean = true;
         var _loc16_:* = §§pop();
         var _loc8_:Entity = null;
         var _loc9_:Collision = null;
         var _loc10_:* = NaN;
         var _loc6_:* = Number.MAX_VALUE;
         if(!(_loc16_ && Boolean(this)))
         {
            Utils.GetPolygonBounds([param1,param2],s_tempRect);
         }
         var _loc7_:Array = this.m_world.GetEntitiesInRect(s_tempRect,int.MIN_VALUE,int.MAX_VALUE);
         for each(_loc8_ in _loc7_)
         {
            if(_loc8_ == param4)
            {
               if(_loc15_ || Boolean(param2))
               {
               }
            }
            else
            {
               var _loc13_:int = 0;
               if(_loc15_ || Boolean(this))
               {
                  loop1:
                  for each(_loc9_ in _loc8_.GetCollisions())
                  {
                     while(true)
                     {
                        §§push(_loc9_.IsEnabled());
                        if(!_loc16_)
                        {
                           §§push(!§§pop());
                           if(!_loc16_)
                           {
                              var _temp_6:* = §§pop();
                              §§push(_temp_6);
                              if(_temp_6)
                              {
                                 break;
                              }
                              if(!(_loc15_ || Boolean(this)))
                              {
                                 break;
                              }
                           }
                        }
                        §§pop();
                        while(true)
                        {
                           §§push(_loc9_.GetTypeMask());
                           if(_loc15_ || Boolean(this))
                           {
                              §§push(param3);
                              if(_loc16_)
                              {
                                 break;
                              }
                              §§push(§§pop() & §§pop());
                           }
                           §§push(0);
                           break;
                        }
                        §§push(§§pop() == §§pop());
                        break;
                     }
                     if(§§pop())
                     {
                        if(_loc15_ || Boolean(param1))
                        {
                        }
                     }
                     else
                     {
                        loop4:
                        while(true)
                        {
                           §§push(ShapeCollider.CastRay(_loc9_.GetShape(),_loc8_.GetTransform(),param1,param2,this.s_rayCastNormal));
                           if(_loc15_)
                           {
                              while(true)
                              {
                                 §§push(Number(§§pop()));
                                 if(_loc15_ || Boolean(param2))
                                 {
                                    var _temp_11:* = §§pop();
                                    §§push(_temp_11);
                                    §§push(_temp_11);
                                    if(!_loc15_)
                                    {
                                       break;
                                    }
                                    _loc10_ = §§pop();
                                    if(_loc16_)
                                    {
                                       break loop4;
                                    }
                                 }
                                 §§push(_loc6_);
                                 break;
                              }
                              if(§§pop() >= §§pop())
                              {
                                 continue loop1;
                              }
                              §§push(_loc10_);
                              if(!(_loc15_ || Boolean(this)))
                              {
                                 break;
                              }
                           }
                           §§push(Number(§§pop()));
                           break;
                        }
                        _loc6_ = §§pop();
                        if(_loc15_ || Boolean(param3))
                        {
                           if(param5 == null)
                           {
                              continue;
                           }
                           if(_loc16_ && Boolean(param1))
                           {
                              continue;
                           }
                        }
                        param5.x = this.s_rayCastNormal.x;
                        if(_loc15_ || Boolean(param1))
                        {
                           param5.y = this.s_rayCastNormal.y;
                        }
                     }
                  }
               }
            }
         }
         return _loc6_;
      }
      
      public function Update() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!_loc1_)
         {
            this.m_foundContacts.length = 0;
         }
      }
      
      public function RenderContacts(param1:BitmapData, param2:Camera) : void
      {
         §§push(false);
         var _loc11_:Boolean = true;
         var _loc12_:* = §§pop();
         var _loc3_:EntityContact = null;
         var _loc4_:Point = null;
         var _loc5_:ShapeContact = null;
         var _loc6_:Point = null;
         var _loc7_:Point = null;
         var _loc8_:TextFormat = null;
         while(true)
         {
            if(!_loc12_)
            {
               if(!this.IsRenderContacts)
               {
                  break;
               }
            }
            for each(_loc3_ in this.m_foundContacts)
            {
               _loc4_ = _loc3_.entity.GetParallaxScale();
               _loc5_ = _loc3_.contact;
               if(_loc11_ || Boolean(param1))
               {
                  param2.PointWorldToScreen(_loc5_.worldPosition,s_tempPoint,_loc4_);
               }
               _loc6_ = _loc5_.normal.clone();
               _loc6_.normalize(20);
               if(_loc11_ || Boolean(param2))
               {
                  param2.PointWorldToScreen(_loc5_.worldPosition.add(_loc6_),_loc6_,_loc4_);
               }
               _loc7_ = _loc5_.normal.clone();
               _loc7_.normalize(_loc5_.depth);
               if(!(_loc12_ && Boolean(param2)))
               {
                  param2.PointWorldToScreen(_loc5_.worldPosition.add(_loc7_),_loc7_,_loc4_);
                  while(true)
                  {
                     if(!(_loc12_ && Boolean(param2)))
                     {
                        Helper.RenderLine(param1,s_tempPoint,_loc6_,4294901760,2);
                        if(!_loc11_)
                        {
                           break;
                        }
                     }
                     Helper.RenderLine(param1,s_tempPoint,_loc7_,4278255615,2);
                     break;
                  }
               }
               _loc8_ = new TextFormat();
               _loc8_.size = 12;
               if(!(_loc12_ && Boolean(param1)))
               {
                  Helper.RenderText(param1,_loc3_.contact.depth.toString(),_loc8_,_loc6_.x,_loc6_.y,100,20);
               }
            }
            break;
         }
      }
   }
}

