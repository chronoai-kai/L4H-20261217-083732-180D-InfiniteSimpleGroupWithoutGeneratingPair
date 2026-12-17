def mul(q, r):
    a, b, c, d = q
    e, f, g, h = r
    return (a*e-b*f-c*g-d*h, a*f+b*e+c*h-d*g,
            a*g-b*h+c*e+d*f, a*h+b*g-c*f+d*e)


def norm(q):
    return sum(value * value for value in q)


def reduce_matrix(quaternion, prime, root):
    a, b, c, d = quaternion
    return tuple(m % prime for m in (a+root*b, c+root*d, -c+root*d, a-root*b))


l13 = mul((1, -2, -2, -2), (1, -2, -2, -2))
l17 = mul((1, -4, 0, 0), (1, 0, -4, 0))
assert l13 == (-11, -4, -4, -4)
assert l17 == (1, -4, -4, 16)
both = mul(l13, l17)
assert norm(both) == 13**2 * 17**2
for p, root in [(13, 5), (17, 4)]:
    assert root * root % p == p - 1
    matrix = reduce_matrix(both, p, root)
    a, b, c, d = matrix
    assert any(matrix) and (a*d-b*c) % p == 0
    print(f"Prime {p}, reduction {matrix}, Smith valuations (0, 2).")
print(f"Quaternion product: {both}.")
