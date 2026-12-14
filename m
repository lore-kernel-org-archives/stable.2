Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239276;
	b=UXLYnaQ7EtniemhM/8syvLaCg0lutD971BhonO5IhMu17quxuHjIoZrBCiJDnsofWy3/
	 cKp67rz16Na5GLJyOPWnhPi8yZFQ6SjIPYhCQ71RIjq52DxtvKaTet4jFrrcvzFg3/mZI
	 0J6ZS9S9uNOS4tSwkQwsGxd8++TB9gA2Mpkv27sbAEW/f7p6iWmQWz6Tn7crLd1Bd3eX/
	 X5GB6M5mV7F2TSWqJ/uG9H4gbhW+W+XycnHcASggIDlfoanJB1XLTj8ZoTlWnWreETOtu
	 iZUQiyW/iMyNIgsAfhyYgthD8EvsWZ2v7KpBQqyWNTTIu3jcMdWR4R72lWUsG8f5d/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239276;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CJoMu3veZRSc75yt1oCKNBZvw8BXjqXvB0W8jko0QXk=;
	b=LBi/VXdCfOZTB2QuAP7xPOnJr64avJcV6DPlYSXT9/ea7zdCGMhwhZ1oElOeXGWQ3Cgz
	 MVdOke82EpbDNuvofQZ3HtMssSkXlFMPh9aM/p1trrP95vRy0iHH9OrdC4e6K2qzx/ykx
	 45YRy52hrjN8v7o43lUK3OCrDWtjyFrVLPM+kpEwDH8uNmBeAZ9wRPTqbklHxkdqdmr63
	 AUlzq1FkkjVc05YbjqzAGvVaNHHMPQH0XMzA6/kBQz5WSWErpvq+EC+mW5EW7fMZ3Z0C7
	 U+91Sz43Y3Ye3gDkPaLnHlHXG3QScyxOEgE2dbj5I6V63WOjFmwf4ri3OjMtIydrK0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Etg099I2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DA4606BF46;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Etg099I2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C51761F0157E;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239276;
	bh=CJoMu3veZRSc75yt1oCKNBZvw8BXjqXvB0W8jko0QXk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Etg099I2eVC40owRZ36sR3TD6VceMiMg+krd+TBnZRUd2vMjZkw1qwZDQPsaBd8DV
	 2k0Tsk/j54W00FpfWZ2hnH8TFQN0/L2f4pur6eGjiOTc9JwBnW2Trv3xkz5rNBFpjs
	 CEiotn60OoXvp/fhlCUPySvV9BXt/7ER43gjTSBZGe/drvqfzQcY87tX8bMq+22JyN
	 SBFKFnSi5Jc4S1LuldOUYkg6b5QCEs0RriRvmXY6d8lavdjSiNxdCSFrmM4LGgOlak
	 Pdx/t9aBEVml7/cofsBYGoyhE3WBKq0Lp5A/W1bl/iNvAitEf6gUJ7Uz4U2mxAit6E
	 1ThWJAu0DJeRA==
Date: Mon, 14 Dec 2026 10:07:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: davem@davemloft.net, kees@kernel.org, kuba@kernel.org, 
	rosenp@gmail.com, stable@vger.kernel.org, edumazet@kernel.org, 
	andrew+netdev@lunn.ch, netdev@vger.kernel.org, horms@kernel.org, pabeni@redhat.com, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, maxime.chevallier@bootlin.com
Subject: Re: [PATCH net] net: ucc_geth: init priv fields before
 register_netdev
Message-ID: <20261214-aggressive-golden-bandicoot-ea69a4@quoll>
References: <20261212041819.2913099-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212041819.2913099-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 12:18:17 +0800, Yuanfu Xie wrote:
> ucc_geth_probe() publishes the netdevice with devm_register_netdev(),
> which releases RTNL before returning, and only afterwards assigns
> ugeth->ug_info, ugeth->dev, ugeth->ndev and ugeth->node.  ugeth comes
> from devm_alloc_etherdev(), whose private area is zero-initialized, so
> between the registration and the assignments ugeth->ug_info is NULL
> while the device is globally visible and usable by name.
> 
> During that window an ethtool rings read (ETHTOOL_GRINGPARAM over
> SIOCETHTOOL, or ETHTOOL_MSG_RINGS_GET over netlink; neither requires
> CAP_NET_ADMIN) reaches uec_get_ringparam(), which dereferences
> ug_info->bdRingLenRx[0] with ug_info == NULL:
> 
>   BUG: KASAN: null-ptr-deref in uec_get_ringparam+0x72/0xe0 [ucc_geth_driver]
>   Read of size 2 at addr 00000000000001a8 by task trigger/77
>   CPU: 1 UID: 0 PID: 77 Comm: trigger
>   Call Trace:
>    <TASK>
>    kasan_report+0x96/0xd0
>    uec_get_ringparam+0x72/0xe0 [ucc_geth_driver]
>    dev_ethtool_locked+0x735/0x3a30
>    dev_ethtool+0x5c6/0x710
>    dev_ioctl+0x1a5/0x7a0
>    sock_do_ioctl+0x147/0x190
>    sock_ioctl+0x2f6/0x410
>    __x64_sys_ioctl+0xc6/0x110
>    do_syscall_64+0x116/0x5f0
>   </TASK>
> 
> The crash happens while the trigger holds RTNL, so networking
> configuration also hangs afterwards.  The ndo_open path cannot reach
> the uninitialized fields before the MAC is written, because
> eth_validate_addr() rejects the all-zero address; after
> of_get_ethdev_address() writes the MAC only a few instructions remain
> before the assignments.
> 
> Fix this by moving the four assignments before devm_register_netdev().
> All right-hand sides (ug_info, device, dev, np) are already available
> at that point, and no failure or remove path depends on the fields
> staying NULL until after registration.
> 
> Found by a static analysis of probe() ordering in network drivers.
> 
> Fixes: ce973b141dfa ("[PATCH] Freescale QE UCC gigabit ethernet driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on the shared x86 forensic kernel (Linux v7.3, KASAN + LOCKDEP).  The
> window is only a few instructions wide, so a kprobe module (included with the
> private reproducer) delays the return of register_netdev() by 1500 ms to
> widen it, and the device is a synthetic platform_device whose OF node matches
> the driver, built out-of-tree with a compat shim for the PPC big-endian
> accessors; the driver sources were byte-identical copies of v7.3
> (ucc_geth.c 4a56c99477e4..., ucc_geth_ethtool.c c69d4aa1aa83...,
> ucc_geth.h 5fe120ab851d..., each identical to master b83b037f934e).  Before
> the patch, 3 out of 3 runs hit "BUG: KASAN: null-ptr-deref in
> uec_get_ringparam [ucc_geth_driver]"; after the patch, the same trigger
> produced no crash over 10000 ETHTOOL_GRINGPARAM rounds in the same widened
> window.  A further unpatched run in which the trigger dropped to uid/gid
> 65534 immediately before the ioctl hit the same report, with UID: 65534
> in the KASAN header (the ioctl itself needs no CAP_NET_ADMIN).
> Also builds clean on PPC32 (v7.3, four builds, no new warnings).
> On current master the patch was verified with git am and checkpatch only.
> 
> A reproducer for this issue can be provided privately on request.
>  drivers/net/ethernet/freescale/ucc_geth.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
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




