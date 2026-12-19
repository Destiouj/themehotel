package FGKit.Graphics
{
   import FGKit.Properties.BoolProperty;
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.NumberProperty;
   import FGKit.Properties.StringProperty;
   import FGKit.Resources.MovieClipResourceManager;
   import FGKit.Utils;
   import FGKit.World.Graphic;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class MovieClipGraphic extends Graphic
   {
      
      private static var s_colorTransform:ColorTransform;
      
      private static var s_point:Point;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(_loc1_ || Boolean(_loc2_))
      {
         s_colorTransform = new ColorTransform();
         if(_loc1_ || Boolean(MovieClipGraphic))
         {
            s_point = new Point();
         }
      }
      
      private var m_colorTransform:ColorTransform;
      
      protected var m_localBounds:Rectangle;
      
      protected var m_movieClip:MovieClipEx;
      
      private var s_matrix:Matrix;
      
      protected var m_playProperty:BoolProperty;
      
      protected var m_flipProperty:BoolProperty;
      
      protected var m_frameProperty:IntProperty;
      
      protected var m_cacheProperty:BoolProperty;
      
      protected var m_alphaProperty:NumberProperty;
      
      protected var m_blendModeProperty:StringProperty;
      
      protected var m_useBaseScales:BoolProperty;
      
      public function MovieClipGraphic()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         this.s_matrix = new Matrix();
         super();
         loop0:
         while(true)
         {
            if(!_loc2_)
            {
               AddProperty(StringProperty.Create("movieClip",""));
               while(true)
               {
                  if(!(_loc2_ && _loc1_))
                  {
                     AddProperty(BoolProperty.Create("cyclic",true));
                     if(!_loc1_)
                     {
                        break loop0;
                     }
                     this.m_flipProperty = BoolProperty.Create("flip_x",false);
                     AddProperty(this.m_flipProperty);
                     if(!(_loc2_ && Boolean(_loc2_)))
                     {
                        this.m_playProperty = BoolProperty.Create("play",false);
                        AddProperty(this.m_playProperty);
                        if(_loc2_ && _loc1_)
                        {
                           break;
                        }
                     }
                     this.m_frameProperty = IntProperty.Create("frame",1);
                     if(!_loc1_)
                     {
                        break;
                     }
                  }
                  AddProperty(this.m_frameProperty);
                  if(!_loc2_)
                  {
                     break;
                  }
                  break loop0;
               }
               this.m_cacheProperty = BoolProperty.Create("cacheAsBitmap",true);
            }
            AddProperty(this.m_cacheProperty);
            if(_loc1_ || _loc1_)
            {
               this.m_alphaProperty = NumberProperty.Create("alpha",1);
               AddProperty(this.m_alphaProperty);
               if(!_loc1_)
               {
                  break;
               }
               this.m_blendModeProperty = StringProperty.Create("blendMode",null);
               AddProperty(this.m_blendModeProperty);
               if(!(_loc2_ && Boolean(this)))
               {
                  break;
               }
            }
            §§goto(addr014b);
         }
         this.m_useBaseScales = BoolProperty.Create("useBaseScales",false);
         AddProperty(this.m_useBaseScales);
         addr014b:
      }
      
      override public function GetWidth() : int
      {
         return this.GetLocalBounds().width;
      }
      
      override public function GetHeight() : int
      {
         return this.GetLocalBounds().height;
      }
      
      protected function UpdateMovieClip() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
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
                     if(_loc1_)
                     {
                        §§push(this.m_movieClip);
                        if(_loc2_ && _loc1_)
                        {
                           break;
                        }
                        §§push(null);
                        if(_loc2_)
                        {
                           break loop2;
                        }
                        if(§§pop() != §§pop())
                        {
                           break loop1;
                        }
                        if(!_loc1_)
                        {
                           break loop0;
                        }
                     }
                     this.m_movieClip = MovieClipResourceManager.Instance().GetResource(GetStringPropertyValue("movieClip"));
                     if(!_loc2_)
                     {
                        break loop0;
                     }
                     §§goto(addr0073);
                  }
                  §§goto(addr0069);
               }
               §§goto(addr006a);
            }
            return;
         }
         addr006a:
         addr0069:
         if(this.m_movieClip == null)
         {
            if(_loc1_)
            {
               addr0073:
               this.m_movieClip = MovieClipResourceManager.Instance().GetNotFoundStub();
            }
         }
         break loop1;
      }
      
      public function GotoAndStop(param1:int) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            SetIntPropertyValue("frame",param1);
            if(_loc3_)
            {
               SetBoolPropertyValue("play",false);
            }
         }
      }
      
      public function GotoAndPlay(param1:int) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_)
            {
               SetIntPropertyValue("frame",param1);
               if(!(_loc3_ || _loc3_))
               {
                  break;
               }
            }
            SetBoolPropertyValue("play",true);
            break;
         }
      }
      
      public function GetTotalFrames() : int
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && Boolean(this)))
         {
            this.UpdateMovieClip();
         }
         return this.m_movieClip.GetRawClip().totalFrames;
      }
      
      public function GetCurrentFrame() : int
      {
         return this.m_frameProperty.GetValue();
      }
      
      override public function OnPropertyChanged(param1:String) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:MovieClipEx = null;
         loop0:
         while(true)
         {
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               while(true)
               {
                  §§push(param1);
                  if(_loc3_)
                  {
                     if(§§pop() == "movieClip")
                     {
                        if(!_loc4_)
                        {
                           _loc2_ = this.m_movieClip;
                           loop2:
                           while(true)
                           {
                              if(_loc3_ || Boolean(_loc2_))
                              {
                                 this.m_movieClip = null;
                                 if(_loc3_ || Boolean(_loc2_))
                                 {
                                    this.m_localBounds = null;
                                    while(true)
                                    {
                                       if(_loc3_)
                                       {
                                          if(_loc2_ == null)
                                          {
                                             break loop2;
                                          }
                                          if(_loc4_)
                                          {
                                             break;
                                          }
                                       }
                                       dispatchEvent(new Event(Graphic.UPDATABLE_CHANGED));
                                       if(!(_loc4_ && Boolean(param1)))
                                       {
                                          break;
                                       }
                                       break loop2;
                                    }
                                 }
                              }
                              dispatchEvent(new Event(Graphic.SHAPE_CHANGED));
                              break;
                           }
                           break loop0;
                        }
                        break;
                     }
                     §§push(param1);
                  }
                  if(§§pop() == "flip_x")
                  {
                     if(_loc3_)
                     {
                        break;
                     }
                  }
                  break loop0;
               }
            }
            this.m_localBounds = null;
            if(!(_loc4_ && _loc3_))
            {
               dispatchEvent(new Event(Graphic.SHAPE_CHANGED));
            }
            break;
         }
      }
      
      override public function GetLocalBounds() : Rectangle
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(_loc1_ || Boolean(this))
                  {
                     if(this.m_localBounds != null)
                     {
                        break;
                     }
                     if(_loc2_ && Boolean(_loc2_))
                     {
                        break loop1;
                     }
                     this.UpdateMovieClip();
                     if(_loc2_ && Boolean(_loc2_))
                     {
                        break loop0;
                     }
                  }
                  this.m_localBounds = this.m_movieClip.GetLocalBounds(GetBoolPropertyValue("cacheAsBitmap")).clone();
                  if(_loc1_)
                  {
                     break loop1;
                  }
                  break;
               }
               §§goto(addr00a1);
            }
            if(GetBoolPropertyValue("flip_x"))
            {
               if(!(_loc2_ && Boolean(_loc2_)))
               {
                  break;
               }
            }
            break loop2;
         }
         this.m_localBounds.x = -this.m_localBounds.right;
         addr00a1:
         return this.m_localBounds;
      }
      
      override public function IsUpdatable() : Boolean
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_ || _loc2_)
         {
            this.UpdateMovieClip();
         }
         return this.m_movieClip.GetRawClip().totalFrames > 1;
      }
      
      override public function Update(param1:Number) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               §§push(this.m_playProperty);
               if(!(_loc5_ && Boolean(param1)))
               {
                  if(§§pop().GetValue())
                  {
                     this.UpdateMovieClip();
                     loop2:
                     while(true)
                     {
                        loop3:
                        while(true)
                        {
                           while(true)
                           {
                              if(!_loc5_)
                              {
                                 §§push(this.m_movieClip.GetRawClip().totalFrames);
                                 if(!(_loc5_ && Boolean(_loc3_)))
                                 {
                                    _loc2_ = §§pop();
                                    if(!(_loc4_ || Boolean(this)))
                                    {
                                       break;
                                    }
                                    §§push(_loc2_);
                                    if(!(_loc4_ || Boolean(param1)))
                                    {
                                       break loop3;
                                    }
                                 }
                                 §§push(1);
                                 if(_loc5_)
                                 {
                                    break loop2;
                                 }
                                 if(§§pop() <= §§pop())
                                 {
                                    break loop0;
                                 }
                              }
                              while(true)
                              {
                                 §§push(this.m_frameProperty);
                                 if(_loc4_)
                                 {
                                    §§push(§§pop().GetValue());
                                    if(!_loc5_)
                                    {
                                       break loop3;
                                    }
                                    §§goto(addr00aa);
                                 }
                                 §§goto(addr0110);
                              }
                              §§goto(addr0111);
                           }
                           §§goto(addr00e2);
                        }
                        while(true)
                        {
                           §§push(int(§§pop()));
                           if(!_loc5_)
                           {
                              addr00aa:
                              _loc3_ = §§pop();
                              if(!_loc4_)
                              {
                                 break;
                              }
                              §§push(_loc3_);
                           }
                           §§push(_loc2_);
                           break loop2;
                        }
                        §§goto(addr00c5);
                     }
                     while(true)
                     {
                        if(§§pop() >= §§pop())
                        {
                           if(!GetBoolPropertyValue("cyclic"))
                           {
                              addr00ea:
                              this.m_playProperty.SetValue(false);
                              if(_loc4_ || Boolean(this))
                              {
                                 break loop1;
                              }
                              break loop0;
                           }
                           §§push(this.m_frameProperty);
                           if(!_loc5_)
                           {
                              §§push(1);
                              if(!(_loc5_ && Boolean(param1)))
                              {
                                 §§pop().SetValue(§§pop());
                                 addr00e2:
                                 break loop1;
                              }
                              break;
                           }
                        }
                        else
                        {
                           §§push(this.m_frameProperty);
                        }
                        addr0110:
                        §§push(_loc3_);
                        break;
                     }
                     addr0111:
                     §§pop().SetValue(§§pop() + 1);
                  }
                  break loop0;
               }
               §§goto(addr00ea);
            }
            break;
         }
      }
      
      override public function Render(param1:BitmapData, param2:Matrix, param3:Matrix) : void
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc5_:* = NaN;
         var _loc4_:ColorTransform = this.m_colorTransform;
         if(_loc4_ == null)
         {
            loop0:
            while(true)
            {
               §§push(this.m_alphaProperty.GetValue());
               if(_loc7_ || Boolean(param3))
               {
                  §§push(Number(§§pop()));
                  if(_loc6_ && Boolean(param3))
                  {
                     break;
                  }
               }
               loop1:
               while(true)
               {
                  while(true)
                  {
                     _loc5_ = §§pop();
                     §§push(_loc5_);
                     if(!_loc6_)
                     {
                        break loop0;
                     }
                     addr0068:
                     addr006a:
                     if(§§pop() == 0)
                     {
                        return;
                     }
                     break loop1;
                  }
               }
               _loc4_ = s_colorTransform;
               _loc4_.alphaMultiplier = _loc5_;
               break loop2;
            }
            while(true)
            {
               §§push(1);
               if(!_loc6_)
               {
                  if(§§pop() == §§pop())
                  {
                     break;
                  }
                  if(!_loc7_)
                  {
                     break loop1;
                  }
                  §§goto(addr0068);
                  §§push(_loc5_);
               }
               §§goto(addr006a);
            }
         }
         this.UpdateMovieClip();
         while(true)
         {
            if(!_loc6_)
            {
               Utils.CloneMatrixInplace(param2,this.s_matrix);
               this.s_matrix.concat(param3);
               if(!(_loc7_ || Boolean(param3)))
               {
                  break;
               }
            }
            if(this.m_flipProperty.GetValue())
            {
               Utils.PreScaleMatrix(-1,1,this.s_matrix);
            }
            break;
         }
         this.m_movieClip.Render(param1,this.m_frameProperty.GetValue(),this.s_matrix,this.m_cacheProperty.GetValue(),_loc4_,this.m_blendModeProperty.GetValue(),this.m_useBaseScales.GetValue());
      }
      
      public function SetColorTransform(param1:ColorTransform) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && _loc3_))
         {
            this.m_colorTransform = param1;
         }
      }
   }
}

