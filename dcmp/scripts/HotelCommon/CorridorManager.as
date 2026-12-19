package HotelCommon
{
   import FGKit.World.Entity;
   import FGKit.World.EntityTemplate;
   import FGKit.World.World;
   import flash.errors.IllegalOperationError;
   import flash.geom.Point;
   
   public class CorridorManager
   {
      
      public function CorridorManager()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            super();
         }
      }
      
      private static function AlignPositionToTile(param1:Number) : Number
      {
         return Math.round(param1 / Config.tileWidth) * Config.tileWidth;
      }
      
      public static function PlaceCorridors(param1:Number, param2:Number, param3:Number, param4:HotelGameLogic) : void
      {
         §§push(false);
         var _loc9_:Boolean = true;
         var _loc10_:* = §§pop();
         var _loc8_:Entity = null;
         var _loc5_:World = param4.GetWorld();
         var _loc6_:EntityTemplate = _loc5_.GetEntityTemplates().GetTemplateByFriendlyName("Corridor");
         §§push(param1);
         if(_loc9_)
         {
            §§push(Number(§§pop()));
         }
         var _loc7_:* = §§pop();
         while(true)
         {
            §§push(_loc7_);
            §§push(param2);
            if(_loc9_)
            {
               §§push(Config.tileWidth);
               if(_loc9_ || Boolean(CorridorManager))
               {
                  §§push(§§pop() * 0.5);
               }
               §§push(§§pop() - §§pop());
            }
            if(§§pop() >= §§pop())
            {
               break;
            }
            _loc8_ = new Entity(_loc6_);
            _loc8_.SetPositionXY(_loc7_,param3);
            if(!_loc10_)
            {
               _loc5_.AddEntity(_loc8_);
               if(_loc9_ || Boolean(CorridorManager))
               {
                  §§push(_loc7_);
                  if(!(_loc10_ && Boolean(param1)))
                  {
                     §§push(§§pop() + Config.tileWidth);
                     if(!_loc10_)
                     {
                        §§push(Number(§§pop()));
                     }
                  }
                  _loc7_ = §§pop();
               }
            }
         }
      }
      
      private static function OnAfterEntityDeleted(param1:Point, param2:Number, param3:HotelGameLogic) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         if(!_loc5_)
         {
            if(AlignPositionToTile(param1.x) != param1.x)
            {
               if(_loc4_)
               {
                  throw new IllegalOperationError();
               }
            }
         }
         PlaceCorridors(param1.x,AlignPositionToTile(param1.x + param2),param1.y,param3);
      }
      
      public static function OnBeforeRoomPlaced(param1:Point, param2:Number, param3:HotelGameLogic) : void
      {
         §§push(false);
         var _loc13_:Boolean = true;
         var _loc14_:* = §§pop();
         var _loc10_:Entity = null;
         var _loc4_:WorldQuery = param3.GetWorldQuery();
         §§push(_loc4_.GetFloorByPosition(param1.y));
         if(!_loc14_)
         {
            §§push(int(§§pop()));
         }
         var _loc5_:* = §§pop();
         if(!(_loc14_ && Boolean(CorridorManager)))
         {
            if(AlignPositionToTile(param1.x) != param1.x)
            {
               if(_loc13_ || Boolean(CorridorManager))
               {
                  §§goto(addr0060);
               }
            }
            var _loc6_:Entity = null;
            var _loc7_:Entity = null;
            §§push(param1.x - Config.tileWidth * 0.5);
            if(_loc13_)
            {
               §§push(Number(§§pop()));
            }
            var _loc8_:* = §§pop();
            §§push(param1.x + param2 - Config.tileWidth * 0.5);
            if(_loc13_)
            {
               §§push(Number(§§pop()));
            }
            var _loc9_:* = §§pop();
            loop0:
            for each(_loc10_ in _loc4_.GetAllBuildingsAtTheFloor(_loc5_,true))
            {
               while(true)
               {
                  loop2:
                  while(true)
                  {
                     while(true)
                     {
                        loop6:
                        while(true)
                        {
                           loop11:
                           while(true)
                           {
                              §§push(_loc10_.GetX());
                              if(!_loc14_)
                              {
                                 loop12:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       §§push(_loc8_);
                                       if(_loc13_ || Boolean(CorridorManager))
                                       {
                                          var _temp_17:* = §§pop() > §§pop();
                                          §§push(_temp_17);
                                          §§push(_temp_17);
                                          if(!_loc13_)
                                          {
                                             continue loop8;
                                          }
                                          if(!§§pop())
                                          {
                                             break;
                                          }
                                          §§pop();
                                          if(_loc14_ && Boolean(param2))
                                          {
                                             break loop2;
                                          }
                                          §§push(_loc10_.GetX());
                                          if(_loc14_ && Boolean(CorridorManager))
                                          {
                                             break loop12;
                                          }
                                          §§push(_loc9_);
                                          if(_loc14_)
                                          {
                                             break loop11;
                                          }
                                       }
                                       §§push(§§pop() < §§pop());
                                       if(!(_loc14_ && Boolean(CorridorManager)))
                                       {
                                          break;
                                       }
                                       break loop6;
                                    }
                                    if(§§pop())
                                    {
                                       if(_loc10_.GetTemplate().GetFriendlyName() != "Corridor")
                                       {
                                          throw new IllegalOperationError();
                                       }
                                       _loc10_.RemoveFromWorld();
                                       if(_loc14_ && Boolean(param3))
                                       {
                                          break loop3;
                                       }
                                    }
                                    §§push(_loc10_.GetX());
                                    if(_loc13_)
                                    {
                                       break;
                                    }
                                    continue loop3;
                                 }
                              }
                              break loop12;
                           }
                           §§goto(addr020f);
                        }
                        §§goto(addr0210);
                     }
                     loop7:
                     while(true)
                     {
                        while(true)
                        {
                           loop9:
                           while(true)
                           {
                              if(§§pop())
                              {
                                 §§pop();
                                 §§push(_loc6_ == null);
                                 if(!(_loc14_ && Boolean(param1)))
                                 {
                                    var _temp_11:* = §§pop();
                                    while(true)
                                    {
                                       §§push(_temp_11);
                                       §§push(_temp_11);
                                       if(_loc13_)
                                       {
                                          if(!§§pop())
                                          {
                                             §§pop();
                                             §§push(_loc6_.GetX());
                                             if(_loc14_ && Boolean(param3))
                                             {
                                                continue loop3;
                                             }
                                             §§push(_loc10_.GetX());
                                             if(!(_loc14_ && Boolean(param1)))
                                             {
                                                §§push(§§pop() < §§pop());
                                                if(_loc14_ && Boolean(param2))
                                                {
                                                   break loop7;
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr020f);
                                             }
                                          }
                                          addr01dc:
                                          if(§§pop())
                                          {
                                             if(!(_loc14_ && Boolean(CorridorManager)))
                                             {
                                                break loop2;
                                             }
                                             break loop9;
                                          }
                                          §§goto(addr01f4);
                                       }
                                       §§goto(addr021f);
                                    }
                                    §§goto(addr0235);
                                 }
                              }
                              §§goto(addr01dc);
                           }
                           §§goto(addr022a);
                        }
                        §§goto(addr024d);
                     }
                     §§goto(addr0253);
                  }
                  _loc6_ = _loc10_;
                  addr01f4:
                  §§push(_loc10_.GetX());
                  if(!(_loc14_ && Boolean(CorridorManager)))
                  {
                     continue loop3;
                  }
                  §§goto(addr024d);
               }
               loop3:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc9_);
                     if(!_loc14_)
                     {
                        addr0210:
                        var _temp_5:* = §§pop() > §§pop();
                        addr020f:
                        §§push(_temp_5);
                        §§push(_temp_5);
                        if(!(_loc14_ && Boolean(param2)))
                        {
                           addr021f:
                           if(!§§pop())
                           {
                              break;
                           }
                           if(_loc13_)
                           {
                              §§pop();
                              addr022a:
                              §§push(_loc7_ == null);
                              if(!_loc13_)
                              {
                                 break;
                              }
                           }
                           var _temp_7:* = §§pop();
                           §§push(_temp_7);
                           §§push(_temp_7);
                        }
                        addr0235:
                        if(§§pop())
                        {
                           break;
                        }
                        §§pop();
                        if(!(_loc13_ || Boolean(param3)))
                        {
                           break loop3;
                        }
                        §§push(_loc7_.GetX());
                        §§push(_loc10_.GetX());
                     }
                     §§push(§§pop() > §§pop());
                     break;
                  }
                  addr0253:
                  if(§§pop())
                  {
                     break;
                  }
                  continue loop0;
               }
               _loc7_ = _loc10_;
            }
            if(!(_loc14_ && Boolean(param1)))
            {
               while(true)
               {
                  if(_loc6_ != null)
                  {
                     if(!(_loc14_ && Boolean(param3)))
                     {
                        PlaceCorridors(AlignPositionToTile(_loc6_.GetWorldBounds().right),param1.x,param1.y,param3);
                        if(_loc14_)
                        {
                           break;
                        }
                     }
                  }
                  if(_loc7_ != null)
                  {
                     if(_loc13_ || Boolean(param3))
                     {
                        break;
                     }
                  }
               }
               PlaceCorridors(AlignPositionToTile(param1.x + param2),AlignPositionToTile(_loc7_.GetX()),param1.y,param3);
            }
            return;
         }
         addr0060:
         throw new IllegalOperationError();
      }
      
      public static function BuildEntity(param1:HotelGameLogic, param2:Entity) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(_loc3_)
         {
            OnBeforeRoomPlaced(param2.GetPosition(),param2.GetGraphic().GetWidth(),param1);
            if(_loc3_ || Boolean(CorridorManager))
            {
               param1.GetWorld().AddEntity(param2);
            }
         }
      }
      
      public static function DestroyEntity(param1:HotelGameLogic, param2:Entity) : void
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         if(_loc7_)
         {
            param2.RemoveFromWorld();
         }
         §§push(param1.GetWorldQuery().GetRoomBottomFloor(param2));
         if(!_loc8_)
         {
            §§push(int(§§pop()));
         }
         var _loc3_:* = §§pop();
         §§push(param1.GetWorldQuery().GetRoomTopFloor(param2));
         if(!_loc8_)
         {
            §§push(int(§§pop()));
         }
         var _loc4_:* = §§pop();
         var _loc5_:Point = param2.GetPosition().clone();
         §§push(_loc3_);
         if(!(_loc8_ && Boolean(param2)))
         {
            §§push(int(§§pop()));
         }
         var _loc6_:* = §§pop();
         while(_loc6_ <= _loc4_)
         {
            _loc5_.y = param1.GetWorldQuery().GetPositionByFloor(_loc6_);
            if(!(_loc7_ || Boolean(CorridorManager)))
            {
               break;
            }
            OnAfterEntityDeleted(_loc5_,param2.GetGraphic().GetWidth(),param1);
            if(_loc8_)
            {
               break;
            }
            _loc6_++;
            if(_loc8_)
            {
               break;
            }
         }
      }
   }
}

