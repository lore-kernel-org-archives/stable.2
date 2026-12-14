Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239285;
	b=qVOA0XalwCTLX4FG0j7xhUxu+pQkKMUAR9kZWhb0FO76YtUIxIWjjIeKgRggdTaQnxbz
	 5QTEjssva8Ef+HGEYQig4DBWsk8YqetJeQYa+fQzd++pEqP99yozhxp4KwGKXQjW5Fm9C
	 BaT66SPdk6+CscpMsBWZCaTNSagQ82yPvCbYgW+CJY+KZke6h6tR2j9BzkhVvw2h8Vi4/
	 CBUfbO3u5SRZvwM7syQ72poE62MgsCDTQvkle6L+DoCuNpX4EfU/DSA14tN0pDh9h27el
	 Rwn+/z2zUaZcoKYE5D8Vdyl9mO+XjzxUvtT7nV3cV5gQwl6vEfBGJmgfM6OeH9vdCwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239285;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xbrHkZoPS5ZR66WgkJ7NJkMHkHNdmauwzDnsMaq8mFI=;
	b=RBa9Ba/aRO1VxpvD5BnG79c21r+1BxCWY6WstJ+5q5Q3uLW2fiAyLjc3l3TfAtb7PQkB
	 bCnLey0pa81M0nVdNiUgdSMIlMPA8u6c2adeBDAoW65FOvee9ovTPf0bTgPNrUyV/azPQ
	 UjlIBK1/N9/fVmAmAcBqwtLch9TD/cepu3gZ/ZnKwGjAan99oGZzlYPYfQN+njQgNYGR7
	 NulBLtCvn90jHH8hWih1rGundj47UAwlrgY7P0dknJU9Jz8+bOMJgIjHcH9xZ5WoYWpBo
	 svZcS9/ZnS+0rbcXnF6psLzkmJT+I1Ip3HYMItadCy0/i65pkRvozxLiwGJntld8LGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5tM2D2I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D171A60A3810;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5tM2D2I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CAD91F01566;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239285;
	bh=xbrHkZoPS5ZR66WgkJ7NJkMHkHNdmauwzDnsMaq8mFI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i5tM2D2IChjosk6CSyJ5JpuU5ex3nlf4GmOo82B1ce7wVmloZ+dvMoRjPccOWy4KB
	 D1Y5berzEU9k0ZZ5hcqCBK7K+QxpZmG051XYgz93ueFnyAsq8Jcue9QMuQNOPqQZ/y
	 XHAvg/zWIcT90CQyjgj3QGALVC4Lm4wSStuCyYarHa0m6gHtzRic6d34/3Pv0iyfaQ
	 I1M538nTvJsNOxxMtb7+ajcVsVFqfE6pVSjQTt3HQmwTQx8rnQq0AhWHSTsNYhRJnb
	 iHmS5tA3HHTM4WePE8KapUgTleLP60mMHHph1dMV1IyDl4uS9hie6CrfHApXBdjKVU
	 mHpHdDZ5b6odQ==
Date: Mon, 14 Dec 2026 10:08:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org, 
	MD Danish Anwar <danishanwar@ti.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	linux-kernel@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jakub Kicinski <kuba@kernel.org>, Roger Quadros <rogerq@kernel.org>, netdev@vger.kernel.org
Subject: Re: [PATCH net] net: ti: icss-iep: fix NULL plat_data dereference in
 the cap_cmp IRQ
Message-ID: <20261214-rugged-primitive-crow-3fe2ae@quoll>
References: <20261211152343.1716509-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211152343.1716509-1-yuanfuxie@stu.pku.edu.cn>


On Fri, 11 Dec 2026 23:23:42 +0800, Yuanfu Xie wrote:
> icss_iep_probe() requests the "iep_cap_cmp" interrupt before it sets
> iep->plat_data from device_get_match_data().  The interrupt is level
> triggered and request_irq() enables it, so if the IEP block has a pending
> compare or capture event, icss_iep_cap_cmp_irq() runs while iep->plat_data
> is still NULL and dereferences it:
> 
>     BUG: KASAN: null-ptr-deref in icss_iep_cap_cmp_irq+0x3e/0x100 [icss_iep]
>     Read of size 4 at addr 000000000000003c by task insmod/79
>     Call Trace:
>      <IRQ>
>      icss_iep_cap_cmp_irq+0x3e/0x100 [icss_iep]
>      __handle_irq_event_percpu+0x115/0x430
>      handle_irq_event+0x59/0xc0
>      handle_fasteoi_irq+0x15f/0x3d0
>      common_interrupt+0x79/0x90
>      </IRQ>
>     BUG: kernel NULL pointer dereference, address: 000000000000003c
>     Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> Assign iep->plat_data before requesting the interrupt.
> 
> Found by static analysis of probe() ordering and validated by injecting
> the interrupt on a QEMU guest with the unmodified driver.
> 
> Fixes: f18ad402cd8b ("net: ti: icss-iep: Enable compare events")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on v7.4-rc6 (292ac9b693fa) with KASAN + lockdep on QEMU, with
> icss_iep built as an out-of-tree module from the tree's unmodified
> source: with a pending compare event and the interrupt delivered while
> probe() runs, the unpatched driver crashes with the KASAN report above in
> 4 of 4 boots; with this change the same interrupt is delivered to the
> handler and no crash occurs in 2 of 2 runs.  Compile-tested with W=1 and
> default options on v7.3 (c03c1a14507d) and v7.4-rc6; checkpatch clean.
> Reproducer available on request.
> 
> ---
>  drivers/net/ethernet/ti/icssg/icss_iep.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




