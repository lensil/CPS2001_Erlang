%%% ----------------------------------------------------------------------------
%%% @author Duncan Paul Attard
%%%
%%% Provides generic utility functions.
%%% ----------------------------------------------------------------------------
-module(util).
-export ([fetch/3, remove/3, store/4, reverse/1]).


%% -----------------------------------------------------------------------------
%% Fetches the first tuple whose Nth element is equal to the value of key from
%% the specified TupleList.
%% fetch(Key, N, TupleList) where:
%%   * Key::term() is the Key that identifies the tuple in TupleList.
%%   * N::integer() is the 1-based index of the tuple element that is to be
%%     compared to the value of Key.
%%   * TupleList::[tuple()] is the list of tuples to be searched.
%% Returns: The first occurrence of the tuple whose Nth element matches the
%%          value of Key, or false if no such tuple exists.
%% -----------------------------------------------------------------------------
fetch(Key, N, TupleList) when is_integer(N), N > 0 ->
  fetch2(Key, N, TupleList).

fetch2(_, _, []) -> % Base case: if the lsit is empty, return false %
  false;
% Check if N is smaller and equal to the tuple size, and if the Nth element is equal to the key %
fetch2(Key, N, [H|_]) when N =< tuple_size(H), element(N, H) == Key -> % Recursive case %
  H; % if the guards don't fail, return the tuple
fetch2(Key, N, [_|T]) ->  
  fetch2(Key, N, T). % if the guards fail, continue searching %

%% -----------------------------------------------------------------------------
%% Removes all tuples whose Nth element is equal to the value of key from the
%% specified TupleList.
%% remove(Key, N, TupleList) where:
%%   * Key::term() is the Key that identifies the tuple in TupleList.
%%   * N::integer() is the 1-based index of the tuple element that is to be
%%     compared to the value of Key.
%%   * TupleList::[tuple()] is the list of tuples to be processed.
%% Returns: A new TupleList that does not contain tuples whose Nth matches the
%%          value of Key, or the original TupleList if no such tuples are
%%          found.
%% -----------------------------------------------------------------------------
remove(Key, N, TupleList) when is_integer(N), N > 0 ->
  remove2(Key, N, TupleList).

remove2(_, _, []) -> % Base case: if the list is empty, return the empty list %
  [];
% Check if N is smaller and equal to the tuple size and if the Nth element is equal to the key %
remove2(Key, N, [H|T]) when N =< tuple_size(H), element(N, H) == Key ->
   remove2(Key, N, T); % Recursive case 1: if the guards don't fail, drop the head and continue searching the tail %
remove2(Key, N, [H|T]) -> 
  [H|remove2(Key, N, T)]. % Recursive case 2: if the guards fail, keep the head and continue searching the tail %

%% -----------------------------------------------------------------------------
%% Replaces all the tuples whose Nth element is equal to the value of Key with
%% the new tuple New from the specified TupleList.
%% store(Key, N, TupleList, New) where:
%%   * Key::term() is the Key that identifies the tuple in TupleList.
%%   * N::integer() is the 1-based index of the tuple element that is to be
%%     compared to the value of Key.
%%   * TupleList::[tuple()] is the list of tuples to be processed.
%%   * New::tuple() is the new tuple to be inserted in place of the old tuple.
%% Returns: A new TupleList wherein all tuples whose Nth element matching the
%%          value of Key are replaced with New. If no such tuples are found,
%%          TupleList is returned with New appended to its tail.
%% -----------------------------------------------------------------------------

store(Key, N, TupleList, New) when is_integer(N), N > 0, is_tuple(New) ->
  store2(Key, N, TupleList, New, false).

store2(_, _, [], New, false) when is_tuple(New) -> % Base case 1: if the list is empty and the key is not found, append the new tuple to the list %
  [New];
store2(_, _, [], _, true) -> % Base case 2: if the list is empty and the key is found, do not append the new tuple %
  [];
% Check N is smaller or equal to the tuple size and if the Nth element is equal to the key %
store2(Key, N, [H|T], New, _) when N =< tuple_size(H), element(N, H) == Key -> 
  [New|store2(Key, N, T, New, true)]; % Recursive case 1: if the guards don't fail, append the new tuple to the list, set the found flag to true and continue searching the tail%
store2(Key, N, [H|T], New, Found)  ->
   [H|store2(Key, N, T, New, Found)]. % Recursive case 2: if the guards fail, keep the head and continue searching the tail %

%% -----------------------------------------------------------------------------
%% Reverses the specified list.
%% reverse(List) where:
%%   * List:list() is the list to be reversed.
%% Returns: A new List with the order of its elements reversed.
%% -----------------------------------------------------------------------------
reverse(List) ->
  reverse2(List, []).

reverse2([], Acc) -> Acc; % Base case: if the list is empty, return the accumulator %
reverse2([H|T], Acc) -> reverse2(T, [H|Acc]). % Recursive case: append the head to the accumulator and continue reversing the tail %