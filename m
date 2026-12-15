Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349483;
	b=dyfXyIh8m5KMrvbs11GjN3Iei01sRgZrERPsI1KYj0i4xySJpMX5ImYmwtL2zDVZ7+RB
	 qVsxSmhd0VZWEJAzziHs8Pl3o4vdghwYFba5GdIfHNU+BFjPF8CmgU7vggYeKrlmtZaLs
	 r3+4uc92+rgLoEk+cjYI7Vc32XsUh6KCrSQ7BicoV+h6qel34PO2Ja9OPQTxHLlXGynEa
	 6moyAylcLln7WQnMa/g/rxucC/sTOtjMtbbre1iR8WKXuoxxME25L3DiyAeqGiB0Dq5bR
	 IQad/1q8gCR1uD0sCELv7Tn1LeX2V/k5RMDWbSWVAoDjDLmxkPVPs/qXvU6MWW9pl/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349483;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UDfOT3LDBoRRc6hlvOI/4z9y3oyn/smSCPzCAXrjUQQ=;
	b=lDCsZCa/93BvEwJ+0t/NnQbCRrxcA/n+EEjREO/G6vkT7CSLtd8VwXByFtppZeKcK2h1
	 mHoFS0gd9LQMP503k9kJxb5ri1czn8DVbY98QVEjvfU59NFeD0LGE9yXSc1JinGRlk+YO
	 w6vghN5m+WIyxMiJiy1Q8/nZV+h5NNXwERSgqvwARYfYw6icjVGzr/cGSLgyl+CB2qz+0
	 v4kEhxCtTOM3SnV+dnm8Xy7xE+r9n36pJT81WMHequhQacdaW8Ns9qAYohHK3wqjuSSS6
	 U8DIRDi5DgdqBQIwF+r1NK87t6UxsOmOIwaPOjIcan3dJMNPZoy9hixqG/JCT/0CW1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6EWBLQE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBB7606A32C;
	Tue, 15 Dec 2026 15:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6EWBLQE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64B1F1F01571;
	Tue, 15 Dec 2026 15:44:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349482;
	bh=UDfOT3LDBoRRc6hlvOI/4z9y3oyn/smSCPzCAXrjUQQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=O6EWBLQE4CB8Y86/7K9OCAFZjoRKK19LtAbs8h63vuJOv9nlHeZHA3VClSjiYa6mF
	 uxCTOH4VtfylMmTnevb9h73iafhRGHljmrfPjvFZv08Gy65X+6+ZVCbXeqcgZdOkt6
	 q6hNLXt/2H38/mw0J+B8KgbxHEAT35USfV6Wj90EF+u5VinW56/x4HoE9C/EbpkC8z
	 HPBgUVk3a93Vx+nRq01g3T+yPfx7xzsFXYc5oKooXyCLZ1o3j64Dz27N8NuCn/On8Y
	 dR4MDprmxv9YHoIrdFMhUg4uROYtrTexrXzclQFKs4aye6EJuSZCg6rcUQflf7ASPK
	 itNb0JLwZTanQ==
Subject: Re: [PATCH net] net: fealnx: initialize the timers before requesting
 the interrupt
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: kuba@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Tue, 15 Dec 2026 15:44:41 +0000
Message-ID: <179734948194.3136.3628167872711646856@kernel.org>
In-Reply-To: <20261211152435.1719044-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211152435.1719044-1-yuanfuxie@stu.pku.edu.cn>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 (2) · Medium: 3 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The tag Fixes: 8f1482080104 ("eth: fealnx: bring back this old
  driver") names a revert.
- [Medium] The patch rests on the premise that 'the handler must be ready
  from the moment request_irq() returns', but it only moves the timers.
- [Medium] Before this patch, the 'too much work' recovery could never
  fire during the first netdev_open(), because add_timer() on a…
- [Low] The commit message only describes what happens on the first open:
  reset_timer is still zero-initialized, so ODEBUG prints an assert_init…
- [Low] The commit message suggests that an interrupt from another device
  on the shared line, arriving in the getlinkstatus() window, is enough…

Pre-existing issues:
- [High] netdev_close() cancels the timers before it frees the shared
  IRQ, and it never clears the software interrupt mask.
- [High] fealnx_remove_one() frees the coherent TX and RX descriptor
  rings with dma_free_coherent() (lines 685-688) before it calls…

--

net: fealnx: initialize the timers before requesting the interrupt

This patch moves the timer_setup() calls for np->timer and np->reset_timer
in netdev_open() so they run before request_irq(). The reset_timer_armed
initialization moves with them. The goal is that intr_handler() never
calls add_timer() on an uninitialized reset_timer when the shared IRQ
fires early during open.

> The handler must be ready from the moment request_irq() returns: on a
> shared line another device can raise an interrupt immediately.  If
> intr_handler() then exhausts its work budget, it calls
> add_timer(&np->reset_timer) on the zero-initialized timer.  With
> CONFIG_DEBUG_OBJECTS_TIMERS the untracked timer triggers the ODEBUG
> assert_init warning and is faked up with stub_timer; without it,
> __mod_timer() silently drops the timer, so the "too much work" recovery
> never restarts the queue.

[Severity: Low]
This describes the first open. Should the re-open case be described as
well?

After an ifdown/ifup, reset_timer is already initialized from the previous
open, and netdev_close() only calls timer_delete_sync() on it. If
intr_handler() hits the "Too much work" path during the open window,
add_timer(&np->reset_timer) really enqueues the timer.

Before this patch, netdev_open() then ran this at its end:

	timer_setup(&np->reset_timer, reset_timer, 0);
	np->reset_timer_armed = 0;

That re-initializes a timer that is still linked in a wheel bucket, because
__init_timer() clears entry.pprev. After that, timer_pending() returns
false.

A second add_timer() from the handler can then link the same node into
another bucket. The timer_delete_sync() in netdev_close() never detaches
it, so after free_netdev() the wheel can still point into freed
netdev_priv memory.

The patch already fixes this case. Could the message say that the old
ordering can corrupt the timer wheel or cause a use-after-free, and not
only a debug warning or a lost recovery?

> Trace (v7.3, handler invoked in the getlinkstatus() window):
>
>  ODEBUG: assert_init not available (active state 0) object type: timer_list
>  WARNING: lib/debugobjects.c:629 at debug_print_object+0xd1/0x120
>  Call Trace:
>   <TASK>
>   debug_object_assert_init
>   __mod_timer
>   intr_handler
>   </TASK>

[Severity: Low]
Can an interrupt from another device during the getlinkstatus() window
really reach the work-budget path?

The stack shows <TASK> rather than <IRQ>. The notes below the --- line
describe a kick module that calls the handler directly. So this trace
seems to come from an injected call, not a real interrupt.

An interrupt from another device on the shared line only makes
intr_handler() read this chip's ISR. The loop stops right away unless this
chip keeps raising matching events:

		if (!(intr_status & np->imrvalue))
			break;

On the first open, np->imrvalue stays 0 until netdev_open() assigns it. The
chip has also just been reset through BCR. RX/TX are only enabled when
__set_rx_mode() writes TCRRCR, and that runs after getlinkstatus().

The realistic window seems to run from __set_rx_mode() and the IMR write
to the end of netdev_open(). Could the message describe that window, and
say the trace came from calling the handler directly?

> Fixes: 8f1482080104 ("eth: fealnx: bring back this old driver")

[Severity: Medium]
Is this the right commit for the Fixes tag? 8f1482080104 is a revert of
d5e2d038dbec that re-added the driver unchanged. git blame only points
there because the revert re-created the file.

Calling request_irq() before timer_setup(&np->reset_timer, ...) is much
older. That order exists in LTS trees such as 6.1.y, which never had
d5e2d038dbec or 8f1482080104. Stable tooling that relies on the Fixes tag
may skip those trees.

Would it be better to name the commit that introduced the ordering, such
as 1da177e4c3f4 ("Linux-2.6.12-rc2") or the commit that added reset_timer
to fealnx?

> diff --git a/drivers/net/ethernet/fealnx.c b/drivers/net/ethernet/fealnx.c
> index bdc38aac58509..7efff6b5c9b62 100644
> --- a/drivers/net/ethernet/fealnx.c
> +++ b/drivers/net/ethernet/fealnx.c
> @@ -824,6 +824,10 @@ static int netdev_open(struct net_device *dev)
>  
>  	iowrite32(0x00000001, ioaddr + BCR);	/* Reset */
>  
> +	timer_setup(&np->timer, netdev_timer, 0);
> +	timer_setup(&np->reset_timer, reset_timer, 0);
> +	np->reset_timer_armed = 0;
> +

[Severity: Medium]
With this change, reset_timer() can now really run during the first
netdev_open(). Before, add_timer() on a timer with function == NULL was
dropped. Is the state that reset_timer() saves and restores synchronized
with the rest of netdev_open()?

After request_irq(), netdev_open() does read-modify-writes of np->crvalue
and np->imrvalue, and calls getlinktype() and __set_rx_mode(). It then
calls netif_start_queue() and writes IMR. None of this holds np->lock.

Meanwhile intr_handler(), holding np->lock, does:

				np->crvalue_sv = np->crvalue;
				np->imrvalue_sv = np->imrvalue;
				np->crvalue &= ~(CR_W_TXEN | CR_W_RXEN); /* or simply = 0? */
				np->imrvalue = 0;

and reset_timer() restores it later:

	np->crvalue = np->crvalue_sv;
	np->imrvalue = np->imrvalue_sv;

Suppose the handler exhausts its budget during getlinkstatus(), which is
the case in the trace. Then crvalue_sv is saved before getlinktype() sets
CR_W_FD/PS10/PS1000, and reset_timer() restores a value without those
bits.

netdev_timer() only re-runs getlinktype() when the link comes up. Would
the MAC then keep the wrong speed or duplex until the link flaps?

Now suppose the handler fires after np->imrvalue is assigned but before
this line in netdev_open():

	np->crvalue |= 0x00e40001;	/* tx store and forward, tx/rx enable */

Then crvalue_sv lacks TXEN/RXEN. The live value gets them back anyway, and
__set_rx_mode() pushes it to the chip. When reset_timer() later restores
the saved value, would RX/TX stay disabled until the next ifdown/ifup?

The unconditional netif_start_queue() in netdev_open() also undoes the
handler's netif_stop_queue() while a reset is pending. getlinkstatus() can
busy-wait for about 410ms and reset_timer is armed for HZ/2. So
reset_timer() itself can overlap the unlocked tail of netdev_open().

>  	rc = request_irq(irq, intr_handler, IRQF_SHARED, dev->name, dev);
>  	if (rc)
>  		return -EAGAIN;

[Severity: Medium]
The commit message says the handler must be ready from the moment
request_irq() returns. But request_irq() still runs before init_ring(), and
before np->imrvalue and np->crvalue are assigned again. Is the handler
really ready on a second or later open?

netdev_close() frees the ring skbs and sets them to NULL. It leaves
np->imrvalue, np->really_tx_count, np->cur_tx, np->cur_rx and the
tx_ring[].status values from the previous session.

Suppose intr_handler() runs on the shared line between request_irq() and
init_ring(). It passes the imrvalue check with the old mask if ISR still
has a TI/RI/RBU/TUNF/CNTOVF bit set.

If the last close left really_tx_count > 0 and the descriptor at cur_tx
had already completed, the TX reclaim loop does:

			dma_unmap_single(&np->pci_dev->dev,
					 np->cur_tx->buffer,
					 np->cur_tx->skbuff->len,
					 DMA_TO_DEVICE);

Can this dereference a NULL cur_tx->skbuff in hardirq context?

The RBU path calls reset_rx_descriptors() on the emptied ring. It then
writes the stale np->crvalue (with RXEN) to TCRRCR, which starts RX DMA
before the rings are set up again. init_ring() later sets those skbuff
slots to NULL, which would leak the skbs and their DMA mappings.

Would it help to move request_irq() after init_ring() and the register and
imrvalue setup, just before the ISR clear and IMR write? The timers could
still be initialized early.

[ ... ]

> @@ -901,14 +905,11 @@ static int netdev_open(struct net_device *dev)
>  		printk(KERN_DEBUG "%s: Done netdev_open().\n", dev->name);
>  
>  	/* Set the timer to check for link beat. */
> -	timer_setup(&np->timer, netdev_timer, 0);
>  	np->timer.expires = RUN_AT(3 * HZ);
>  
>  	/* timer handler */
>  	add_timer(&np->timer);
>  
> -	timer_setup(&np->reset_timer, reset_timer, 0);
> -	np->reset_timer_armed = 0;
>  	return rc;
>  }

[Severity: High]
This isn't a bug introduced by this patch, but the teardown path seems to
have the mirror image of this ordering problem. netdev_close() cancels the
timers before it frees the shared IRQ:

	timer_delete_sync(&np->timer);
	timer_delete_sync(&np->reset_timer);

	free_irq(np->pci_dev->irq, dev);

intr_handler() stays registered with IRQF_SHARED until free_irq() returns,
and it does not check device state. It may still be running on another
CPU, or another device on the line may trigger it. With CONFIG_DEBUG_SHIRQ,
__free_irq() even calls it one more time on purpose.

Can such a call reach the "--boguscnt < 0" path and re-arm reset_timer
after timer_delete_sync() has returned?

				np->reset_timer_armed = 1;
				np->reset_timer.expires = RUN_AT(HZ/2);
				add_timer(&np->reset_timer);

Nothing cancels the timer again. The handler also always ends with:

	iowrite32(np->imrvalue, ioaddr + IMR);

netdev_close() clears the hardware IMR but not np->imrvalue. So any handler
call after close's IMR write unmasks the chip again. The RBU path also
writes np->crvalue back to TCRRCR, which turns RX back on.

If reset_timer is re-armed, reset_timer() runs about HZ/2 later on a closed
interface. It re-enables RX/TX and IMR through enable_rxtx() and calls
netif_start_queue(). The chip can then raise interrupts with no handler
installed. The kernel could then disable the shared line with "nobody
cared".

The device might be removed in that window, through
fealnx_remove_one()->unregister_netdev()->free_netdev(). The pending timer
in the freed netdev_priv then fires. That is a use-after-free plus MMIO to
an unmapped BAR. On re-open, netdev_open() would instead call timer_setup()
on a timer that may still be queued.

One option is to clear np->imrvalue and call free_irq() (or quiesce the
chip and call synchronize_irq()) before timer_delete_sync(). Another is to
use timer_shutdown_sync() after free_irq(). Would either avoid this?

[Severity: High]
This is also a pre-existing issue, not introduced by this patch.
fealnx_remove_one() frees the descriptor rings before unregistering the
netdev:

		dma_free_coherent(&pdev->dev, TX_TOTAL_SIZE, np->tx_ring,
				  np->tx_ring_dma);
		dma_free_coherent(&pdev->dev, RX_TOTAL_SIZE, np->rx_ring,
				  np->rx_ring_dma);
		unregister_netdev(dev);

If the interface is up, unregister_netdev() calls netdev_close().
netdev_close() writes np->rx_ring[i].status, and it reads the skbuff and
buffer fields of both rings from freed memory. It then passes those values
to dma_unmap_single() and dev_kfree_skb().

Until netdev_close() stops the chip and frees the IRQ, the NIC can still
DMA into the freed rings. intr_handler() and
netdev_timer()->allocate_rx_buffers() can also still touch them.

Should unregister_netdev() come first, followed by dma_free_coherent(),
pci_iounmap() and free_netdev()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211152435.1719044-1-yuanfuxie%40stu.pku.edu.cn
