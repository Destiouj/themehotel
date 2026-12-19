package FGKit.Graphics
{
   import FGKit.Utils;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.errors.IllegalOperationError;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;
   import flash.utils.Dictionary;
   
   public class Chart
   {
      
      private var m_container:DisplayObjectContainer;
      
      private var m_bitmap:flash.display.Bitmap;
      
      private var m_data:ChartData;
      
      private var m_range:Rectangle;
      
      private var m_gridStep:Point;
      
      private var m_hiddenGraphs:Dictionary;
      
      private var m_showDate:Boolean = false;
      
      private var m_name:String = null;
      
      public function Chart(param1:DisplayObjectContainer, param2:ChartData)
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         this.m_range = new Rectangle(0,0,100,100);
         this.m_gridStep = new Point(100,25000);
         this.m_hiddenGraphs = new Dictionary();
         super();
         if(!_loc3_)
         {
            this.m_container = param1;
         }
         this.m_data = param2;
      }
      
      public function HideAllGraphs() : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc1_:String = null;
         for(_loc1_ in this.m_data.GetGraphs())
         {
            if(_loc5_)
            {
               this.m_hiddenGraphs[_loc1_] = true;
            }
         }
      }
      
      public function ShowGraph(param1:String) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(this)))
         {
            this.m_hiddenGraphs[param1] = false;
         }
      }
      
      public function CreateControls(param1:int, param2:int, param3:Boolean = false) : void
      {
         §§push(false);
         var _loc10_:Boolean = true;
         var _loc11_:* = §§pop();
         var _loc4_:* = 0;
         var _loc5_:String = null;
         var _loc6_:MovieClip = null;
         var _loc7_:TextField = null;
         while(true)
         {
            if(!(_loc11_ && param3))
            {
               this.m_bitmap = new flash.display.Bitmap(new BitmapData(param1,param2,false));
               if(!_loc10_)
               {
                  break;
               }
               this.m_container.addChild(this.m_bitmap);
               if(_loc11_ && Boolean(param1))
               {
                  break;
               }
            }
            if(param3)
            {
               if(!_loc10_)
               {
                  break;
               }
               §§push(10);
               if(_loc10_)
               {
                  _loc4_ = §§pop();
                  break;
               }
               for(_loc5_ in this.m_data.GetGraphs())
               {
                  _loc6_ = new MovieClip();
                  _loc6_.name = _loc5_;
                  loop2:
                  while(true)
                  {
                     while(true)
                     {
                        if(_loc10_ || Boolean(this))
                        {
                           _loc6_.buttonMode = true;
                           if(!_loc10_)
                           {
                              break;
                           }
                           _loc6_.mouseChildren = false;
                           if(!(_loc10_ || Boolean(param2)))
                           {
                              break loop2;
                           }
                        }
                        _loc6_.x = _loc4_;
                        if(!(_loc11_ && Boolean(param2)))
                        {
                           break loop2;
                        }
                        break;
                     }
                     _loc6_.addEventListener(MouseEvent.CLICK,this.OnLegendClick,false,0,true);
                     §§goto(addr0111);
                  }
                  _loc6_.y = 3;
                  if(_loc10_)
                  {
                     break loop3;
                  }
                  addr0111:
                  _loc7_ = new TextField();
                  _loc7_.text = _loc5_ + " (x" + this.m_data.GetGraphs()[_loc5_].scaleY + ")";
                  _loc7_.textColor = this.m_data.GetGraphs()[_loc5_].color;
                  _loc7_.border = !this.IsGraphHidden(_loc5_);
                  _loc7_.borderColor = _loc7_.textColor;
                  _loc7_.autoSize = TextFieldAutoSize.LEFT;
                  if(_loc10_)
                  {
                     _loc6_.addChild(_loc7_);
                  }
                  this.m_container.addChild(_loc6_);
                  if(_loc10_ || param3)
                  {
                     §§push(_loc4_);
                     if(!_loc11_)
                     {
                        §§push(int(§§pop() + (_loc7_.width + 10)));
                     }
                     _loc4_ = §§pop();
                  }
               }
            }
            return;
         }
         §§goto(addr007c);
      }
      
      public function IsGraphHidden(param1:String) : Boolean
      {
         return this.m_hiddenGraphs[param1] == true;
      }
      
      public function OnLegendClick(param1:Event) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         while(true)
         {
            if(_loc3_)
            {
               if(this.m_hiddenGraphs[param1.target.name] != true)
               {
                  §§push(true);
                  if(!_loc4_)
                  {
                     break;
                  }
                  §§goto(addr0047);
               }
            }
            §§push(false);
            if(_loc4_ && _loc3_)
            {
            }
            break;
         }
         addr0047:
         var _loc2_:* = §§pop();
         while(true)
         {
            if(_loc3_)
            {
               this.m_hiddenGraphs[param1.target.name] = _loc2_;
               if(_loc4_ && Boolean(_loc2_))
               {
                  break;
               }
            }
            param1.target.getChildAt(0).border = !_loc2_;
            if(!(_loc4_ && _loc3_))
            {
               break;
            }
            §§goto(addr00b6);
         }
         param1.stopPropagation();
         if(_loc3_ || _loc3_)
         {
            this.Render();
         }
         addr00b6:
      }
      
      public function DestroyControls() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         do
         {
            if(this.m_container.numChildren <= 0)
            {
               if(_loc2_)
               {
                  this.m_bitmap = null;
               }
               break;
            }
            this.m_container.removeChildAt(0);
         }
         while(!(_loc1_ && Boolean(this)));
      }
      
      public function SetRange(param1:Rectangle) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         this.m_range = param1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc3_ || Boolean(this))
               {
                  var _temp_4:* = isNaN(this.m_range.x);
                  §§push(_temp_4);
                  §§push(_temp_4);
                  if(_loc2_)
                  {
                     break;
                  }
                  if(!§§pop())
                  {
                     §§pop();
                     §§push(isNaN(this.m_range.y));
                  }
                  var _temp_5:* = §§pop();
                  §§push(_temp_5);
                  §§push(_temp_5);
                  if(!_loc3_)
                  {
                     break;
                  }
                  if(§§pop())
                  {
                     break loop0;
                  }
                  §§pop();
               }
               §§push(isNaN(this.m_range.width));
               if(_loc3_)
               {
                  break loop0;
               }
               §§goto(addr0075);
            }
            if(!§§pop())
            {
               addr0075:
               §§pop();
               §§goto(addr008f);
            }
            addr008f:
            if(isNaN(this.m_range.height))
            {
               throw new IllegalOperationError();
            }
            return;
         }
         var _temp_3:* = §§pop();
         §§push(_temp_3);
         §§push(_temp_3);
         break loop1;
      }
      
      public function SetGridStep(param1:Number, param2:Number) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         while(true)
         {
            if(_loc4_)
            {
               this.m_gridStep.x = param1;
               if(!(_loc4_ || Boolean(this)))
               {
                  break;
               }
            }
            this.m_gridStep.y = param2;
            break;
         }
      }
      
      private function BuildTransform(param1:BitmapData, param2:Rectangle, param3:Number) : Matrix
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc4_:Matrix = new Matrix();
         _loc4_.a = param1.width / param2.width;
         while(true)
         {
            if(_loc6_ || Boolean(param1))
            {
               _loc4_.tx = -_loc4_.a * param2.x;
               if(!_loc6_)
               {
                  break;
               }
            }
            _loc4_.d = -param1.height / (param2.height / param3);
            if(_loc6_ || Boolean(param1))
            {
               _loc4_.ty = param1.height - _loc4_.d * param2.y / param3;
            }
            break;
         }
         return _loc4_;
      }
      
      public function SetShowDate(param1:Boolean) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            this.m_showDate = param1;
         }
      }
      
      public function SetFriendlyName(param1:String) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(_loc3_))
         {
            this.m_name = param1;
         }
      }
      
      public function Render() : void
      {
         var _temp_1:* = true;
         var _loc15_:Boolean = false;
         var _loc16_:Boolean = _temp_1;
         var _loc2_:Matrix = null;
         var _loc7_:String = null;
         var _loc8_:* = NaN;
         var _loc9_:* = NaN;
         var _loc10_:* = NaN;
         var _loc11_:* = NaN;
         var _loc12_:Object = null;
         var _loc1_:BitmapData = this.m_bitmap.bitmapData;
         if(!_loc15_)
         {
            _loc1_.fillRect(_loc1_.rect,4294967295);
         }
         _loc2_ = this.BuildTransform(_loc1_,this.m_range,1);
         var _loc3_:int = this.m_range.y / this.m_gridStep.y;
         loop0:
         while(true)
         {
            while(true)
            {
               §§push(_loc3_ * this.m_gridStep.y);
               if(!_loc15_)
               {
                  §§push(Number(§§pop()));
                  if(_loc15_ && Boolean(_loc1_))
                  {
                     break;
                  }
               }
               _loc8_ = §§pop();
               §§push(_loc8_);
               if(_loc16_ || Boolean(_loc1_))
               {
                  break;
               }
               addr00c9:
               _loc9_ = §§pop();
               if(!(_loc15_ && Boolean(_loc1_)))
               {
                  _loc1_.fillRect(new Rectangle(0,int(_loc9_),_loc1_.width,1),4293848814);
                  if(_loc16_ || Boolean(_loc1_))
                  {
                     _loc3_++;
                  }
               }
               continue loop0;
            }
            if(§§pop() > this.m_range.bottom)
            {
               if(_loc16_ || Boolean(_loc3_))
               {
                  break;
               }
               continue;
            }
            §§goto(addr00c9);
            §§push(_loc2_.transformPoint(new Point(0,_loc8_)).y);
         }
         var _loc4_:TextFormat = new TextFormat("Arial",9);
         var _loc5_:Date = new Date();
         var _loc6_:int = this.m_range.x / this.m_gridStep.x;
         loop4:
         while(true)
         {
            if(_loc16_)
            {
               loop1:
               while(true)
               {
                  §§push(_loc6_);
                  if(!_loc16_)
                  {
                     break loop4;
                  }
                  while(true)
                  {
                     §§push(§§pop() * this.m_gridStep.x);
                     if(!_loc15_)
                     {
                        §§push(Number(§§pop()));
                        if(_loc15_)
                        {
                           break;
                        }
                     }
                     _loc10_ = §§pop();
                     §§push(_loc10_);
                     if(!_loc15_)
                     {
                        break;
                     }
                     addr0191:
                     _loc11_ = §§pop();
                     _loc1_.fillRect(new Rectangle(int(_loc11_),0,1,_loc1_.height),4293848814);
                     if(this.m_showDate)
                     {
                        _loc5_.setTime(_loc10_ * 24 * 60 * 60 * 1000);
                        if(!_loc16_)
                        {
                           continue loop1;
                        }
                        Helper.RenderText(_loc1_,Utils.FormatDate(_loc5_),_loc4_,_loc11_,_loc1_.height - 15,200,15);
                     }
                     _loc6_++;
                     if(!(_loc16_ || Boolean(_loc1_)))
                     {
                        break loop1;
                     }
                     continue loop1;
                  }
                  if(§§pop() > this.m_range.right)
                  {
                     Helper.RenderText(_loc1_,this.m_range.height.toString(),_loc4_,0,0,100,20);
                     while(true)
                     {
                        if(_loc16_ || Boolean(this))
                        {
                           if(this.m_name == null)
                           {
                              break;
                           }
                           if(!(_loc16_ || Boolean(this)))
                           {
                              break;
                           }
                        }
                        _loc4_.align = TextFormatAlign.RIGHT;
                        break loop1;
                     }
                  }
                  else
                  {
                     §§goto(addr0191);
                     §§push(_loc2_.transformPoint(new Point(_loc10_,0)).x);
                  }
               }
               Helper.RenderText(_loc1_,this.m_name,_loc4_,_loc1_.width - 200,0,200,20);
            }
            §§push(0);
            break;
         }
         var _loc13_:* = §§pop();
         if(_loc16_ || Boolean(_loc2_))
         {
            var _loc14_:* = this.m_data.GetGraphs();
            loop7:
            while(true)
            {
               if(_loc16_ || Boolean(_loc3_))
               {
                  loop2:
                  while(true)
                  {
                     for(_loc7_ in _loc14_)
                     {
                        if(!_loc15_)
                        {
                           addr02a8:
                           if(!this.IsGraphHidden(_loc7_))
                           {
                              _loc12_ = this.m_data.GetGraphs()[_loc7_];
                              _loc2_ = this.BuildTransform(_loc1_,this.m_range,_loc12_.scaleY);
                              if(_loc16_ || Boolean(_loc2_))
                              {
                                 Helper.RenderPolyLine(_loc1_,_loc12_.points.ToArray(),_loc12_.color,1,_loc2_);
                              }
                              continue loop2;
                           }
                        }
                     }
                     break loop7;
                  }
                  break;
               }
               §§goto(addr02a8);
            }
         }
      }
      
      public function GetData() : ChartData
      {
         return this.m_data;
      }
   }
}

