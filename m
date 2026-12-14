Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239276;
	b=G1trZrv52XwCvyNiyS0EDoe1bZUQvZhwN25Hcdz6DFlpVxeCgjFTIh1ZexzBj3Vb7iip
	 SM7J8qO9wgmXmMi6To/YROKaqglrQiPxVr5Qfodt9aIMDMxCiOdDz0OvqNATdjhlovqLn
	 FXgdg2kQoMu80dz8ntRHnRd+XVaGuBAP/rPvGvEqKVlOTLd7hUzB5hHOksUsBgmSSES1O
	 mQZXxZDeuSrc7xC6a6L3tqBnv/uoOpDi3uPxiIJ4HqrB7GIFMkKgONBoCCLdjQsqfB3X2
	 D1KuY8dZ0b8SLIr72ElPBPU6OjeEb65CLvdrrQGOKQNM9ZaCsF+vUkZuwCo7GLHwEhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239276;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wLjjp0Lfw6cP67fANM9/WMA+DHvKmv51SqH30yOBrQ8=;
	b=jruPkyIBnXwVhAsnyC11wk4KGo6CI2nKHzmSJhfwLT0gDDS8Je/YQYH9bdyCjIpguPQG
	 42VhdeKBJ8AxzOBRCKRkTjYV0OJp/W6oqMqjwDDE3wdxGFM7F615dY805N6oh/KA7E0bt
	 8esGynCdwxxqh4mlOth9dpeet9jtsnhNTARMTIBXaHsCsSLLXD2IGblVPJMlXUqTWaBeu
	 HZVkZXuVWROVz6Buv5nfzic7lR31x4b6vdddA8ZaEBjcaeKc7hVeKb62UoAoQFpHg1O13
	 r+OYoIkgM5CrgNsmuKYoZxswChCMfg7Y3zt9MX50I6Hcb3WAp3YSFksRMpNwXMWNVXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Lxw6/tPA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71DB7606A6AE;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lxw6/tPA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B14051F01577;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239276;
	bh=wLjjp0Lfw6cP67fANM9/WMA+DHvKmv51SqH30yOBrQ8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Lxw6/tPAhQrymh1PDs0GDjSYjzHKIN/igMBpQ99HjF//PgmgYpeB++gDIPXSYq8e5
	 cSGZFwqKFvUtZufk0b4iTFZONCOkzaisLaULg3a7sMZwK9ej7fwdSjBowkLQHb9xPj
	 QVe4Gl5Kmh6218DP8ACqRTmnqhR5yYhKeS1AMVn0Mn6iX6NKBz5w124b0imSW2mJ2E
	 pmOGb3K5WZV1WrFpghkI5hcUtS7Yf6BDt0gVRQKPMf9bI1Tqh+XadQOCzkWWKpLa3C
	 YzuWLU7mwS3r/gWyXH3UMfvqfr6+IklaVUWyMRouuhUFtn+AN/rA8XzloNW8pceeib
	 pDINgv1SIwp2Q==
Date: Mon, 14 Dec 2026 10:07:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: netdev@vger.kernel.org, Steen.Hegelund@microchip.com, 
	quentin@q-lab.dev, edumazet@kernel.org, UNGLinuxDriver@microchip.com, 
	linux-arm-kernel@lists.infradead.org, pabeni@redhat.com, stable@vger.kernel.org, andrew+netdev@lunn.ch, 
	kuba@kernel.org, davem@davemloft.net, daniel.machon@microchip.com, 
	horms@kernel.org, richardcochran@gmail.com
Subject: Re: [PATCH net] net: sparx5: init PHC state before registering clocks
Message-ID: <20261214-amusing-resourceful-hippogriff-c036ee@quoll>
References: <20261212073921.3135573-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212073921.3135573-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 15:39:20 +0800, Yuanfu Xie wrote:
> sparx5_ptp_phc_init() publishes the PTP hardware clock to user space
> with ptp_clock_register() before the per-PHC state is set up:
> phc->index and phc->sparx5 are only assigned after registration
> returns, and the container is zero-initialised, so phc->sparx5 is NULL
> while the clock is already reachable. The three PTP locks
> (ptp_clock_lock, ptp_ts_id_lock, ptp_lock) are likewise initialised
> only in sparx5_ptp_init() after all PHCs have been registered.
> 
> ptp_clock_register() exposes /dev/ptpN to user space during
> registration, before it returns, so a clock_gettime() on the new clock
> within that window reaches sparx5_ptp_gettime64(), which dereferences
> the NULL phc->sparx5 (read at offsetof(struct sparx5, data)) and
> crashes the kernel.
> 
> KASAN report on Linux 7.3.0:
> 
>   BUG: KASAN: user-memory-access in sparx5_ptp_gettime64+0x45/0x370 [sparx5_switch]
>   Read of size 8 at addr 0000000000014940 by task trigger/89
>   Call Trace:
>    <TASK>
>    sparx5_ptp_gettime64+0x45/0x370 [sparx5_switch]
>    pc_clock_gettime+0x99/0xf0
>    __x64_sys_clock_gettime+0xda/0x160
>    do_syscall_64+0x116/0x5f0
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>    </TASK>
> 
> Assign phc->index and phc->sparx5 before registering the clock, and
> move the three lock initialisations ahead of the PHC loop. Both only
> depend on the sparx5 pointer and the loop index, and no failure path
> needs additional rollback.
> 
> Fixes: 0933bd04047c ("net: sparx5: Add support for ptp clocks")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c | 13 ++++++-------
>  1 file changed, 6 insertions(+), 7 deletions(-)
> 
> Found by a static analysis of probe ordering in network drivers.
> Tested on Linux v7.3 (KASAN) in an out-of-tree stub environment; the window
> after ptp_clock_register() was widened to make the race deterministic, i.e.
> the kernel under test was modified for reproduction. Without the patch the
> crash reproduced in 3/3 runs; with only this change applied it did not occur.
> The patched driver builds with W=1 and no new warnings; on master this change
> was only git am'd and run through checkpatch. A reproducer is available on
> request.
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




