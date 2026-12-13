Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797147621;
	b=JxvRToA4SxPYdC8341trRTlP//qrqDFOxrdBoD3r4hOPcZfWZjON2AJ25UMa9kajqL1C
	 0UvybCmkyX+Vj6c3BOXyBuPPJMv2QnBE0+CLHpcXpma/CNl/NGmyXTRFqLlsW6m12xs9V
	 ceG7xZEAY22XB5MQVglNJDfTxyAXtZKZgBAPmPXJW+ibUY+Cyi4QAFzfKNfcvwS5klVPt
	 WNX1xEpzLQoqLpIoqEZj2HlfK44zsQgoVR4z2N6UufsLfEgtRshgLuNUvRvJZlME37ft0
	 08TOIYzik4CjrIVv/P6LqipIXijxtSe3Z1F3pb+SockahAb5T5Fa3Ed+tQK5SXqXoUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797147621;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5GhiJPEZ/q2ATGuongbGSU+QpIP7/VtEC02PsWZ4cXY=;
	b=xixCXTDneX0qgBzbV4ez/6hIQy0uQoScbuTx9NKM24/wqobGmHsA80oKF2gtt77HsPa/
	 +ZMjIc8/ZmkqWKl+lpZ0oP1rBRCOm/ESL/JYbW6LxrkHTlqRiNFOFrKPkfjhgEIcxnApy
	 /tHzm2vms5fHTtMyUISqR/QjxWOD04scwiti2uCozTDJv8O9Ow9mnK3moW3h62MXRsDp3
	 8MUsjp4zDLBij72CRKAu8mDnKmiYn5qRZx3kRCi6G6p4qZrzdYOTYIG+WFGAxis3Xce1G
	 HQnbJS8+cGjMBWMGGjayNbaaGLR4XmPJ/R/gHxLUhJJXEDN4aALX884kXbDbQUhg48g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1ARHuIj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9402606A31D;
	Sun, 13 Dec 2026 07:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1ARHuIj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 954F31F00936;
	Sun, 13 Dec 2026 07:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797147621;
	bh=5GhiJPEZ/q2ATGuongbGSU+QpIP7/VtEC02PsWZ4cXY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=O1ARHuIjmsa4qf5tTjAZYkT06CBRG/269KEBM/LuNoCDEecB/b1cCUEVfnD8VCFNT
	 G6B7Db9O07mfkbJxV//w+kjbpCS0Xj7rZ3+ipYKrhARCpmJyXu7jyXbI5F2qk1L5jN
	 SyAQ3VIAbH7tvByh2ym2sPThuYyOqbENMc5nwha5NrGhnHIRIOi4BYUjT4Mw6pyuB6
	 s/WlQ8NDiyCsEs0LbbE8OeMnzdmrKxPpQYtb/2P6kvAEYhQ/9qTpW76wtoMwFrWQ+p
	 vWGZer7DeWGKgDri3ezcv0AAuJ6PG3ilG/pN3iElJtyqXlrE/tgI2sSiNnj+d0JBk6
	 r2qSSaqhe0aMw==
Subject: Re: [PATCH net] net: sparx5: init PHC state before registering clocks
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, Steen.Hegelund@microchip.com,
 daniel.machon@microchip.com, UNGLinuxDriver@microchip.com,
 richardcochran@gmail.com, quentin@q-lab.dev, horms@kernel.org,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 stable@vger.kernel.org
Date: Sun, 13 Dec 2026 07:40:20 +0000
Message-ID: <179714762012.3136.5757855222053264953@kernel.org>
In-Reply-To: <20261212073921.3135573-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212073921.3135573-1-yuanfuxie@stu.pku.edu.cn>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (4) · Medium: 1 · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch closes only the /dev/ptpN window.
- [Low] The changelog presents a 'KASAN report on Linux 7.3.0' with a
  call trace, but never says how the splat was produced.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but lan966x, the
  sibling Microchip driver, has the same probe-ordering bug, and the…
- [High] This problem wasn't introduced by this patch, but the tc-flower
  stream-gate (PSFP) offload path reaches sparx5_ptp_gettime64() on a…
- [High] This problem wasn't introduced by this patch, but if
  registration fails part-way, PTP clocks are leaked and left pointing…
- [High] This problem wasn't introduced by this patch, but
  sparx5_ptp_irq_handler() takes ptp_ts_id_lock with a plain spin_lock()…
- [Low] This problem wasn't introduced by this patch, but
  sparx5_ptp_adjfine() writes PTP_PTP_DOM_CFG_PTP_CLKCFG_DIS_SET(1 <<…

--

net: sparx5: init PHC state before registering clocks

This patch assigns phc->index and phc->sparx5 before ptp_clock_register()
in sparx5_ptp_phc_init(). It also moves the ptp_clock_lock, ptp_ts_id_lock
and ptp_lock initialisation ahead of the PHC registration loop in
sparx5_ptp_init(), so that a clock_gettime() on a newly registered
/dev/ptpN no longer finds a NULL phc->sparx5.

> KASAN report on Linux 7.3.0:
> 
>   BUG: KASAN: user-memory-access in sparx5_ptp_gettime64+0x45/0x370 [sparx5_switch]
>   Read of size 8 at addr 0000000000014940 by task trigger/89
>   Call Trace:
>    <TASK>
>    sparx5_ptp_gettime64+0x45/0x370 [sparx5_switch]
>    pc_clock_gettime+0x99/0xf0
>    __x64_sys_clock_gettime+0xda/0x160

[ ... ]

[Severity: Low]
Could the changelog say how this splat was produced?

The trace is from x86_64, but SPARX5_SWITCH depends on
ARCH_SPARX5 || ARCH_LAN969X || COMPILE_TEST, and both of those are ARM64
SoCs.

The notes below the --- line say three things:

  - the bug was found by static analysis
  - the test environment was an out-of-tree stub
  - the kernel under test was modified to widen the window after
    ptp_clock_register()

None of that will reach the git history.

Documentation/process/researcher-guidelines.rst asks the commit log to say
how the problem was found and how the change was build tested and run-time
tested.

Without that, a stable reader may assume this crash was reproduced on real
hardware with an unmodified kernel.

> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c b/drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c
> index 9f61692b243b7..e02f742812787 100644
> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c
> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c
> @@ -596,13 +596,12 @@ static int sparx5_ptp_phc_init(struct sparx5 *sparx5,
>  	struct sparx5_phc *phc = &sparx5->phc[index];
>  
>  	phc->info = *clock_info;
> +	phc->index = index;

[Severity: Low]
This isn't a bug introduced by this patch, but phc->index feeds this
expression in sparx5_ptp_adjfine():

	spx5_rmw(PTP_PTP_DOM_CFG_PTP_CLKCFG_DIS_SET(1 << BIT(phc->index)),
		 PTP_PTP_DOM_CFG_PTP_CLKCFG_DIS,
		 sparx5, PTP_PTP_DOM_CFG);

PTP_PTP_DOM_CFG_PTP_CLKCFG_DIS is GENMASK(2, 0), with one bit per TOD
domain. Was BIT(phc->index) intended here?

As written, the values are:

  - index 0 gives 0x2, which is domain 1's bit
  - index 1 gives 0x4, which is domain 2's bit
  - index 2 gives 0x10, which FIELD_PREP() quietly masks to 0 because the
    value is not a compile-time constant

So the domain being adjusted is never put into clock-config-disable while
the two halves of PTP_CLK_PER_CFG(index, 0/1) are written. Another
domain's bit is toggled instead.

lan966x_ptp_adjfine() has the same expression.

> +	phc->sparx5 = sparx5;
>  	phc->clock = ptp_clock_register(&phc->info, sparx5->dev);

[Severity: High]
This is a pre-existing issue, but does lan966x have the same ordering
problem? This patch leaves it alone.

lan966x_ptp_phc_init() still assigns the fields after registration:

	phc->clock = ptp_clock_register(&phc->info, lan966x->dev);
	if (IS_ERR(phc->clock))
		return PTR_ERR(phc->clock);

	phc->index = index;
	phc->lan966x = lan966x;

Also, lan966x_ptp_init() only calls spin_lock_init(&lan966x->ptp_clock_lock),
spin_lock_init(&lan966x->ptp_ts_id_lock) and mutex_init(&lan966x->ptp_lock)
after the loop has registered every PHC.

A clock_gettime() on /dev/ptpN in that window would reach
lan966x_ptp_gettime64(). That function loads phc->lan966x, which is still
NULL, and calls spin_lock_irqsave(&lan966x->ptp_clock_lock, flags).

The changelog says this came from a static analysis of probe ordering in
network drivers. Would it make sense to fix lan966x as well, so stable
gets both drivers?

[ ... ]

> @@ -657,16 +656,16 @@ int sparx5_ptp_init(struct sparx5 *sparx5)
>  	if (!sparx5->ptp)
>  		return 0;

[Severity: High]
This is a pre-existing issue, but what happens to the PHCs when this early
return is taken?

sparx5->ptp is only set when the optional "ptp" interrupt exists and
SPX5_FEATURE_PTP is set. The DT binding allows leaving out the ptp
interrupt. In that case phc[].sparx5 stays NULL and ptp_clock_lock is
never initialised.

SPX5_FEATURE_PSFP is still set on those targets. sparx5_tc_flower_replace()
checks only that feature before it reaches the PTP clock:

sparx5_tc_flower_replace()
  sparx5_tc_flower_psfp_setup()
    sparx5_psfp_sg_add()
      sparx5_new_base_time()
        sparx5_ptp_gettime64(&sparx5->phc[SPARX5_PHC_PORT].info, &ts)

sparx5_ptp_gettime64() then dereferences phc->sparx5 == NULL. That is the
same oops this patch targets, and a tc flower filter with a gate action is
enough to trigger it.

The other caller of sparx5_new_base_time(), sparx5_tas_enable(), has a
guard:

	/* The base time is taken from the PTP clock */
	if (!sparx5->ptp)
		return -EOPNOTSUPP;

Should the PSFP path have the same check?

>  
> +	spin_lock_init(&sparx5->ptp_clock_lock);
> +	spin_lock_init(&sparx5->ptp_ts_id_lock);
> +	mutex_init(&sparx5->ptp_lock);

[Severity: Medium]
Is this still too late for the PTP IRQ and RX timestamp paths?

Earlier in sparx5_ptp_init(), before any of this state exists, the code
does:

	err = devm_request_threaded_irq(sparx5->dev, sparx5->ptp_irq,
					NULL, ops->ptp_irq_handler,
					IRQF_ONESHOT, "sparx5-ptp",
					sparx5);
	...
	sparx5->ptp = 1;

mchp_sparx5_probe() calls sparx5_frame_io_init() before
sparx5_ptp_init(), so the xtr/fdma RX handlers may already be running.
They are gated only by sparx5->ptp:

sparx5_ptp_rxtstamp() {
	if (!sparx5->ptp)
		return;

	phc = &sparx5->phc[SPARX5_PHC_PORT];
	sparx5_ptp_gettime64(&phc->info, &ts);
	...
}

A frame extracted between sparx5->ptp = 1 and the PHC loop would hit the
NULL phc->sparx5 in sparx5_ptp_gettime64() and the uninitialised
ptp_clock_lock.

The IRQ path can hit the same problem if the two-step timestamp FIFO holds
a stale entry at probe. That looks possible for three reasons:

  - sparx5_ptp_deinit() never drains the FIFO
  - the switch reset is optional and shared
  - sparx5_init_switchcore() skips RAM init when CORE_ENA is already set

In that case sparx5_ptp_irq_handler() or lan969x_ptp_irq_handler() can run
as soon as the IRQ is requested. It would take ptp_ts_id_lock and
ptp_clock_lock before they are initialised. It would also walk
port->tx_skbs before the skb_queue_head_init() at the end of
sparx5_ptp_init():

		spin_lock_irqsave(&port->tx_skbs.lock, flags);
		skb_queue_walk_safe(&port->tx_skbs, skb, skb_tmp) {

With a zeroed sk_buff_head, skb starts as NULL. NULL is not equal to the
queue head, so the loop body dereferences NULL.

Would it be better to set up the locks, the phc->sparx5 and phc->index
fields and tx_skbs, and to drain the FIFO, before
devm_request_threaded_irq() and sparx5->ptp = 1?

[Severity: High]
This is a pre-existing issue, but is ptp_ts_id_lock taken safely with
respect to softirqs?

sparx5_ptp_irq_handler() is a pure threaded handler with a NULL primary
handler, and irq_thread_fn() calls it without local_bh_disable(). It takes
the lock with a plain spin_lock():

		spin_lock(&sparx5->ptp_ts_id_lock);
		sparx5->ptp_skbs--;
		spin_unlock(&sparx5->ptp_ts_id_lock);

The transmit path takes the same lock and can run from NET_TX softirq. One
way to get there is when sparx5_ptp_txtstamp_request() returns -EBUSY and
the skb is requeued:

net_tx_action()
  ...
    sparx5_port_xmit_impl()
      sparx5_ptp_txtstamp_request()
        spin_lock_irqsave(&sparx5->ptp_ts_id_lock, flags);

Suppose a hardirq arrives on the same CPU while the IRQ thread holds the
lock. Softirqs run on irq_exit, and net_tx_action() can then spin on a
lock this CPU already holds.

lan969x_ptp_irq_handler() takes the same lock with spin_lock_irqsave().
Should sparx5_ptp_irq_handler() do the same?

>  	for (i = 0; i < SPARX5_PHC_COUNT; ++i) {
>  		err = sparx5_ptp_phc_init(sparx5, i, &sparx5_ptp_clock_info);
>  		if (err)
>  			return err;

[Severity: High]
This is a pre-existing issue, but are the clocks registered in earlier
iterations leaked when a later sparx5_ptp_phc_init() call fails?

The commit message says "no failure path needs additional rollback". That
holds for the moved assignments. However, this loop returns without
unregistering phc[0..i-1], and mchp_sparx5_probe() skips
sparx5_ptp_deinit():

	err = sparx5_ptp_init(sparx5);
	if (err) {
		dev_err(sparx5->dev, "Failed to initialize PTP\n");
		goto cleanup_frame_io;
	}

struct sparx5 is devm-allocated and embeds phc[].info, and
ptp_clock_register() keeps that pointer in ptp->info. When probe fails,
devres frees the struct, but /dev/ptp0 stays registered. A clock_gettime()
on it would then call through ptp->info->gettime64 in freed memory.

ptp_clock_unregister() does not handle an ERR_PTR. So the rollback would
need to unregister only the indices that succeeded, rather than reuse
sparx5_ptp_deinit().

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212073921.3135573-1-yuanfuxie%40stu.pku.edu.cn
