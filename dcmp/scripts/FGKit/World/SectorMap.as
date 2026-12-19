package FGKit.World
{
   import flash.errors.IllegalOperationError;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class SectorMap
   {
      
      private var m_sectorWidth:int;
      
      private var m_sectorHeight:int;
      
      private var m_sectorCountX:int;
      
      private var m_sectorCountY:int;
      
      private var m_tresholdX:Number;
      
      private var m_tresholdY:Number;
      
      private var m_sectors:Vector.<Vector.<Entity>>;
      
      private var m_oversizedEntities:Vector.<Entity>;
      
      public function SectorMap(param1:Number, param2:Number, param3:int, param4:int, param5:Number, param6:Number)
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         while(true)
         {
            if(!(_loc9_ && Boolean(param3)))
            {
               super();
               this.m_sectorWidth = param3;
               this.m_sectorHeight = param4;
               if(_loc9_ && Boolean(param3))
               {
                  break;
               }
            }
            this.m_tresholdX = param5;
            if(_loc8_ || Boolean(param1))
            {
               this.m_tresholdY = param6;
               this.m_sectorCountX = Math.ceil(param1 / this.m_sectorWidth);
               break;
            }
            §§goto(addr0087);
         }
         this.m_sectorCountY = Math.ceil(param2 / this.m_sectorHeight);
         addr0087:
         this.m_sectors = new Vector.<Vector.<Entity>>(this.m_sectorCountX * this.m_sectorCountY);
         var _loc7_:int = 0;
         do
         {
            if(_loc7_ >= this.m_sectors.length)
            {
               if(_loc8_ || Boolean(param2))
               {
                  this.m_oversizedEntities = new Vector.<Entity>();
               }
               break;
            }
            this.m_sectors[_loc7_] = new Vector.<Entity>();
            if(_loc9_ && Boolean(param3))
            {
               break;
            }
            _loc7_++;
         }
         while(_loc8_);
      }
      
      private function GetSector(param1:int, param2:int) : Vector.<Entity>
      {
         return this.m_sectors[param1 + param2 * this.m_sectorCountX];
      }
      
      private function GetSectorX(param1:Number) : int
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:* = int(int(param1) / this.m_sectorWidth);
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               if(_loc3_ || Boolean(this))
               {
                  while(true)
                  {
                     §§push(_loc2_);
                     if(!(_loc4_ && _loc3_))
                     {
                        §§push(0);
                        if(!_loc3_)
                        {
                           break;
                        }
                        while(true)
                        {
                           if(§§pop() < §§pop())
                           {
                              if(_loc3_)
                              {
                                 §§push(0);
                                 if(!(_loc3_ || Boolean(_loc2_)))
                                 {
                                    break;
                                 }
                                 _loc2_ = §§pop();
                                 if(!(_loc3_ || Boolean(param1)))
                                 {
                                    break loop0;
                                 }
                              }
                           }
                           §§push(_loc2_);
                           if(_loc3_)
                           {
                              break;
                           }
                           break loop1;
                        }
                     }
                     §§push(this.m_sectorCountX);
                     break;
                  }
                  if(§§pop() < §§pop())
                  {
                     break loop0;
                  }
                  if(!_loc3_)
                  {
                     break loop0;
                  }
               }
               §§push(this.m_sectorCountX);
               if(_loc4_)
               {
                  break;
               }
               §§push(int(§§pop() - 1));
               if(!_loc4_)
               {
                  break;
               }
               §§goto(addr00a9);
            }
            _loc2_ = §§pop();
            break;
         }
         addr00a9:
         return _loc2_;
      }
      
      private function GetSectorY(param1:Number) : int
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:* = int(int(param1) / this.m_sectorHeight);
         loop0:
         while(true)
         {
            if(_loc4_)
            {
               §§push(_loc2_);
               if(_loc4_ || Boolean(_loc2_))
               {
                  loop1:
                  while(true)
                  {
                     loop2:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(0);
                           if(!(_loc3_ && Boolean(this)))
                           {
                              if(§§pop() < §§pop())
                              {
                                 if(_loc3_ && Boolean(_loc2_))
                                 {
                                    break;
                                 }
                                 §§push(0);
                                 if(_loc3_ && Boolean(_loc2_))
                                 {
                                    break loop0;
                                 }
                                 _loc2_ = §§pop();
                                 if(_loc3_ && Boolean(_loc2_))
                                 {
                                    break loop2;
                                 }
                              }
                              §§push(_loc2_);
                              if(_loc3_ && Boolean(param1))
                              {
                                 break loop1;
                              }
                              §§push(this.m_sectorCountY);
                           }
                           if(§§pop() >= §§pop())
                           {
                              if(!_loc3_)
                              {
                                 break;
                              }
                           }
                           break loop2;
                        }
                        §§push(this.m_sectorCountY);
                        if(_loc4_)
                        {
                           §§push(int(§§pop() - 1));
                           if(_loc4_ || _loc3_)
                           {
                              break loop1;
                           }
                           break loop0;
                        }
                        break loop1;
                     }
                  }
                  _loc2_ = §§pop();
                  break loop2;
               }
               break;
            }
            break loop2;
         }
         return §§pop();
      }
      
      private function IsEntityFitsSector(param1:int, param2:int, param3:Entity) : Boolean
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         var _loc4_:Rectangle = param3.GetWorldBounds();
         §§push(param1);
         if(!(_loc9_ && Boolean(param3)))
         {
            §§push(int(§§pop() * this.m_sectorWidth));
         }
         var _loc5_:* = §§pop();
         §§push(param2);
         if(_loc8_ || Boolean(param2))
         {
            §§push(int(§§pop() * this.m_sectorHeight));
         }
         var _loc6_:* = §§pop();
         loop0:
         while(true)
         {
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
                        if(_loc8_ || Boolean(param3))
                        {
                           §§push(_loc4_.x >= _loc5_ - this.m_tresholdX);
                           if(!(_loc8_ || Boolean(param2)))
                           {
                              break;
                           }
                           var _temp_9:* = §§pop();
                           §§push(_temp_9);
                           §§push(_temp_9);
                           if(_loc9_ && Boolean(param2))
                           {
                              break loop2;
                           }
                           while(true)
                           {
                              if(§§pop())
                              {
                                 §§pop();
                                 if(!_loc8_)
                                 {
                                    break;
                                 }
                                 §§push(_loc4_.x + _loc4_.width < _loc5_ + this.m_sectorWidth + this.m_tresholdX);
                                 if(_loc9_)
                                 {
                                    break loop4;
                                 }
                              }
                              var _temp_11:* = §§pop();
                              §§push(_temp_11);
                              §§push(_temp_11);
                              if(!_loc9_)
                              {
                                 if(§§pop())
                                 {
                                    §§pop();
                                    if(_loc8_ || Boolean(param3))
                                    {
                                       break;
                                    }
                                    break loop0;
                                 }
                                 break loop1;
                              }
                              break loop2;
                           }
                        }
                        §§push(_loc4_.y >= _loc6_ - this.m_tresholdY);
                        break loop1;
                     }
                     §§goto(addr012b);
                  }
                  §§goto(addr00f7);
               }
               §§goto(addr012c);
            }
            var _temp_6:* = §§pop();
            §§push(_temp_6);
            §§push(_temp_6);
            if(_loc9_ && Boolean(param2))
            {
               break loop2;
            }
            while(true)
            {
               if(§§pop())
               {
                  if(_loc8_)
                  {
                     addr00f7:
                     §§pop();
                     break loop0;
                  }
                  break;
               }
               §§goto(addr012a);
            }
            §§goto(addr012b);
         }
         addr012b:
         addr012c:
         §§push(_loc4_.y + _loc4_.height < _loc6_ + this.m_sectorHeight + this.m_tresholdY);
         if(!(_loc9_ && Boolean(param3)))
         {
            addr012a:
            §§push(Boolean(§§pop()));
         }
         var _temp_5:* = §§pop();
         return §§pop();
      }
      
      public function AddEntity(param1:Entity) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         §§push(this.GetSectorX(param1.GetX()));
         if(_loc6_)
         {
            §§push(int(§§pop()));
         }
         var _loc2_:* = §§pop();
         §§push(this.GetSectorY(param1.GetY()));
         if(!_loc5_)
         {
            §§push(int(§§pop()));
         }
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!(_loc5_ && Boolean(this)))
            {
               if(!this.IsEntityFitsSector(_loc2_,_loc3_,param1))
               {
                  §§push(this.m_oversizedEntities);
                  break;
               }
            }
            §§push(this.GetSector(_loc2_,_loc3_));
            break;
         }
         var _loc4_:Vector.<Entity> = §§pop();
         _loc4_.push(param1);
      }
      
      private function RemoveEntityFromV(param1:Vector.<Entity>, param2:Entity) : Boolean
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc3_:int = param1.indexOf(param2);
         while(true)
         {
            if(!_loc5_)
            {
               if(_loc3_ >= 0)
               {
                  if(!_loc5_)
                  {
                     param1.splice(_loc3_,1);
                     if(_loc5_ && Boolean(param1))
                     {
                        addr006e:
                        §§push(false);
                        break;
                     }
                  }
                  §§push(true);
                  if(!(_loc5_ && Boolean(this)))
                  {
                     return §§pop();
                  }
                  break;
               }
            }
            §§goto(addr006e);
         }
         return §§pop();
      }
      
      public function RemoveEntity(param1:Entity) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         §§push(this.GetSectorX(param1.GetX()));
         if(_loc6_ || Boolean(_loc2_))
         {
            §§push(int(§§pop()));
         }
         var _loc2_:* = §§pop();
         §§push(this.GetSectorY(param1.GetY()));
         if(_loc6_)
         {
            §§push(int(§§pop()));
         }
         var _loc3_:* = §§pop();
         var _loc4_:Vector.<Entity> = this.GetSector(_loc2_,_loc3_);
         if(_loc6_)
         {
            loop0:
            while(true)
            {
               while(true)
               {
                  §§push(this.RemoveEntityFromV(_loc4_,param1));
                  if(_loc6_)
                  {
                     if(§§pop())
                     {
                        break;
                     }
                     if(!(_loc6_ || Boolean(param1)))
                     {
                        break loop0;
                     }
                     §§push(this.RemoveEntityFromV(this.m_oversizedEntities,param1));
                  }
                  if(!§§pop())
                  {
                     if(_loc6_ || Boolean(_loc3_))
                     {
                        break loop0;
                     }
                  }
                  break;
               }
               return;
            }
         }
         break loop0;
      }
      
      public function MoveEntity(param1:Point, param2:Entity) : void
      {
         §§push(false);
         var _loc9_:Boolean = true;
         var _loc10_:* = §§pop();
         §§push(this.GetSectorX(param1.x));
         if(!_loc10_)
         {
            §§push(int(§§pop()));
         }
         var _loc3_:* = §§pop();
         §§push(this.GetSectorY(param1.y));
         if(!_loc10_)
         {
            §§push(int(§§pop()));
         }
         var _loc4_:* = §§pop();
         var _loc5_:Vector.<Entity> = this.GetSector(_loc3_,_loc4_);
         if(_loc5_.indexOf(param2) < 0)
         {
            _loc5_ = this.m_oversizedEntities;
         }
         §§push(this.GetSectorX(param2.GetX()));
         if(!(_loc10_ && Boolean(this)))
         {
            §§push(int(§§pop()));
         }
         var _loc6_:* = §§pop();
         §§push(this.GetSectorY(param2.GetY()));
         if(_loc9_)
         {
            §§push(int(§§pop()));
         }
         var _loc7_:* = §§pop();
         while(true)
         {
            if(_loc9_ || Boolean(this))
            {
               if(!this.IsEntityFitsSector(_loc6_,_loc7_,param2))
               {
                  §§push(this.m_oversizedEntities);
                  break;
               }
            }
            §§push(this.GetSector(_loc6_,_loc7_));
            break;
         }
         var _loc8_:Vector.<Entity> = §§pop();
         if(_loc9_ || Boolean(param1))
         {
            if(_loc5_ != _loc8_)
            {
               if(!_loc10_)
               {
                  if(!this.RemoveEntityFromV(_loc5_,param2))
                  {
                     if(_loc9_ || Boolean(param1))
                     {
                        throw new IllegalOperationError("Entity movement invalid");
                     }
                  }
                  else
                  {
                     _loc8_.push(param2);
                  }
               }
            }
         }
      }
      
      public function GetEntitiesInRect(param1:Rectangle, param2:int, param3:int) : Array
      {
         var _temp_1:* = true;
         var _loc23_:Boolean = false;
         var _loc24_:Boolean = _temp_1;
         var _loc13_:* = 0;
         var _loc14_:Vector.<Entity> = null;
         var _loc15_:* = 0;
         var _loc16_:* = 0;
         var _loc17_:Entity = null;
         var _loc18_:int = 0;
         var _loc19_:Rectangle = null;
         var _loc20_:Entity = null;
         var _loc21_:int = 0;
         var _loc22_:Rectangle = null;
         var _loc4_:Array = new Array();
         §§push(this);
         §§push(param1.x - this.m_tresholdX);
         if(!(_loc23_ && Boolean(this)))
         {
            §§push(§§pop() - 1);
         }
         §§push(§§pop().GetSectorX(§§pop()));
         if(_loc24_ || Boolean(param3))
         {
            §§push(int(§§pop()));
         }
         var _loc5_:* = §§pop();
         §§push(this.GetSectorX(param1.x + param1.width + this.m_tresholdX + 1));
         if(!(_loc23_ && Boolean(param2)))
         {
            §§push(int(§§pop()));
         }
         var _loc6_:* = §§pop();
         §§push(this);
         §§push(param1.y - this.m_tresholdY);
         if(_loc24_ || Boolean(this))
         {
            §§push(§§pop() - 1);
         }
         §§push(§§pop().GetSectorY(§§pop()));
         if(!_loc23_)
         {
            §§push(int(§§pop()));
         }
         var _loc7_:* = §§pop();
         §§push(this.GetSectorY(param1.y + param1.height + this.m_tresholdY + 1));
         if(_loc24_ || Boolean(param3))
         {
            §§push(int(§§pop()));
         }
         var _loc8_:* = §§pop();
         §§push(this.m_sectorCountX);
         if(!_loc23_)
         {
            §§push(int(§§pop() * _loc7_));
         }
         var _loc9_:* = §§pop();
         §§push(_loc7_);
         if(!_loc23_)
         {
            §§push(int(§§pop()));
         }
         var _loc10_:* = §§pop();
         while(true)
         {
            §§push(_loc10_);
            if(!_loc24_)
            {
               var _loc11_:* = §§pop();
               var _loc12_:int = 0;
               if(_loc24_ || Boolean(param2))
               {
                  loop4:
                  while(_loc12_ < _loc11_)
                  {
                     _loc20_ = this.m_oversizedEntities[_loc12_];
                     _loc21_ = _loc20_.m_layer;
                     _loc22_ = _loc20_.GetWorldBounds();
                     loop10:
                     while(true)
                     {
                        while(true)
                        {
                           loop12:
                           while(true)
                           {
                              while(true)
                              {
                                 §§push(_loc21_);
                                 if(_loc24_ || Boolean(param1))
                                 {
                                    §§push(param2);
                                    if(_loc23_ && Boolean(param3))
                                    {
                                       break;
                                    }
                                    var _temp_38:* = §§pop() >= §§pop();
                                    §§push(_temp_38);
                                    §§push(_temp_38);
                                    if(!_loc24_)
                                    {
                                       break loop12;
                                    }
                                    if(!§§pop())
                                    {
                                       continue loop13;
                                    }
                                    §§pop();
                                    if(!(_loc24_ || Boolean(this)))
                                    {
                                       break loop10;
                                    }
                                    §§push(_loc21_);
                                 }
                                 §§push(param3);
                                 break;
                              }
                              §§push(§§pop() <= §§pop());
                              continue loop13;
                           }
                           if(§§pop())
                           {
                              §§pop();
                              §§push(_loc22_.y + _loc22_.height >= param1.y);
                           }
                           var _temp_36:* = §§pop();
                           §§goto(addr03e0);
                        }
                        var _temp_28:* = §§pop();
                        loop13:
                        while(true)
                        {
                           while(true)
                           {
                              §§push(_temp_28);
                              §§push(_temp_28);
                              if(_loc24_)
                              {
                                 if(§§pop())
                                 {
                                    §§pop();
                                    if(!(_loc24_ || Boolean(param2)))
                                    {
                                       break;
                                    }
                                    §§push(_loc22_.x + _loc22_.width >= param1.x);
                                    if(!_loc24_)
                                    {
                                       break loop13;
                                    }
                                 }
                                 var _temp_30:* = §§pop();
                                 §§push(_temp_30);
                                 §§push(_temp_30);
                                 if(_loc23_ && Boolean(param1))
                                 {
                                    break loop12;
                                 }
                                 if(§§pop())
                                 {
                                    if(_loc23_ && Boolean(param1))
                                    {
                                       break loop13;
                                    }
                                    §§pop();
                                    §§push(_loc22_.x <= param1.x + param1.width);
                                    if(_loc23_ && Boolean(param3))
                                    {
                                       break loop13;
                                    }
                                 }
                                 var _temp_34:* = §§pop();
                                 §§push(_temp_34);
                                 §§push(_temp_34);
                                 if(!(_loc23_ && Boolean(param1)))
                                 {
                                    break loop12;
                                 }
                              }
                              addr03e0:
                              if(§§pop())
                              {
                                 break loop13;
                              }
                              addr03f1:
                              if(!§§pop())
                              {
                                 break loop10;
                              }
                              if(!_loc23_)
                              {
                                 _loc4_.push(_loc20_);
                                 break loop10;
                              }
                              continue loop4;
                           }
                           §§goto(addr03f1);
                        }
                        §§pop();
                        break loop14;
                     }
                     _loc12_++;
                  }
               }
            }
            §§goto(addr02e0);
         }
         addr02e0:
         §§push(_loc8_);
         loop1:
         while(true)
         {
            if(§§pop() > §§pop())
            {
               break loop0;
            }
            §§push(int(_loc5_));
            if(!_loc24_)
            {
               break;
            }
            _loc13_ = §§pop();
            loop5:
            while(true)
            {
               loop6:
               while(true)
               {
                  if(_loc24_)
                  {
                     loop2:
                     while(true)
                     {
                        §§push(_loc13_);
                        if(_loc23_)
                        {
                           break loop6;
                        }
                        §§push(_loc6_);
                        if(!_loc24_)
                        {
                           break;
                        }
                        if(§§pop() <= §§pop())
                        {
                           loop7:
                           while(true)
                           {
                              _loc14_ = this.m_sectors[_loc9_ + _loc13_];
                              §§push(int(_loc14_.length));
                              if(_loc24_)
                              {
                                 _loc15_ = §§pop();
                                 loop8:
                                 while(true)
                                 {
                                    if(!_loc23_)
                                    {
                                       §§push(0);
                                       if(_loc23_)
                                       {
                                          break;
                                       }
                                       _loc16_ = §§pop();
                                       if(_loc23_ && Boolean(param3))
                                       {
                                          break loop7;
                                       }
                                    }
                                    addr0159:
                                    while(true)
                                    {
                                       §§push(_loc16_);
                                       break loop8;
                                    }
                                    §§goto(addr0159);
                                    addr026b:
                                 }
                              }
                              if(§§pop() < _loc15_)
                              {
                                 _loc17_ = _loc14_[_loc16_];
                                 _loc18_ = _loc17_.m_layer;
                                 _loc19_ = _loc17_.GetWorldBounds();
                                 if(!_loc23_)
                                 {
                                    §§push(_loc18_);
                                    if(!(_loc23_ && Boolean(this)))
                                    {
                                       while(true)
                                       {
                                          §§push(param2);
                                          if(!_loc23_)
                                          {
                                             §§push(§§pop() >= §§pop());
                                             if(!(_loc23_ && Boolean(param2)))
                                             {
                                                var _temp_14:* = §§pop();
                                                §§push(_temp_14);
                                                §§push(_temp_14);
                                                if(!(_loc23_ && Boolean(this)))
                                                {
                                                   if(§§pop())
                                                   {
                                                      §§pop();
                                                      if(!_loc23_)
                                                      {
                                                         addr01c4:
                                                         var _temp_16:* = _loc18_ <= param3;
                                                         addr01c3:
                                                         addr01c2:
                                                         §§push(_temp_16);
                                                         §§push(_temp_16);
                                                         if(!(_loc23_ && Boolean(this)))
                                                         {
                                                            if(§§pop())
                                                            {
                                                               if(_loc24_)
                                                               {
                                                                  §§pop();
                                                                  addr01eb:
                                                                  var _temp_18:* = _loc19_.x + _loc19_.width >= param1.x;
                                                                  §§push(_temp_18);
                                                                  §§push(_temp_18);
                                                                  if(!(_loc23_ && Boolean(this)))
                                                                  {
                                                                     addr0206:
                                                                     if(§§pop())
                                                                     {
                                                                        §§pop();
                                                                        if(!(_loc23_ && Boolean(param1)))
                                                                        {
                                                                           addr0225:
                                                                           var _temp_21:* = _loc19_.x <= param1.x + param1.width;
                                                                           addr0247:
                                                                           addr0258:
                                                                           §§push(_temp_21);
                                                                           §§push(_temp_21);
                                                                           if(!(_loc23_ && Boolean(param1)))
                                                                           {
                                                                              addr0234:
                                                                              if(§§pop())
                                                                              {
                                                                                 §§pop();
                                                                                 §§push(_loc19_.y + _loc19_.height >= param1.y);
                                                                              }
                                                                              var _temp_23:* = §§pop();
                                                                              §§push(_temp_23);
                                                                              §§push(_temp_23);
                                                                           }
                                                                           if(§§pop())
                                                                           {
                                                                              §§pop();
                                                                              addr024c:
                                                                              §§push(_loc19_.y <= param1.y + param1.height);
                                                                           }
                                                                           if(§§pop())
                                                                           {
                                                                              addr025c:
                                                                              _loc4_.push(_loc17_);
                                                                              if(_loc24_)
                                                                              {
                                                                                 addr0269:
                                                                                 _loc16_++;
                                                                              }
                                                                              §§goto(addr026b);
                                                                           }
                                                                           §§goto(addr0269);
                                                                        }
                                                                        §§goto(addr024c);
                                                                     }
                                                                     §§goto(addr0225);
                                                                  }
                                                                  §§goto(addr0247);
                                                               }
                                                               §§goto(addr0258);
                                                            }
                                                            §§goto(addr01eb);
                                                         }
                                                         §§goto(addr0206);
                                                      }
                                                      §§goto(addr024c);
                                                   }
                                                   §§goto(addr01c4);
                                                }
                                                §§goto(addr0234);
                                             }
                                             §§goto(addr0258);
                                          }
                                          §§goto(addr01c3);
                                       }
                                       addr0273:
                                       if(_loc24_)
                                       {
                                          break;
                                       }
                                       continue loop2;
                                    }
                                    §§goto(addr01c2);
                                 }
                                 §§goto(addr025c);
                              }
                              §§goto(addr0273);
                           }
                           _loc13_++;
                           continue;
                        }
                        if(_loc23_ && Boolean(param3))
                        {
                           break loop5;
                        }
                     }
                     continue loop1;
                  }
                  §§push(_loc9_);
                  §§push(this.m_sectorCountX);
                  if(_loc24_ || Boolean(param1))
                  {
                     §§push(int(§§pop() + §§pop()));
                     break loop1;
                  }
                  continue loop1;
               }
            }
            _loc10_++;
            if(!(_loc24_ || Boolean(param2)))
            {
               break loop0;
            }
            continue loop0;
         }
         _loc9_ = §§pop();
         if(!_loc23_)
         {
            break loop5;
         }
         int(this.m_oversizedEntities.length);
         continue loop0;
         return _loc4_;
      }
   }
}

