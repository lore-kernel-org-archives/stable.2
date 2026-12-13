Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797137117;
	b=3FeUcLfaX6dZ76G/XRKbW90oSnvzEzlr8c8IrU6zswSiNTkfJdVk2ag8GaXcYv8/PqY3
	 a3zQD5ta3GVLcno8kMXRTQw9P+mnMER6470/fpFARP+p8dUhMtXMu0d8zMwwexXJD4szm
	 DIht7aKXDcETSj1Cwi9ApAhzp8gNlLw9XqPfj9qKaB+VruPBpBKYUoZFvHf8YBZ8RuC75
	 0ZVbqYqNDpkZ+8+kup25qYx1loUuCsTiQYorMT/eldgSS0lffneBk2/JYb4L6XfSBqGyf
	 Znd1RbYGbnJ7gZNHyESI1yYOVV23sW0bFu1Fx4iP5rChT9t7MJgg9DUEZKnwGtVJF4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797137117;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LQagtqEqTnJdWbRHfH8D4J40gyvJFIyKKGAAelhqYao=;
	b=X154jUzJ2OBAw1MKdeRs7CGb+jaezlpaMrqjhRUVITW8tiYVTj6x9JappY4CGfgMOcZx
	 j6HhV3a3rGkVYJ06kez5vyXMf9e2KzaoCBGHPAhG3FF+trrMNw5TqwBb2wroWl5XqTdJJ
	 xTPo+wdn64oQY7O81yTHojkdYxOkb2QgIxaBue5RNTDSyoJ0cm+YbNBI1fxA/Tsx0DJCS
	 IMfD6HJ2GePqm3JInXYo01M1aoKYkUeEr4l4BXr/87o2DqLkGMb9Rz3Nbd4vvsAXWjzE0
	 emL2EP2OCQfzcSym08+0GEVSkDycpEnjMl0P8BLgvk0nMOEkGFgKihMH5CpozQ4xgUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6Qisp1A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61BFB606A329;
	Sun, 13 Dec 2026 04:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6Qisp1A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3A4C1F00936;
	Sun, 13 Dec 2026 04:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797137117;
	bh=LQagtqEqTnJdWbRHfH8D4J40gyvJFIyKKGAAelhqYao=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=T6Qisp1AGZy5vssHRDhxBibp1LJpXV4rq2TKKrtfRdLhmiuS6PQeFouXP9WDDDC6E
	 +qzMNKjB2r2bq6vne2zpqditX6lFKBWZRD2jvcUlAiEMzAUi5BNLCd8I5Ep/YYYjQj
	 JGOf/X07rikJ3apMfm/pK7jCZxmZVnlo9z6dFCHGlQXx01zB8w/H0BhNEqIDtJZynh
	 irXyVf/NED5QHp9jhU6oHcXdMn/ix78Y2n63Ri/kax38pF/8M+V+e4lG1FBM3bGafR
	 JNyiB1OoEHt4HryGR4CgapP9mWtVH1k3QVKgAGRbg8Bvz7VhMUWsLQFbqestYG6yHG
	 Xy0VdOnCtEk+Q==
Subject: Re: [PATCH net] FDDI: defza: Initialise ring_rmc_tx_size before
 requesting the IRQ
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: macro@orcam.me.uk, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, stable@vger.kernel.org
Date: Sun, 13 Dec 2026 04:45:16 +0000
Message-ID: <179713711624.3136.6882447473595200134@kernel.org>
In-Reply-To: <20261212044326.2938711-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212044326.2938711-1-yuanfuxie@stu.pku.edu.cn>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message claims that a TX_DONE in the window causes
  a divide-error oops and a 'Kernel panic - not syncing: Fatal exception…
- [Medium] The fix is incomplete.

--

FDDI: defza: Initialise ring_rmc_tx_size before requesting the IRQ

This patch moves the assignment of FZA_RING_TX_SIZE to fp->ring_rmc_tx_size
in fza_probe() so it happens before request_irq(). The aim is to stop
fza_tx() from dividing by a zero ring size if a TX_DONE event arrives as
soon as the shared handler is installed.

> The resulting divide error raises an oops in interrupt context,
> which panics the kernel ("Fatal exception in interrupt"):
>
>   Oops: divide error: 0000 [#1] SMP KASAN NOPTI
>   CPU: 0 UID: 0 PID: 85 Comm: insmod Tainted: G  O  7.3.0 #1 PREEMPT(lazy)
>   RIP: 0010:fza_interrupt+0xf8e/0x1780 [defza]

[ ... ]

>   Kernel panic - not syncing: Fatal exception in interrupt

[Severity: Medium]
Can this panic happen in any configuration where defza can be built?

DEFZA depends on FDDI && TC in drivers/net/fddi/Kconfig, and TC depends on
MACH_DECSTATION in arch/mips/Kconfig. There is no COMPILE_TEST, so the
driver only builds for MIPS DECstation.

arch/mips/Makefile always adds:

    cflags-y += $(call cc-option, -mno-check-zero-division)

So the compiler emits no teq trap after div/divu, and MIPS div/divu do not
raise an exception on a zero divisor. The result is just unpredictable.

Also, during probe ring_rmc_txd_index and ring_rmc_tx_index are both 0, so
the loop in fza_tx() exits straight away:

	while (1) {
		i = fp->ring_rmc_txd_index;
		if (i == fp->ring_rmc_tx_index)
			break;

The only division that runs is the trailing modulo. Its result only decides
whether the queue gets woken:

	if (((((fp->ring_rmc_txd_index - 1 + fp->ring_rmc_tx_size) -
	       fp->ring_rmc_tx_index) % fp->ring_rmc_tx_size) *
	     FZA_TX_BUFFER_SIZE) >= dev->mtu + dev->hard_header_len) {
		if (fp->queue_active) {

fp->queue_active is zero at probe time. It is only set in the
RUNNING/MAINTENANCE state change case of fza_interrupt().

The quoted trace is from x86_64 (RIP: 0010:, KASAN NOPTI, O taint). The
notes below the --- line say it came from an out-of-tree stub TURBOchannel
bus and a kprobe that busy-waits for 5 seconds. git am drops those notes.
Anyone reading the merged commit or a stable backport would see what looks
like a real interrupt-context panic.

Could the description and the Cc: stable justification be reworded to
describe this as hardening against an undefined C division, rather than as
a fix for an observed panic?

> The driver's own comment
> already notes that transmit done interrupts can trigger during reset,
> which is one way a TX_DONE event can be pending at request_irq()
> time.

Is this the reset that comment refers to? In the original code, the
comment and the assignment came right before fza_reset(), which runs after
request_irq(). So the reset in the comment was already covered.

The hardware int_mask is also only programmed in fza_do_reset(), which is
called from fza_reset():

	/* Enable all interrupt events we handle. */
	writew_o(fp->int_mask, &fp->regs->int_mask);

This doesn't seem to show that a TX_DONE could be pending from before
request_irq().

> diff --git a/drivers/net/fddi/defza.c b/drivers/net/fddi/defza.c
> index 9bfecc87d6b25..d3597121e55a4 100644
> --- a/drivers/net/fddi/defza.c
> +++ b/drivers/net/fddi/defza.c
> @@ -1365,6 +1365,11 @@ static int fza_probe(struct device *bdev)
>  	fza_regs_dump(fp);
>  	fza_do_shutdown(fp);
>  
> +	/* For some reason transmit done interrupts can trigger during
> +	 * reset.  This avoids a division error in the handler.
> +	 */
> +	fp->ring_rmc_tx_size = FZA_RING_TX_SIZE;
> +
>  	ret = request_irq(dev->irq, fza_interrupt, IRQF_SHARED, fp->name, dev);

[Severity: Medium]
Does this leave the other rings in the same state that this patch is
trying to fix?

Only ring_rmc_tx_size is set before the handler goes live. fp->int_mask is
already FZA_MASK_NORMAL at this point, which leaves RCV_POLL, SMT_TX_POLL
and FLUSH_TX unmasked. fza_interrupt() filters only on that software mask:

	int_event = readw_o(&fp->regs->int_event) & fp->int_mask;

fza_reset()->fza_do_reset() then writes the same mask to the hardware
int_mask register.

Until the INIT readback, these stay unset:

  - ring_hst_rx, ring_smt_tx, ring_smt_rx and ring_rmc_tx are NULL
  - the matching ring sizes are 0
  - fp->rx_skbuff[] is all NULL

The readback only happens after fza_reset() (up to 45 seconds) and
fza_init_send() (up to 3 seconds), so this window lasts seconds.

If one of these events is seen in that window:

  RX_POLL -> fza_rx()
	own = readl_o(&fp->ring_hst_rx[i].buf0_own);
	...
	frame = (struct fza_fddihdr *)skb->data;
	...
	fp->ring_hst_rx_index =
		(fp->ring_hst_rx_index + 1) % fp->ring_hst_rx_size;

  SMT_TX_POLL -> fza_tx_smt()
	own = readl_o(&fp->ring_smt_tx[i].own);
	...
	fp->ring_smt_tx_index =
		(fp->ring_smt_tx_index + 1) % fp->ring_smt_tx_size;

  FLUSH_TX -> fza_tx_flush()
	writel_o(FZA_RING_OWN_FZA, &fp->ring_smt_tx[i].own);
	fp->ring_smt_tx_index =
		(fp->ring_smt_tx_index + 1) % fp->ring_smt_tx_size;
	...
	own = readl_o(&fp->ring_rmc_tx[i].own);

The zero-divisor modulos are the same kind of bug this patch targets.
Unlike the division, the NULL-based MMIO accesses do fault on MIPS.

fza_do_shutdown() does not clear the write-1-to-clear int_event bits. If
the board reset leaves any of them set, the handler sees them as soon as
it runs.

With CONFIG_DEBUG_SHIRQ, __free_irq() also calls the handler one more time
on the err_out_irq path in fza_probe(). That path runs with the rings still
unset when fza_reset() or fza_init_send() fails.

There's no proof that the DEFZA posts these events before INIT. The driver
only documents a spurious TX_DONE during reset. This patch relies on the
same kind of trigger, though.

Would it work to limit fp->int_mask to the events needed for reset and
INIT (STATE_CHG and CMD_DONE, plus TX_DONE for the quirk), and switch to
FZA_MASK_NORMAL only after the INIT readback has filled in the rings?
Another option would be to have the ring handlers check that the rings are
valid first.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212044326.2938711-1-yuanfuxie%40stu.pku.edu.cn
