Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039917;
	b=GxY9vMA088wfTYbyr5sFoZGD21x+JzLUS3cuReIylYy80uR2xoNcUwYfh3+tWag8qwaY
	 QPQZ5VA9d2zgGQkrl09vkqGOAJ+n9TODpI8njnhJvEbHOhiHAXtt14thLFRpX/08CmlRA
	 U7V26f5R1k7H/6PA/5/YpikT1gnm1tosgqeugQQMnieulFsQX3sZv2dFiqmO33/KG2hKc
	 7e2UE6pgFZNcAk4x4e+XBXefX1+TiWn5hwUG4Km6JCng9KBB7w5CvdxDc1QZYaKghGwdM
	 asAPxF6P6hSxj3KiyXw3mzwhG/+H8TgsU2okEnCSfxFMJAbo5N2qSbHmzaninKbs0kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039917;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=r4jht8Kz8H3BYy9v0SjfKnWVVSni3gZ4RoVYkt0XGgk=;
	b=k7Qg5oX02Zc9QZObkjy58KRABsoQ767XZX6/eUkLborTFOnk1VLJuwd6iqBYbnY6AJT4
	 i30b9e1KChqITeWZH39OsfPBZXAcuQbEnxGeoz4RBpssGQV+YqmubVozAR3fIYsekvXPc
	 +IcWzoXYf08Q8sNWn77TVp6Y1TSoKF6PHQ8DAT+SS8uk3pC6TLucXM+bhL5GOs1HTSp6n
	 k5LHm6WsoHzLItFvgzWy0qzzFXXb59mPFJNMbBvf2FAFFMNKsBgb7sAgzUMKxq36pEAxe
	 ye2CW5dE8WPh8bOfQIo5ySXCZKNDv7Rbb/57I4PEKulN75dndLyry2CKi8JfFvl92Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7mVWNOH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0642C606A31A;
	Sat, 12 Dec 2026 01:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7mVWNOH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE81B1F00936;
	Sat, 12 Dec 2026 01:45:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039916;
	bh=r4jht8Kz8H3BYy9v0SjfKnWVVSni3gZ4RoVYkt0XGgk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=I7mVWNOHnnmtL49s0xy5A/jPmYt7mFGC8PtZzWoP18Rcy8BQmsg6trbJIjOwkJ5vQ
	 9KdgvFh0fUEoXQBkkLGqbVBqsuZycDFMRdvE0O9NDXeHyZ95NawLpoWV+ozbNMTVXE
	 q0NnU7MrBm9krpXhdVS3SDhmAOGuJO7iko1NBafjq4BoYkz9VVDbWkHobnNhgH3Hfl
	 +h227jiHEgHDAdXrKD7bKo7XVxOCAKIIOE0MvI3UBIrKJs8Zyvm5fVBbnwzMQGHhHp
	 vjz8o2Qj/YYOjRTkTqPeGkPzsJg4EVZ7s+ki0yznzMGuSYShdX7gn5Co9v+TDNy/Ku
	 i6UWlklShqQ8w==
Subject:
 Re: [PATCH net] net: lan966x: set phc->lan966x before ptp_clock_register()
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: horatiu.vultur@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 andrew+netdev@lunn.ch, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Sat, 12 Dec 2026 01:45:15 +0000
Message-ID: <179703991538.3148.17527757236969506028@kernel.org>
In-Reply-To: <D896ED83-6D04-406F-A51A-3073B7FF0504@stu.pku.edu.cn>
References: <D896ED83-6D04-406F-A51A-3073B7FF0504@stu.pku.edu.cn>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 3 (3) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch leaves the bug class it targets reachable through the
  PIN_SETFUNC ioctl, because lan966x_ptp_verify() reads the state of…
- [High] phc->clock is another back pointer the callbacks use, and it is
  still NULL while the clock is already public.
- [High] The same NULL dereference in lan966x_ptp_gettime64() is still
  reachable without opening /dev/ptpN, through the netdev RX timestamp…
- [Medium] With this patch the PHC callbacks work during probe, but the
  PTP time-of-day hardware is still programmed only after all three…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the sibling
  sparx5 driver has the same bug and it is not addressed.
- [High] This problem wasn't introduced by this patch, but a partial
  failure in lan966x_ptp_init() leaves PTP clocks registered after the…
- [High] This problem wasn't introduced by this patch, but
  lan966x_ptp_ext_irq_handler() can dereference a NULL phc->clock while…

--

net: lan966x: set phc->lan966x before ptp_clock_register()

This patch moves the phc->index and phc->lan966x assignments in
lan966x_ptp_phc_init() ahead of ptp_clock_register(). It also moves the
PTP lock initializers in lan966x_ptp_init() ahead of the registration
loop. The goal is to stop callbacks on a newly published /dev/ptpN from
using a NULL phc->lan966x or uninitialized locks during probe.

> diff --git a/drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c b/drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c
> index 9be2cfe6feeb7..613e2e1658147 100644
> --- a/drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c
> +++ b/drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c
> @@ -1024,13 +1024,12 @@ static int lan966x_ptp_phc_init(struct lan966x *lan966x,
>
>  	phc->info = *clock_info;
>  	phc->info.pin_config = &phc->pins[0];
> +	phc->index = index;
> +	phc->lan966x = lan966x;
>  	phc->clock = ptp_clock_register(&phc->info, lan966x->dev);

[Severity: High]
The callbacks also use phc->clock as a back pointer, and it is still NULL
after the clock becomes public. Inside ptp_clock_register(),
posix_clock_register() makes /dev/ptpN openable before the function
returns and before the result is stored here.

lan966x_ptp_perout() starts with:

	pin = ptp_find_pin(phc->clock, PTP_PF_PEROUT, rq->perout.index);

lan966x_ptp_extts() does the same with PTP_PF_EXTTS. ptp_find_pin() reads
ptp->info->n_pins without a NULL check.

Can a PTP_PEROUT_REQUEST ioctl in this window go through
ptp_perout_request()->lan966x_ptp_enable()->lan966x_ptp_perout() and
dereference NULL? PTP_EXTTS_REQUEST looks the same when ptp_ext_irq > 0.

The kretprobe in the reproducer runs before the caller stores the return
value, so phc->clock is NULL for the whole window. The commit message
says:

    so that the callbacks of the published clock always find the back
    pointer

That doesn't seem to hold for phc->clock.

[Severity: High]
This is a pre-existing issue and not one introduced by this patch, but
lan966x_ptp_ext_irq_handler() can also see a NULL phc->clock while probe
is still registering PHCs. lan966x_probe() requests the ptp-ext IRQ well
before it calls lan966x_ptp_init(), and the handler walks every PHC:

	phc = &lan966x->phc[i];
	pin = ptp_find_pin_unlocked(phc->clock, PTP_PF_EXTTS, 0);

ptp_find_pin_unlocked() calls mutex_lock(&ptp->pincfg_mux) without a NULL
check.

Take a case where phc[0] and phc[1] are registered, and phc[2] is inside
ptp_clock_register() with its info and pin_config already set. A user
issues PTP_PIN_SETFUNC (EXTTS) and then PTP_EXTTS_REQUEST on /dev/ptp0,
which enables the pin interrupt.

When the next external edge arrives, would the handler fault at i=2 on
phc[2].clock == NULL? Reordering the registration alone doesn't seem to
cover this, because the handler also has to cope with PHCs that are not
registered yet.

>  	if (IS_ERR(phc->clock))
>  		return PTR_ERR(phc->clock);
>
> -	phc->index = index;
> -	phc->lan966x = lan966x;
> -
>  	return 0;
>  }
>
> @@ -1043,16 +1042,16 @@ int lan966x_ptp_init(struct lan966x *lan966x)
>  	if (!lan966x->ptp)
>  		return 0;
>
> +	spin_lock_init(&lan966x->ptp_clock_lock);
> +	spin_lock_init(&lan966x->ptp_ts_id_lock);
> +	mutex_init(&lan966x->ptp_lock);

[Severity: High]
Is the same lan966x_ptp_gettime64() NULL dereference still reachable
through the netdev path? lan966x_probe() sets lan966x->ptp = 1, registers
the port netdevs through lan966x_probe_port()->register_netdev(), and only
then calls lan966x_ptp_init().

In that interval a port can be brought up and SIOCSHWTSTAMP issued.
lan966x_ptp_hwtstamp_set() sets port->ptp_rx_cmd = true and calls
mutex_lock(&lan966x->ptp_lock) before mutex_init() has run.

A frame received in register-extraction mode then goes through
lan966x_xtr_irq_handler()->lan966x_ptp_rxtstamp(), which only checks
lan966x->ptp and ptp_rx_cmd:

	phc = &lan966x->phc[LAN966X_PHC_PORT];
	lan966x_ptp_gettime64(&phc->info, &ts);

With phc->lan966x still NULL, wouldn't
spin_lock_irqsave(&lan966x->ptp_clock_lock) fault the same way as in the
trace in the commit message?

The TX side looks similar. With HWTSTAMP_TX_ON, a timestamped PTP frame
goes through
lan966x_port_xmit()->lan966x_ptp_txtstamp_request()->lan966x_ptp_txtstamp_old_release().
That function walks port->tx_skbs with skb_queue_walk_safe(). Since
skb_queue_head_init() for tx_skbs only runs at the end of
lan966x_ptp_init(), head->next would be NULL.

lan966x_ptp_init() still runs after the netdevs are visible. Should the
PTP software state be set up before register_netdev() instead?

> +
>  	for (i = 0; i < LAN966X_PHC_COUNT; ++i) {
>  		err = lan966x_ptp_phc_init(lan966x, i, &lan966x_ptp_clock_info);

[Severity: High]
This loop sets up and registers each PHC in one pass. Once phc[0] is
registered, phc[1] and phc[2] are still zeroed from the devm allocation.
phc[1].info.pin_config stays NULL until iteration i=1 runs.

lan966x_ptp_verify() checks every sibling PHC:

	for (i = 0; i < LAN966X_PHC_COUNT; ++i) {
		info = &lan966x->phc[i].info;
		...
		if (info->pin_config[pin].func == PTP_PF_PEROUT ||
		    info->pin_config[pin].func == PTP_PF_EXTTS)
			return -1;
	}

What happens if PTP_PIN_SETFUNC with func=PTP_PF_PEROUT or PTP_PF_EXTTS
is issued on /dev/ptp0 in that window? The call goes through
ptp_pin_setfunc()->ptp_set_pinfunc()->info->verify()->lan966x_ptp_verify().
With phc[0].lan966x now valid, it reaches i=1 and reads pin_config[pin]
through a NULL pointer.

The reproducer window in the commit message would hit this if
PIN_SETFUNC replaced clock_gettime(). Could info, pins, index and lan966x
be set up for all LAN966X_PHC_COUNT PHCs first, and the PHCs then
registered in a separate loop?

>  		if (err)
>  			return err;

[Severity: High]
This isn't a bug introduced by this patch, but if ptp_clock_register()
fails for i=1 or i=2, this returns without unregistering
phc[0..i-1].clock.

lan966x_probe() then does goto cleanup_fdb, which skips the cleanup_ptp
label, so lan966x_ptp_deinit() never runs. When probe fails, devres frees
struct lan966x, and phc[].info lives inside it.

Can the leftover /dev/ptpN then call into the lan966x callbacks with
ptp->info pointing into freed memory, and do MMIO through stale
lan966x->regs[]?

lan966x_ptp_deinit() can't serve as the unwind as written either. It
calls ptp_clock_unregister() on every entry, including an ERR_PTR one.

>  	}
>
> -	spin_lock_init(&lan966x->ptp_clock_lock);
> -	spin_lock_init(&lan966x->ptp_ts_id_lock);
> -	mutex_init(&lan966x->ptp_lock);
> -
>  	/* Disable master counters */
>  	lan_wr(PTP_DOM_CFG_ENA_SET(0), lan966x, PTP_DOM_CFG);

[Severity: Medium]
With this patch, adjfine, settime and adjtime on a registered PHC really
program PTP_DOM_CFG, PTP_CLK_PER_CFG and PTP_PIN_CFG during probe. The
time-of-day setup that follows still runs after all three clocks are
registered, and it doesn't take ptp_clock_lock. It writes ENA=0, sets
CLKCFG_DIS, writes the nominal increment into PTP_CLK_PER_CFG for every
domain, clears CLKCFG_DIS, and finally does:

	lan_wr(PTP_DOM_CFG_ENA_SET(0x7), lan966x, PTP_DOM_CFG);

Would a frequency set through adjfine on /dev/ptp0 in this window be
overwritten by the nominal value? The PTP core would still hold the
user's value in dialed_frequency.

lan966x_ptp_adjfine() also does a lan_rmw() of PTP_DOM_CFG under
ptp_clock_lock. Suppose that read sees ENA=0 after the first write here,
and its write-back lands after the ENA_SET(0x7) write. Can that leave all
three master counters stopped, with nothing to start them again?

sparx5_ptp_init() programs the hardware before it registers the clocks.
Could lan966x use the same order?

[Severity: High]
This is a pre-existing issue and not one introduced by this patch, but
the sparx5 driver has the same ordering. In
drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c,
sparx5_ptp_phc_init() does:

	phc->info = *clock_info;
	phc->clock = ptp_clock_register(&phc->info, sparx5->dev);
	if (IS_ERR(phc->clock))
		return PTR_ERR(phc->clock);

	phc->index = index;
	phc->sparx5 = sparx5;

sparx5_ptp_init() runs spin_lock_init(&sparx5->ptp_clock_lock),
spin_lock_init(&sparx5->ptp_ts_id_lock) and mutex_init(&sparx5->ptp_lock)
only after the registration loop.

sparx5_ptp_settime64() takes sparx5 = phc->sparx5, reads
sparx5->data->consts and then takes sparx5->ptp_clock_lock. Could a
clock_gettime() or clock_settime() on a new sparx5 /dev/ptpN in that
window hit the same NULL dereference? If so, should sparx5 get the same
fix?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/D896ED83-6D04-406F-A51A-3073B7FF0504%40stu.pku.edu.cn
