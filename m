Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173099;
	b=JAX5qUQAlpNacvDX8wKdyceOaibfaxxYqG+uqwrUndqSg6V0OJ/THVuhBGYFkcaizGAf
	 7e9b7liZO4rf9IN5v8JHl0Mk3+jfHutpnzog8nvu9m0nZyo3evKU7TDcWbA7VXFd3dPOQ
	 umhmqci5VKu23VGhLOiKbBEt3gIndJLooxPZUGOrgwxnJeux12nN20mXDVqCkFUno4/Vv
	 am9BCBvQE5y8UL1PiZ3Nh54gJIKnwAu1YxtRtgIUAQNq1GDX6rSm/fpo9jzAmuq0NaGhr
	 Y1oHchgh5PGjwW/qWWDmQSroVG1KHji4OrJK8MYE64DTniajhHyijTivXulfUWNFXZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173099;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YOi0v3Ok2d5naFzLf0H7hgUSi+ZT56d0qMcqWgrR7Bk=;
	b=2DGhk4JW+ZYt4SkfuGoQkAOYRcmWm66ab4cKsG5AIvEBj8dr5XpYfyB+isrGN+qzEluq
	 yczS/wuABNZYI68jgGIXc+WyZ2CkVEWZklpJi3J3hlWpH/e6lKdYKeq0d8h48l8RCXHTG
	 2xGrRbtODFM081JtOER4axAx6guygP+40bTGG+V7JHxu/vmsZEdmCHU84lLb2W4HaFMe+
	 +TgXilMb/iR8XVoE8LNSmZZLzcndEQOniRZ4zlGK+rJ/q7uGEhQbLFJch+1I9tOuM2VZp
	 m3sa1jqwimEs74YaTZuBcj9B8YDmSe1kWTW3DJAk42ujRfxk+RoqblpD8FHsBH0e42A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BmVO5P/l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B0D0606A31A;
	Fri, 25 Dec 2026 04:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BmVO5P/l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67E611F000DA;
	Fri, 25 Dec 2026 04:31:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798173099;
	bh=YOi0v3Ok2d5naFzLf0H7hgUSi+ZT56d0qMcqWgrR7Bk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BmVO5P/lbny4ZBcgRwwjpL9r3EURu8hDw/NctRRwiKfatCPLjR9dia6+d3UnL0jEp
	 x3+PNQnY5ZXPqBhaud/eqYDJckResufPHTx/Ga8dVuJHiXtNWxnkLz/hwuDok3aNko
	 lCn1LBv/7LM/3qrcytkOAPwQpVvNz03VfHzuuy6ZYp6mQ9Yt1BmqZb9rLi4YpmkdHR
	 8ifouTJ2v8c++EPykPI2p+BH5jy9zHH0S+P4CwZkfHQaNkra4398A4G+OvvihOiLV1
	 RLihmdHQgUMFyU2UIXX0YL971U1fk5j7vSP5oSqMhzc5u98XKlGNarrnvKZPVHFXdO
	 yFQbui7nkhEYA==
Subject: Re: [PATCH v4 01/10] can: rockchip_canfd: Initialise timestamp
 delayed work once in probe
From: netdev-bot+sashiko@kernel.org
To: lee@kernel.org
Cc: mkl@pengutronix.de, mailhol@kernel.org, pengpeng@iscas.ac.cn,
 haas@ems-wuensche.com, davem@davemloft.net, wg@grandegger.com,
 linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Fri, 25 Dec 2026 04:31:37 +0000
Message-ID: <179817309792.3130.16323609884123166176@kernel.org>
In-Reply-To: <20261223143500.2034586-2-lee@kernel.org>
References: <20261223143500.2034586-2-lee@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 (1) · High: 1 (2) · Medium: 0 (4) · Low: 0 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  rkcanfd_stop() cancels the timestamp work before it cancels the CAN…
- [High] This problem wasn't introduced by this patch, but rkcanfd_open()
  leaves NAPI enabled when request_irq() fails.
- [High] This problem wasn't introduced by this patch, but
  rkcanfd_start_xmit() can run while a bus-off restart resets the…
- [Medium] This problem wasn't introduced by this patch, but driver
  removal can leave the controller clocks enabled.
- [Medium] This problem wasn't introduced by this patch, but priv->tc is
  shared between rkcanfd_timestamp_work() (process context) and…
- [Medium] This problem wasn't introduced by this patch, but other MMIO
  readers are also not excluded from the reset pulse in…
- [Medium] This problem wasn't introduced by this patch, but a manual
  restart can start before the bus-off interrupt has finished its stop…
- [Low] This problem wasn't introduced by this patch, but the comment in
  rkcanfd_timestamp_init() (rockchip_canfd-timestamp.c:54-60) does not…
- [Low] This problem wasn't introduced by this patch, but the
  netdev_dbg() in rkcanfd_timestamp_init() (rockchip_canfd-…

--

can: rockchip_canfd: Initialise timestamp delayed work once in probe

This patch moves INIT_DELAYED_WORK() for priv->timestamp out of
rkcanfd_timestamp_init() and into a new rkcanfd_timestamp_setup() helper
called once from probe. It also drains the timestamp work synchronously at
the start of rkcanfd_chip_start(), before the controller reset is asserted.

Closes: https://sashiko.dev/#/bug/linux-57c7805f-a469-4fa0-8995-b51e7fafde50

> diff --git a/drivers/net/can/rockchip/rockchip_canfd-core.c b/drivers/net/can/rockchip/rockchip_canfd-core.c
> index 37c1c22c40c9f..cfe635d36e22e 100644
> --- a/drivers/net/can/rockchip/rockchip_canfd-core.c
> +++ b/drivers/net/can/rockchip/rockchip_canfd-core.c
> @@ -264,6 +264,7 @@ static void rkcanfd_chip_start(struct rkcanfd_priv *priv)
>  {
>  	u32 reg;
>  
> +	rkcanfd_timestamp_stop_sync(priv);
>  	rkcanfd_chip_set_reset_mode(priv);

[Severity: High]
Can the timestamp register still be read while the core and APB resets are
asserted, at bus-off entry rather than at restart?

The bus-off path in rockchip_canfd-core.c is unchanged and pulses the same
reset without waiting for a running rkcanfd_timestamp_work():

rkcanfd_irq()
  rkcanfd_handle_state_error_int()
    rkcanfd_chip_stop()
      rkcanfd_timestamp_stop()
        cancel_delayed_work()           <- does not wait
      __rkcanfd_chip_stop()
        rkcanfd_chip_set_reset_mode()
          reset_control_assert(priv->reset);
          udelay(2);
          reset_control_deassert(priv->reset);

If the work is already executing on another CPU, its read can land inside
that window:

rkcanfd_timestamp_work()
  timecounter_read(&priv->tc)
    rkcanfd_timestamp_read()
      rkcanfd_get_timestamp()           <- reads RKCANFD_REG_TIMESTAMP

The new rkcanfd_timestamp_stop_sync() only runs later, in
rkcanfd_chip_start(), so it covers the second reset pulse but not this first
one.

A synchronous cancel can't be used in hardirq context. Would this site need
something different, such as deferring the reset to process context or
serialising the timestamp read against the reset?

[Severity: Critical]
This is a pre-existing issue, but can the timestamp work be left armed after
rkcanfd_stop()?

rkcanfd_stop() in rockchip_canfd-core.c drains the timestamp work before
close_candev() cancels the restart work that can re-arm it:

	rkcanfd_chip_stop_sync(priv, CAN_STATE_STOPPED);
	close_candev(ndev);

	pm_runtime_put(ndev->dev.parent);

With a non-zero restart-ms and a preceding bus-off, this looks possible:

CPU0                                  CPU1
rkcanfd_stop()
  rkcanfd_chip_stop_sync()
    cancel_delayed_work_sync(
        &priv->timestamp)
                                      can_restart_work()
                                        can_restart()
                                          rkcanfd_set_mode()
                                            rkcanfd_chip_start()
                                              rkcanfd_timestamp_start()
                                                schedule_delayed_work()
  close_candev()
    cancel_delayed_work_sync(
        &priv->restart_work)

Nothing cancels priv->timestamp after that point.

After an interface down, the work would then read registers with the clocks
disabled by rkcanfd_runtime_suspend(). After driver unbind,
rkcanfd_remove()->free_candev() would free the private area that still
contains the armed timer and work item, giving a use-after-free.

The rkcanfd_timestamp_stop_sync() added here doesn't seem to help, because
the re-arm in rkcanfd_timestamp_start() happens after it.

[Severity: High]
This isn't a bug introduced by this patch, but can rkcanfd_start_xmit() run
while a bus-off restart is resetting the controller and the TX state?

The driver does not stop its TX queue on bus-off, and can_restart() in
drivers/net/can/dev/dev.c turns the carrier on before restarting the chip:

	netif_carrier_on(dev);
	err = priv->do_set_mode(dev, CAN_MODE_START);

rkcanfd_chip_start()->rkcanfd_chip_fifo_setup() then clears the TX state
without the TX lock:

	WRITE_ONCE(priv->tx_head, 0);
	WRITE_ONCE(priv->tx_tail, 0);
	netdev_reset_queue(priv->ndev);

If rkcanfd_start_xmit() fills an echo skb slot after can_flush_echo_skb() but
before this reset, the frame is lost while the slot stays occupied.

When that slot is used again, can_put_echo_skb() fails but tx_head still
advances. rkcanfd_rxstx_filter() then compares received frames against the
stale skb, so tx_tail stops moving. Would TX then stay stalled until the
interface is brought down and up?

In a tighter interleaving, netdev_sent_queue() runs before
netdev_reset_queue(), while the tx_head increment and the TX command land
after the restart. Could the later completion then hit this check in
dql_completed()?

	BUG_ON(count > num_queued - dql->num_completed);

The cancel_delayed_work_sync() added by this patch can sleep after the
carrier is turned on, so it lengthens this window when the timestamp work is
running.

[Severity: Medium]
This is a pre-existing issue, but are other register readers excluded from
the reset pulse in rkcanfd_chip_set_reset_mode()?

rkcanfd_get_berr_counter() in rockchip_canfd-core.c, reached from a netlink
link dump, only takes a runtime PM reference before
rkcanfd_get_berr_counter_corrected() does:

	bec->rxerr = rkcanfd_read(priv, RKCANFD_REG_RXERRORCNT);
	bec->txerr = rkcanfd_read(priv, RKCANFD_REG_TXERRORCNT);

That reference keeps the clocks on, but it doesn't exclude the bus-off
interrupt or can_restart_work() on another CPU from asserting the reset at
the same time.

Can this report invalid error counters, and also save non-zero ones in
priv->bec for later reuse?

rkcanfd_irq() is registered with IRQF_SHARED and reads RKCANFD_REG_INT
unconditionally. On a board where the interrupt line really is shared, could
it also read that register during the restart-time reset?

[Severity: Medium]
This is a pre-existing issue, but can a manual restart enter
rkcanfd_chip_start() before the bus-off interrupt has finished its stop
sequence?

In rkcanfd_handle_state_error_int() in rockchip_canfd-core.c, the bus-off
state is published first:

	can_change_state(ndev, cf, tx_state, rx_state);

	if (new_state == CAN_STATE_BUS_OFF) {
		rkcanfd_chip_stop(priv, CAN_STATE_BUS_OFF);
		can_bus_off(ndev);
	}

With restart-ms set to 0, can_restart_now() on another CPU accepts the
restart based on that state. It only synchronises with restart_work, not with
the running interrupt handler:

CPU0 (interrupt)                      CPU1 (manual restart)
can_change_state()
rkcanfd_chip_stop()
                                      can_restart_now()
                                        can_restart()
                                          netif_carrier_on()
                                          rkcanfd_chip_start()
can_bus_off()
  netif_carrier_off()

Would this leave the interface in the error-active state with the carrier
off, and further manual restarts failing with -EBUSY?

If CPU1 gets to rkcanfd_chip_start() before CPU0 is done with
rkcanfd_chip_stop(), can the interrupt also cancel the newly scheduled
timestamp work and reset the restarted chip?

>  
>  	/* Receiving Filter: accept all */
> @@ -929,6 +930,8 @@ static int rkcanfd_probe(struct platform_device *pdev)
>  			priv->can.ctrlmode_supported |= CAN_CTRLMODE_FD;
>  	}
>  
> +	rkcanfd_timestamp_setup(priv);
> +
>  	err = can_rx_offload_add_manual(ndev, &priv->offload,
>  					RKCANFD_NAPI_WEIGHT);
>  	if (err)

[Severity: High]
This isn't a bug introduced by this patch, but does rkcanfd_open() leave the
NAPI instance of this RX offload enabled when request_irq() fails?

In rkcanfd_open() in rockchip_canfd-core.c:

	can_rx_offload_enable(&priv->offload);

	err = request_irq(ndev->irq, rkcanfd_irq, IRQF_SHARED, ndev->name, priv);
	if (err)
		goto out_rkcanfd_chip_stop;
	...
out_rkcanfd_chip_stop:
	rkcanfd_chip_stop_sync(priv, CAN_STATE_STOPPED);
	pm_runtime_put(ndev->dev.parent);
out_close_candev:
	close_candev(ndev);
	return err;

The error path has no can_rx_offload_disable(), while rkcanfd_stop() does
call it.

On the next attempt to bring the interface up, would
can_rx_offload_enable()->napi_enable() then hit this check in
napi_enable_locked()?

	BUG_ON(!test_bit(NAPI_STATE_SCHED, &val));

[Severity: Medium]
This is a pre-existing issue, but can driver removal leave the controller
clocks enabled when the interface is up at unbind?

rkcanfd_stop() in rockchip_canfd-core.c drops the last runtime PM reference
asynchronously, and rkcanfd_unregister() then disables runtime PM:

rkcanfd_remove()
  rkcanfd_unregister()
    unregister_candev()
      rkcanfd_stop()
        pm_runtime_put()                <- queues an async idle request
    pm_runtime_disable()
      __pm_runtime_barrier()            <- cancels a pending request

If the idle request is still pending at that point, it is cancelled rather
than completed. rkcanfd_runtime_suspend() would then not run, and
clk_bulk_disable_unprepare() would be skipped.

Should rkcanfd_stop() use pm_runtime_put_sync() instead?

> diff --git a/drivers/net/can/rockchip/rockchip_canfd-timestamp.c b/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
> index 72774cd2f94b7..2be030f857ffe 100644
> --- a/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
> +++ b/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
> @@ -37,6 +37,11 @@ static void rkcanfd_timestamp_work(struct work_struct *work)
>  	schedule_delayed_work(&priv->timestamp, priv->work_delay_jiffies);
>  }

[Severity: Medium]
This is a pre-existing issue, but is priv->tc protected between
rkcanfd_timestamp_work() and rkcanfd_skb_set_timestamp() in
rockchip_canfd-timestamp.c?

The work calls timecounter_read() in process context, which updates the
timecounter in separate stores:

timecounter_read()
  timecounter_read_delta()
    tc->cycle_last = cycle_now;
  ...
  tc->nsec = nsec;

rkcanfd_skb_set_timestamp() reads both fields from hardirq context through
timecounter_cyc2time(), and neither side takes a lock or uses a sequence
counter.

If an RX, TX-done or error interrupt arrives between the two stores, can it
combine the new cycle_last with the old nsec? The skb hardware timestamp
would then be too old by up to one full work interval.

>  
> +void rkcanfd_timestamp_setup(struct rkcanfd_priv *priv)
> +{
> +	INIT_DELAYED_WORK(&priv->timestamp, rkcanfd_timestamp_work);
> +}
> +
>  void rkcanfd_timestamp_init(struct rkcanfd_priv *priv)
>  {
>  	const struct can_bittiming *dbt = &priv->can.fd.data_bittiming;

[Severity: Low]
This isn't a bug introduced by this patch, but the comment in
rkcanfd_timestamp_init() in rockchip_canfd-timestamp.c doesn't seem to match
the code below it:

	/* At the standard clock rate of 300Mhz on the rk3658, the 32
	...
	 * Divide it down to a reasonable rate, at least twice the bit
	 * rate.
	 */
	bitrate = max(bt->bitrate, dbt->bitrate);
	div = min(DIV_ROUND_UP(priv->can.clock.freq, bitrate * 2),

Since the divider is rounded up, isn't the resulting rate at most twice the
bit rate whenever the prescaler clamp doesn't apply? With a 300 MHz clock and
an 8 Mbit/s data bitrate, div is 19 and the rate is about 15.79 MHz, below
16 MHz.

The comment also says rk3658, while rkcanfd_of_match[] only lists rk3568 and
rk3588 variants.

> @@ -73,7 +78,6 @@ void rkcanfd_timestamp_init(struct rkcanfd_priv *priv)
>  	max_cycles = min(max_cycles, cc->mask);
>  	work_delay_ns = clocksource_cyc2ns(max_cycles, cc->mult, cc->shift);
>  	priv->work_delay_jiffies = div_u64(work_delay_ns, 3u * NSEC_PER_SEC / HZ);
> -	INIT_DELAYED_WORK(&priv->timestamp, rkcanfd_timestamp_work);
>  
>  	netdev_dbg(priv->ndev, "clock=%lu.%02luMHz bitrate=%lu.%02luMBit/s div=%u rate=%lu.%02luMHz mult=%u shift=%u delay=%lus\n",
>  		   priv->can.clock.freq / MEGA,

[Severity: Low]
This is a pre-existing issue, but does this netdev_dbg() in
rkcanfd_timestamp_init() print the wrong bitrate fraction?

The format uses %02lu, which needs hundredths, but the argument gives tenths:

		   bitrate / MEGA,
		   bitrate % MEGA / KILO / 100,

A 500 kbit/s bitrate would be logged as 0.05MBit/s instead of 0.50MBit/s. The
clock and rate arguments in the same call divide by 10.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223143500.2034586-1-lee%40kernel.org
