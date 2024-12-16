package HUDMenu_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="HUDMenu_fla.MessageBoxStar_604")]
   public dynamic class MessageBoxStar_604 extends MovieClip
   {
       
      
      public function MessageBoxStar_604()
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
