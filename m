Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173100;
	b=oxOqTxkRWZEKFOXvF0unKEHt54z8pvCO97NTLXlBBFPxsLBF1h9Csv5OZ8Lz1IsehtVs
	 6QpMaLVvVYfHH9J1nGjmjDgGJtZ1C1iej8ga6cYxE/xhsfLB3xIO2TuseEU+CiCFVWyc4
	 Ys03pFxUMmOoVDA3qJQO0bTKa81EdYK3xlkkufsciztSuBCfSfBGHFDf5ntgzgxd1E4GH
	 8JHVgckRLnoG2g+3MT+D6ZNJLVuaHBTVW/nK8ZWxYMDQTWprYpJ3K2oFHYHBcvkpfHRp5
	 6bVnSlZv3vbPyqQNiolEt++eEDJdg9B4DNHZ268bXXSkstipVI7k8lUnX71s2+jOiPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173100;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Cj70L+WkVFOE694O0ZWX45M6i9ygRAEy1d7s9m7WhPM=;
	b=ZQJaqQE0bVkA2XmkBMQUoEiQl+sDL53tl30vdJn8xpocgPHBAQDQn7h8PysW/osfKvMk
	 En0VBGSrQ8AUtNPaNoHL2JtGhoO3gTUvKC70xvtAx59pgQ+p5VRhqsbJSkRwbP6CbSMpH
	 R5u6vP+8tyVMhJof2b214Fq5OtrVbehZ2lzrpg98w1sIN7M8oY45emHe6/s9q9YqbzP2e
	 iuDCjnrh3/QNZN9GCXRzdYn4enC6ENqO/KFTpG+VA7ZQzr3D+XaYnm8zAz+aB/rHtEAlp
	 RD4P+QSzH7s/9sTjy1DToOwozpYHP9QubQpJcoEl3ZZ6sQ6vuLlj+3pLbmV9YLbTiZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYSkPTzD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F4B606A337;
	Fri, 25 Dec 2026 04:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYSkPTzD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A015B1F000DC;
	Fri, 25 Dec 2026 04:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798173100;
	bh=Cj70L+WkVFOE694O0ZWX45M6i9ygRAEy1d7s9m7WhPM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NYSkPTzDF5MoTCahdG0Nq544gvR1cKpwl3yQJfR341cFRRVE+0P/p36qL0EVPIhWH
	 Rc4nOjWKcWZQ1dHVpIYUcOs1zKd65WOXSmUNBYGa9Ggdg6kos5JuJmNpjoufK1jPT3
	 uMsxYLCxNlCg4Jocw+C6tCH7XOitZ+xHv3JU3bPsAlbi7Fk/JKTmhOYE5aU+W8oTwl
	 cWarrZdxv4lJxbQsdwuAAN+f7WyJ3uAtHKju9aZtCJ7Zj0j7YnoHMeyrLb6KrYuUvs
	 EKxQuIKQPkIzS1f4Lx/huASrg8K0ebAoxUu38R5Zp4zqMTYvspPwYlsK4YJC0ToxGI
	 tpA2q8i6R+iWg==
Subject: Re: [PATCH v4 03/10] can: hi311x: Hold hi3110_lock across
 CAN_MODE_START in hi3110_do_set_mode()
From: netdev-bot+sashiko@kernel.org
To: lee@kernel.org
Cc: mkl@pengutronix.de, mailhol@kernel.org, pengpeng@iscas.ac.cn,
 haas@ems-wuensche.com, davem@davemloft.net, wg@grandegger.com,
 linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Fri, 25 Dec 2026 04:31:39 +0000
Message-ID: <179817309923.3130.5375510840705185029@kernel.org>
In-Reply-To: <20261223143500.2034586-4-lee@kernel.org>
References: <20261223143500.2034586-4-lee@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 3 (2) · Medium: 0 (3) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix leaves an skb double-free reachable in the same bus-off
  restart path.
- [High] hi3110_stop() (drivers/net/can/spi/hi311x.c:540-567) never
  cancels or flushes the driver's own priv->restart_work, so a restart…
- [High] The reordered hi3110_stop() can still double-free the echo skb.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the
  hi3110_open() error path can deadlock.
- [High] This problem wasn't introduced by this patch, but mcp251x has
  the same double-free that is being fixed here.
- [Medium] This problem wasn't introduced by this patch, but a failed
  hardware restart is reported as successful.
- [Medium] This problem wasn't introduced by this patch, but
  hi3110_set_normal_mode() does not verify that the controller entered…
- [Medium] This problem wasn't introduced by this patch, but
  hi3110_can_probe() leaks a regulator enable when alloc_workqueue()…
- [Low] This problem wasn't introduced by this patch, but a manual CAN
  restart resets and reconfigures the controller twice.

--

can: hi311x: Hold hi3110_lock across CAN_MODE_START in hi3110_do_set_mode()

This commit takes priv->hi3110_lock around hi3110_clean() and the restart
state updates in hi3110_do_set_mode(), to close a double-free of priv->tx_skb
against hi3110_tx_work_handler(). It also moves close_candev() outside the
lock in the hi3110_open() error path, and after free_irq() in hi3110_stop().

Closes: https://sashiko.dev/#/bug/linux-5c2b4914-3107-4f02-ac3f-e3a852de8e89

> diff --git a/drivers/net/can/spi/hi311x.c b/drivers/net/can/spi/hi311x.c
> index 076a3efa1bfff..9a0e5caabaadc 100644
> --- a/drivers/net/can/spi/hi311x.c
> +++ b/drivers/net/can/spi/hi311x.c
> @@ -388,12 +388,14 @@ static int hi3110_do_set_mode(struct net_device *net, enum can_mode mode)
>  
>  	switch (mode) {
>  	case CAN_MODE_START:
> +		mutex_lock(&priv->hi3110_lock);
>  		hi3110_clean(net);

[Severity: High]
Can the echo skb still be freed twice in this same restart path? The new
locked section starts only after can_restart() has already flushed the echo
skbs without the driver lock:

drivers/net/can/dev/dev.c:can_restart() {
    ...
	/* No synchronization needed because the device is bus-off and
	 * no messages can come in or go out.
	 */
	can_flush_echo_skb(dev);
    ...
	err = priv->do_set_mode(dev, CAN_MODE_START);
    ...
}

With automatic restart enabled (restart_ms != 0), hi3110_can_ist() does not
set force_quit on bus-off, so it keeps running and can reach:

drivers/net/can/spi/hi311x.c:hi3110_can_ist() {
    ...
		if (priv->tx_busy && statf & HI3110_STAT_TXMTY) {
			net->stats.tx_packets++;
			net->stats.tx_bytes += can_get_echo_skb(net, 0, NULL);
    ...
}

The threaded handler holds hi3110_lock here, but can_flush_echo_skb() does
not. If both load echo_skb[0] before either clears it, wouldn't the handler
use an skb that was already freed, pass it to netif_rx() and free it again?

This needs the controller to report TXMTY while tx_busy is still set during
bus-off. That could not be confirmed from the source, but nothing in the
driver appears to prevent it.

[Severity: High]
This is a pre-existing issue in a sibling driver and was not introduced by
this patch, but does mcp251x need the same fix?

In drivers/net/can/spi/mcp251x.c, mcp251x_do_set_mode() calls mcp251x_clean()
and updates can.state, restart_tx and after_suspend without holding mcp_lock.
If a frame is queued in tx_skb during a bus-off restart, can this happen?

CPU0
can_restart()
  mcp251x_do_set_mode()
    mcp251x_clean()
      dev_kfree_skb(priv->tx_skb);

CPU1
mcp251x_tx_work_handler()
  mutex_lock(&priv->mcp_lock);
  mcp251x_clean()
    dev_kfree_skb(priv->tx_skb);

Both can load the same tx_skb pointer before either one stores NULL.

A matching fix would also need the close_candev() reordering, because
mcp251x_open() calls close_candev() with mcp_lock held in its error path, and
mcp251x_stop() calls it before free_irq().

>  		/* We have to delay work since SPI I/O may sleep */
>  		priv->can.state = CAN_STATE_ERROR_ACTIVE;

[Severity: Medium]
This isn't a bug introduced by this patch, but is a failed hardware restart
reported as successful here?

hi3110_do_set_mode() sets CAN_STATE_ERROR_ACTIVE and returns 0 before the
hardware is touched, so can_restart() counts a successful restart and leaves
the carrier on. The worker then ignores the results of the reset and the mode
change:

drivers/net/can/spi/hi311x.c:hi3110_restart_work_handler() {
    ...
		hi3110_hw_reset(spi);
		hi3110_setup(net);
		hi3110_clean(net);
		hi3110_set_normal_mode(spi);
		netif_wake_queue(net);
    ...
}

If hi3110_hw_reset() returns an SPI error or -ENODEV, or
hi3110_set_normal_mode() returns -EBUSY, the TX queue is still woken on a
controller that may not be running.

A later manual restart is then refused by can_restart_now() with -EBUSY,
because can.state is no longer CAN_STATE_BUS_OFF.

>  		priv->restart_tx = 1;
>  		if (priv->can.restart_ms == 0)
>  			priv->after_suspend = HI3110_AFTER_SUSPEND_RESTART;

[Severity: Low]
This is a pre-existing issue, but does a manual restart reset and reconfigure
the controller twice?

When restart_ms == 0, both restart_tx and HI3110_AFTER_SUSPEND_RESTART are set
here. hi3110_restart_work_handler() in drivers/net/can/spi/hi311x.c tests them
in two independent blocks:

	if (priv->after_suspend) {
		hi3110_hw_reset(spi);
		hi3110_setup(net);
		if (priv->after_suspend & HI3110_AFTER_SUSPEND_RESTART) {
			hi3110_set_normal_mode(spi);
    ...
	if (priv->restart_tx) {
		priv->restart_tx = 0;
		hi3110_hw_reset(spi);
		hi3110_setup(net);
		hi3110_clean(net);
		hi3110_set_normal_mode(spi);

So a single invocation runs the full reset sequence in both. The final state
looks correct, but the second pass seems redundant.

> +		mutex_unlock(&priv->hi3110_lock);
>  		queue_work(priv->wq, &priv->restart_work);
>  		break;
>  	default:
> @@ -540,10 +542,9 @@ static int hi3110_stop(struct net_device *net)
>  	struct hi3110_priv *priv = netdev_priv(net);
>  	struct spi_device *spi = priv->spi;
>  
> -	close_candev(net);
> -
>  	priv->force_quit = 1;
>  	free_irq(spi->irq, priv);
> +	close_candev(net);

[Severity: High]
Can the echo skb flush in close_candev() still race with the driver's own work
items? Moving it after free_irq() excludes the threaded IRQ handler, but
hi3110_stop() does not stop priv->restart_work or priv->tx_work, and
hi3110_lock is not held at this point.

For example, suppose the system suspends with a frame in flight, so tx_busy
and echo_skb[0] are both set. hi3110_can_resume() then queues
priv->restart_work, and userspace brings the interface down:

CPU0
hi3110_restart_work_handler()
  mutex_lock(&priv->hi3110_lock);
  hi3110_clean()
    can_free_echo_skb()
      dev_kfree_skb_any(skb);

CPU1
hi3110_stop()
  free_irq()
  close_candev()
    can_flush_echo_skb()
      kfree_skb(priv->echo_skb[i]);

can_free_echo_skb() clears the slot only after freeing the skb, so can both
CPUs free the same echo_skb[0]?

Would it work to stop the core restart work first, then cancel tx_work and
restart_work synchronously without holding hi3110_lock, and only then flush
the echo skbs?

[Severity: High]
Can a restart still complete after hi3110_stop() has returned? close_candev()
cancels only the delayed restart_work in struct can_priv. The separate
restart_work in struct hi3110_priv is never cancelled or flushed here.

If the core work has already run hi3110_do_set_mode(), then restart_tx is set
and priv->restart_work is queued on priv->wq. If hi3110_stop() gets
hi3110_lock first, the sequence looks like:

hi3110_stop()
  hi3110_hw_sleep(spi);
  priv->can.state = CAN_STATE_STOPPED;
  mutex_unlock(&priv->hi3110_lock);

hi3110_restart_work_handler()
  mutex_lock(&priv->hi3110_lock);
  if (priv->restart_tx)
    hi3110_hw_reset(spi);
    hi3110_set_normal_mode(spi);
    netif_wake_queue(net);

Wouldn't that re-enable TX and the interrupt sources with no handler
installed, set CAN_STATE_ERROR_ACTIVE and wake the queue of a closed
interface?

The new ordering also seems to add a way to get here. A pending core restart
used to be cancelled on entry to hi3110_stop(), but it can now expire while
free_irq() is waiting and queue the driver work.

On driver removal, hi3110_can_remove() disables the supply before
destroy_workqueue() drains this work:

	hi3110_power_enable(priv->power, 0);

	destroy_workqueue(priv->wq);

Can the handler then do SPI I/O to an unpowered chip?

>  
>  	mutex_lock(&priv->hi3110_lock);
>  
> @@ -792,8 +793,8 @@ static int hi3110_open(struct net_device *net)
>   out_close:
>  	hi3110_power_enable(priv->transceiver, 0);
>   out_close_candev:
> -	close_candev(net);
>  	mutex_unlock(&priv->hi3110_lock);
> +	close_candev(net);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can the
same error path deadlock in free_irq()? The out_free_irq label just above this
hunk still calls it with hi3110_lock held:

drivers/net/can/spi/hi311x.c:hi3110_open() {
    ...
 out_free_irq:
	free_irq(spi->irq, priv);
	hi3110_hw_sleep(spi);
    ...
}

hi3110_can_ist() takes the same lock before it tests force_quit:

	mutex_lock(&priv->hi3110_lock);

	while (!priv->force_quit) {

If the level-high interrupt fires after request_threaded_irq(), and
hi3110_hw_reset() or hi3110_set_normal_mode() then fails, free_irq() waits in
__synchronize_irq() for a handler that is blocked on the mutex held by
hi3110_open().

mcp251x_open() in drivers/net/can/spi/mcp251x.c has a comment describing this
deadlock. It avoids it by setting force_quit and calling free_irq() after the
unlock. Could the same approach be used here?

[Severity: Medium]
This isn't a bug introduced by this patch, but can hi3110_open() miss a failed
mode change and never reach this error path? It relies on the return value of
hi3110_set_normal_mode(), which overwrites the requested mode with the
readback before comparing:

drivers/net/can/spi/hi311x.c:hi3110_set_normal_mode() {
    ...
	hi3110_write(spi, HI3110_WRITE_CTRL0, reg);

	/* Wait for the device to enter the mode */
	mdelay(HI3110_OST_DELAY_MS);
	reg = hi3110_read(spi, HI3110_READ_CTRL0);
	if ((reg & HI3110_CTRL0_MODE_MASK) != reg)
		return -EBUSY;
    ...
}

This only detects bits set outside the mode field. If the controller is still
in init or sleep mode after the delay, the check passes, can.state becomes
CAN_STATE_ERROR_ACTIVE and hi3110_open() wakes the TX queue.

Should the readback be compared with the mode that was requested?

[Severity: Medium]
This is a pre-existing issue in another function and was not introduced by
this patch, but does hi3110_can_probe() leave the vdd regulator enabled when
alloc_workqueue() fails?

drivers/net/can/spi/hi311x.c:hi3110_can_probe() {
    ...
	ret = hi3110_power_enable(priv->power, 1);
	if (ret)
		goto out_clk;
    ...
	if (!priv->wq) {
		ret = -ENOMEM;
		goto out_clk;
	}
    ...
 error_probe:
	destroy_workqueue(priv->wq);
	priv->wq = NULL;
	hi3110_power_enable(priv->power, 0);

 out_clk:
	clk_disable_unprepare(clk);
    ...
}

The jump to out_clk skips the hi3110_power_enable(priv->power, 0) call under
error_probe. The devm cleanup then calls regulator_put() on a regulator that
is still enabled, which would trigger WARN_ON(regulator->enable_count) in
_regulator_put().

>  	return ret;
>  }
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223143500.2034586-1-lee%40kernel.org
