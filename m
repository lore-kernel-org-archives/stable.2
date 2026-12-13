Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797191423;
	b=swN1bW5RGcTZ6SfTiCoa6JLtaTJuXDv8bv02uGPhCl2leD77UxmX/x1trSamfUtFTPyA
	 EIlRZYMyCTOUfcAA85q94hIWwZX7WBoHNUCwWujxmQ9Qz8jYHDSGqFkhD0+VyOvfxy4tE
	 OxDwAUjqCEasDs0eRhEKMrdC3XZvDhIafCE6RzoEXKJfQ3oYqmlNv/SN+PEiF7d2CdL6J
	 4JEo/vd1A+J4Ki9vHeamlQH9KAI73RWZI7rajXkvs+HoBx8i8AQqEkkzUdqdlYTVmKqkG
	 gAWLwnw81Bhqj0oWv0pg7n/hqrhO21c8U3r7QksVcBaWPInl3+HGpjNQND1aMl+O37w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191423;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=5fi/GgNOZSxtqlEAllFA7IL2NhSl6wQaUImKIWZu05Y=;
	b=JibaneDyiuKCC7Hce4s2TJodqV8WQrKCHsFY0O6RC+99O8YgieVnra2AFg0pfJwXod+5
	 RhZFIdR4+ejPj1H7MoHRoqHgtytUGCBTv4GBdvIYqAqKQQmkz83nEEI3oG5WaMQvxXkkv
	 9tKcUkWfzN55CTDqM6DDkeuyrwvddDnwtN7iTZldIxpd/GRYMnc86kKztUqdGzSTQLBuE
	 dSU3xtgXzl4bYHHvL9Y00VnQq2dbLLhY8hhpaAEvQ8/bBBlWTwhhfyTkgipRxE0c7xT3i
	 YBuZNU70h8gh/X9UGq4v7dUqLA5s6BdF+/2wWx4mtonpXgloxITtXFDBbpx5Rz+FoXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=jX22i1p3;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9247D606A31D;
	Sun, 13 Dec 2026 19:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9247D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=jX22i1p3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797191422; x=1828727422;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=9GXx+c4Qv/o4jtS7vBNHftkWycj8IZwVwsnCMKogAVo=;
  b=jX22i1p31M+aVLRTFbjTG9vzlGu0DuYk/80L6G5UfYwMKxTpZqYHbdi+
   4JgCloJoznwR7FHLHjRaJSRIpfpr42p1kZgJ+bvYc5rVigJac69S613de
   RRi/bGg4/GakmNrIhPesRop7sEcKBJV8xMk9XsvGL7ee/SoI3GjF8xIkO
   qx4FoAGbgEBCL6UDraEkZ1brMZXtRzLoR8UPwd2h/bUP8sKUpaU8TZm7/
   9ahnqo9WloHCb2+yctWo/ILkgHOH9o8AhHrhC/H2iaHxTZb86E0Cgq2Oo
   g/vd637u8shUoXopcifx89QAVKfH660n9yAweLeszCb+0i09wMDBSCGxA
   w==;
X-CSE-ConnectionGUID: 3XiaB6ibQe+FDz3NsH4TnQ==
X-CSE-MsgGUID: evY6FzzyQ2eyfZOjYYgeXw==
X-IronPort-AV: E=Sophos;i="6.29,98,1794898800"; 
   d="scan'208";a="68048642"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 12:50:15 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Sun, 13 Dec 2026 12:50:14 -0700
Received: from DEN-DL-M70577 (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Sun, 13 Dec 2026 12:50:12 -0700
Date: Sun, 13 Dec 2026 20:50:11 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
CC: Horatiu Vultur <horatiu.vultur@microchip.com>,
	<UNGLinuxDriver@microchip.com>, <netdev@vger.kernel.org>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH net] net: lan966x: set phc->lan966x before
 ptp_clock_register()
Message-ID: <20261213195011.oc3woxkt4jh4rnrs@DEN-DL-M70577>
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
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <D896ED83-6D04-406F-A51A-3073B7FF0504@stu.pku.edu.cn>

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
> diff --git a/drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c b/drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c
> index 8c40db90ee8f..7d0285aa036c 100644
> --- a/drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c
> +++ b/drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c
> @@ -1018,13 +1018,12 @@ static int lan966x_ptp_phc_init(struct lan966x
>  
>  	phc->info = *clock_info;
>  	phc->info.pin_config = &phc->pins[0];
> +	phc->index = index;
> +	phc->lan966x = lan966x;
>  	phc->clock = ptp_clock_register(&phc->info, lan966x->dev);
>  	if (IS_ERR(phc->clock))
>  		return PTR_ERR(phc->clock);
>  
> -	phc->index = index;
> -	phc->lan966x = lan966x;
> -
>  	return 0;
>  }
>  
> @@ -1037,16 +1036,16 @@ int lan966x_ptp_init(struct lan966x *lan966x)
>  	if (!lan966x->ptp)
>  		return 0;
>  
> +	spin_lock_init(&lan966x->ptp_clock_lock);
> +	spin_lock_init(&lan966x->ptp_ts_id_lock);
> +	mutex_init(&lan966x->ptp_lock);
> +
>  	for (i = 0; i < LAN966X_PHC_COUNT; ++i) {
>  		err = lan966x_ptp_phc_init(lan966x, i, &lan966x_ptp_clock_info);
>  		if (err)
>  			return err;
>  	}
>  
> -	spin_lock_init(&lan966x->ptp_clock_lock);
> -	spin_lock_init(&lan966x->ptp_ts_id_lock);
> -	mutex_init(&lan966x->ptp_lock);
> -
>  	/* Disable master counters */
>  	lan_wr(PTP_DOM_CFG_ENA_SET(0), lan966x, PTP_DOM_CFG);
>  
>

Bug is real, but sashiko flags a few high severity issues on this fix.

pw-bot: cr
