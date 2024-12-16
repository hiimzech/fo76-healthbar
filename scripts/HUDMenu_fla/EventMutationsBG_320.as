package HUDMenu_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="HUDMenu_fla.EventMutationsBG_320")]
   public dynamic class EventMutationsBG_320 extends MovieClip
   {
       
      
      public var MutationType_mc:MovieClip;
      
      public function EventMutationsBG_320()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         stop();
      }
   }
}
