package FGKit.World
{
   import FGKit.Messages.Message;
   import FGKit.Properties.ObjectWithProperties;
   import FGKit.Utils;
   import flash.errors.IllegalOperationError;
   import flash.events.Event;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class Entity extends ObjectWithProperties
   {
      
      private static var s_tempPoint:Point;
      
      private static var s_tempRect:Rectangle;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      while(true)
      {
         if(_loc1_)
         {
            s_tempPoint = new Point();
            if(!_loc1_)
            {
               break;
            }
         }
         s_tempRect = new Rectangle();
         break;
      }
      
      private var m_graphic:Graphic;
      
      private var m_behaviours:Array;
      
      private var m_collisions:Vector.<Collision>;
      
      private var m_position:Point;
      
      private var m_scale:Point;
      
      private var m_rotation:Number = 0;
      
      internal var m_layer:Number = 0;
      
      private var m_world:World;
      
      private var m_name:String;
      
      private var m_template:EntityTemplate;
      
      private var m_transform:Matrix;
      
      private var m_worldBounds:Rectangle;
      
      private var m_updateOrder:int = 0;
      
      private var m_visible:Boolean = true;
      
      public function Entity(param1:EntityTemplate)
      {
         var _temp_1:* = true;
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = _temp_1;
         var _loc3_:Behaviour = null;
         var _loc4_:Collision = null;
         var _loc5_:Graphic = null;
         var _loc6_:Collision = null;
         this.m_behaviours = [];
         this.m_collisions = new Vector.<Collision>();
         this.m_position = new Point(0,0);
         loop2:
         while(true)
         {
            loop3:
            while(true)
            {
               while(true)
               {
                  if(!_loc9_)
                  {
                     this.m_scale = new Point(1,1);
                     if(!_loc9_)
                     {
                        this.m_transform = new Matrix(Number.MIN_VALUE);
                        this.m_worldBounds = new Rectangle(Number.MIN_VALUE);
                        super();
                        if(!(_loc10_ || Boolean(param1)))
                        {
                           break;
                        }
                        if(param1 == null)
                        {
                           if(_loc10_ || Boolean(_loc2_))
                           {
                              return;
                           }
                           break loop3;
                        }
                     }
                  }
                  this.m_scale.x = param1.GetScale().x;
                  if(_loc10_)
                  {
                     break;
                  }
                  break loop2;
               }
               this.m_scale.y = param1.GetScale().y;
               this.m_rotation = param1.GetRotation();
               this.m_layer = param1.GetLayer();
               break;
            }
            this.m_updateOrder = param1.GetUpdateOrder();
            this.m_name = param1.GetEntityName();
            this.m_visible = param1.IsVisible();
            if(!_loc9_)
            {
               this.m_template = param1;
            }
            param1.CopyProperties(this);
            break;
         }
         var _loc2_:Graphic = param1.GetGraphic();
         loop4:
         while(true)
         {
            while(true)
            {
               if(!(_loc9_ && Boolean(_loc3_)))
               {
                  if(_loc2_ == null)
                  {
                     break;
                  }
                  if(_loc9_)
                  {
                     break loop4;
                  }
               }
               if(param1.IsSharedGraphic())
               {
                  break loop4;
               }
               §§goto(addr014a);
               §§push(_loc2_.Clone());
            }
            var _loc7_:int = 0;
            var _loc8_:* = param1.GetBehaviours();
            loop0:
            while(true)
            {
               §§push(§§hasnext(_loc8_,_loc7_));
               if(!_loc10_)
               {
                  break;
               }
               if(§§pop())
               {
                  _loc3_ = §§nextvalue(_loc7_,_loc8_);
                  if(!_loc9_)
                  {
                     this.AddBehaviour(_loc3_.Clone());
                  }
                  continue;
               }
               if(_loc10_)
               {
                  while(true)
                  {
                     if(!_loc9_)
                     {
                        if(!_loc10_)
                        {
                           break;
                        }
                        _loc7_ = 0;
                        if(!_loc9_)
                        {
                           _loc8_ = param1.GetCollisions();
                           while(true)
                           {
                              §§push(§§hasnext(_loc8_,_loc7_));
                              break loop0;
                           }
                           addr021a:
                           addr0213:
                        }
                     }
                     break;
                  }
                  return;
               }
               §§goto(addr021a);
            }
            if(§§pop())
            {
               _loc4_ = §§nextvalue(_loc7_,_loc8_);
               if(_loc10_ || Boolean(this))
               {
                  if(param1.IsSharedCollision())
                  {
                     addr01f6:
                     _loc6_ = _loc4_;
                     if(!_loc9_)
                     {
                        this.AddCollision(_loc6_);
                     }
                     §§goto(addr0213);
                     addr01e6:
                  }
                  §§goto(addr01f6);
                  §§push(_loc4_.Clone());
               }
               §§goto(addr01e6);
            }
            §§goto(addr021a);
         }
         addr014a:
         _loc5_ = _loc2_;
         if(!(_loc9_ && Boolean(_loc2_)))
         {
            this.SetGraphic(_loc5_);
         }
         break loop5;
      }
      
      public function Clone() : Entity
      {
         var _temp_1:* = true;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = _temp_1;
         var _loc2_:Behaviour = null;
         var _loc3_:Collision = null;
         var _loc4_:Graphic = null;
         var _loc5_:Collision = null;
         var _loc1_:Entity = new Entity(null);
         loop2:
         while(true)
         {
            if(!(_loc8_ && Boolean(_loc3_)))
            {
               _loc1_.m_template = this.m_template;
               _loc1_.SetName(this.m_name);
               _loc1_.SetPosition(this.m_position);
               _loc1_.SetScale(this.m_scale);
               if(!_loc9_)
               {
                  break;
               }
               _loc1_.SetRotation(this.m_rotation);
               _loc1_.SetLayer(this.m_layer);
               _loc1_.SetVisible(this.m_visible);
               if(_loc8_)
               {
                  break;
               }
               _loc1_.SetUpdateOrder(this.m_updateOrder);
               if(_loc8_)
               {
                  break;
               }
            }
            CopyProperties(_loc1_);
            while(true)
            {
               §§push(this.m_graphic);
               if(_loc9_)
               {
                  if(§§pop() != null)
                  {
                     break loop2;
                  }
                  addr00fa:
                  var _loc6_:int = 0;
                  var _loc7_:* = this.m_behaviours;
                  loop0:
                  while(true)
                  {
                     §§push(§§hasnext(_loc7_,_loc6_));
                     if(_loc8_)
                     {
                        break;
                     }
                     if(!§§pop())
                     {
                        if(!(_loc8_ && Boolean(_loc1_)))
                        {
                           loop4:
                           while(true)
                           {
                              while(true)
                              {
                                 if(_loc9_ || Boolean(_loc3_))
                                 {
                                    if(_loc8_)
                                    {
                                       break;
                                    }
                                    _loc6_ = 0;
                                    if(!_loc9_)
                                    {
                                       break loop4;
                                    }
                                 }
                                 _loc7_ = this.m_collisions;
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc7_,_loc6_));
                                    break loop0;
                                 }
                                 addr01c2:
                              }
                              return _loc1_;
                           }
                           break loop5;
                        }
                        addr01c9:
                        break loop4;
                     }
                     _loc2_ = §§nextvalue(_loc6_,_loc7_);
                     if(!(_loc8_ && Boolean(_loc2_)))
                     {
                        _loc1_.AddBehaviour(_loc2_.Clone());
                     }
                  }
                  if(§§pop())
                  {
                     _loc3_ = §§nextvalue(_loc6_,_loc7_);
                     if(!_loc8_)
                     {
                        if(this.m_template.IsSharedCollision())
                        {
                           addr019b:
                           _loc5_ = _loc3_;
                           addr018d:
                           if(_loc9_ || Boolean(this))
                           {
                              _loc1_.AddCollision(_loc5_);
                           }
                           §§goto(addr01c2);
                        }
                        §§goto(addr019b);
                        §§push(_loc3_.Clone());
                     }
                     §§goto(addr018d);
                  }
                  §§goto(addr01c9);
               }
               addr00cf:
               §§push(§§pop().Clone());
               break;
            }
            addr00d5:
            _loc4_ = §§pop();
            if(!(_loc8_ && Boolean(_loc2_)))
            {
               _loc1_.SetGraphic(_loc4_);
            }
            §§goto(addr00fa);
         }
         while(true)
         {
            if(this.m_template.IsSharedGraphic())
            {
               §§push(this.m_graphic);
               if(!_loc8_)
               {
                  §§push(§§pop());
                  break;
               }
            }
            else
            {
               §§push(this.m_graphic);
            }
            §§goto(addr00cf);
         }
         §§goto(addr00d5);
      }
      
      public function GetName() : String
      {
         return this.m_name;
      }
      
      public function SetName(param1:String) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && _loc2_))
         {
            this.m_name = param1;
         }
      }
      
      public function GetX() : Number
      {
         return this.m_position.x;
      }
      
      public function GetY() : Number
      {
         return this.m_position.y;
      }
      
      public function GetTransformNoScale() : Matrix
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         var _loc1_:Matrix = new Matrix();
         while(true)
         {
            if(_loc3_ || _loc2_)
            {
               _loc1_.rotate(this.m_rotation);
               if(_loc2_ && Boolean(_loc1_))
               {
                  break;
               }
            }
            _loc1_.translate(this.m_position.x,this.m_position.y);
            break;
         }
         return _loc1_;
      }
      
      public function GetTransform() : Matrix
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_ || _loc2_)
            {
               if(this.m_transform.a != Number.MIN_VALUE)
               {
                  break;
               }
               if(_loc1_)
               {
                  break;
               }
            }
            Utils.BuildTransformMatrix(this.m_position,this.m_rotation,this.m_scale,this.m_transform);
            break;
         }
         return this.m_transform;
      }
      
      public function GetPosition() : Point
      {
         return this.m_position;
      }
      
      public function SetPosition(param1:Point) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(param1))
         {
            this.SetPositionXY(param1.x,param1.y);
         }
      }
      
      public function SetY(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || _loc3_)
         {
            this.SetPositionXY(this.m_position.x,param1);
         }
      }
      
      public function SetX(param1:Number) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            this.SetPositionXY(param1,this.m_position.y);
         }
      }
      
      public function SetPositionXY(param1:Number, param2:Number) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               §§push(this.m_position.x == param1);
               if(!_loc4_)
               {
                  §§push(!§§pop());
                  if(_loc4_)
                  {
                     break loop0;
                  }
                  var _temp_6:* = §§pop();
                  §§push(_temp_6);
                  if(_temp_6)
                  {
                     break loop0;
                  }
                  if(_loc4_)
                  {
                     break loop0;
                  }
                  §§pop();
                  if(!_loc3_)
                  {
                     break;
                  }
                  §§push(this.m_position.y == param2);
                  if(!(_loc3_ || _loc3_))
                  {
                     break loop0;
                  }
               }
               §§push(!§§pop());
               break loop0;
            }
            while(true)
            {
               if(this.m_transform.a != Number.MIN_VALUE)
               {
                  §§goto(addr00be);
               }
               §§goto(addr00fe);
            }
            §§goto(addr010d);
         }
         if(§§pop())
         {
            if(!(_loc4_ && _loc3_))
            {
               s_tempPoint.x = this.m_position.x;
               loop2:
               while(true)
               {
                  loop3:
                  while(true)
                  {
                     if(_loc3_ || Boolean(param2))
                     {
                        s_tempPoint.y = this.m_position.y;
                        while(true)
                        {
                           if(_loc3_)
                           {
                              this.m_position.x = param1;
                              if(_loc3_ || _loc3_)
                              {
                                 this.m_position.y = param2;
                                 break loop1;
                              }
                              break loop2;
                           }
                           addr00fe:
                           if(this.m_worldBounds.x != Number.MIN_VALUE)
                           {
                              break;
                           }
                           addr013a:
                           §§push(this.m_world);
                           if(!_loc3_)
                           {
                              break loop3;
                           }
                           if(§§pop() == null)
                           {
                              break loop2;
                           }
                           if(_loc4_ && Boolean(this))
                           {
                              break loop2;
                           }
                        }
                        addr010d:
                        this.m_worldBounds.x += param1 - s_tempPoint.x;
                        if(_loc3_)
                        {
                           this.m_worldBounds.y += param2 - s_tempPoint.y;
                        }
                        §§goto(addr013a);
                     }
                     §§push(this.m_world);
                     break;
                  }
                  §§pop().OnEntityMoved(s_tempPoint,this);
                  break;
               }
               return;
            }
            addr00be:
            this.m_transform.tx += param1 - s_tempPoint.x;
            while(true)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this.m_transform.ty += param2 - s_tempPoint.y;
                  if(_loc4_)
                  {
                     break loop2;
                  }
                  §§goto(addr00fe);
               }
               §§goto(addr010d);
            }
            §§goto(addr013a);
         }
         break loop2;
      }
      
      public function RemoveFromWorld() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            while(true)
            {
               §§push(this.m_world);
               if(_loc2_ || Boolean(this))
               {
                  if(§§pop() == null)
                  {
                     break;
                  }
                  if(!(_loc2_ || Boolean(this)))
                  {
                     break;
                  }
                  §§push(this.m_world);
               }
               §§pop().RemoveEntity(this);
               break;
            }
         }
      }
      
      public function GetScale() : Point
      {
         return this.m_scale;
      }
      
      public function GetScaleX() : Number
      {
         return this.m_scale.x;
      }
      
      public function GetScaleY() : Number
      {
         return this.m_scale.y;
      }
      
      public function SetScaleXY(param1:Number, param2:Number) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         loop0:
         while(true)
         {
            §§push(this.m_scale.x == param1);
            if(!(_loc4_ && _loc3_))
            {
               while(true)
               {
                  §§push(!§§pop());
                  if(_loc3_ || _loc3_)
                  {
                     var _temp_3:* = §§pop();
                     §§push(_temp_3);
                     if(_temp_3)
                     {
                        break;
                     }
                     if(_loc3_ || _loc3_)
                     {
                        §§pop();
                        if(_loc4_)
                        {
                           break loop0;
                        }
                        §§push(this.m_scale.y == param2);
                        if(!_loc3_)
                        {
                           break;
                        }
                     }
                  }
                  §§push(!§§pop());
                  break;
               }
            }
            if(§§pop())
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this.m_scale.x = param1;
                  this.m_scale.y = param2;
               }
               this.m_transform.a = Number.MIN_VALUE;
               this.m_worldBounds.x = Number.MIN_VALUE;
               §§push(this.m_world);
               if(!(_loc4_ && Boolean(this)))
               {
                  if(§§pop() != null)
                  {
                     if(!(_loc4_ && Boolean(param2)))
                     {
                        break;
                     }
                  }
                  §§goto(addr00de);
               }
               addr00d5:
               §§pop().OnEntityMoved(this.m_position,this);
            }
            addr00de:
            return;
         }
         §§goto(addr00d5);
      }
      
      public function SetScale(param1:Point) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            this.SetScaleXY(param1.x,param1.y);
         }
      }
      
      public function GetRotation() : Number
      {
         return this.m_rotation;
      }
      
      public function SetRotation(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            §§push(param1);
            if(_loc3_ || Boolean(this))
            {
               if(§§pop() >= 0)
               {
                  while(true)
                  {
                     §§push(param1);
                     addr0075:
                     addr008b:
                     while(true)
                     {
                        §§push(Math.PI * 2);
                        if(_loc3_)
                        {
                           break loop0;
                        }
                        break;
                     }
                     addr008b:
                     if(§§pop() != §§pop())
                     {
                        loop5:
                        while(true)
                        {
                           while(true)
                           {
                              if(_loc3_)
                              {
                                 this.m_rotation = param1;
                                 if(_loc3_)
                                 {
                                    this.m_transform.a = Number.MIN_VALUE;
                                    addr00a9:
                                    this.m_worldBounds.x = Number.MIN_VALUE;
                                    §§push(this.m_world);
                                    if(!_loc3_)
                                    {
                                       break;
                                    }
                                    if(§§pop() == null)
                                    {
                                       break loop5;
                                    }
                                    if(_loc2_)
                                    {
                                       break loop5;
                                    }
                                 }
                              }
                              §§push(this.m_world);
                              break;
                           }
                           §§pop().OnEntityMoved(this.m_position,this);
                           break;
                        }
                     }
                     break loop5;
                  }
                  addr0086:
                  §§push(this.m_rotation);
                  addr0074:
               }
               else
               {
                  §§push(param1);
                  §§push(Math.PI * 2);
                  if(_loc2_)
                  {
                     break;
                  }
                  §§push(§§pop() + §§pop());
                  if(!_loc2_)
                  {
                     continue;
                  }
               }
               §§goto(addr008b);
               §§push(param1);
            }
            addr004e:
            §§push(Math.PI * 2);
            if(!_loc2_)
            {
               addr0068:
               §§push(§§pop() - §§pop());
               if(!_loc2_)
               {
                  param1 = §§pop();
                  if(_loc3_)
                  {
                     §§goto(addr0074);
                  }
                  §§goto(addr00a9);
               }
               §§goto(addr0075);
            }
            §§goto(addr008b);
            param1 = Number(§§pop());
         }
         if(§§pop() >= §§pop())
         {
            while(true)
            {
               §§push(param1);
               if(_loc3_)
               {
                  §§goto(addr004e);
               }
               §§goto(addr0068);
            }
            §§goto(addr008b);
         }
         §§goto(addr0086);
      }
      
      public function GetLayer() : Number
      {
         return this.m_layer;
      }
      
      public function SetLayer(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.m_layer = param1;
         }
      }
      
      private function SetGraphic(param1:Graphic) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc2_:Collision = null;
         loop1:
         while(true)
         {
            loop2:
            while(true)
            {
               loop4:
               while(true)
               {
                  while(true)
                  {
                     if(_loc5_)
                     {
                        §§push(this.m_graphic);
                        if(_loc6_)
                        {
                           break;
                        }
                        if(§§pop() == null)
                        {
                           break loop4;
                        }
                        if(_loc6_ && Boolean(_loc2_))
                        {
                           break loop2;
                        }
                        §§push(this.m_graphic);
                        §§push(Graphic.SHAPE_CHANGED);
                        if(_loc5_)
                        {
                           §§pop().removeEventListener(§§pop(),this.OnGraphicShapeChanged,false);
                           §§push(this.m_graphic);
                           §§push(Graphic.UPDATABLE_CHANGED);
                           if(_loc6_ && Boolean(_loc2_))
                           {
                              break loop1;
                           }
                        }
                        §§pop().removeEventListener(§§pop(),this.OnGraphicUpdatableChanged,false);
                     }
                     §§push(this.m_graphic);
                     if(_loc6_)
                     {
                        break;
                     }
                     §§pop().OnRemovedFromEntity();
                     if(!_loc6_)
                     {
                        break loop4;
                     }
                     §§goto(addr008c);
                  }
                  §§push(Graphic.SHAPE_CHANGED);
                  if(!(_loc6_ && Boolean(_loc3_)))
                  {
                     break loop1;
                  }
                  §§goto(addr00ce);
               }
               this.m_graphic = param1;
               addr008c:
               §§push(this.m_graphic);
               if(!_loc6_)
               {
                  break loop5;
               }
               §§goto(addr00c9);
            }
            this.m_worldBounds.x = Number.MIN_VALUE;
            §§goto(addr0121);
         }
         §§pop().addEventListener(§§pop(),this.OnGraphicShapeChanged,false,0,true);
         while(true)
         {
            if(!_loc6_)
            {
               addr00ce:
               this.m_graphic.addEventListener(Graphic.SHAPE_CHANGED,this.OnGraphicUpdatableChanged,false,0,true);
               addr0121:
               addr00c9:
               if(!_loc6_)
               {
                  §§push(this.m_template);
                  if(_loc5_ || Boolean(_loc2_))
                  {
                     §§push(§§pop().IsSharedGraphic());
                     if(!(_loc6_ && Boolean(param1)))
                     {
                        if(!§§pop())
                        {
                           if(_loc5_)
                           {
                              this.m_graphic.OnSetToEntity(this);
                           }
                        }
                        break loop2;
                     }
                     addr0129:
                     if(!§§pop())
                     {
                        addr012d:
                        for each(_loc2_ in this.m_collisions)
                        {
                           if(!_loc6_)
                           {
                              _loc2_.OnGraphicShapeChanged(this.m_graphic);
                           }
                        }
                     }
                     break;
                  }
                  addr0125:
                  §§goto(addr0129);
                  §§push(§§pop().IsSharedCollision());
               }
               §§goto(addr0125);
               §§push(this.m_template);
            }
            §§goto(addr012d);
         }
      }
      
      public function GetGraphic() : Graphic
      {
         return this.m_graphic;
      }
      
      public function OnGraphicUpdatableChanged(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               if(!_loc2_)
               {
                  while(true)
                  {
                     §§push(this.m_behaviours.length == 0);
                     if(!_loc2_)
                     {
                        var _temp_2:* = §§pop();
                        §§push(_temp_2);
                        if(!_temp_2)
                        {
                           break;
                        }
                        if(_loc3_ || _loc2_)
                        {
                           §§pop();
                           if(!_loc3_)
                           {
                              break loop0;
                           }
                           §§push(this.m_world);
                           if(!_loc3_)
                           {
                              break loop1;
                           }
                           §§push(§§pop() == null);
                           if(!_loc3_)
                           {
                              break;
                           }
                        }
                     }
                     §§push(!§§pop());
                     break;
                  }
                  if(!§§pop())
                  {
                     break loop0;
                  }
                  if(_loc2_ && Boolean(param1))
                  {
                     break loop0;
                  }
               }
               §§push(this.m_world);
               break;
            }
            §§pop().OnEntityUpdatableChanged(this);
            break;
         }
      }
      
      public function OnGraphicShapeChanged(param1:Event) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc2_:Collision = null;
         loop1:
         while(true)
         {
            if(!_loc6_)
            {
               this.m_worldBounds.x = Number.MIN_VALUE;
               if(_loc5_)
               {
                  while(true)
                  {
                     §§push(this.m_world);
                     if(!_loc6_)
                     {
                        if(§§pop() == null)
                        {
                           break;
                        }
                        if(_loc6_ && Boolean(_loc3_))
                        {
                           break;
                        }
                        §§push(this.m_world);
                     }
                     §§pop().OnEntityMoved(this.m_position,this);
                     if(_loc5_)
                     {
                        break;
                     }
                     break loop1;
                  }
               }
            }
            if(!this.m_template.IsSharedCollision())
            {
               break;
            }
            §§goto(addr00ba);
         }
         for each(_loc2_ in this.m_collisions)
         {
            if(!(_loc6_ && Boolean(param1)))
            {
               _loc2_.OnGraphicShapeChanged(this.m_graphic);
            }
         }
         addr00ba:
      }
      
      public function GetWorldBounds() : Rectangle
      {
         var _temp_1:* = true;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = _temp_1;
         var _loc1_:Rectangle = null;
         var _loc2_:Graphic = null;
         var _loc3_:Collision = null;
         var _loc4_:Rectangle = null;
         var _loc5_:Matrix = null;
         while(true)
         {
            if(_loc9_ || Boolean(this))
            {
               if(this.m_worldBounds.x != Number.MIN_VALUE)
               {
                  break;
               }
            }
            _loc1_ = null;
            _loc2_ = this.GetGraphic();
            while(true)
            {
               if(!(_loc8_ && Boolean(_loc1_)))
               {
                  if(_loc2_ == null)
                  {
                     break;
                  }
               }
               _loc1_ = _loc2_.GetLocalBounds();
               break;
            }
            for each(_loc3_ in this.m_collisions)
            {
               _loc4_ = _loc3_.GetShape().GetLocalBounds();
               if(_loc9_ || Boolean(_loc3_))
               {
                  if(_loc1_ == null)
                  {
                     if(_loc9_ || Boolean(_loc3_))
                     {
                        addr00b7:
                        _loc1_ = _loc4_;
                        continue;
                     }
                  }
                  else
                  {
                     Utils.UnionRects(_loc4_,_loc1_,s_tempRect);
                  }
                  _loc1_ = s_tempRect;
                  continue;
               }
               §§goto(addr00b7);
            }
            if(!_loc8_)
            {
               if(_loc1_ == null)
               {
                  throw new IllegalOperationError("Can not calculate bounds for entity without graphics and collisions");
               }
               if(this.m_rotation != 0)
               {
                  _loc5_ = this.GetTransform();
                  if(!_loc8_)
                  {
                     Utils.TransformAABB(_loc1_,this.GetTransform(),this.m_worldBounds);
                  }
                  break;
               }
               this.m_worldBounds.x = _loc1_.x * this.m_scale.x + this.m_position.x;
            }
            this.m_worldBounds.right = (_loc1_.x + _loc1_.width) * this.m_scale.x + this.m_position.x;
            this.m_worldBounds.y = _loc1_.y * this.m_scale.y + this.m_position.y;
            this.m_worldBounds.bottom = (_loc1_.y + _loc1_.height) * this.m_scale.y + this.m_position.y;
            break;
         }
         return this.m_worldBounds;
      }
      
      private function AddBehaviour(param1:Behaviour) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc2_)
               {
                  if(param1.GetEntity() != null)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                        throw "Behaviour is already in the entity";
                     }
                     break;
                  }
               }
               this.m_behaviours.push(param1);
               if(!(_loc3_ && Boolean(param1)))
               {
                  break;
               }
               break loop0;
            }
            param1.OnAddedToEntity(this);
            break;
         }
      }
      
      public function GetBehaviourIndexByClass(param1:Class) : int
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:int = 0;
         loop0:
         do
         {
            §§push(_loc2_);
            if(_loc4_ && _loc3_)
            {
               return §§pop();
            }
            while(true)
            {
               if(§§pop() >= this.m_behaviours.length)
               {
                  break loop0;
               }
               if(this.m_behaviours[_loc2_].constructor != param1)
               {
                  break;
               }
               if(!_loc3_)
               {
                  break;
               }
               §§push(_loc2_);
               if(!(_loc4_ && Boolean(this)))
               {
                  return §§pop();
               }
            }
            _loc2_++;
         }
         while(!(_loc4_ && _loc3_));
         §§goto(addr0088);
         §§push(-1);
      }
      
      public function GetBehaviourByClass(param1:Class) : Behaviour
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc2_:Object = null;
         for each(_loc2_ in this.m_behaviours)
         {
            if(!(_loc6_ && Boolean(this)))
            {
               if(_loc2_ is param1)
               {
                  if(!(_loc6_ && Boolean(this)))
                  {
                     return _loc2_ as Behaviour;
                  }
               }
            }
         }
         return null;
      }
      
      public function GetBehaviourIndex(param1:Behaviour) : int
      {
         return this.m_behaviours.indexOf(param1);
      }
      
      private function RemoveBehaviourAt(param1:int) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(param1))
         {
            loop0:
            while(true)
            {
               while(true)
               {
                  §§push(this.m_behaviours);
                  if(!(_loc3_ && Boolean(_loc3_)))
                  {
                     §§push(param1);
                     if(!_loc2_)
                     {
                        break;
                     }
                     §§pop()[§§pop()].OnRemovedFromEntity(this);
                     if(_loc3_)
                     {
                        break loop0;
                     }
                     §§push(this.m_behaviours);
                  }
                  §§push(param1);
                  break;
               }
               §§pop().splice(§§pop(),1);
               break;
            }
         }
         break loop0;
      }
      
      public function GetBehaviourAt(param1:int) : Behaviour
      {
         return this.m_behaviours[param1];
      }
      
      public function FindBehaviourByName(param1:String) : Behaviour
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc2_:Behaviour = null;
         for each(_loc2_ in this.m_behaviours)
         {
            if(_loc6_)
            {
               if(_loc2_.GetName() == param1)
               {
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     return _loc2_;
                  }
               }
            }
         }
         return null;
      }
      
      public function GetBehaviours() : Array
      {
         return this.m_behaviours;
      }
      
      public function GetBehaviourCount() : int
      {
         return this.m_behaviours.length;
      }
      
      private function AddCollision(param1:Collision) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            this.m_collisions.push(param1);
         }
      }
      
      private function RemoveCollisionAt(param1:int) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            this.m_collisions.splice(param1,1);
         }
      }
      
      public function GetCollisionAt(param1:int) : Collision
      {
         return this.m_collisions[param1];
      }
      
      public function GetCollisions() : Vector.<Collision>
      {
         return this.m_collisions;
      }
      
      public function GetCollisionCount() : int
      {
         return this.m_collisions.length;
      }
      
      internal function OnAddedToWorld(param1:World) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc2_:Behaviour = null;
         while(true)
         {
            if(!(_loc5_ && Boolean(_loc2_)))
            {
               if(this.m_world != null)
               {
                  if(_loc6_)
                  {
                     throw new IllegalOperationError("Entity is already in the world");
                  }
                  break;
               }
            }
            this.m_world = param1;
            break;
         }
         for each(_loc2_ in this.m_behaviours)
         {
            if(!(_loc5_ && Boolean(_loc2_)))
            {
               _loc2_.OnAddedToWorld(param1);
            }
         }
      }
      
      internal function OnRemovedFromWorld(param1:World) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc2_:Behaviour = null;
         if(_loc6_ || Boolean(param1))
         {
            if(this.m_world != param1)
            {
               if(_loc6_ || Boolean(_loc3_))
               {
                  throw new IllegalOperationError("Entity is not in this world");
                  addr003d:
               }
            }
            for each(_loc2_ in this.m_behaviours)
            {
               if(!_loc5_)
               {
                  _loc2_.OnRemovedFromWorld(param1);
               }
            }
            if(!(_loc5_ && Boolean(this)))
            {
               this.m_world = null;
            }
            return;
         }
         §§goto(addr003d);
      }
      
      public function GetWorld() : World
      {
         return this.m_world;
      }
      
      public function OnPhysicsStep(param1:Number) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc2_:int = int(this.m_behaviours.length);
         var _loc3_:int = 0;
         loop0:
         do
         {
            if(_loc3_ >= _loc2_)
            {
               break;
            }
            while(true)
            {
               §§push(this.m_behaviours);
               if(_loc4_ || Boolean(this))
               {
                  §§push(_loc3_);
                  if(_loc5_)
                  {
                     break;
                  }
                  if(!§§pop()[§§pop()].m_active)
                  {
                     continue loop0;
                  }
                  if(_loc5_)
                  {
                     break loop0;
                  }
                  §§push(this.m_behaviours);
               }
               §§push(_loc3_);
               break;
            }
            §§pop()[§§pop()].OnPhysicsStep(param1);
            if(!(_loc4_ || Boolean(param1)))
            {
               break;
            }
         }
         while(_loc3_++, _loc4_ || Boolean(_loc2_));
      }
      
      public function Update(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:int = 0;
         loop0:
         while(true)
         {
            if(_loc2_ >= this.m_behaviours.length)
            {
               if(_loc4_)
               {
                  break;
               }
            }
            else
            {
               loop1:
               while(true)
               {
                  loop2:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(this.m_behaviours);
                        if(_loc4_ || Boolean(_loc2_))
                        {
                           §§push(_loc2_);
                           if(!_loc4_)
                           {
                              break;
                           }
                           if(!§§pop()[§§pop()].IsActive())
                           {
                              break loop2;
                           }
                           if(!_loc4_)
                           {
                              break loop1;
                           }
                           §§push(this.m_behaviours);
                        }
                        §§push(_loc2_);
                        break;
                     }
                     §§pop()[§§pop()].Update(param1);
                     if(_loc4_ || Boolean(param1))
                     {
                        break;
                     }
                     continue loop0;
                  }
                  _loc2_++;
                  if(_loc3_)
                  {
                     break loop0;
                  }
                  continue loop0;
               }
               addr00b0:
               this.m_graphic.Update(param1);
            }
            §§goto(addr00b4);
         }
         §§push(this.m_graphic);
         if(!(_loc3_ && _loc3_))
         {
            if(§§pop() != null)
            {
               if(_loc4_)
               {
                  break loop1;
               }
            }
            addr00b4:
            return;
         }
         §§goto(addr00b0);
      }
      
      public function GetTemplate() : EntityTemplate
      {
         return this.m_template;
      }
      
      public function AcceptMessage(param1:Message) : Boolean
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc3_:Behaviour = null;
         var _loc2_:* = false;
         loop0:
         for each(_loc3_ in this.m_behaviours)
         {
            if(_loc6_ && Boolean(_loc2_))
            {
               continue;
            }
            loop1:
            while(true)
            {
               §§push(_loc3_.IsActive());
               if(_loc7_)
               {
                  if(!§§pop())
                  {
                     continue loop0;
                  }
                  if(!(_loc7_ || Boolean(this)))
                  {
                     continue loop0;
                  }
                  while(true)
                  {
                     §§push(Boolean(_loc2_));
                     if(_loc7_)
                     {
                        var _temp_4:* = §§pop();
                        §§push(_temp_4);
                        if(_temp_4)
                        {
                           break loop1;
                        }
                        if(!_loc7_)
                        {
                           break;
                        }
                     }
                     §§pop();
                     if(_loc7_)
                     {
                        §§push(_loc3_.AcceptMessage(param1));
                        break;
                     }
                     continue loop0;
                  }
               }
               §§push(Boolean(§§pop()));
               if(!_loc6_)
               {
                  break;
               }
               addr0093:
               _loc2_ = §§pop();
               continue loop0;
            }
            §§goto(addr0093);
         }
         loop3:
         while(true)
         {
            while(true)
            {
               if(_loc7_ || Boolean(_loc2_))
               {
                  §§push(_loc2_);
                  if(!(_loc7_ || Boolean(_loc2_)))
                  {
                     break;
                  }
                  var _temp_7:* = Boolean(§§pop());
                  §§push(_temp_7);
                  if(_temp_7)
                  {
                     break;
                  }
                  §§pop();
                  if(!_loc7_)
                  {
                     break loop3;
                  }
               }
               addr00f7:
               §§push(this.m_graphic.AcceptMessage(param1));
               if(!(_loc6_ && Boolean(param1)))
               {
                  §§push(Boolean(§§pop()));
                  break;
               }
               _loc2_ = §§pop();
               break loop3;
            }
            §§push(Boolean(§§pop()));
            if(_loc7_)
            {
               §§goto(addr00f7);
            }
            §§goto(addr00f9);
         }
         addr00f9:
         return _loc2_;
      }
      
      public function GetUpdateOrder() : int
      {
         return this.m_updateOrder;
      }
      
      public function SetUpdateOrder(param1:int) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(param1)))
         {
            this.m_updateOrder = param1;
         }
      }
      
      public function GetParallaxScale() : Point
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(!_loc2_)
            {
               §§push(this.m_world);
               if(_loc1_)
               {
                  if(§§pop() != null)
                  {
                     if(!_loc2_)
                     {
                        addr0032:
                        §§push(this.m_world);
                        break;
                     }
                  }
                  return new Point(1,1);
               }
               break;
            }
            §§goto(addr0032);
         }
         return §§pop().GetParallaxScaleForLayer(this.m_layer);
      }
      
      public function IsUpdatable() : Boolean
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
                  while(true)
                  {
                     if(_loc2_ || _loc1_)
                     {
                        var _temp_3:* = this.m_behaviours.length > 0;
                        §§push(_temp_3);
                        §§push(_temp_3);
                        if(!_loc2_)
                        {
                           break;
                        }
                        if(§§pop())
                        {
                           break loop2;
                        }
                        if(!_loc2_)
                        {
                           break loop1;
                        }
                        §§pop();
                        if(!(_loc2_ || _loc1_))
                        {
                           break loop0;
                        }
                     }
                     §§push(this.m_graphic);
                     if(!(_loc1_ && _loc2_))
                     {
                        var _temp_6:* = §§pop() != null;
                        §§push(_temp_6);
                        §§push(_temp_6);
                        break;
                     }
                     §§goto(addr0083);
                  }
                  if(!§§pop())
                  {
                     break;
                  }
                  if(_loc2_ || Boolean(this))
                  {
                     break loop1;
                  }
                  §§goto(addr0087);
               }
               §§goto(addr0088);
            }
            §§pop();
            break;
         }
         addr0088:
         return this.m_graphic.IsUpdatable();
         addr0083:
         addr0087:
      }
      
      public function IsVisible() : Boolean
      {
         return this.m_visible;
      }
      
      public function SetVisible(param1:Boolean) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || Boolean(this))
         {
            this.m_visible = param1;
         }
      }
   }
}

