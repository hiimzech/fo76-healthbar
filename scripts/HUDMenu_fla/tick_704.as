package HUDMenu_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="HUDMenu_fla.tick_704")]
   public dynamic class tick_704 extends MovieClip
   {
       
      
      public function tick_704()
      {
         super();
         addFrameScript(0,this.frame1,41,this.frame42);
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame42() : *
      {
         gotoAndPlay("Pulse");
      }
   }
}
