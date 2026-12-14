Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239276;
	b=XAgNSng3vKHNGRtJvei9ZzHx1g93nv4HNhzCGY20fgO1aEWsnbqQ610zajyTIoZeTNFn
	 pawJ7oSG4bDPjfYodCojxAGyinSs6bhEAw3UL/ap0IE42+4SFOXrno1/5+mfccts46xyJ
	 fu0ZgP424xHR3+/qCiwBlNnn+aOkDXrl8Y0Pnp72tRRSZQ9o7ZxagmNS3W3mOy1PgOo1G
	 qNLg8qSFis8u8aRTDDeAqjdPxECFwgsqdJ+rjCpXP/H8ErhWvjWsHatzYRMteQdiY2VJm
	 q+3DJxAzSRQqB+AaXhQCHhnxqKofy8UXVjJui/wKWKPk11U1VYSAhTO1os/oIrmxlWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239276;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=86iBv2S7b5VAXYPAnvGTRjIgM4APu5PXt+I+hzcoz6Q=;
	b=YVtKU5WfTNflw588AWW9aNrDCol+9LcszqKyLxoyC72yoB/O9UCe9aebhijtkbz2kjZo
	 eNxSh93GMtd/mNtgJ4y8yVSuuiJcM0DTXsE2ERn2Vdv6fhE/PL+IHha155daOXmPnnIp2
	 Y6weGx6VJi5iQvNO8cV1IgWlFBSyptoyfUdgZ7pYZDaOFGio+/qiIb5e+3gpUrJ5J8bzB
	 bxjbdp33pgprDWHjbaOI6dvIjbSb9dFkUy33ncajYUU6HvY0SDMW7//B4b+uxG452oDAr
	 K7H/si/OuQfV3IRtsJhuasVChfXDmK+jMUG0d0UN0Bj4I4wRnNDVcnIJv4HExm5qgXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrOJ9jsu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C7E606BF49;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrOJ9jsu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4E981F0180C;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239276;
	bh=86iBv2S7b5VAXYPAnvGTRjIgM4APu5PXt+I+hzcoz6Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VrOJ9jsu+IJN9lRXNvRhJqB/3UfAd7c/iePGRTTTkAyoziesFOq0IKZclAnWKHatZ
	 zovFHw5SzYXFzalU3QqtIRYXwupSp4lrPW/8byAULcKAWQLd3ZxMh4xAZ0xxJ2DXGP
	 I2K/NJTRzBvnKDTM7VTT1rPHH0Q1SlktqnSVGPCBxgAtzwP34jsVky4MMP1ISrwV+2
	 /L29pO59ptF6oq6E6GygzNzmV4S+6+1pnGqgVR/0nU+uMoBniaMIBZtgkvRma18KoW
	 UZhXmGWWGs2frNx9alzg5FPWRs5BUnV5ahe7WBC215bE2b8vUQZTbRxDFIxyoZEBpk
	 z5LxII+gP3kHw==
Date: Mon, 14 Dec 2026 10:07:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>, 
	Eric Dumazet <edumazet@kernel.org>, Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	linux-parisc@vger.kernel.org
Subject: Re: [PATCH net] net: tulip: fix NULL deref on early open during probe
Message-ID: <20261214-organic-amorphous-echidna-9f1aac@quoll>
References: <20261212034142.2876402-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212034142.2876402-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 11:41:41 +0800, Yuanfu Xie wrote:
> tulip_init_one() registers the net device before it has stored itself in
> the PCI device, and before it has selected the link-change handler:
> 
> 	i = register_netdev(dev);		/* :1693 */
> 	if (i)
> 		return i;
> 
> 	pci_set_drvdata(pdev, dev);		/* :1697 */
> 	...
> 		tp->link_change = ...;		/* :1710-1715 */
> 
> register_netdev() takes RTNL, calls register_netdevice(), which adds the
> device to dev_base_head (net/core/dev.c:11789), and drops RTNL again
> before returning (dev.c:11883).  The probe path itself holds no RTNL, so
> from the moment register_netdev() returns the device is visible to user
> space while the two lines above have not run yet.  Bringing it up needs
> CAP_NET_ADMIN; the probe itself runs when the module is loaded or the
> device is bound.
> 
> Opening it goes through SIOCSIFFLAGS -> devinet_ioctl()
> (net/ipv4/devinet.c:1199 in the v7.3 test kernel) -> dev_change_flags()
> -> netif_change_flags() -> __dev_change_flags() -> __dev_open() ->
> ndo_open, which is tulip_open().  tulip_open() calls tulip_up()
> (tulip_core.c:514) without any state check, and tulip_up() calls
> 
> 	tulip_set_wolopts(tp->pdev, 0);		/* :300 */
> 
> unconditionally.  tulip_set_wolopts() starts with
> dev = pci_get_drvdata(pdev) (:1776), which returns NULL in this window,
> so netdev_priv(dev) evaluates to NULL + offsetof(struct net_device, priv)
> and the following read of tp->flags (:1780) dereferences the resulting
> address.  The thread that opened the interface faults and is killed by
> the Oops:
> 
>  BUG: KASAN: user-memory-access in tulip_set_wolopts+0x2d/0xb0 [tulip]
>  Read of size 4 at addr 00000000000018b8 by task busybox/209
>  Call Trace:
>   <TASK>
>   tulip_set_wolopts+0x2d/0xb0 [tulip]
>   tulip_up+0x106/0x1040 [tulip]
>   tulip_open+0x489/0x4f0 [tulip]
>   __dev_open+0x231/0x460
>   __dev_change_flags+0x2e9/0x390
>   netif_change_flags+0x5e/0xc0
>   dev_change_flags+0x64/0x110
>   devinet_ioctl+0x959/0xbe0
>   __x64_sys_ioctl+0xc6/0x110
>   </TASK>
>  BUG: unable to handle page fault for address: 00000000000018ba
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> 0x18b8 is offsetof(struct net_device, priv) (0xdc0 in this build) plus
> offsetof(struct tulip_private, flags) (0xaf8); 0x18ba is the third byte
> of that int, which is what the generated testb reads.
> 
> Store the driver data and pick the link-change handler before
> register_netdev() instead, so everything the open path touches is in
> place before the device becomes visible.  Both depend only on pdev, dev,
> tp->chip_id and tp->flags, all of which are set earlier in the probe.
> The failure path keeps its behaviour: pci_set_drvdata() cannot fail, the
> link-change selection is a plain assignment, and a failing
> register_netdev() still returns before the device is usable.
> 
> Found by a static analysis of probe() ordering in network drivers.
> 
> Fixes: db6f30078dcb ("tulip: implement wake-on-lan support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/net/ethernet/dec/tulip/tulip_core.c | 18 +++++++++---------
>  1 file changed, 9 insertions(+), 9 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, on the
> guest's tulip PCI device (QEMU -device tulip, 1011:0019), with the
> tulip module built out of tree from unmodified v7.3 sources.  The window
> is a few instructions wide there; a kretprobe held register_netdev() for
> 3 s so that a second CPU could open eth0 inside it, which gave the
> report above in four complete runs out of five (the remaining run was
> cut short after the Oops).  With this patch applied the same setup gave
> no report in 2/2 runs and the interface came up.  The diff is clean
> under checkpatch --strict, and tulip_init_one() is unchanged on master
> b3b75d4f18c4, where this patch applies.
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




