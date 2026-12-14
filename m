Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239273;
	b=Oam96platWY0yWPzJsRIWcBpuaNvLgrH8ebHA4B+i3hkkKrc/tYrgXX39HrWeWksTonA
	 67CynxUfnSzUj/tyYRszcr1uij8oq3uCUrpgWe5kBKCXTMjKGBgZBfh6EsYMgFE+x9/AL
	 /9QIu9Q4PWoRYwYsUHjVd5l1tcFrrAIt2cz48cH2xr3XnquuSMXM9x3Rfo9GZ4QWlACy5
	 F4otjdcEdQjcO1ljQjY5rj+UXq41YGC1fjE4CN8r3Xak+5zHc3JKORZU5ycRPvf+vOoVG
	 6V5fFejqZHT8bJJIDaAece1CCjOrQMR1r2hNdI250RFEiQhFUCPLV3AjpjuRiA7YqLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239273;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cfFxnRh+7ImOPkIq3h8WeBmLUs+ZidCurZh9Ebp6tvE=;
	b=hHT+V4SdV6qebNbyPUDJQexS37/iIgQcgrtBWEbZLIG5lJRYzFVUOs3qEK67xcsH2YGe
	 kRCVkeUQ7C/3jS8va6CsUWoMPvA98wKSBbSg86yIxeu5w+knpEAJ9RWtU7nerEBeOm9EB
	 FLbnQbmXFDPJVEZ+HwYQlhWIlJHYTXOgOqkzy/xyj75/4W6Qo/1atI4KIY64capmYMgpa
	 WUd+2BQicPb1NLUmF1ViRIvKXMz416WICaHLpiXUK42ILQzuN2QccKsUXJbc7kXGVYdN/
	 yTL4HtH5YyIJXSxan1ItVuA9RQxOkUhBB1r5c34OhDJCwQZKn6CxoguTKvd5Qd1unNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TxAn13Kt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6BD60A2635;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TxAn13Kt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 610531F0156C;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239273;
	bh=cfFxnRh+7ImOPkIq3h8WeBmLUs+ZidCurZh9Ebp6tvE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TxAn13Kt0ovSdTApNVVerarEFirbAHgHHJTMiKhfJibIXgmkq46nAfc6B2h60V0Xk
	 nxaVJoFaLWUCaS2ww+Rj8RebrlbPeWsiIzuBb1DgYt5OX3AytKvIMcxnBxamWIOrrZ
	 lWzYp76miff1scEQv3Gp81iTn1/veDOfrA7q0Ve7kVEqfLxfc/SOJERi9G0as5XmJY
	 HKglQPB2vy8/n9v9ylgUdJxNn+De8iPnGWQdlQ8nL7YvX/fBMMDK+wCZxzZnEY9RvM
	 TNAwG9TMpoHqj8NXXFbOa7bDN2g5Z0mlkR8FYDN5un3v3hdP+LvGlUg4Hp4HhzRZjx
	 JBAJ3u+Yi5m4g==
Date: Mon, 14 Dec 2026 10:07:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	peter.chen@kernel.org, rogerq@kernel.org, pawell@cadence.com, linux-usb@vger.kernel.org, 
	gregkh@linuxfoundation.org
Subject: Re: [PATCH v2] usb: cdns3: fix NULL deref in cdns_role_stop() during
 probe
Message-ID: <20261214-omniscient-steadfast-copperhead-70a122@quoll>
References: <20261211192141.2238007-1-yuanfuxie@stu.pku.edu.cn>
 <20261212-b173-v2-v2-1-8739b92c5c62@stu.pku.edu.cn>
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
In-Reply-To: <20261212-b173-v2-v2-1-8739b92c5c62@stu.pku.edu.cn>


On Sat, 12 Dec 2026 21:53:36 +0800, Yuanfu Xie wrote:
> cdns_init() registers the USB role switch at drivers/usb/cdns3/core.c:439
> with allow_userspace_control set, so /sys/class/usb_role/*/role becomes
> writable as soon as usb_role_switch_register() returns.  cdns->roles[] is
> filled later: cdns_idle_init() stores the idle role driver at
> core.c:279, called from core.c:114, and cdns_core_init_role() runs only
> after cdns_init() has returned (drivers/usb/cdns3/cdns3-plat.c:169 and
> cdns3-plat.c:175).  cdns comes from devm_kzalloc_obj(), so
> cdns->roles[USB_ROLE_NONE] is NULL from the registration until
> cdns_idle_init() fills it.  Between core.c:439 and that point lie only the
> wakeup irq request at core.c:447, cdns_drd_init() at core.c:456 (ioremap
> and register reads/writes) and the spin_lock_init() at core.c:460, so the
> window is short rather than blocked on any outside event.
> 
> A write to the role attribute inside the window reaches cdns_role_set()
> (core.c:378), which calls cdns_role_stop() with
> cdns->role == USB_ROLE_NONE.  cdns_role_stop() reads
> cdns->roles[role]->state at core.c:61 without checking the pointer
> first, so it dereferences NULL + 0x28, the offset of state in struct
> cdns_role_driver, and the writing task is killed by an oops:
> 
>  BUG: KASAN: null-ptr-deref in cdns_role_stop+0x53/0xe0 [cdns3mod]
>  Read of size 4 at addr 0000000000000028 by task repro/86
>  Call Trace:
>   <TASK>
>   cdns_role_stop+0x53/0xe0 [cdns3mod]
>   cdns_role_set+0x9f/0xe0 [cdns3mod]
>   usb_role_switch_set_role+0x6d/0xd0 [roles]
>   role_store+0x85/0xf0 [roles]
>   kernfs_fop_write_iter+0x1f3/0x2b0
>   vfs_write+0x5fd/0x7d0
>   ksys_write+0xc9/0x160
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 0000000000000028
>  RIP: 0010:cdns_role_stop+0x53/0xe0 [cdns3mod]
> 
> cdns_role_start() has had the matching check (core.c:39) since the
> driver was added, and both functions are called one after the other from
> cdns_role_set(); the stop side never got one.  The role attribute is also
> writable by whoever holds the role switch through the role-switch class,
> not only through sysfs.
> 
> A guard in cdns_role_stop() alone still leaves a race open once the role
> drivers are published, because they are published before the controller
> is set up: cdns->host_init() and cdns->gadget_init() store the host and
> gadget role drivers, and for OTG the following cdns_drd_update_mode()
> sleeps for 50-60 ms in cdns_set_mode() (drd.c:76) before
> cdns_role_start(cdns, USB_ROLE_NONE) at core.c:162 starts the idle role.
> A role switch write that lands during that sleep sees the non-NULL role
> drivers, skips the idle role in cdns_role_stop() and with it the
> phy_reset() in cdns_idle_role_stop(), starts host or gadget and marks it
> ACTIVE, and the cdns_role_start(cdns, USB_ROLE_NONE) that follows then
> sets cdns->role to USB_ROLE_NONE without stopping it.  The role stays
> active and orphaned, a later switch can run host and gadget at the same
> time, and cdns_remove() only stops cdns->role.
> 
> Register the role switch after the role drivers are published instead:
> cdns_init() records the "usb-role-switch" property in cdns->role_sw_used,
> and cdns_core_init_role() calls usb_role_switch_register() as its last
> step, when cdns->roles[] is filled, cdns_drd_update_mode() has set the
> controller up and the initial role is running.  cdns_hw_role_switch()
> keeps skipping the hardware state machine when a role switch is used by
> testing role_sw_used, which is what it effectively tested while the
> switch was registered before the role drivers were in place.  No
> userspace or in-kernel consumer can reach the callbacks before the
> registration, so neither the NULL dereference nor the concurrent start
> can happen any more, and the plain stores that publish cdns->roles[] no
> longer race with the unlocked reads of that array.
> 
> Keep the early return in cdns_role_stop() for an empty slot as well, to
> match the check cdns_role_start() has had since the driver was added.
> 
> Fixes: 7733f6c32e36 ("usb: cdns3: Add Cadence USB3 DRD Driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Changes in v2:
> - Register the USB role switch at the end of cdns_core_init_role(), after
>   cdns->roles[] is published and the initial role has been started, instead
>   of from cdns_init().
> - Add a role_sw_used flag so the hardware role state machine stays disabled
>   until the switch is registered.
> - Keep the v1 NULL check in cdns_role_stop().
> 
> Link to v1: https://lore.kernel.org/r/20261211192141.2238007-1-yuanfuxie@stu.pku.edu.cn
> 
> Testing: v2 was re-validated with the role-switch PoC on 7.4-rc6: the v1 base still crashed in cdns_role_stop() (KASAN null-ptr-deref), while the v2 module reached the registration point with a real host-role driver (dr_mode=host) and the trigger fired inside the widened window with no target signature. The original stub could not reach the v2 registration point because CONFIG_USB_CDNS_SUPPORT is unset in the test kernel.
> 
> A reproducer is available privately on request.
> ---
>  drivers/usb/cdns3/core.c | 48 ++++++++++++++++++++++++++++--------------------
>  drivers/usb/cdns3/core.h |  2 ++
>  2 files changed, 30 insertions(+), 20 deletions(-)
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




