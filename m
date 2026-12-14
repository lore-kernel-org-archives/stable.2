Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239277;
	b=PBqyFae0VX09XEXGuEfuxxabGHQ109oqe3hq9kZuTEfDRzQAFEGPojDSgC+j1bwCz2tZ
	 Wy1AstApVS0Saj+G1MhAKpzzmmh4gB0Lsy2418bDF86F1aduLWUoyBHLCxCBbnaIzlQIA
	 VlCNeEENezq+wUWTFcJw3tH8uW8AROh/+dvFCD0VMcNIw2JNuT1iq5KWQgS9rVCdIcetV
	 IlAKssUXOdWuS6kg0sKzL1x3agjbnqObnLiU/hVuczEHdXMznlPphsAkH1PHkH4DtbpnN
	 bVIfe1ewmkI51S+Y7YvgrfkcxJLiXolMm3qLTOWd6JnSi840A2bBwHXQGVm8Ou/g4Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239277;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5Ark9RJUWgm8HdxAB8iBQ7KvgSFPQoJFFAgxJNPOph8=;
	b=yMBTrc57m+k6yVWzY7zqLwiOSxd3bBpAaDG7uSAdS+n0aFqCzaknwIkqQul3PCN+lNPN
	 Z+syFyS/hq1tq1akqyJ43nNrWHF3vjPBp/QKSdHdSFdz0DyJYw4RUaJctwZJzHqLOJSFL
	 Kuax+CHCVo9Gwzv1ROks+IQKBqTYOqBOq+RZAxcNQou150eWHWf1EuFX54iLh60B9i65b
	 knVC8yNWtx8iN3vhkmsjZn5v4Kj5AfIlo9MlQ+Aj32W0yYrTDqJnJRruTfPaXYsNbTlmR
	 S4TdrRDhMjCgjZt3B6DzjtryNI9qSY65GQfz7KonuLOIHOyBvgvsbYz6r4TP2PRo7Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pfj4wQ9q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8CAA606D200;
	Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pfj4wQ9q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9BD11F01824;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239277;
	bh=5Ark9RJUWgm8HdxAB8iBQ7KvgSFPQoJFFAgxJNPOph8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Pfj4wQ9qLo8cb9zk2s3yr1T+AASTw1aGk1pGPqgItCFEH0o/vVX8vXCjjb3+De1st
	 WMmn1QuOrnT7V63xRjNlrHYQNKEYfanDvJ2+tXvr7jrU1WjoTPiD5fI6VECKTzNV5y
	 tlaL4eMhKOwSPHOKoIIvjFgzSVjImj4+y4ewM49EkZ1FJb+nRFidT3KpdFyf14IAgt
	 fLu6QBt1mJEC26XlfRjZfJfg5bq4Dy5aIPpgXUmHA8DWscI5Kg4EvzF14P6nfbbkyV
	 QmvxC/4zCbUraPsRpd2ya2IDzcJKg0JzTYnbtBdrJX8/uJ42Q5q3MqC1GtvwK2Q6IQ
	 ubmI7ywhtGcCQ==
Date: Mon, 14 Dec 2026 10:07:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, linux-kernel@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, 
	stable@vger.kernel.org
Subject: Re: [PATCH net] net: ethernet: sunplus: set mac->comm before
 register_netdev
Message-ID: <20261214-glistening-carp-from-heaven-84cb5d@quoll>
References: <B4F737B7-AFFE-40F4-BA72-A5A85D40C8D7@stu.pku.edu.cn>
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
In-Reply-To: <B4F737B7-AFFE-40F4-BA72-A5A85D40C8D7@stu.pku.edu.cn>


On Wed, 09 Dec 2026 00:00:48 +0800, Yuanfu Xie wrote:
> spl2sw_probe() publishes the port before it fills the per-port data:
> spl2sw_init_netdev() registers the net device -- register_netdev(ndev)
> at drivers/net/ethernet/sunplus/spl2sw_driver.c:286, reached from
> spl2sw_probe() at :451 -- and the mac fields, including mac->comm = comm
> (:460), are only stored after that call returns (:455-464, master
> 292ac9b693fa).  The net device comes from devm_alloc_etherdev() (:272),
> whose priv is zeroed, so mac->comm is NULL in between.
> 
> Once register_netdev() (net/core/dev.c:11870, which holds RTNL only
> around register_netdevice() (:11878) and releases it before returning
> (:11880)) has returned, the port can be brought up and
> spl2sw_ethernet_open() runs with mac->comm still NULL.  It is the
> .ndo_open of this driver
> (drivers/net/ethernet/sunplus/spl2sw_driver.c:197); it reads mac->comm
> (:28) right away, and its first use, comm->enable |= mac->lan_port
> (:33), is a read and write through the NULL pointer.
> 
> Trace from a test kernel -- a v7.3 KASAN build with
> CONFIG_RESET_CONTROLLER=y (see the test notes) -- with an unmodified
> sp7021_emac module.  The open() came from a second CPU while the probe
> thread was held for 1 s right after register_netdev() by a kretprobe
> test module:
> 
>  BUG: KASAN: null-ptr-deref in spl2sw_ethernet_open+0x2f/0xc0 [sp7021_emac]
>  Read of size 1 at addr 00000000000006b0 by task insmod/79
>  CPU: 1 UID: 0 PID: 79 Comm: insmod Tainted: G           O        7.3.0-dirty #1 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   spl2sw_ethernet_open+0x2f/0xc0 [sp7021_emac]
>   __dev_open+0x231/0x460
>   netif_open+0xba/0x110
>   trig_init+0x3b0/0xff0 [net_open_trig]
>   do_one_initcall+0xbb/0x3c0
>   do_init_module+0x18f/0x490
>   load_module+0x32dc/0x34e0
>   init_module_from_file+0x15d/0x180
>   idempotent_init_module+0x26a/0x3b0
>   __x64_sys_finit_module+0x84/0xd0
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 00000000000006b0
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> 0x6b0 is the offset of the enable field, the last member of struct
> spl2sw_common; with mac->comm still NULL the read faults at NULL + 0x6b0
> and the task that opened the interface dies with the Oops.
> 
> Found by a static analysis of probe() ordering in network drivers.
> 
> Move the register_netdev() call out of spl2sw_init_netdev() into
> spl2sw_probe(), after mac->comm and the other mac fields are stored, so
> that an open() after registration always finds the per-port data in
> place.  The port enters comm->ndev[] only after it is registered, so a
> register_netdev() failure unwinds through out_unregister_dev with
> comm->ndev[i] unset for this port: the loop skips it, and the old code's
> unregister_netdev() on a device that was never registered goes away with
> it.
> 
> Fixes: fd3040b9394c ("net: ethernet: Add driver for Sunplus SP7021")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/net/ethernet/sunplus/spl2sw_driver.c | 19 ++++++++-----------
>  1 file changed, 8 insertions(+), 11 deletions(-)
> 
> Tested in a QEMU guest with the sp7021_emac module built from an
> unmodified v7.3 driver source.  The kernel is a v7.3 KASAN build from a
> private worktree with CONFIG_RESET_CONTROLLER=y (the shared forensic
> kernel has that option off, which makes the probe fail before the net
> device is registered); it reports 7.3.0-dirty and the exact provenance
> of that build was not archived.  The test has no SP7021 hardware: a test
> stub provides the platform device with a synthetic OF subtree, a fake
> reset controller and register memory on a reserved RAM page.  The probe
> thread was held for 1 s right after register_netdev() by a kretprobe
> test module and a second CPU opened the interface (netif_open()) inside
> the window: the report above came out in 3/3 runs.  The negative
> control, 1/1 clean, was run with an earlier version of this patch that
> made the same ordering change and additionally kept a now unused
> variable declaration in spl2sw_init_netdev() and an explanatory comment;
> in the patched order after mac->comm is set, so the trigger -- it only
> opens the interface while mac->comm is still NULL -- skipped the open
> and the probe completed normally.  The module builds without new
> warnings with this patch and checkpatch --strict is clean.  The order in
> spl2sw_probe() is the same on master 292ac9b693fa, where the patch
> applies.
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




