Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239283;
	b=d8eadJS7h58ILQmA6UgXh61Ofq6BupvDfBxudFZhIOEfUS2tQaj2TAvjFr/6rkZu/NLN
	 OQC6CZ55p2PIwA4KkjlKOrVWei3gdQZLazTTQl73QvMFyZ7Aogxi8DfK2KKjhgeGJZCdM
	 Xg/NwKmhkkX36nCoXi5IusPRpe4Ujd+R5S5tDnNFPwyZN9PP9rJQbA0rYWluetZfkOlxC
	 Hga9YUTl0RakimzrxbQUk/fdRfqdZTDN55zCKnqDuqw17vVXrom/gvSbjetqOEjc84BnM
	 nG4U2HkAS14EM0BFEUKcpTk/mr2euPFAxd4B46HpcE1HyQlK7Y5RT59e2pivLC6fziA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239283;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+HcOzHWKAXD29XFIKx7JP8fyqTjKyu5Em8d8mPggAqU=;
	b=Kt4GKySES1IdLF8iSXoBe26w8sEOTLqwN9Mm9XOCVYlQUZNRfWlhQSOeLSnvHH1JWNRQ
	 /sO8mY+QmkNA2Tt1Kr4Oo9iCukOYGSd33D9shILVa0OC18aICfw+tDI/kErYAlV0pJkxK
	 CXZ6/0Fl9+fz3z8VvRrQl/XvnyOWTIP1qlnBdenVPa+QtU+j34hBB1hrZG/NriNHUiWd9
	 nityc11gJfmkQCTbq7YOQ/+IrZnmjF8KgC21E/l+qU2v5mGRq6ccJ7Xc1tnhT5cWorBvu
	 AGAIqBX9G2MMFLuXbrhETD7F94av0tkLdqr29ijkp2x/1lcrF0rfSpO4s4pnAd+Lc6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbfazFNi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90ADC6072CA7;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbfazFNi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C409D1F02839;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239283;
	bh=+HcOzHWKAXD29XFIKx7JP8fyqTjKyu5Em8d8mPggAqU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BbfazFNi70K/NGg3lkLfN40B62PrZPN+/5wqEAtCfFSKxUkxcR/v5jqklGRGPZLB1
	 /i/PfzDRW+8xQ3jmZhn+5/jNFFCw1mAVEHOQKOS8AdhVuLjfPbDKxJ+7fOFycEeC1O
	 sdCjlsIC2GkXeZqpTQKbRgyFF8TWbQfpovLfyHieIbEeuZStVp4nfNQAdQ8Aa+qAeV
	 2iXu5qlLwxpf8njKiX32wQznoDp3HnKRwoz8fDdUlKJFfCde0giJBR3qV3KAe4hPwx
	 a10nkIeL4vDiZ9ibd6kc3C8oHO8CBbTAb4meZnD83ioQvfp5MGM7DETnBppH5whXKb
	 pcXLewS0Bt8Eg==
Date: Mon, 14 Dec 2026 10:08:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Paolo Abeni <pabeni@redhat.com>, 
	Steen Hegelund <Steen.Hegelund@microchip.com>, netdev@vger.kernel.org, 
	Daniel Machon <daniel.machon@microchip.com>, linux-kernel@vger.kernel.org, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, UNGLinuxDriver@microchip.com, 
	Quentin Freimanis <quentin@q-lab.dev>, linux-arm-kernel@lists.infradead.org, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, stable@vger.kernel.org, 
	"David S . Miller" <davem@davemloft.net>
Subject: Re: [PATCH net] net: sparx5: set up the injection timer before
 register_netdev()
Message-ID: <20261214-groovy-bumblebee-of-bloom-0e4861@quoll>
References: <20261212044129.2936026-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212044129.2936026-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 12:41:29 +0800, Yuanfu Xie wrote:
> sparx5_register_netdevs() publishes each port netdev with
> register_netdev() and only then calls sparx5_port_inj_timer_setup(),
> which runs hrtimer_setup() on port->inj_timer.  register_netdev()
> releases the rtnl mutex before returning, so once it has returned the
> netdev is visible and the port can be brought up and used from
> userspace while the hrtimer is still all zero: port->inj_timer comes
> from the zeroed netdev private area and nothing else initializes it.
> 
> In that window, a transmit that fills the injection queue hits the
> QS_INJ_STATUS watermark in sparx5_inject() and calls
> hrtimer_start() on the uninitialized timer
> (drivers/net/ethernet/microchip/sparx5/sparx5_packet.c:223).  On a
> kernel without CONFIG_DEBUG_OBJECTS_TIMERS this dereferences the NULL
> timer->base in hrtimer_start_range_ns() and oopses; with debugobjects
> enabled it reports "ODEBUG: assert_init not available ... object type:
> hrtimer hint: 0x0" and fixes the object up with a stub timer.  The
> watermark path is only taken with manual injection (fdma_irq <= 0,
> e.g. no "fdma" interrupt in the device tree).
> 
> Trace from a v7.3 QEMU guest with CONFIG_DEBUG_OBJECTS_TIMERS=y,
> running the unmodified sparx5 driver as an out-of-tree module: a
> kretprobe held the probe for 2 s right after register_netdev() while
> a packet generator drove the xmit path during the hold, and the
> following appeared in 3/3 runs:
> 
>  ODEBUG: assert_init not available (active state 0) object: ...
>  WARNING: lib/debugobjects.c:629 at debug_print_object+0xd1/0x120, CPU#1: kworker/1:2/58
>  Call Trace:
>   <TASK>
>   debug_object_assert_init+0x1c2/0x250
>   hrtimer_start_range_ns+0x34/0x110
>   sparx5_port_xmit_impl+0x681/0x6e0 [sparx5_switch]
>   dev_hard_start_xmit+0xd5/0x3a0
>   sch_direct_xmit+0x182/0x420
>   </TASK>
> 
> Move sparx5_port_inj_timer_setup() in front of register_netdev().  The
> setup only takes the timer address and a static callback, so it does
> not depend on anything register_netdev() does; the failure path is
> unchanged because a timer that has not been started needs no
> cancellation.
> 
> Found by a static analysis of probe() ordering in network drivers.
> 
> Fixes: f3cad2611a77 ("net: sparx5: add hostmode with phylink support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/net/ethernet/microchip/sparx5/sparx5_netdev.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN, lockdep and
> CONFIG_DEBUG_OBJECTS_TIMERS=y, with the sparx5 driver built from the
> unmodified source as an out-of-tree module, bound to a test platform
> device with a hand-built device node and stubbed memory-mapped
> registers.  A kretprobe held the probe for 2 s right after
> register_netdev() and a packet generator drove the xmit path during
> the hold: the ODEBUG report and the WARNING above appeared in 3/3
> runs.  With this patch applied the same test gave no report in 1/1 run
> and the injection timer was only started after being set up.  The
> natural window without the kretprobe hold was not attempted.
> checkpatch --strict is clean apart from a false-positive unknown
> commit id warning for the Fixes: tag.  The order is the same on master
> b3b75d4f18c4, where the patch applies.
> 
> A reproducer is available privately on request.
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




