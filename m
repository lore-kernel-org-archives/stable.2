Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348542;
	b=IMco8jI9XDWvhM7aB6E0zXro19evyOv1eOnYIxC6J/j+rbmqd252ZOcyjCUl1A85d0sI
	 uM3rxOcbACh2v+cRYbCPsAtucgR08pC7QD05Nw1zpBD6ByrRWHziNlhdxJPA4EWgjNuFi
	 g9sGFGnD9+iOSqdhXpB1Y2ny45kwBipJg6VzygLA2+YoO+VS7FBmeQEHiExPwg0EpTq6+
	 VZ8YOFfzw1h8jqaabhv/20HKRv3NvKnswjpWTqpu9cqujm9Sm7tW+vc5KxWRxkXDHwI8+
	 mgNdsUU8HNAYdu650d+5clWJigXK2MIqPbFHa2OBCyI3w9tfReeau3/yPUp2xdpFL7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348542;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jgqsInGwSFf+ssEK7sHmNHdMr8K2kkS/xnkTg7lA1EA=;
	b=ubG0ZlxRujinXZomgkIzRDzP/1F+wRb+wOibQ00e3+tHpuy1cM8avA4HttN4g7YoljUM
	 PvEZxzgiAR6A+G+n5MmVDs2Bxgo7cz890jGb83FWVopXm1kB7+MROmDKjB0Bh6+9qjEoZ
	 SW8BIIPfU+GPBelGZQ7nmwtIAV1ip7QD5A56+lX1IgsE7puziYS7M/1slJs1LnaU+ykUP
	 WV1WYeEvmRBoq18XrBCNqqVpaAnNjUk2beR18ILqK3YWbaXnkBrR1mobVdxL0qU/Rk0XF
	 4enyz72q2GhMOoQF2AQX51873BInXcqFPjyIaJRFdRsW8MBpwerhYCD+WknsidDCuSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UtGLLKfK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 663DB606A31D;
	Tue, 15 Dec 2026 15:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UtGLLKfK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DF981F00936;
	Tue, 15 Dec 2026 15:29:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348542;
	bh=jgqsInGwSFf+ssEK7sHmNHdMr8K2kkS/xnkTg7lA1EA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UtGLLKfKgZ0SX4U6eQSzrsRB6InttT6uM9183wdzJV4gZh6GffiNWq1x1DYd4Sofj
	 LgI19IrorrsY9gezve3OBmDu0Q3vNyrfd0mERghbnSl0QXtH3BmpTunMh7wiCCMhxq
	 us+plCbmdVxfgdFyjAwyROchZGZCDyajfpSGMxwob5E4JhDRic7ZyfdQ8ogVZV6Uj3
	 tVt9mtE+q8+748WpB97yB7Wl0xGA/TUANfLNbBpnvYggu7bKanSP7ndrOy7B0NOQ4B
	 lBbNxEfGaat9JIzgMu2/aBbn8Qr9Afzrvoh+ffbCHZqgbGjnZyCvFLBNGesdPvHu+L
	 /pn53FbyuXjrw==
Subject: Re: [PATCH] ptp: qoriq: request IRQ after driver state is initialized
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: yangbo.lu@nxp.com, richardcochran@gmail.com, netdev@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Tue, 15 Dec 2026 15:29:01 +0000
Message-ID: <179734854114.3136.3245600282584022392@kernel.org>
In-Reply-To: <20261211150033.1661866-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211150033.1661866-1-yuanfuxie@stu.pku.edu.cn>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch fixes the probe side but leaves the remove side
  running the ISR on invalid state.
- [Medium] The new request_irq() failure path in ptp_qoriq_probe() leaves
  the 1588 timer running.

--

ptp: qoriq: request IRQ after driver state is initialized

This patch moves request_irq() in ptp_qoriq_probe() so it runs after
ptp_qoriq_init() succeeds. The shared-line ISR then no longer runs
against an uninitialized lock and a NULL ->read pointer. It also
reroutes the early error exits and adds a no_irq unwind label.

> diff --git a/drivers/ptp/ptp_qoriq.c b/drivers/ptp/ptp_qoriq.c
> index bcd29104effe7..a194fd8314910 100644
> --- a/drivers/ptp/ptp_qoriq.c
> +++ b/drivers/ptp/ptp_qoriq.c

[ ... ]

> @@ -654,15 +649,22 @@ static int ptp_qoriq_probe(struct platform_device *dev)
>  	if (err)
>  		goto no_clock;
>  
> +	err = request_irq(ptp_qoriq->irq, ptp_qoriq_isr, IRQF_SHARED,
> +			  DRIVER, ptp_qoriq);

[Severity: High]
The commit message says "the remove path is unchanged". Is the remove
path safe, though, given that this IRQ is IRQF_SHARED?

ptp_qoriq_remove() calls ptp_qoriq_free(), which unmaps the registers
before it releases the IRQ:

drivers/ptp/ptp_qoriq.c:ptp_qoriq_free() {
    ...
	ptp_clock_unregister(ptp_qoriq->clock);
	iounmap(ptp_qoriq->base);
	free_irq(ptp_qoriq->irq, ptp_qoriq);
}

With CONFIG_DEBUG_SHIRQ=y, __free_irq() always makes one more handler
call for shared actions:

kernel/irq/manage.c:__free_irq() {
    ...
	if (action->flags & IRQF_SHARED) {
		local_irq_save(flags);
		action->handler(irq, dev_id);
		local_irq_restore(flags);
	}
    ...
}

That call goes into ptp_qoriq_isr(), which reads through
regs->ctrl_regs. regs->ctrl_regs points into the base that iounmap()
just removed:

	val = ptp_qoriq->read(&regs->ctrl_regs->tmr_tevent);
	mask = ptp_qoriq->read(&regs->ctrl_regs->tmr_temask);

Doesn't this fault on every rmmod or unbind under the same DEBUG_SHIRQ
setup the commit message uses as its reproducer? Without DEBUG_SHIRQ, a
real interrupt from another device on the shared line can arrive between
iounmap() and free_irq() and hit the same path.

Should free_irq() be moved ahead of ptp_clock_unregister() and iounmap()
in ptp_qoriq_free(), so that it mirrors the new probe order?

> +	if (err) {
> +		pr_err("request_irq failed\n");
> +		goto no_irq;
> +	}
> +
>  	platform_set_drvdata(dev, ptp_qoriq);
>  	return 0;
>  
> +no_irq:
> +	ptp_clock_unregister(ptp_qoriq->clock);
> +no_clock:
>  	iounmap(base);

[Severity: Medium]
Does this error path leave the 1588 timer running?

request_irq() now runs after ptp_qoriq_init() has already started the
hardware. ptp_qoriq_init() programs TMR_ADD, TMR_PRSC and the FIPER
registers, arms the alarm through set_alarm(), and then enables the
timer:

	ptp_qoriq->write(&regs->ctrl_regs->tmr_ctrl,
			 tmr_ctrl|FIPERST|RTPE|TE|FRD);

request_irq() can fail, for example with -EBUSY when another device
holds the line non-shared. In that case no_irq only calls
ptp_clock_unregister() and then iounmap(). Nothing clears TMR_TEMASK or
TMR_CTRL, which ptp_qoriq_free() does on remove:

	ptp_qoriq->write(&regs->ctrl_regs->tmr_temask, 0);
	ptp_qoriq->write(&regs->ctrl_regs->tmr_ctrl,   0);

ptp_clock_unregister()->ptp_disable_all_events() only turns off PPS and
pin-routed EXTTS. ptp_qoriq_caps has n_pins = 0, so it doesn't stop the
counter or the FIPER outputs.

Before this patch, a request_irq() failure happened before the hardware
was touched. Should the no_irq unwind clear TMR_TEMASK and TMR_CTRL
before unregistering and unmapping, as ptp_qoriq_free() does?

>  no_ioremap:
>  	release_resource(ptp_qoriq->rsrc);
> -no_resource:
> -	free_irq(ptp_qoriq->irq, ptp_qoriq);
>  no_node:
>  	kfree(ptp_qoriq);
>  no_memory:

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211150033.1661866-1-yuanfuxie%40stu.pku.edu.cn
