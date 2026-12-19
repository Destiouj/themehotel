package Hotel.AppStates
{
   import FGKit.AppStates.AppState;
   import FGKit.MainTimer;
   import FGKit.MainWindow;
   import FGKit.Serializers.WorldXmlDeserializer;
   import FGKit.World.EntityTemplatesManager;
   import FGKit.World.World;
   import Hotel.Application;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.Music;
   import HotelCommon.ProgressManager;
   import flash.geom.Point;
   import flash.xml.XMLDocument;
   
   public class LevelState extends AppState
   {
      
      public static const Level_xml:Class;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(_loc2_ || _loc1_)
      {
         Level_xml = LevelState_Level_xml;
      }
      
      private var m_gameLogic:HotelGameLogic;
      
      public function LevelState()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && _loc2_))
         {
            super();
         }
      }
      
      override public function OnEnter(param1:Object) : void
      {
         var _temp_1:* = true;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = _temp_1;
         var _loc6_:int = 0;
         if(!_loc7_)
         {
            Music.Instance().Play("level");
         }
         var _loc2_:MainWindow = Application.Instance().GetMainWindow();
         var _loc3_:Object = null;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!(_loc7_ && Boolean(this)))
               {
                  loop2:
                  while(true)
                  {
                     §§push(param1 == null);
                     if(!(_loc7_ && Boolean(this)))
                     {
                        while(true)
                        {
                           §§push(!§§pop());
                           if(!(_loc7_ && Boolean(param1)))
                           {
                              var _temp_5:* = §§pop();
                              §§push(_temp_5);
                              if(!_temp_5)
                              {
                                 break loop2;
                              }
                              if(_loc7_ && Boolean(param1))
                              {
                                 break;
                              }
                           }
                           §§pop();
                           if(_loc8_)
                           {
                              §§push(param1.loadSlot == null);
                              if(!(_loc7_ && Boolean(this)))
                              {
                                 break;
                              }
                              break loop2;
                           }
                           break loop0;
                        }
                     }
                     §§push(!§§pop());
                     break;
                  }
                  if(!§§pop())
                  {
                     break;
                  }
                  if(_loc7_)
                  {
                     break loop0;
                  }
               }
               _loc6_ = int(param1.loadSlot);
               break loop0;
            }
            var _loc4_:World = new World(100,100);
            var _loc5_:WorldXmlDeserializer = new WorldXmlDeserializer(EntityTemplatesManager.Instance());
            loop4:
            while(true)
            {
               if(_loc3_ != null)
               {
                  if(_loc7_)
                  {
                     break;
                  }
                  _loc5_.DeserializeWorld(new XMLDocument(_loc3_.world),_loc4_);
                  if(_loc7_)
                  {
                  }
               }
               else
               {
                  _loc5_.DeserializeWorld(new XMLDocument(Level_xml.data),_loc4_);
               }
               this.m_gameLogic = new HotelGameLogic();
               loop5:
               while(true)
               {
                  loop6:
                  while(true)
                  {
                     loop7:
                     while(true)
                     {
                        while(true)
                        {
                           if(!_loc7_)
                           {
                              §§push(this.m_gameLogic);
                              if(_loc8_)
                              {
                                 §§pop().Initialize(_loc2_,_loc4_,new Point(_loc2_.GetWidth(),_loc2_.GetHeight() - 50));
                                 if(_loc3_ != null)
                                 {
                                    §§push(this.m_gameLogic);
                                    if(!_loc8_)
                                    {
                                       break loop7;
                                    }
                                 }
                                 else
                                 {
                                    while(true)
                                    {
                                       §§push(param1 == null);
                                       if(!(_loc7_ && Boolean(_loc3_)))
                                       {
                                          §§push(!§§pop());
                                          if(_loc7_)
                                          {
                                             break;
                                          }
                                       }
                                       var _temp_10:* = §§pop();
                                       §§push(_temp_10);
                                       if(_temp_10)
                                       {
                                          if(_loc8_ || Boolean(_loc3_))
                                          {
                                             break;
                                          }
                                       }
                                       addr01e0:
                                       if(!§§pop())
                                       {
                                          break loop5;
                                       }
                                       §§push(this.m_gameLogic);
                                       if(!_loc7_)
                                       {
                                          break loop7;
                                       }
                                       §§goto(addr0202);
                                    }
                                    §§pop();
                                    if(!(_loc8_ || Boolean(this)))
                                    {
                                       break loop6;
                                    }
                                    §§push(param1.hotelName == null);
                                    if(!(_loc7_ && Boolean(_loc2_)))
                                    {
                                       §§push(!§§pop());
                                    }
                                    §§goto(addr01e0);
                                 }
                              }
                              §§push(§§pop().GetGameStatus());
                              if(!(_loc7_ && Boolean(_loc2_)))
                              {
                                 §§pop().LoadFromXML(_loc3_.progress);
                                 if(_loc8_)
                                 {
                                    break loop5;
                                 }
                                 break;
                              }
                              §§goto(addr01f1);
                           }
                           §§goto(addr01e4);
                        }
                        §§goto(addr0214);
                     }
                     addr01f1:
                     §§pop().GetGameStatus().hotelName = param1.hotelName;
                     if(!_loc7_)
                     {
                        break loop5;
                     }
                     break loop4;
                  }
                  return;
               }
               addr0202:
               this.m_gameLogic.OnAfterLoad();
               if(!(_loc7_ && Boolean(_loc3_)))
               {
                  MainTimer.Instance().AddHandler(this);
                  addr0214:
                  if(!_loc7_)
                  {
                     break;
                  }
               }
               break loop6;
            }
            _loc2_.stage.focus = _loc2_.stage;
            break loop6;
         }
         _loc3_ = ProgressManager.Instance().GetSaves()[_loc6_];
         break loop1;
      }
      
      public function OnMainTimer(param1:Number) : void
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
               if(_loc3_)
               {
                  while(true)
                  {
                     §§push(this.m_gameLogic);
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§pop().Update(param1);
                        if(!(_loc3_ || _loc2_))
                        {
                           break;
                        }
                        §§push(this.m_gameLogic);
                        if(_loc2_ && _loc3_)
                        {
                           break loop1;
                        }
                     }
                     if(§§pop() != null)
                     {
                        if(!(_loc2_ && Boolean(param1)))
                        {
                           break;
                        }
                     }
                     break loop0;
                  }
               }
               §§push(this.m_gameLogic);
               break;
            }
            §§pop().Render();
            break;
         }
      }
      
      override public function OnLeave() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc1_ && Boolean(this)))
            {
               MainTimer.Instance().RemoveHandler(this);
               if(!(_loc2_ || _loc2_))
               {
                  break;
               }
               this.m_gameLogic.Destroy();
               if(!(_loc2_ || _loc1_))
               {
                  break;
               }
            }
            this.m_gameLogic = null;
            break;
         }
      }
   }
}

