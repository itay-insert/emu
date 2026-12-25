#pragma once

#include <utility>
#include <cstddef>

template <std::size_t... Is, typename Func>
constexpr void unroll_impl(Func&& f, std::index_sequence<Is...>) {
    (f(std::integral_constant<std::size_t, Is>{}), ...);
}

template <std::size_t N, typename Func>
constexpr void static_for(Func&& f) {
    unroll_impl(
        std::forward<Func>(f),
        std::make_index_sequence<N>{}
    );
}


// static_for Usage:
// N == number of repeats 
// function inside/templates: static_for<N>([](auto i) { code });
// extra args: static_for<N>([&](auto i) { code });
// anything else: static_for<N>(func);