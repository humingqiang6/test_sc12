import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

import { DataListComponent } from './data-list.component';
import { AddItemComponent } from './add-item.component';

@NgModule({
  declarations: [
    DataListComponent,
    AddItemComponent
  ],
  imports: [
    CommonModule,
    FormsModule
  ],
  exports: [
    DataListComponent,
    AddItemComponent
  ]
})
export class MyModuleModule { }