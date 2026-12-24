pub inline fn alloysqrt(x: f32) f32 {
    const ix: u32 = @bitCast(x);
    const ntr: u32 = ix >> 1;
    const pos: f32 = @bitCast(532647112 + ntr);
    const aux: f32 = @bitCast(3736024371 - ntr);
    const res = pos * pos - x;
    return aux * res + pos;
} //0 and denormals return garbage with this method
