Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239274;
	b=gZLjyFhIWiJYbK6xxbZ7Nk53/PwckA3uESktMM+tVaRQrOoSlm4nEkLg+T4Te7Vmw58q
	 E6/FXsrn4Do7JVQgQuVLzuIAEyil2SwM3jbsPgvlvaO5DaBX36W6f7UAdcE20bhdnAYVd
	 9UELIIOD5sUpWZUXDrrsaCA08ALNhmOcZNnZPkWXxKbFZMG4KGPVjbBaK6iQvIZgVnoQv
	 YCjBHYKZRlY+A/XywQfg5YPlr5kcUZWv7bHGrl/0qHfFyGkQhCdnUklsdT32Rzsl9ziZg
	 DNccaprHbBq29giQbZD6WOoDPm9vfrEo2XXb162VgfWtgcfgsZBH1QqLnkdJSI7nbgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239274;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dodfweA0wmQm1VTowvVf9DXIO244rPc4y17T/Voqr7I=;
	b=eWmF/7XbYEWNUjZGc/rs5BjDkfIV7DkM30oBRb0CnT/0NM6bQjpaWAWLSf9E+nlqHTvn
	 lMGI82HHYZ2mxQwCXu00SXsVuan9IFm6fxuZQYNOCN2cSZazToPfQu3fbRogmRZ90b5Fk
	 ZC5lzFz10Dpg9a/Y1/X0MRt35zdDuQ3vsDbBeEgO03Cl045bQBAKzVqd8h549D1C3pC2z
	 DpHVdYQnr2gJ1+bQaeMBO/MGJSjqsKST3CpqIn3RUE7sEB4TGnuis3WhnOuALNzURCLLA
	 4ADa+c9j9b65bY73ThkYBLGpppFf5bsQhwWJbqm4gJEpjBQ5h0Jm2tFutVX8pKdkFnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="byvC/6W8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071F360A5BC4;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byvC/6W8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05DA41F01566;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239273;
	bh=dodfweA0wmQm1VTowvVf9DXIO244rPc4y17T/Voqr7I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=byvC/6W8z7K3pVPQE7xNeT+UaUfxcp2ufS8VarwBXmWgkLj4TzUPlnsejoxjaM/O6
	 3syjJ8dTD+sjHUBdQ40SS9w4utMEltlUfk8NPKL9KwA7N0ZAkFNFOyqmyad/wG+RNA
	 7t5QD3Bu+YFU6Ee/0snENDZ6xODs+WXn4rE4pt10d6WwSX2/7EBUcRvRakMWHvnKkK
	 2YUe9apHyFdJdRhuDzXuJp+/Vm81SZFS1XNXMDQyMbyB8Q2td8hB1KUS62a1w8wNRi
	 PGA2/Qy4qTK/51O7iLGAtcUrSaVeWA4J7vRJKXQ4OQ3LL1OSA8+aedbUFHrsEvdYlv
	 Pey/guLYoPSpg==
Date: Mon, 14 Dec 2026 10:07:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: UNGLinuxDriver@microchip.com, "David S. Miller" <davem@davemloft.net>, 
	linux-kernel@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Daniel Machon <daniel.machon@microchip.com>, 
	Jakub Kicinski <kuba@kernel.org>, Horatiu Vultur <horatiu.vultur@microchip.com>, 
	netdev@vger.kernel.org, stable@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net] net: lan966x: set phc->lan966x before
 ptp_clock_register()
Message-ID: <20261214-comical-chachalaca-of-shopping-aecebe@quoll>
References: <D896ED83-6D04-406F-A51A-3073B7FF0504@stu.pku.edu.cn>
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
In-Reply-To: <D896ED83-6D04-406F-A51A-3073B7FF0504@stu.pku.edu.cn>


On Tue, 08 Dec 2026 20:26:34 +0800, Yuanfu Xie wrote:
> lan966x_ptp_phc_init() registers the PTP clock before it stores the back
> pointer: ptp_clock_register() is at
> drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c:1027 and phc->index
> = index / phc->lan966x = lan966x follow at :1031-1032 (master
> 292ac9b693fa).  The caller lan966x_ptp_init() (:1037, reached from
> lan966x_probe()) also runs spin_lock_init(&lan966x->ptp_clock_lock) and
> the other lock initializers only after its registration loop
> (:1046-1050, initializers at :1052-1054).
> 
> Once ptp_clock_register() has returned, the new /dev/ptpN node can be
> opened and clock_gettime() on it reaches lan966x_ptp_gettime64() with
> phc->lan966x still NULL: the container object comes from zeroed devm
> allocation in lan966x_probe() and nothing writes the field in between.
> The callback takes lan966x = phc->lan966x (:717) and then locks
> lan966x->ptp_clock_lock (:722), a dereference of the NULL pointer.
> 
> Trace from a v7.3 KASAN test kernel with an unmodified lan966x driver
> module.  The clock_gettime() came from a second CPU while the probe
> thread was held for 1 s right after ptp_clock_register() by a kretprobe
> test module:
> 
>  CPU: 1 UID: 0 PID: 249 Comm: trigger Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  Oops: general protection fault, probably for non-canonical address 0xdffffc000000062c: 0000 [#1] SMP KASAN NOPTI
>  KASAN: probably user-memory-access in range [0x0000000000003160-0x0000000000003167]
>  RIP: 0010:kasan_byte_accessible+0x15/0x30
>  Call Trace:
>   <TASK>
>   __kasan_check_byte+0x14/0x50
>   lock_acquire+0x106/0x2f0
>   _raw_spin_lock_irqsave+0x40/0x60
>   lan966x_ptp_gettime64+0x39/0x110 [lan966x_switch]
>   pc_clock_gettime+0x99/0xf0
>   __x64_sys_clock_gettime+0xda/0x160
>   do_syscall_64+0x116/0x5f0
>   entry_SYSCALL_64_after_hwframe+0x77/0x7f
>   </TASK>
> 
> The faulting address 0xdffffc000000062c is the KASAN shadow address of
> 0x3160, which kasan_byte_accessible() computes as (0x3160 >> 3) +
> 0xdffffc0000000000 and cannot read, because the shadow of an address
> that low is not mapped; KASAN therefore flags 0x3160 as probably
> user-memory-access.  0x3160 is the address of the lockdep map of
> lan966x->ptp_clock_lock with lan966x == NULL.  On a kernel without KASAN
> the same NULL dereference in spin_lock_irqsave() kills the calling task
> with an Oops.
> 
> Found by a static analysis of probe() ordering in network drivers.
> 
> Set phc->index and phc->lan966x before ptp_clock_register(), so that the
> callbacks of the published clock always find the back pointer, and run
> the spin_lock_init()/mutex_init() calls before the registration loop in
> lan966x_ptp_init(), so that the callbacks also find initialized locks.
> When ptp_clock_register() fails, the clock is never published, so the
> fields written before it stay unreachable and the error path is
> unchanged.
> 
> Fixes: d096459494a8 ("net: lan966x: Add support for ptp clocks")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/net/ethernet/microchip...66x/lan966x_ptp.c | 13 ++++++-------
>  1 file changed, 6 insertions(+), 7 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
> lan966x-switch module built from an unmodified v7.3 driver source
> (switchdev stubs are linked into the same out-of-tree module, the test
> kernel has no CONFIG_NET_SWITCHDEV): a clock_gettime() on the new
> /dev/ptp1 from a second CPU, inside a 1 s hold right after
> ptp_clock_register() by a kretprobe test module, produced the report
> above in 3/3 runs; with this patch applied, no report in 1/1 run and
> clock_gettime() returned normally inside the window.  checkpatch
> --strict is clean.  The order in lan966x_ptp_phc_init() is the same on
> master 292ac9b693fa, where the patch applies.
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




