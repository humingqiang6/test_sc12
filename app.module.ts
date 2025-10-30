import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { DateFormatPipe } from './date-format.pipe';
import { AppComponent } from './app.component';

@NgModule({
  declarations: [
    AppComponent,
    DateFormatPipe
  ],
  imports: [
    BrowserModule
  ],
  providers: [],
  bootstrap: [AppComponent]
})
export class AppModule { }