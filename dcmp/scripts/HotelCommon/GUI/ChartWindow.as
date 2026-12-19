package HotelCommon.GUI
{
   import FGKit.Graphics.Chart;
   import FGKit.Utils;
   import Hotel.Objects.Stat_Window;
   import HotelCommon.Config;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.StarChecker;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   
   public class ChartWindow extends Window
   {
      
      private static const s_subWindows:Array;
      
      private static var m_hiddenGraphs:Dictionary;
      
      private static const graphNames:Array;
      
      private static const graphFriendlyNames:Array;
      
      private static const graphRanges:Array;
      
      private static const graphGridSteps:Array;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      while(true)
      {
         if(_loc2_)
         {
            s_subWindows = ["sub_budget","sub_rooms","sub_staff","sub_graph"];
            if(!_loc1_)
            {
               m_hiddenGraphs = new Dictionary();
               graphNames = ["money","rep","rooms","guests"];
            }
            graphFriendlyNames = ["Money","Reputation","Rooms","Guests"];
            if(_loc1_)
            {
               break;
            }
            graphRanges = [100000,1000,100,100];
            if(!(_loc2_ || _loc2_))
            {
               break;
            }
         }
         graphGridSteps = [25000,250,25,25];
         break;
      }
      
      private var m_gui:Stat_Window;
      
      private var m_gameLogic:HotelGameLogic;
      
      private var m_refreshTimer:Number = 0;
      
      private var m_charts:Vector.<Chart>;
      
      public function ChartWindow(param1:HotelGameLogic)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!_loc3_)
            {
               this.m_charts = new Vector.<Chart>();
               if(!_loc2_)
               {
                  break;
               }
               super();
               if(_loc3_ && _loc2_)
               {
                  break;
               }
            }
            this.m_gameLogic = param1;
            break;
         }
      }
      
      override protected function CreateControls() : void
      {
         var _temp_1:* = true;
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = _temp_1;
         var _loc7_:MovieClip = null;
         var _loc8_:Chart = null;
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
                     if(_loc10_ || Boolean(_loc2_))
                     {
                        this.m_gui = new Stat_Window();
                        if(_loc9_ && Boolean(this))
                        {
                           break;
                        }
                        m_container.addChild(this.m_gui);
                        if(!_loc9_)
                        {
                           §§push(this.m_gui);
                           if(_loc10_ || Boolean(_loc2_))
                           {
                              §§pop().budget.addEventListener(MouseEvent.CLICK,this.OnBudgetClicked,false,0,true);
                              §§push(this.m_gui);
                              if(_loc9_ && Boolean(_loc1_))
                              {
                                 break loop4;
                              }
                           }
                           §§pop().rooms.addEventListener(MouseEvent.CLICK,this.OnRoomsClicked,false,0,true);
                           if(!(_loc9_ && Boolean(_loc1_)))
                           {
                              §§push(this.m_gui);
                              if(!_loc10_)
                              {
                                 break loop2;
                              }
                              §§pop().staff.addEventListener(MouseEvent.CLICK,this.OnStaffClicked,false,0,true);
                              if(_loc9_)
                              {
                                 break loop1;
                              }
                           }
                        }
                     }
                     §§push(this.m_gui);
                     if(!_loc9_)
                     {
                        break loop2;
                     }
                     §§goto(addr011a);
                  }
                  §§goto(addr0116);
               }
               §§goto(addr0105);
            }
            §§pop().graph.addEventListener(MouseEvent.CLICK,this.OnChartClicked,false,0,true);
            if(!_loc9_)
            {
               break;
            }
            §§goto(addr0116);
         }
         addr011a:
         §§push(this.m_gui);
         if(!(_loc9_ && Boolean(this)))
         {
            addr0105:
            §§pop().exit.addEventListener(MouseEvent.CLICK,DefaultCloseHandler,false,0,true);
            addr0116:
            §§push(this.m_gui);
         }
         var _loc1_:MovieClip = §§pop().sub_graph.back;
         var _loc2_:int = _loc1_.width;
         var _loc3_:int = _loc1_.height;
         if(!_loc9_)
         {
            _loc1_.removeChildAt(0);
         }
         var _loc4_:* = 0;
         §§push(_loc3_);
         if(!_loc9_)
         {
            §§push(int(§§pop() / graphNames.length));
         }
         var _loc5_:* = §§pop();
         var _loc6_:int = 0;
         loop0:
         for(; _loc6_ < graphNames.length; _loc6_++)
         {
            _loc7_ = new MovieClip();
            _loc7_.y = _loc4_;
            if(_loc10_ || Boolean(_loc1_))
            {
               _loc1_.addChild(_loc7_);
            }
            _loc8_ = new Chart(_loc7_,this.m_gameLogic.GetChartData());
            _loc8_.HideAllGraphs();
            while(true)
            {
               if(!(_loc9_ && Boolean(_loc2_)))
               {
                  _loc8_.ShowGraph(graphNames[_loc6_]);
                  if(!_loc10_)
                  {
                     break;
                  }
               }
               _loc8_.CreateControls(_loc2_,_loc5_ - 3);
               if(_loc10_ || Boolean(_loc1_))
               {
                  break;
               }
               continue loop0;
            }
            _loc8_.SetGridStep(250,graphGridSteps[_loc6_]);
            §§push(_loc4_);
            if(!_loc9_)
            {
               §§push(int(§§pop() + _loc5_));
            }
            _loc4_ = §§pop();
            if(_loc10_)
            {
               _loc8_.SetFriendlyName(graphFriendlyNames[_loc6_]);
               if(!_loc9_)
               {
                  this.m_charts.push(_loc8_);
               }
            }
         }
         if(!(_loc9_ && Boolean(_loc3_)))
         {
            this.m_charts[this.m_charts.length - 1].SetShowDate(true);
            if(_loc10_)
            {
               this.OnBudgetClicked(null);
            }
         }
      }
      
      private function OnBudgetClicked(param1:Event) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(_loc2_)
            {
               this.ShowSubWindow("sub_budget");
               if(_loc3_ && _loc2_)
               {
                  break;
               }
            }
            this.RefreshBudgetWindow();
            break;
         }
      }
      
      private function OnRoomsClicked(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc2_)
            {
               this.ShowSubWindow("sub_rooms");
               if(!(_loc3_ || Boolean(this)))
               {
                  break;
               }
            }
            this.RefreshRoomsWindow();
            break;
         }
      }
      
      private function OnStaffClicked(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(this)))
         {
            this.ShowSubWindow("sub_staff");
            if(!(_loc2_ && Boolean(param1)))
            {
               this.RefreshStaffWindow();
            }
         }
      }
      
      private function OnChartClicked(param1:Event) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!_loc3_)
            {
               this.ShowSubWindow("sub_graph");
               if(!(_loc2_ || _loc2_))
               {
                  break;
               }
            }
            this.RefreshChartWindow();
            break;
         }
      }
      
      private function ShowSubWindow(param1:String) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc2_:String = null;
         for each(_loc2_ in s_subWindows)
         {
            if(!_loc5_)
            {
               this.m_gui.getChildByName(_loc2_).visible = _loc2_ == param1;
            }
         }
      }
      
      override public function Update(param1:Number) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         §§push(this);
         §§push(this.m_refreshTimer);
         if(_loc2_ || Boolean(this))
         {
            §§push(§§pop() + param1);
         }
         §§pop().m_refreshTimer = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               if(_loc2_)
               {
                  if(this.m_refreshTimer <= 1)
                  {
                     break;
                  }
                  §§push(this);
                  §§push(this.m_refreshTimer);
                  if(!(_loc3_ && _loc2_))
                  {
                     §§push(§§pop() - 1);
                  }
                  §§pop().m_refreshTimer = §§pop();
                  while(true)
                  {
                     §§push(this.m_gui);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        if(§§pop().sub_graph.visible)
                        {
                           addr0073:
                           this.RefreshChartWindow();
                           if(_loc2_ || Boolean(this))
                           {
                              break loop1;
                           }
                           break loop0;
                        }
                        §§push(this.m_gui);
                        if(!_loc3_)
                        {
                           if(§§pop().sub_staff.visible)
                           {
                              break loop0;
                           }
                           §§push(this.m_gui);
                           if(_loc2_)
                           {
                              if(§§pop().sub_budget.visible)
                              {
                                 this.RefreshBudgetWindow();
                                 if(!_loc3_)
                                 {
                                    break loop1;
                                 }
                                 break;
                              }
                              §§push(this.m_gui);
                           }
                        }
                     }
                     if(§§pop().sub_rooms.visible)
                     {
                        break;
                     }
                     break loop1;
                  }
                  §§goto(addr00e8);
               }
               §§goto(addr0073);
            }
            return;
         }
         this.RefreshStaffWindow();
         if(!(_loc3_ && _loc2_))
         {
            break loop1;
         }
         addr00e8:
         this.RefreshRoomsWindow();
         break loop1;
      }
      
      private function RefreshStaffWindow() : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc1_:int = int(this.m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName("Receptionist").length);
         var _loc2_:int = int(this.m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName("Cleaner").length);
         var _loc3_:int = int(this.m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName("Waiter").length);
         var _loc4_:int = int(this.m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName("Mechanic").length);
         loop0:
         while(true)
         {
            if(_loc6_ || Boolean(this))
            {
               this.m_gui.sub_staff.quant_receptionist.text = _loc1_.toString();
               if(!(_loc6_ || Boolean(_loc1_)))
               {
                  break;
               }
               this.m_gui.sub_staff.quant_maid.text = _loc2_.toString();
               this.m_gui.sub_staff.quant_waiter.text = _loc3_.toString();
            }
            while(true)
            {
               §§push(this.m_gui);
               if(_loc6_)
               {
                  §§pop().sub_staff.quant_engineer.text = _loc4_.toString();
                  if(_loc5_ && Boolean(_loc2_))
                  {
                     break;
                  }
                  this.m_gui.sub_staff.salary_receptionist.text = "$ " + _loc1_ * Config.keepCosts["Receptionist"];
                  if(_loc6_)
                  {
                     §§push(this.m_gui);
                     if(!(_loc5_ && Boolean(_loc2_)))
                     {
                        §§pop().sub_staff.salary_maid.text = "$ " + _loc2_ * Config.keepCosts["Cleaner"];
                        if(!_loc5_)
                        {
                           break loop0;
                        }
                        this.m_gui.sub_staff.salary_engineer.text = "$ " + _loc4_ * Config.keepCosts["Mechanic"];
                        addr0157:
                        addr015b:
                        break;
                     }
                     addr013d:
                     §§pop().sub_staff.salary_waiter.text = "$ " + _loc3_ * Config.keepCosts["Waiter"];
                  }
                  §§goto(addr0157);
               }
               §§goto(addr015b);
            }
            return;
         }
         §§goto(addr013d);
      }
      
      private function RefreshRoomsWindow() : void
      {
         var _temp_1:* = true;
         var _loc17_:Boolean = false;
         var _loc18_:Boolean = _temp_1;
         var _loc3_:String = null;
         var _loc4_:TextField = null;
         var _loc5_:TextField = null;
         var _loc6_:TextField = null;
         var _loc7_:TextField = null;
         var _loc8_:TextField = null;
         var _loc9_:* = 0;
         var _loc10_:* = 0;
         var _loc11_:* = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:* = 0;
         var _loc1_:Dictionary = this.m_gameLogic.GetGameStatus().prevMonthCosts;
         var _loc2_:Dictionary = this.m_gameLogic.GetGameStatus().prevMonthIncomes;
         loop0:
         for(_loc3_ in Config.buildCosts)
         {
            _loc4_ = this.m_gui.sub_rooms.getChildByName("name_" + _loc3_) as TextField;
            _loc5_ = this.m_gui.sub_rooms.getChildByName("quant_" + _loc3_) as TextField;
            _loc6_ = this.m_gui.sub_rooms.getChildByName("total_income_" + _loc3_) as TextField;
            _loc7_ = this.m_gui.sub_rooms.getChildByName("keep_" + _loc3_) as TextField;
            _loc8_ = this.m_gui.sub_rooms.getChildByName("total_" + _loc3_) as TextField;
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
                        if(Config.EntityIsGuestRoom(_loc3_))
                        {
                           loop5:
                           while(true)
                           {
                              while(true)
                              {
                                 if(!(_loc17_ && Boolean(this)))
                                 {
                                    §§push(Config.GetRoomPrice(_loc3_,this.m_gameLogic));
                                    if(!(_loc18_ || Boolean(_loc3_)))
                                    {
                                       break;
                                    }
                                    §§push(int(§§pop()));
                                    if(_loc18_ || Boolean(_loc2_))
                                    {
                                    }
                                    §§push(int(§§pop()));
                                    if(!(_loc18_ || Boolean(_loc3_)))
                                    {
                                       break loop5;
                                    }
                                    _loc9_ = §§pop();
                                    while(true)
                                    {
                                       if(!(_loc17_ && Boolean(_loc3_)))
                                       {
                                          §§push(int(Config.keepCosts[_loc3_].toString()));
                                          if(!_loc18_)
                                          {
                                             break;
                                          }
                                          _loc10_ = §§pop();
                                       }
                                       §§push(int(this.m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName(_loc3_).length));
                                       break;
                                    }
                                    _loc11_ = §§pop();
                                    _loc12_ = Math.round(_loc2_ != null ? Number(_loc2_[_loc3_]) || 0 : 0);
                                    if(!_loc18_)
                                    {
                                       break loop2;
                                    }
                                 }
                                 _loc13_ = Math.round(_loc1_ != null ? Number(_loc1_[_loc3_]) || 0 : 0);
                                 §§push(_loc12_);
                                 if(_loc17_)
                                 {
                                    break loop5;
                                 }
                                 §§push(_loc13_);
                                 if(_loc18_)
                                 {
                                    §§push(§§pop() - §§pop());
                                    break;
                                 }
                                 §§goto(addr0240);
                              }
                              §§push(int(§§pop()));
                              if(!_loc18_)
                              {
                                 break;
                              }
                              _loc14_ = §§pop();
                              while(true)
                              {
                                 while(true)
                                 {
                                    §§push(StarChecker.IsAllowedToBuild(_loc3_,this.m_gameLogic));
                                    if(!_loc17_)
                                    {
                                       §§push(Boolean(§§pop()));
                                       if(!(_loc18_ || Boolean(_loc3_)))
                                       {
                                          break loop1;
                                       }
                                       var _temp_16:* = §§pop();
                                       §§push(_temp_16);
                                       §§push(_temp_16);
                                       if(!(_loc18_ || Boolean(_loc2_)))
                                       {
                                          break;
                                       }
                                       if(!§§pop())
                                       {
                                          §§pop();
                                          §§push(_loc11_);
                                          break loop5;
                                       }
                                       §§goto(addr0247);
                                    }
                                    §§goto(addr0295);
                                 }
                                 §§goto(addr0297);
                              }
                              §§goto(addr0296);
                           }
                           §§push(0);
                           if(!_loc18_)
                           {
                              break;
                           }
                           addr0240:
                           §§push(§§pop() > §§pop());
                           if(_loc17_)
                           {
                              break loop1;
                           }
                           addr0247:
                           if(§§pop())
                           {
                              if(!(_loc17_ && Boolean(_loc1_)))
                              {
                                 _loc4_.visible = true;
                                 _loc5_.text = _loc11_.toString();
                                 if(!(_loc17_ && Boolean(this)))
                                 {
                                    _loc7_.text = "$ " + _loc13_;
                                    addr0296:
                                    addr0297:
                                    §§push(Config.EntityIsGuestRoom(_loc3_));
                                    if(_loc18_ || Boolean(_loc2_))
                                    {
                                       addr0295:
                                       §§push(Boolean(§§pop()));
                                    }
                                    var _temp_7:* = §§pop();
                                    §§push(_temp_7);
                                    if(!_temp_7)
                                    {
                                       if(_loc18_ || Boolean(_loc2_))
                                       {
                                          §§pop();
                                          addr02b1:
                                          §§push(Config.GetServicePrice(_loc3_));
                                          §§push(0);
                                          break;
                                       }
                                    }
                                    break loop1;
                                 }
                                 break loop3;
                              }
                           }
                           else
                           {
                              _loc4_.visible = false;
                           }
                           _loc5_.text = "";
                           if(_loc17_)
                           {
                              continue loop0;
                           }
                           §§goto(addr030b);
                        }
                        else
                        {
                           §§push(Config.GetServicePrice(_loc3_));
                           if(_loc18_)
                           {
                              §§goto(addr0144);
                              §§push(int(§§pop()));
                           }
                        }
                        §§goto(addr02b1);
                     }
                     §§push(§§pop() > §§pop());
                     break loop1;
                  }
                  §§goto(addr0311);
               }
               continue loop0;
            }
            if(§§pop())
            {
               _loc6_.text = "$ " + _loc12_;
               if(_loc18_ || Boolean(_loc1_))
               {
                  _loc8_.htmlText = Config.ColorCodeMoney(_loc14_);
               }
               break loop2;
            }
            _loc6_.text = "-";
            if(!_loc17_)
            {
               _loc8_.htmlText = "-";
               break loop2;
            }
            addr030b:
            _loc6_.text = "";
            _loc7_.text = "";
            _loc8_.text = "";
            addr0311:
         }
      }
      
      private function RefreshChartWindow() : void
      {
         var _temp_1:* = true;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = _temp_1;
         var _loc2_:Chart = null;
         var _loc3_:* = NaN;
         var _loc4_:* = NaN;
         var _loc5_:* = NaN;
         var _loc6_:Rectangle = null;
         var _loc1_:int = 0;
         loop0:
         while(_loc1_ < this.m_charts.length)
         {
            _loc2_ = this.m_charts[_loc1_];
            _loc3_ = Math.max(this.m_gameLogic.GetGameStatus().day - Config.daysInGraph,_loc2_.GetData().GetMinX("money"));
            loop3:
            while(true)
            {
               if(_loc8_)
               {
                  loop4:
                  while(true)
                  {
                     if(isNaN(_loc3_))
                     {
                        §§push(0);
                        if(!(_loc8_ || Boolean(_loc2_)))
                        {
                           break;
                        }
                        _loc3_ = §§pop();
                        if(!(_loc8_ || Boolean(_loc2_)))
                        {
                           break loop3;
                        }
                     }
                     addr009e:
                     _loc4_ = Number(graphRanges[_loc1_]);
                     §§push(_loc2_.GetData().GetMaxY(graphNames[_loc1_],_loc3_,_loc3_ + Config.daysInGraph));
                     if(!_loc7_)
                     {
                        _loc5_ = §§pop();
                        if(_loc7_)
                        {
                        }
                        loop1:
                        while(true)
                        {
                           §§push(_loc4_);
                           addr00ea:
                           while(true)
                           {
                              if(§§pop() >= _loc5_)
                              {
                                 break loop3;
                              }
                              §§push(_loc4_ * 2);
                              if(_loc8_)
                              {
                                 break loop4;
                              }
                              continue loop1;
                           }
                           §§goto(addr009e);
                        }
                        break loop0;
                        addr00e8:
                     }
                     addr00e6:
                     _loc4_ = §§pop();
                  }
                  §§push(Number(§§pop()));
                  if(!_loc7_)
                  {
                     §§goto(addr00e6);
                  }
                  §§goto(addr00ea);
               }
               §§goto(addr00e8);
            }
            _loc6_ = new Rectangle(_loc3_,0,Config.daysInGraph,_loc4_);
            while(true)
            {
               if(_loc8_)
               {
                  _loc2_.SetRange(_loc6_);
                  if(_loc7_)
                  {
                     break;
                  }
               }
               _loc2_.Render();
               if(_loc8_ || Boolean(this))
               {
                  break;
               }
               continue loop0;
            }
            _loc1_++;
         }
      }
      
      private function RefreshBudgetWindow() : void
      {
         §§push(false);
         var _loc15_:Boolean = true;
         var _loc16_:* = §§pop();
         var _loc5_:* = NaN;
         var _loc6_:* = NaN;
         var _loc7_:* = NaN;
         var _loc8_:* = NaN;
         var _loc9_:String = null;
         var _loc10_:String = null;
         var _loc11_:* = NaN;
         var _loc12_:* = NaN;
         var _loc1_:Dictionary = this.m_gameLogic.GetGameStatus().prevMonthCosts;
         var _loc2_:Dictionary = this.m_gameLogic.GetGameStatus().prevMonthIncomes;
         loop2:
         while(true)
         {
            while(true)
            {
               if(_loc15_ || Boolean(_loc1_))
               {
                  §§push(_loc1_ == null);
                  if(!(_loc15_ || _loc3_))
                  {
                     break loop2;
                  }
                  §§push(!§§pop());
                  if(!(_loc15_ || Boolean(_loc1_)))
                  {
                     break;
                  }
                  var _temp_28:* = §§pop();
                  §§push(_temp_28);
                  if(!_temp_28)
                  {
                     break loop2;
                  }
                  if(_loc16_ && Boolean(_loc2_))
                  {
                     break loop2;
                  }
                  §§pop();
               }
               §§push(_loc2_ == null);
               if(_loc15_)
               {
                  break;
               }
               break loop2;
            }
            §§push(!§§pop());
            if(_loc15_)
            {
               break;
            }
            §§goto(addr009c);
         }
         addr009c:
         var _loc3_:Boolean = §§pop();
         var _loc4_:Date = new Date();
         _loc4_.setTime(this.m_gameLogic.GetGameStatus().date.valueOf());
         if(_loc3_)
         {
            _loc4_.setMonth(_loc4_.getMonth() - 1);
            loop4:
            while(true)
            {
               loop5:
               while(true)
               {
                  loop15:
                  while(true)
                  {
                     while(true)
                     {
                        if(_loc15_)
                        {
                           this.m_gui.sub_budget.budget_date.text = "Budget for " + Utils.GetMonthName(_loc4_.month) + " " + _loc4_.fullYear;
                           §§push(0);
                           if(_loc16_ && _loc3_)
                           {
                              break;
                           }
                           §§push(Number(§§pop()));
                           if(!_loc16_)
                           {
                              _loc5_ = §§pop();
                              if(_loc16_)
                              {
                                 break loop4;
                              }
                              §§push(0);
                              if(_loc16_)
                              {
                                 break loop15;
                              }
                              §§push(Number(§§pop()));
                              if(!_loc15_)
                              {
                                 break loop5;
                              }
                           }
                           _loc6_ = §§pop();
                           if(!_loc15_)
                           {
                              break loop4;
                           }
                        }
                        §§push(0);
                        if(_loc15_)
                        {
                           break loop15;
                        }
                        break;
                     }
                     §§goto(addr014f);
                  }
                  §§push(Number(§§pop()));
                  if(!_loc16_)
                  {
                     break;
                  }
                  §§goto(addr0150);
               }
               _loc7_ = §§pop();
               if(_loc16_)
               {
                  break;
               }
               §§push(0);
               if(!_loc16_)
               {
                  addr0150:
                  _loc8_ = Number(§§pop());
                  addr014f:
                  break;
               }
               §§goto(addr0154);
            }
            addr0154:
            var _loc13_:int = 0;
            var _loc14_:* = _loc1_;
            loop0:
            while(true)
            {
               §§push(§§hasnext(_loc14_,_loc13_));
               if(_loc15_ || Boolean(_loc1_))
               {
                  if(§§pop())
                  {
                     _loc9_ = §§nextname(_loc13_,_loc14_);
                     loop11:
                     while(true)
                     {
                        while(true)
                        {
                           if(!(_loc16_ && Boolean(this)))
                           {
                              if(!Config.EntityIsStaff(_loc9_))
                              {
                                 §§push(_loc6_);
                                 if(_loc15_ || Boolean(this))
                                 {
                                    break loop11;
                                 }
                                 break;
                              }
                              if(_loc16_ && Boolean(this))
                              {
                                 continue loop0;
                              }
                           }
                           §§push(_loc5_);
                           if(_loc16_ && Boolean(_loc1_))
                           {
                              break loop11;
                           }
                           §§push(§§pop() + _loc1_[_loc9_]);
                           if(!_loc15_)
                           {
                              break;
                           }
                           _loc5_ = §§pop();
                           if(_loc15_ || Boolean(_loc1_))
                           {
                           }
                           continue loop0;
                        }
                        _loc6_ = §§pop();
                        continue loop0;
                     }
                     §§push(§§pop() + _loc1_[_loc9_]);
                     break loop12;
                  }
                  if(!_loc16_)
                  {
                     if(_loc15_ || Boolean(_loc1_))
                     {
                        _loc13_ = 0;
                        if(_loc15_ || Boolean(_loc2_))
                        {
                           _loc14_ = _loc2_;
                           while(true)
                           {
                              if(_loc15_)
                              {
                                 break loop0;
                              }
                              addr0268:
                              addr029a:
                              §§push(_loc7_);
                              if(_loc15_)
                              {
                                 §§push(§§pop() + _loc2_[_loc10_]);
                                 if(!_loc16_)
                                 {
                                    _loc7_ = §§pop();
                                    if(!_loc16_)
                                    {
                                       addr0286:
                                    }
                                    break loop0;
                                 }
                                 addr0292:
                                 §§push(§§pop() + _loc2_[_loc10_]);
                              }
                              _loc8_ = §§pop();
                              break loop0;
                           }
                           addr02a3:
                        }
                     }
                     loop7:
                     while(true)
                     {
                        while(true)
                        {
                           if(_loc15_)
                           {
                              _loc8_ = Math.round(_loc8_);
                              if(_loc15_ || _loc3_)
                              {
                                 loop9:
                                 while(true)
                                 {
                                    §§push(Math.round(_loc7_));
                                    if(!_loc16_)
                                    {
                                       _loc7_ = §§pop();
                                       §§push(Math.round(_loc5_));
                                       if(_loc16_ && Boolean(_loc2_))
                                       {
                                          break;
                                       }
                                    }
                                    _loc5_ = §§pop();
                                    addr037c:
                                    §§push(Math.round(_loc6_));
                                    if(_loc15_ || Boolean(_loc1_))
                                    {
                                       _loc6_ = §§pop();
                                       §§push(Math.round(this.m_gameLogic.GetGameStatus().prevMonthLoanPayment));
                                    }
                                    _loc11_ = §§pop();
                                    if(!_loc16_)
                                    {
                                       while(true)
                                       {
                                          §§push(_loc8_);
                                          §§push(_loc7_);
                                          if(!(_loc16_ && _loc3_))
                                          {
                                             §§push(§§pop() + §§pop());
                                             if(!_loc15_)
                                             {
                                                break loop9;
                                             }
                                             §§push(_loc5_);
                                             if(_loc16_ && Boolean(_loc1_))
                                             {
                                                break;
                                             }
                                          }
                                          addr0363:
                                          §§push(§§pop() - §§pop());
                                          if(!_loc16_)
                                          {
                                             §§push(_loc6_);
                                             if(_loc15_ || Boolean(_loc2_))
                                             {
                                                break;
                                             }
                                             addr0365:
                                             §§push(§§pop() - §§pop());
                                             break loop9;
                                          }
                                          §§goto(addr0365);
                                       }
                                       §§goto(addr0363);
                                       §§push(_loc11_);
                                    }
                                    this.m_gui.sub_budget.total_keeping.text = "- $ " + _loc6_;
                                    this.m_gui.sub_budget.loan_pyments.text = "- $ " + _loc11_;
                                 }
                                 _loc12_ = §§pop();
                                 this.m_gui.sub_budget.total_salary.text = "- $ " + _loc5_;
                                 §§goto(addr037c);
                              }
                              §§push(this.m_gui);
                              if(!(_loc15_ || _loc3_))
                              {
                                 break;
                              }
                              §§pop().sub_budget.total_rooms_income.text = "+ $ " + _loc7_;
                              this.m_gui.sub_budget.total_service_income.text = "+ $ " + _loc8_;
                              if(_loc15_ || _loc3_)
                              {
                                 this.m_gui.sub_budget.total_profit.htmlText = Config.ColorCodeMoney(_loc12_);
                                 if(!(_loc16_ && Boolean(_loc2_)))
                                 {
                                    §§goto(addr04d6);
                                 }
                              }
                              this.m_gui.sub_budget.total_salary.text = "n/a";
                              if(!_loc15_)
                              {
                                 break loop7;
                              }
                              this.m_gui.sub_budget.total_keeping.text = "n/a";
                              if(_loc16_ && Boolean(_loc2_))
                              {
                                 break loop7;
                              }
                           }
                           this.m_gui.sub_budget.total_rooms_income.text = "n/a";
                           break loop7;
                        }
                        §§pop().sub_budget.loan_pyments.text = "n/a";
                        §§goto(addr04a9);
                     }
                     §§push(this.m_gui);
                     if(_loc15_ || Boolean(_loc2_))
                     {
                        break loop8;
                     }
                     §§pop().sub_budget.total_service_income.text = "n/a";
                     addr04a9:
                     if(!_loc16_)
                     {
                        this.m_gui.sub_budget.total_profit.text = "n/a";
                     }
                     §§goto(addr04d6);
                  }
                  §§goto(addr02a3);
               }
               addr029f:
               if(§§pop())
               {
                  _loc10_ = §§nextname(_loc13_,_loc14_);
                  if(!(_loc16_ && Boolean(_loc1_)))
                  {
                     if(Config.EntityIsGuestRoom(_loc10_))
                     {
                        while(true)
                        {
                           if(!(_loc16_ && Boolean(this)))
                           {
                              §§goto(addr0268);
                           }
                           §§goto(addr0286);
                        }
                        §§goto(addr02a3);
                     }
                     while(true)
                     {
                        §§push(_loc8_);
                        if(!_loc16_)
                        {
                           §§goto(addr0292);
                        }
                        §§goto(addr029a);
                     }
                     §§goto(addr02a3);
                  }
                  §§goto(addr0286);
               }
               §§goto(addr02a3);
            }
            while(true)
            {
               §§goto(addr029f);
            }
            §§goto(addr02a3);
         }
         else
         {
            this.m_gui.sub_budget.budget_date.text = "Budget for " + Utils.GetMonthName(_loc4_.month) + " " + _loc4_.fullYear + " (in progress ...)";
            if(!(_loc16_ && _loc3_))
            {
               §§goto(addr0443);
            }
         }
         addr04d6:
      }
      
      override protected function DestroyControls() : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc1_:Chart = null;
         for each(_loc1_ in this.m_charts)
         {
            if(_loc4_)
            {
               _loc1_.DestroyControls();
            }
         }
         while(true)
         {
            if(!_loc5_)
            {
               this.m_gui.parent.removeChild(this.m_gui);
               if(_loc5_)
               {
                  break;
               }
            }
            this.m_gui = null;
            break;
         }
      }
   }
}

