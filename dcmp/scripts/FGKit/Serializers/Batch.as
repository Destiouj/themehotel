package FGKit.Serializers
{
   import FGKit.Utils;
   import FGKit.World.Entity;
   import flash.geom.Point;
   
   public class Batch
   {
      
      private var m_entity:Entity;
      
      private var m_positions:Array;
      
      public function Batch(param1:Entity)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               this.m_positions = new Array();
               if(_loc3_ && Boolean(this))
               {
                  break;
               }
               super();
               if(_loc3_)
               {
                  break;
               }
            }
            this.m_entity = param1;
            if(_loc2_ || Boolean(param1))
            {
               break;
            }
            §§goto(addr0075);
         }
         this.m_positions.push(param1.GetPosition());
         addr0075:
      }
      
      public function AddEntity(param1:Entity) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(_loc3_))
         {
            this.m_positions.push(param1.GetPosition());
         }
      }
      
      public function GetEntity() : Entity
      {
         return this.m_entity;
      }
      
      public function GetPositionCount() : int
      {
         return this.m_positions.length;
      }
      
      public function GetPositions() : Array
      {
         return this.m_positions;
      }
      
      public function GetPositionAt(param1:int) : Point
      {
         return this.m_positions[param1];
      }
      
      public function AllowsEntity(param1:Entity) : Boolean
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(!_loc4_)
         {
            if(this.m_entity.GetName() != param1.GetName())
            {
               return false;
            }
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  loop6:
                  while(true)
                  {
                     loop7:
                     while(true)
                     {
                        loop8:
                        while(true)
                        {
                           while(true)
                           {
                              §§push(this.m_entity.IsVisible());
                              §§push(param1.IsVisible());
                              if(!_loc4_)
                              {
                                 if(§§pop() != §§pop())
                                 {
                                    return false;
                                 }
                                 loop10:
                                 while(true)
                                 {
                                    §§push(this.m_entity);
                                    if(_loc3_)
                                    {
                                       if(!§§pop().GetScale().equals(param1.GetScale()))
                                       {
                                          return false;
                                       }
                                       §§push(this.m_entity);
                                       if(!_loc3_)
                                       {
                                          break;
                                       }
                                       while(true)
                                       {
                                          §§push(§§pop().GetRotation());
                                          if(_loc3_ || Boolean(_loc2_))
                                          {
                                             §§push(param1.GetRotation());
                                             if(_loc4_ && Boolean(this))
                                             {
                                                break;
                                             }
                                             if(§§pop() != §§pop())
                                             {
                                                return false;
                                             }
                                             §§push(this.m_entity.GetLayer());
                                          }
                                          §§push(param1.GetLayer());
                                          break;
                                       }
                                       if(§§pop() != §§pop())
                                       {
                                          return false;
                                       }
                                       §§push(this.m_entity);
                                       if(_loc4_)
                                       {
                                          break;
                                       }
                                    }
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          if(§§pop().GetTemplate() == param1.GetTemplate())
                                          {
                                             if(!this.m_entity.HasEqualProperties(param1))
                                             {
                                                return false;
                                             }
                                             loop14:
                                             while(true)
                                             {
                                                while(true)
                                                {
                                                   while(true)
                                                   {
                                                      §§push(this.m_entity);
                                                      if(!(_loc4_ && Boolean(param1)))
                                                      {
                                                         break loop10;
                                                      }
                                                      addr01e1:
                                                      §§push(§§pop().GetGraphic());
                                                      if(_loc3_ || Boolean(this))
                                                      {
                                                         break loop14;
                                                      }
                                                      break loop7;
                                                   }
                                                   §§goto(addr01f7);
                                                }
                                             }
                                             §§push(null);
                                             if(_loc3_)
                                             {
                                                addr01f7:
                                                §§push(§§pop() == §§pop());
                                                break loop15;
                                             }
                                             break loop6;
                                          }
                                          §§push(false);
                                          if(!(_loc4_ && Boolean(param1)))
                                          {
                                             return §§pop();
                                          }
                                          break loop15;
                                       }
                                    }
                                    var _temp_7:* = §§pop();
                                    §§push(_temp_7);
                                    §§push(_temp_7);
                                    break loop13;
                                 }
                                 §§push(§§pop().GetGraphic());
                                 if(_loc4_)
                                 {
                                    break loop14;
                                 }
                                 §§push(null);
                                 if(_loc3_)
                                 {
                                    §§push(§§pop() != §§pop());
                                    if(_loc4_ && Boolean(_loc2_))
                                    {
                                       break loop1;
                                    }
                                    var _temp_12:* = §§pop();
                                    §§push(_temp_12);
                                    §§push(_temp_12);
                                    if(_loc3_ || Boolean(this))
                                    {
                                       if(§§pop())
                                       {
                                          §§pop();
                                          §§push(param1.GetGraphic());
                                          if(_loc4_ && Boolean(this))
                                          {
                                             break loop14;
                                          }
                                          §§push(null);
                                          if(_loc4_)
                                          {
                                             break loop6;
                                          }
                                          §§push(§§pop() == §§pop());
                                          if(!_loc3_)
                                          {
                                             break loop12;
                                          }
                                          §§push(!§§pop());
                                          if(!(_loc3_ || Boolean(_loc2_)))
                                          {
                                             break loop15;
                                          }
                                       }
                                       if(§§pop())
                                       {
                                          if(Utils.GetClass(this.m_entity.GetGraphic()) != Utils.GetClass(param1.GetGraphic()))
                                          {
                                             §§goto(addr016c);
                                          }
                                          §§push(this.m_entity.GetGraphic());
                                          if(!(_loc3_ || Boolean(_loc2_)))
                                          {
                                             break loop14;
                                          }
                                          if(§§pop().HasEqualProperties(param1.GetGraphic()))
                                          {
                                             break loop8;
                                          }
                                          if(!(_loc4_ && Boolean(this)))
                                          {
                                             §§push(false);
                                             if(!(_loc4_ && Boolean(param1)))
                                             {
                                                return §§pop();
                                             }
                                             break loop2;
                                          }
                                          §§goto(addr0211);
                                       }
                                       else
                                       {
                                          §§push(this.m_entity);
                                          if(_loc4_ && Boolean(this))
                                          {
                                             break;
                                          }
                                          §§goto(addr01e1);
                                       }
                                    }
                                    addr01ff:
                                    if(!§§pop())
                                    {
                                       if(_loc3_ || Boolean(param1))
                                       {
                                          break loop1;
                                       }
                                       break loop2;
                                    }
                                    §§goto(addr021e);
                                 }
                                 §§goto(addr01f7);
                              }
                              §§goto(addr01ff);
                           }
                           §§goto(addr0228);
                        }
                        §§goto(addr0224);
                     }
                     §§goto(addr0215);
                  }
                  §§goto(addr0216);
               }
               return §§pop();
            }
            §§pop();
            addr0216:
            addr0215:
            addr0211:
            §§push(param1.GetGraphic() != null);
            if(!_loc4_)
            {
               addr021e:
               if(§§pop())
               {
                  return false;
               }
               addr0224:
               addr0228:
               §§push(this.m_entity.GetBehaviourCount());
               if(!(_loc4_ && Boolean(param1)))
               {
                  if(§§pop() != param1.GetBehaviourCount())
                  {
                     §§push(false);
                     break loop2;
                  }
                  §§push(0);
               }
               var _loc2_:* = §§pop();
               loop0:
               for(; _loc2_ < this.m_entity.GetBehaviourCount(); _loc2_++)
               {
                  if(Utils.GetClass(this.m_entity.GetBehaviourAt(_loc2_)) == Utils.GetClass(param1.GetBehaviourAt(_loc2_)))
                  {
                     loop3:
                     while(true)
                     {
                        loop4:
                        while(true)
                        {
                           while(true)
                           {
                              §§push(this.m_entity);
                              if(!_loc4_)
                              {
                                 §§push(_loc2_);
                                 if(!_loc3_)
                                 {
                                    break;
                                 }
                                 §§push(§§pop().GetBehaviourAt(§§pop()));
                                 if(!_loc3_)
                                 {
                                    break loop4;
                                 }
                                 §§push(§§pop().IsActive());
                                 if(!_loc3_)
                                 {
                                    break loop3;
                                 }
                                 if(§§pop() != param1.GetBehaviourAt(_loc2_).IsActive())
                                 {
                                    if(_loc3_)
                                    {
                                       §§push(false);
                                       if(!(_loc4_ && Boolean(_loc2_)))
                                       {
                                          §§goto(addr02ce);
                                       }
                                       break loop3;
                                    }
                                    break loop0;
                                 }
                                 §§push(this.m_entity);
                              }
                              §§push(_loc2_);
                              break;
                           }
                           §§push(§§pop().GetBehaviourAt(§§pop()));
                           break;
                        }
                        if(!§§pop().HasEqualProperties(param1.GetBehaviourAt(_loc2_)))
                        {
                           §§push(false);
                           if(_loc3_ || Boolean(this))
                           {
                              return §§pop();
                           }
                           break;
                        }
                        continue loop0;
                     }
                     return §§pop();
                  }
                  §§push(false);
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     return §§pop();
                  }
                  addr02ce:
                  return §§pop();
               }
               §§push(true);
               break loop3;
            }
            break loop2;
         }
         addr016c:
         return false;
      }
   }
}

