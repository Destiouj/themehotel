package FGKit.Graphics
{
   import FGKit.Properties.BoolProperty;
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.NumberProperty;
   import FGKit.Properties.PointArrayProperty;
   import FGKit.Properties.PointProperty;
   import FGKit.Properties.StringProperty;
   import FGKit.Resources.BitmapResourceManager;
   import FGKit.Temp;
   import FGKit.Utils;
   import FGKit.World.Graphic;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class ShapeGraphic extends Graphic
   {
      
      private static var m_sFillTramsform:Matrix;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(_loc2_ || _loc1_)
      {
         m_sFillTramsform = new Matrix();
      }
      
      private var m_localBounds:Rectangle;
      
      private var m_bitmapData:BitmapData = null;
      
      protected var m_renderPoints:Array;
      
      public function ShapeGraphic()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc1_)
            {
               this.m_localBounds = new Rectangle();
               if(_loc1_)
               {
                  break;
               }
               this.m_renderPoints = [];
            }
            super();
            if(_loc2_)
            {
               AddProperty(PointArrayProperty.Create("points",[]));
               AddProperty(IntProperty.Create("fillColor",4291611852));
               AddProperty(StringProperty.Create("fillBitmap",""));
               AddProperty(IntProperty.Create("lineColor",4278190080));
               if(!_loc1_)
               {
                  break;
               }
               addr00b3:
               AddProperty(BoolProperty.Create("cacheAsBitmap",true));
            }
            AddProperty(StringProperty.Create("lineBitmap",""));
            §§goto(addr00dc);
         }
         AddProperty(NumberProperty.Create("lineWidth",1));
         if(_loc2_)
         {
            AddProperty(BoolProperty.Create("lineOnly",false));
            AddProperty(NumberProperty.Create("splineTreshold",0));
            §§goto(addr00b3);
         }
         addr00dc:
         AddProperty(PointProperty.Create("fillShift",0,0));
      }
      
      override public function GetWidth() : int
      {
         return this.GetLocalBounds().width;
      }
      
      override public function GetHeight() : int
      {
         return this.GetLocalBounds().height;
      }
      
      private function Split(param1:Point, param2:Point, param3:Point, param4:Point, param5:Point, param6:Point, param7:Number, param8:Number, param9:Array, param10:Number) : void
      {
         var _temp_1:* = true;
         var _loc16_:Boolean = false;
         var _loc17_:Boolean = _temp_1;
         var _loc11_:Point = new Point();
         if(!_loc16_)
         {
            Utils.GetCatmullRomPoint(param1,param2,param3,param4,param7 + param8,_loc11_);
         }
         var _loc12_:Point = new Point();
         var _loc13_:Point = new Point();
         var _loc14_:Point = new Point();
         loop0:
         while(true)
         {
            if(!_loc16_)
            {
               Utils.GetCatmullRomPointSlide(param1,param2,param3,param4,param7,_loc12_);
               if(_loc16_)
               {
                  break;
               }
               Utils.GetCatmullRomPointSlide(param1,param2,param3,param4,param7 + param8,_loc13_);
               if(_loc16_)
               {
                  break;
               }
            }
            Utils.GetCatmullRomPointSlide(param1,param2,param3,param4,param7 + param8 * 2,_loc14_);
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  loop3:
                  while(true)
                  {
                     loop4:
                     while(true)
                     {
                        while(true)
                        {
                           if(_loc17_)
                           {
                              §§push(Utils.DistanceSq(param2,param3));
                              if(!(_loc17_ || Boolean(this)))
                              {
                                 break;
                              }
                              §§push(§§pop() > 10);
                              if(!_loc17_)
                              {
                                 break loop4;
                              }
                              var _temp_4:* = §§pop();
                              §§push(_temp_4);
                              §§push(_temp_4);
                              if(!_loc17_)
                              {
                                 break loop3;
                              }
                              if(!§§pop())
                              {
                                 break loop2;
                              }
                              if(_loc16_ && Boolean(param2))
                              {
                                 break loop1;
                              }
                              §§pop();
                              if(!_loc17_)
                              {
                                 break loop0;
                              }
                           }
                           §§push(Utils.Dot(_loc12_,_loc13_));
                           if(!_loc16_)
                           {
                              §§push(param10);
                              if(_loc17_)
                              {
                                 §§push(§§pop() < §§pop());
                                 if(_loc17_ || Boolean(param3))
                                 {
                                    var _temp_7:* = §§pop();
                                    §§push(_temp_7);
                                    §§push(_temp_7);
                                    if(!(_loc16_ && Boolean(this)))
                                    {
                                       if(!§§pop())
                                       {
                                          if(!_loc16_)
                                          {
                                             break loop4;
                                          }
                                          break loop1;
                                       }
                                       break loop2;
                                    }
                                    break loop3;
                                 }
                                 break loop1;
                              }
                              addr0138:
                              §§push(§§pop() < §§pop());
                              if(_loc17_ || Boolean(param3))
                              {
                                 break loop2;
                              }
                              break loop1;
                           }
                           break;
                        }
                        addr0136:
                        §§goto(addr0138);
                     }
                     §§pop();
                     break loop0;
                  }
                  §§goto(addr0149);
               }
               §§push(Boolean(§§pop()));
               break;
            }
            var _temp_2:* = §§pop();
            addr0149:
            var _loc15_:* = §§pop();
            if(_loc15_)
            {
               if(_loc17_)
               {
                  this.Split(param1,param2,param3,param4,param5,_loc11_,param7,param8 * 0.5,param9,param10);
                  if(!_loc16_)
                  {
                     param9.push(_loc11_);
                     if(_loc17_)
                     {
                        this.Split(param1,param2,param3,param4,_loc11_,param6,param7 + param8,param8 * 0.5,param9,param10);
                     }
                  }
               }
            }
            return;
         }
         §§goto(addr0136);
      }
      
      protected function BuildSpline(param1:Array, param2:Number, param3:Boolean) : Array
      {
         §§push(false);
         var _loc12_:Boolean = true;
         var _loc13_:* = §§pop();
         var _loc8_:Point = null;
         var _loc9_:Point = null;
         var _loc10_:Point = null;
         var _loc11_:Point = null;
         var _loc4_:Array = [];
         while(true)
         {
            if(_loc12_)
            {
               if(!param3)
               {
                  §§push(param1);
                  break;
               }
            }
            §§push(param1);
            if(!_loc13_)
            {
               addr0060:
               §§push(int(§§pop().length));
               if(!_loc13_)
               {
                  addr005f:
                  §§push(int(§§pop()));
               }
               var _loc5_:* = §§pop();
               var _loc6_:int = 0;
               loop0:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc6_);
                     if(!_loc13_)
                     {
                        if(§§pop() >= _loc5_)
                        {
                           if(!_loc12_)
                           {
                              break loop0;
                           }
                           if(param3)
                           {
                              break loop0;
                           }
                           §§push(param1);
                        }
                        else
                        {
                           _loc4_.push(param1[_loc6_].clone());
                           if(!_loc12_)
                           {
                              break loop0;
                           }
                           §§push(param1);
                           if(!_loc13_)
                           {
                              _loc8_ = §§pop()[Utils.NormalizePointIndex(_loc6_ - 1,param1.length,param3)];
                              _loc9_ = param1[Utils.NormalizePointIndex(_loc6_,param1.length,param3)];
                              _loc10_ = param1[Utils.NormalizePointIndex(_loc6_ + 1,param1.length,param3)];
                              _loc11_ = param1[Utils.NormalizePointIndex(_loc6_ + 2,param1.length,param3)];
                              if(_loc12_ || Boolean(param2))
                              {
                                 this.Split(_loc8_,_loc9_,_loc10_,_loc11_,_loc9_,_loc10_,0,0.5,_loc4_,param2);
                                 if(!_loc13_)
                                 {
                                    _loc6_++;
                                 }
                              }
                              continue;
                           }
                        }
                        §§push(int(§§pop().length - 1));
                        if(!(_loc12_ || Boolean(param2)))
                        {
                           break;
                        }
                     }
                     §§goto(addr0152);
                  }
                  var _loc7_:* = §§pop();
                  if(_loc12_)
                  {
                     _loc4_.push(param1[_loc7_]);
                  }
                  return _loc4_;
               }
               §§push(0);
               if(_loc13_)
               {
               }
               addr0152:
               §§push(int(§§pop()));
               break loop2;
            }
            break;
         }
         §§push(int(§§pop().length - 1));
         if(!(_loc13_ && param3))
         {
            §§goto(addr005f);
         }
         §§goto(addr0060);
      }
      
      private function UpdateRenderPoints() : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc1_:Array = GetArrayPropertyValue("points");
         var _loc2_:Number = GetNumberPropertyValue("splineTreshold");
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc3_)
               {
                  if(_loc2_ <= 0)
                  {
                     this.m_renderPoints = _loc1_;
                     break;
                  }
                  if(!_loc3_)
                  {
                     break loop0;
                  }
               }
               this.m_renderPoints = this.BuildSpline(_loc1_,_loc2_,!GetBoolPropertyValue("lineOnly"));
               if(!_loc4_)
               {
                  break loop0;
               }
               break;
            }
            return;
         }
         break loop1;
      }
      
      private function UpdateLocalBounds() : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc1_:* = NaN;
         var _loc2_:Point = null;
         loop1:
         while(true)
         {
            while(true)
            {
               if(_loc6_)
               {
                  §§push(this.m_renderPoints);
                  if(_loc6_ || Boolean(this))
                  {
                     if(§§pop() == null)
                     {
                        this.UpdateRenderPoints();
                     }
                     §§push(this.m_renderPoints);
                  }
                  if(§§pop().length <= 0)
                  {
                     this.m_localBounds.x = 0;
                     if(!(_loc5_ && Boolean(this)))
                     {
                        this.m_localBounds.y = 0;
                        if(_loc6_)
                        {
                           this.m_localBounds.width = 0;
                           if(!_loc5_)
                           {
                              break loop1;
                           }
                        }
                     }
                     break;
                  }
                  while(true)
                  {
                     if(!_loc5_)
                     {
                        this.m_localBounds.x = this.m_renderPoints[0].x;
                        this.m_localBounds.y = this.m_renderPoints[0].y;
                        this.m_localBounds.width = 0;
                        if(_loc5_)
                        {
                           break;
                        }
                     }
                     this.m_localBounds.height = 0;
                     break;
                  }
                  §§push(GetNumberPropertyValue("lineWidth") * 0.5);
                  if(_loc6_ || Boolean(this))
                  {
                     §§push(Number(§§pop()));
                  }
                  _loc1_ = §§pop();
               }
               loop0:
               for each(_loc2_ in this.m_renderPoints)
               {
                  while(true)
                  {
                     if(!(_loc5_ && Boolean(_loc2_)))
                     {
                        this.m_localBounds.x = Math.min(this.m_localBounds.left,_loc2_.x - _loc1_);
                        if(_loc6_)
                        {
                           this.m_localBounds.y = Math.min(this.m_localBounds.top,_loc2_.y - _loc1_);
                           if(!(_loc6_ || Boolean(_loc2_)))
                           {
                              break;
                           }
                        }
                     }
                     this.m_localBounds.right = Math.max(this.m_localBounds.right,_loc2_.x + _loc1_);
                     if(!_loc5_)
                     {
                        break;
                     }
                     continue loop0;
                  }
                  this.m_localBounds.bottom = Math.max(this.m_localBounds.bottom,_loc2_.y + _loc1_);
               }
               if(!_loc5_)
               {
                  break;
               }
               break loop1;
            }
            return;
         }
         this.m_localBounds.height = 0;
         break loop2;
      }
      
      override public function OnPropertyChanged(param1:String) : void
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
               loop2:
               while(true)
               {
                  loop3:
                  while(true)
                  {
                     loop4:
                     while(true)
                     {
                        loop5:
                        while(true)
                        {
                           §§push(param1);
                           if(_loc3_)
                           {
                              loop6:
                              while(true)
                              {
                                 while(true)
                                 {
                                    §§push("splineTreshold");
                                    if(!(_loc2_ && _loc3_))
                                    {
                                       var _temp_4:* = §§pop() == §§pop();
                                       §§push(_temp_4);
                                       §§push(_temp_4);
                                       if(_loc2_)
                                       {
                                          break;
                                       }
                                       if(!§§pop())
                                       {
                                          §§pop();
                                          §§push(param1);
                                          if(_loc2_)
                                          {
                                             break loop6;
                                          }
                                          §§push("points");
                                          if(!_loc3_)
                                          {
                                             break loop3;
                                          }
                                          §§push(§§pop() == §§pop());
                                          if(_loc2_)
                                          {
                                             break loop2;
                                          }
                                       }
                                       if(§§pop())
                                       {
                                          this.m_renderPoints = null;
                                          if(_loc2_)
                                          {
                                             break loop1;
                                          }
                                          dispatchEvent(new Event(Graphic.SHAPE_CHANGED));
                                       }
                                       §§push(param1);
                                       if(!(_loc3_ || _loc2_))
                                       {
                                          break loop6;
                                       }
                                       §§push("splineTreshold");
                                    }
                                    var _temp_6:* = §§pop() == §§pop();
                                    §§push(_temp_6);
                                    §§push(_temp_6);
                                    if(_loc3_ || _loc3_)
                                    {
                                       break;
                                    }
                                    break loop5;
                                 }
                                 if(!§§pop())
                                 {
                                    §§pop();
                                    if(!_loc2_)
                                    {
                                       §§push(param1);
                                       if(!_loc2_)
                                       {
                                          break;
                                       }
                                       break loop0;
                                    }
                                    break loop1;
                                 }
                                 break loop4;
                              }
                           }
                           break loop6;
                        }
                        if(!§§pop())
                        {
                           §§pop();
                           §§push(param1);
                           break loop0;
                        }
                        break loop2;
                     }
                     var _temp_2:* = §§pop();
                     §§push(_temp_2);
                     §§push(_temp_2);
                     break loop5;
                  }
                  §§goto(addr00b1);
               }
               §§goto(addr00b2);
            }
            this.m_bitmapData = null;
            §§goto(addr00d7);
         }
         addr00b2:
         addr00b1:
         if(§§pop() == "points")
         {
            this.m_localBounds.x = Number.NaN;
            if(!_loc2_)
            {
               break loop1;
            }
            addr00d7:
            return;
         }
         break loop1;
      }
      
      override public function GetLocalBounds() : Rectangle
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc1_)
            {
               if(!isNaN(this.m_localBounds.x))
               {
                  break;
               }
               if(!(_loc2_ || _loc2_))
               {
                  break;
               }
            }
            this.UpdateLocalBounds();
            break;
         }
         return this.m_localBounds;
      }
      
      public function GetRenderPoints() : Array
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc1_)
               {
                  §§push(this.m_renderPoints);
                  if(_loc2_)
                  {
                     break;
                  }
                  if(§§pop() != null)
                  {
                     break loop0;
                  }
                  if(!(_loc1_ || Boolean(_loc2_)))
                  {
                     break loop0;
                  }
               }
               this.UpdateRenderPoints();
               break loop0;
            }
            return §§pop();
         }
         §§push(this.m_renderPoints);
         break loop1;
      }
      
      private function RenderTo(param1:BitmapData, param2:Matrix) : void
      {
         §§push(false);
         var _loc15_:Boolean = true;
         var _loc16_:* = §§pop();
         var _loc6_:int = 0;
         var _loc7_:* = null;
         var _loc8_:BitmapData = null;
         var _loc9_:* = null;
         var _loc10_:BitmapData = null;
         var _loc11_:Point = null;
         var _loc12_:Matrix = null;
         var _loc13_:Bitmap = null;
         var _loc14_:Bitmap = null;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(_loc15_)
                  {
                     §§push(this.m_renderPoints);
                     if(!(_loc15_ || Boolean(param1)))
                     {
                        break;
                     }
                     if(§§pop() != null)
                     {
                        break loop1;
                     }
                     if(!_loc15_)
                     {
                        break loop0;
                     }
                  }
                  this.UpdateRenderPoints();
                  if(_loc15_)
                  {
                     break loop1;
                  }
                  §§goto(addr0083);
               }
               if(§§pop().length == 0)
               {
                  if(!_loc16_)
                  {
                     break loop0;
                  }
               }
               addr0083:
               var _loc3_:int = GetIntPropertyValue("lineColor");
               var _loc4_:Boolean = GetBoolPropertyValue("lineOnly");
               var _loc5_:Number = GetNumberPropertyValue("lineWidth");
               loop3:
               while(true)
               {
                  if(_loc15_ || Boolean(param1))
                  {
                     loop4:
                     while(true)
                     {
                        loop5:
                        while(true)
                        {
                           loop7:
                           while(true)
                           {
                              loop8:
                              while(true)
                              {
                                 if(_loc4_)
                                 {
                                    addr00d8:
                                    if(_loc15_)
                                    {
                                       Helper.RenderPolyLine(param1,this.m_renderPoints,_loc3_,_loc5_,param2,false);
                                       if(!_loc15_)
                                       {
                                          addr019a:
                                          §§push(BitmapResourceManager.Instance());
                                          break;
                                       }
                                    }
                                    break loop3;
                                 }
                                 _loc6_ = GetIntPropertyValue("fillColor");
                                 if(_loc15_)
                                 {
                                    loop9:
                                    while(true)
                                    {
                                       loop10:
                                       while(true)
                                       {
                                          §§push(GetStringPropertyValue("fillBitmap"));
                                          if(!(_loc16_ && Boolean(param2)))
                                          {
                                             var _temp_10:* = §§pop();
                                             §§push(_temp_10);
                                             §§push(_temp_10);
                                             if(!(_loc15_ || Boolean(param2)))
                                             {
                                                break;
                                             }
                                             _loc7_ = §§pop();
                                             if(_loc16_)
                                             {
                                                break loop9;
                                             }
                                          }
                                          §§push("");
                                          if(!(_loc16_ && Boolean(this)))
                                          {
                                             while(true)
                                             {
                                                if(§§pop() != §§pop())
                                                {
                                                   if(!(_loc15_ || Boolean(_loc3_)))
                                                   {
                                                      break;
                                                   }
                                                   §§push(BitmapResourceManager.Instance());
                                                   if(!_loc15_)
                                                   {
                                                      break loop8;
                                                   }
                                                   §§push(_loc7_);
                                                   if(_loc16_)
                                                   {
                                                      break loop7;
                                                   }
                                                   §§push(§§pop().GetResource(§§pop()));
                                                   if(_loc16_ && Boolean(this))
                                                   {
                                                      break loop5;
                                                   }
                                                   _loc13_ = §§pop();
                                                   _loc8_ = _loc13_.GetBitmapData();
                                                }
                                                §§push(GetStringPropertyValue("lineBitmap"));
                                                if(!_loc16_)
                                                {
                                                   var _temp_16:* = §§pop();
                                                   §§push(_temp_16);
                                                   §§push(_temp_16);
                                                   break loop10;
                                                }
                                                break loop9;
                                             }
                                             §§goto(addr019a);
                                          }
                                          §§goto(addr0196);
                                       }
                                       _loc9_ = §§pop();
                                       break;
                                    }
                                    addr0196:
                                    if(§§pop() == "")
                                    {
                                       break loop4;
                                    }
                                 }
                                 §§goto(addr019a);
                              }
                              §§push(_loc9_);
                              break;
                           }
                           §§push(§§pop().GetResource(§§pop()));
                           break;
                        }
                        _loc14_ = §§pop();
                        _loc10_ = _loc14_.GetBitmapData();
                        break;
                     }
                     while(true)
                     {
                        _loc11_ = GetPointPropertyValue("fillShift");
                        §§push(_loc11_.x == 0);
                        if(_loc15_ || Boolean(param2))
                        {
                           var _temp_5:* = §§pop();
                           §§push(_temp_5);
                           if(_temp_5)
                           {
                              if(!_loc16_)
                              {
                                 §§pop();
                                 if(!_loc15_)
                                 {
                                    break;
                                 }
                                 §§push(_loc11_.y == 0);
                              }
                           }
                        }
                        if(§§pop())
                        {
                           if(_loc15_ || Boolean(this))
                           {
                              break;
                           }
                        }
                        else
                        {
                           m_sFillTramsform.tx = _loc11_.x;
                           if(_loc15_)
                           {
                              m_sFillTramsform.ty = _loc11_.y;
                           }
                        }
                        _loc12_ = Utils.Concat(m_sFillTramsform,param2);
                        Helper.RenderPolygon(param1,this.m_renderPoints,_loc3_,_loc6_,_loc5_,_loc8_,param2,false,_loc10_,_loc12_);
                        addr0240:
                        break loop3;
                     }
                     _loc12_ = param2;
                     if(!(_loc15_ || Boolean(_loc3_)))
                     {
                        break;
                     }
                     §§goto(addr0240);
                  }
                  §§goto(addr00d8);
               }
               return;
            }
            §§push(this.m_renderPoints);
            break loop2;
         }
      }
      
      private function UpdateBitmap() : void
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         if(!_loc7_)
         {
            if(isNaN(this.m_localBounds.x))
            {
               if(_loc6_)
               {
                  this.UpdateLocalBounds();
               }
            }
         }
         var _loc1_:int = Math.floor(this.m_localBounds.x);
         var _loc2_:int = Math.ceil(this.m_localBounds.right);
         var _loc3_:int = Math.floor(this.m_localBounds.y);
         var _loc4_:int = Math.ceil(this.m_localBounds.bottom);
         var _loc5_:Matrix = new Matrix();
         _loc5_.tx = -_loc1_;
         while(true)
         {
            if(_loc6_)
            {
               _loc5_.ty = -_loc3_;
               if(_loc6_)
               {
                  this.m_bitmapData = new BitmapData(_loc2_ - _loc1_ + 1,_loc4_ - _loc3_ + 1,true,0);
                  if(!(_loc6_ || Boolean(_loc2_)))
                  {
                     break;
                  }
               }
            }
            this.RenderTo(this.m_bitmapData,_loc5_);
            break;
         }
      }
      
      override public function Render(param1:BitmapData, param2:Matrix, param3:Matrix) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(_loc4_)
                  {
                     if(!GetBoolPropertyValue("cacheAsBitmap"))
                     {
                        this.RenderTo(param1,Utils.Concat(param2,param3));
                        break;
                     }
                     if(!_loc4_)
                     {
                        break loop0;
                     }
                     if(this.m_bitmapData != null)
                     {
                        break loop1;
                     }
                     if(_loc5_)
                     {
                        break loop0;
                     }
                  }
                  this.UpdateBitmap();
                  while(true)
                  {
                     if(_loc4_)
                     {
                        break loop1;
                     }
                     §§goto(addr006b);
                  }
                  §§goto(addr00c3);
               }
               §§goto(addr0107);
            }
            while(true)
            {
               if(isNaN(this.m_localBounds.x))
               {
                  break loop0;
               }
               §§goto(addr006b);
            }
            §§goto(addr00c3);
         }
         this.UpdateLocalBounds();
         while(true)
         {
            if(!(_loc5_ && Boolean(this)))
            {
               addr006b:
               Temp.matrix.identity();
               if(_loc4_ || Boolean(param2))
               {
                  Temp.matrix.translate(Math.floor(this.m_localBounds.x),Math.floor(this.m_localBounds.y));
               }
               Temp.matrix.concat(param2);
               if(!_loc4_)
               {
                  break;
               }
            }
            addr00c3:
            Temp.matrix.concat(param3);
            if(_loc4_)
            {
               break;
            }
            addr0107:
            return;
            addr00f5:
         }
         Helper.RenderBitmap(param1,this.m_bitmapData,Temp.matrix,null,null);
         §§goto(addr00f5);
      }
   }
}

