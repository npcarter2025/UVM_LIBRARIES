//-----------------------------------------------------------------------------
// This confidential and proprietary software may be used only as authorized
// by a licensing agreement from Synopsys Inc. In the event of publication,
// the following notice is applicable:
//
// (C) COPYRIGHT 2008 SYNOPSYS INC.  ALL RIGHTS RESERVED
//
// The entire notice above must be reproduced on all authorized copies.
//-----------------------------------------------------------------------------
//
// Description : IEEE P1800 Doubly Linked List
//
//-----------------------------------------------------------------------------

`ifndef __LIST_SVH_
`define __LIST_SVH_

package ieee_Linked_List;

 class Ref_Queue #(parameter type T = int);
  local T q_[$];
	
  function new();
   q_ = {};
  endfunction : new 

  function int unsigned size();
   return(q_.size());
  endfunction : size

  function T at(int unsigned index);
   return(q_[index]);
  endfunction : at

  function void insert(int unsigned position, T value);
   q_.insert(position, value);
  endfunction : insert

  function push_front(T value);
   q_.push_front(value);
  endfunction : push_front
	
  function push_back(T value);
   q_.push_back(value);
  endfunction : push_back
	
  function T pop_front();
   return(q_.pop_front());
  endfunction : pop_front
	
  function T pop_back();
   return(q_.pop_back());
  endfunction : pop_back
	
  function T last();
   return(q_[$]);
  endfunction : last
	
  function void delete(int unsigned position);
   q_.delete(position);
  endfunction : delete
	
  function void clear();
   q_ = {};
  endfunction : clear
  function void get_queue(ref T q[$]);
   q = q_;
  endfunction : get_queue
 endclass : Ref_Queue

 class List_Iterator #(parameter type T = int);
  local int unsigned  list_id_;
  local Ref_Queue#(T) refq_;
  local int unsigned  index_;

  function new(Ref_Queue#(T) refq, input int unsigned index, int unsigned list_id);
   this.refq_    = refq;
   this.list_id_ = list_id;
   index_        = index;
  endfunction : new

  function void next();
   index_ = (index_ >= refq_.size()) ? 0 : index_ + 1;
  endfunction : next
 
  function void prev();
   index_ = (index_ == 0) ? refq_.size : index_ - 1;
  endfunction : prev

  function int neq(List_Iterator#(T) iter);
   return((iter.get_index() != index_) || (iter.get_id() != list_id_));
  endfunction : neq
 
  function int eq(List_Iterator#(T) iter);
   return((iter.get_index() == index_) && (iter.get_id() == list_id_));
  endfunction : eq
 
  function T data();
   if(index_ >= refq_.size())
   begin
    $display("\nError: Iterator beyound end of list in data().");
   end   
   return(refq_.at(index_));
  endfunction : data

  function int unsigned get_id();
   return(list_id_);
  endfunction : get_id

  function int unsigned get_index();
   return(index_);
  endfunction : get_index

  function bit at_end();
   return(index_ == refq_.size());
  endfunction : at_end

  function bit is_valid();
   return(index_ <= refq_.size());
  endfunction : is_valid

 endclass : List_Iterator

 class List#(parameter type T = int);
  local Ref_Queue#(T) refq_;
  protected int unsigned list_id_;
  protected static int unsigned __snps_list_id_ = 0;
 
  function new();
   refq_ = new(); 
   list_id_ = ++__snps_list_id_;
  endfunction : new
 
  function int size();
   return(refq_.size());
  endfunction : size
 
  function int empty();
   return(refq_.size() == 0);
  endfunction : empty
 
  function void push_front(T value);
   refq_.push_front(value);
  endfunction : push_front
 
  function void push_back(T value);
   refq_.push_back(value);
  endfunction : push_back

  function T front();
   if(refq_.size() == 0)
   begin
    $display("\nError: front() called on empty list.");
   end
   return(refq_.at(0));
  endfunction : front
 
  function T back();
   if(refq_.size() == 0)
   begin
    $display("\nError: back() called on empty list.");
   end
   return(refq_.last());
  endfunction : back
 
  function void pop_front();
   if(refq_.size() == 0)
   begin
    $display("\nError: pop_front() called on empty list.");
   end
   else
   begin
    void'(refq_.pop_front());
   end
  endfunction : pop_front

  function T pop_back();
   if(refq_.size() == 0)
   begin
    $display("\nError: pop_back() called on empty list.");
   end
   else
   begin
    void'(refq_.pop_back());
   end
  endfunction : pop_back
 
  function List_Iterator#(T) start();
   List_Iterator#(T) iter = new(this.refq_, 0, this.list_id_);
   return(iter);
  endfunction : start
 
  function List_Iterator#(T) finish();
   List_Iterator#(T) iter = new(this.refq_, refq_.size(), this.list_id_);
   return(iter); 
  endfunction : finish
 
  function void insert(List_Iterator#(T) position, T value);
   int unsigned index;

   index = position.get_index();
   if(position.get_id() != this.list_id_)
   begin
    $display("\nError: Iterator(argument 1) in insert() must point into the caller list.");
    return;
   end
   if(!position.is_valid()) 
   begin
    $display("\nError: Invalid Iterator(argument 1) in insert().");
    return;
   end
   refq_.insert(index, value); 
  endfunction : insert
 
  function void insert_range(List_Iterator#(T) position, first, last);
   List#(T) l;
   List_Iterator#(T) iter;

    if(position.get_id() != this.list_id_)
   begin
    $display("\nError: Iterator(argument 1) in insert_range() must point into the caller list.");
    return;
   end
   if(first.get_id() != last.get_id())
   begin
    $display("\nError: Iterators(arguments 2,3) in insert_range() must point into the same list.");
    return;
   end
   if(!position.is_valid())
   begin
    $display("\nError: Invalid Iterator(argument 1) in insert_range().");
    return;
   end
   if(!first.is_valid() || first.at_end())
   begin
    $display("\nError: Invalid Iterator(argument 2) in insert_range().");
    return;
   end
   if(!last.is_valid())
   begin
    $display("\nError: Invalid Iterator(argument 3) in insert_range().");
    return;
   end
   if(first.get_id() == this.list_id_)
   begin
    l = new();
    l.set(first, last);
    insert_range(position, l.start(), l.finish());
    return;
   end
   while(first.neq(last))
   begin
    insert(position, first.data());
    position.next();
    first.next();
    if(first.at_end() && !last.at_end()) first.next();
   end
  endfunction : insert_range
 
  function void erase(List_Iterator#(T) position);
   if(position.get_id() != this.list_id_)
   begin
    $display("\nError: Iterator(argument) in erase() must point into the caller list.");
    return;
   end
   if(refq_.size() == 0) 
   begin
    $display("\nError: erase() called on empty list.");
    return;
   end
   if(!position.is_valid() || position.at_end()) 
   begin
    $display("\nError: Invalid Iterator(argument) in erase().");
    return;
   end
   refq_.delete(position.get_index()); 
  endfunction : erase
 
  function void erase_range(List_Iterator#(T) first, last);
   if(first.get_id() != this.list_id_)
   begin
    $display("\nError: Iterator(argument 1) in erase_range() must point into the caller list.");
    return;
   end
   if(last.get_id() != this.list_id_)
   begin
    $display("\nError: Iterators(arguments 2) in erase_range() must point into the caller list.");
    return;
   end
   if(refq_.size() == 0)
   begin
    $display("\nError: erase_range() called on empty list.");
    return;
   end
   if(!first.is_valid() || first.at_end()) 
   begin
    $display("\nError: Invalid Iterator(argument 1) in erase_range().");
    return;
   end
   if(!last.is_valid()) 
   begin
    $display("\nError: Invalid Iterator(argument 2) in erase_range().");
    return;
   end

   if(last.get_index() > first.get_index())
   while(first.neq(last))
   begin   
    erase(first);
    last.prev();
   end
   else
   if(last.get_index() < first.get_index())
   begin
    erase_range(first, this.finish());
    erase_range(this.start(), last);
   end
  endfunction : erase_range
 
  function void set(List_Iterator#(T) first, last);
   if(first.get_id() != last.get_id())
   begin
    $display("\nError: Iterators(arguments 2,3) in set() must point into the same list.");
    return;
   end 
   if(!first.is_valid() || first.at_end())
   begin
    $display("\nError: Invalid Iterator(argument 1) in set().");
    return;
   end
   if(!last.is_valid())
   begin
    $display("\nError: Invalid Iterator(argument 2) in set().");
    return;
   end

   if(first.get_id() == this.list_id_)
   begin
    List#(T) l = new();
    l.set(first, last);
    this.set(l.start(), l.finish());
    return;
   end
   this.clear();
   this.insert_range(this.start(), first, last);
  endfunction : set
 
  function void swap(List#(T) lst);
   if(this.size() != lst.size())
    $display("\nError : Unequal sized Lists cannot be swapped.");
   else
   begin
    List#(T) tmp = new();
    tmp.set(start(), finish());
    this.set(lst.start(), lst.finish());
    this.list_id_ = ++__snps_list_id_;
    lst.set(tmp.start(), tmp.finish());
   end
  endfunction : swap
 
  function void clear();
   refq_.clear(); 
  endfunction : clear
 
  function void purge();
   refq_ = null;
   list_id_ = 0;
  endfunction : purge
 
  function void to_queue(ref T q[$]);
   refq_.get_queue(q);
  endfunction : to_queue

 endclass : List
endpackage : ieee_Linked_List 

import ieee_Linked_List::*;

`endif

