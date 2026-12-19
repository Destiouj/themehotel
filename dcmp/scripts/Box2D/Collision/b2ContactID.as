package Box2D.Collision
{
   public class b2ContactID
   {
      
      public var features:Features;
      
      public var _key:uint;
      
      public function b2ContactID()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_)
            {
               this.features = new Features();
               if(_loc1_)
               {
                  break;
               }
            }
            super();
            if(!_loc1_)
            {
               this.features._m_id = this;
            }
            break;
         }
      }
      
      public function Set(param1:b2ContactID) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            this.key = param1._key;
         }
      }
      
      public function Copy() : b2ContactID
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:b2ContactID = new b2ContactID();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.key = this.key;
         }
         return _loc1_;
      }
      
      public function get key() : uint
      {
         return this._key;
      }
      
      public function set key(param1:uint) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop3:
               while(true)
               {
                  loop5:
                  while(true)
                  {
                     loop6:
                     while(true)
                     {
                        loop7:
                        while(true)
                        {
                           loop10:
                           while(true)
                           {
                              loop11:
                              while(true)
                              {
                                 if(!_loc3_)
                                 {
                                    this._key = param1;
                                    if(!(_loc2_ || Boolean(_loc3_)))
                                    {
                                       break loop0;
                                    }
                                    loop12:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          §§push(this.features);
                                          if(_loc2_ || _loc2_)
                                          {
                                             §§push(this._key);
                                             if(!(_loc2_ || Boolean(this)))
                                             {
                                                break loop7;
                                             }
                                             §§push(255);
                                             if(!(_loc2_ || Boolean(_loc3_)))
                                             {
                                                break;
                                             }
                                             §§push(§§pop() & §§pop());
                                             if(!_loc2_)
                                             {
                                                break loop12;
                                             }
                                             §§pop()._referenceEdge = §§pop();
                                             if(_loc3_ && Boolean(this))
                                             {
                                                break loop11;
                                             }
                                             §§push(this.features);
                                             if(!(_loc2_ || Boolean(param1)))
                                             {
                                                break loop10;
                                             }
                                          }
                                          §§push(this._key);
                                          if(!_loc3_)
                                          {
                                             §§push(65280);
                                             if(!(_loc3_ && Boolean(_loc3_)))
                                             {
                                                break;
                                             }
                                             break loop6;
                                          }
                                          break loop7;
                                       }
                                       §§push(§§pop() & §§pop());
                                       §§push(8);
                                       if(_loc3_)
                                       {
                                          break loop5;
                                       }
                                       §§push(§§pop() >> §§pop());
                                       if(_loc3_)
                                       {
                                          break loop3;
                                       }
                                       §§push(255);
                                       if(_loc3_ && Boolean(_loc3_))
                                       {
                                          break loop1;
                                       }
                                       §§pop()._incidentEdge = §§pop() & §§pop();
                                       if(_loc3_)
                                       {
                                          break loop0;
                                       }
                                    }
                                    §§goto(addr00f3);
                                 }
                                 §§push(this.features);
                                 if(!_loc2_)
                                 {
                                    break loop10;
                                 }
                                 §§push(this._key);
                                 if(!_loc3_)
                                 {
                                    break loop7;
                                 }
                                 §§goto(addr0119);
                              }
                              §§goto(addr0146);
                           }
                           §§goto(addr0115);
                        }
                        §§push(16711680);
                        break;
                     }
                     while(true)
                     {
                        while(true)
                        {
                           §§push(§§pop() & §§pop());
                           §§push(16);
                           if(_loc2_ || _loc2_)
                           {
                              break loop5;
                           }
                           §§goto(addr013e);
                        }
                        §§goto(addr013f);
                     }
                     §§goto(addr0142);
                  }
                  addr00f3:
                  §§push(§§pop() >> §§pop());
                  §§push(255);
                  if(_loc2_)
                  {
                     break loop1;
                  }
                  §§goto(addr0142);
               }
               §§goto(addr0143);
            }
            while(true)
            {
               §§push(§§pop() & §§pop());
               if(_loc2_)
               {
                  §§pop()._incidentVertex = §§pop();
                  if(!(_loc3_ && _loc2_))
                  {
                     break loop0;
                  }
                  §§goto(addr0146);
               }
               §§goto(addr013f);
            }
            §§goto(addr0142);
         }
         addr0115:
         addr0119:
         while(true)
         {
            §§push(this.features);
            §§push(this._key & 0xFF000000);
            if(!_loc3_)
            {
               §§push(24);
               if(!(_loc2_ || Boolean(param1)))
               {
                  break;
               }
               §§push(§§pop() >> §§pop());
            }
            addr013f:
            §§push(255);
            break;
         }
         addr0143:
         §§pop()._flip = §§pop() & §§pop();
         addr0146:
         return;
         addr0142:
      }
   }
}

