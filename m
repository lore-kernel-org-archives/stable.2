Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.133.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797210804;
	b=nLtf1geJO1aifS1jIyh9BeeeXTcQt7AlM+WMukbCT6z7MomuzbQ2J6INdNjtiJAvWsZJ
	 QnQmSGLNYDjipKcpCmRgiU29qYv27Zmf5w4uiq9G5z20aucRD0oThsFK4/cQd1nssgBZS
	 Y0Sze+DQr1AaGRtAz3rJgzB9GSf6WQs+O7xCNlKNK6fqF4YW/g/ApPxiUHRMoR8c37NoJ
	 AJ9GquK7ffsBC6TQvw2PZ2WWQuyD+UrOLl0UgAvfCIhwvk9+hLTIjzuILqH2LnxVakjVN
	 hEYbmQ1jgzi8epP8GsMN5TJd28izAFZBcwN3+7Elh4KQNZwrcE4dpCxZf3XiXNbd5zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797210804;
	h=DMARC-Filter:Received:Received:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:User-Agent:MIME-Version:Content-Type;
	bh=3eAGqnwIWqfqJyurPGPbHjNKLkk8fdKCvBp73Fwf3Zo=;
	b=y6B9Qpdc4AxgQR14vYI8iCZW8zYISXIN+eTDLXwE5y8wbuW0tOZG4jx4Xtuw9d0L8Rre
	 Ia2ylXtkDQjTk4w1IfHiAUOAA20+DeT/bQMD6T7XYwSAvD1cTLiPrtpZYfLMAKpKHs9Pi
	 KObahFWlJ4twvzGmMUv61G5XsuiGGiaAN4AbIXLfxAH20hEJnKexXYegixtuSFH5uapQt
	 zvt6VyzeBel+1sGtL2ZmTmD86aB7s8HYUGaIC3ERshAWQ11ZjxlEwNr6j/88dsi2MQL7J
	 8UgzuENCNu2qeiVo0RLtLPwDrMRLNHZkgYriX/n5GpzaURpff/oKAychi1B/rJNWhAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=orcam.me.uk;
	spf=none smtp.mailfrom=orcam.me.uk;
	arc=none smtp.remote-ip=78.133.224.34
Received: from angie.orcam.me.uk (angie.orcam.me.uk [78.133.224.34])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB42B606A31D;
	Mon, 14 Dec 2026 01:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB42B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=orcam.me.uk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=orcam.me.uk
Received: by angie.orcam.me.uk (Postfix, from userid 500)
	id E6FC092009C; Mon, 14 Dec 2026 02:13:15 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by angie.orcam.me.uk (Postfix) with ESMTP id E398A92009B;
	Mon, 14 Dec 2026 01:13:15 +0000 (GMT)
Date: Mon, 14 Dec 2026 01:13:15 +0000 (GMT)
From: "Maciej W. Rozycki" <macro@orcam.me.uk>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
    "David S . Miller" <davem@davemloft.net>, 
    Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
    Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
    stable@vger.kernel.org
Subject: Re: [PATCH net] FDDI: defza: Initialise ring_rmc_tx_size before
 requesting the IRQ
In-Reply-To: <20261212044326.2938711-1-yuanfuxie@stu.pku.edu.cn>
Message-ID: <alpine.DEB.2.21.2612140050480.3365@angie.orcam.me.uk>
References: <20261212044326.2938711-1-yuanfuxie@stu.pku.edu.cn>
User-Agent: Alpine 2.21 (DEB 202 2017-01-01)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Sat, 12 Dec 2026, Yuanfu Xie wrote:

> fza_probe() requests the shared interrupt handler before it initializes
> fp->ring_rmc_tx_size; that field stays 0 until the later assignment of
> FZA_RING_TX_SIZE because the netdev private area is zero-initialised at
> allocation.  The handler is therefore live during that window with a
> zero ring size, and any TX_DONE event delivered in the window (e.g. an
> event pending on the line when the handler is installed) makes fza_tx()
> execute a division by fp->ring_rmc_tx_size.  The driver's own comment
> already notes that transmit done interrupts can trigger during reset,
> which is one way a TX_DONE event can be pending at request_irq()
> time.  The resulting divide error raises an oops in interrupt context,
> which panics the kernel ("Fatal exception in interrupt"):
> 
>   Oops: divide error: 0000 [#1] SMP KASAN NOPTI
>   CPU: 0 UID: 0 PID: 85 Comm: insmod Tainted: G  O  7.3.0 #1 PREEMPT(lazy)
>   RIP: 0010:fza_interrupt+0xf8e/0x1780 [defza]
>   RAX: 00000000ffffffff RBX: 0000000000000000
>   Call Trace:
>    <IRQ>
>    __handle_irq_event_percpu+0x115/0x430
>    handle_irq_event+0x59/0xc0
>    handle_simple_irq+0xdf/0x100
>    resend_irqs+0xac/0xe0
>    tasklet_action_common+0x187/0x200
>    handle_softirqs+0xf8/0x570
>    __irq_exit_rcu+0xf3/0x150
> 
>   Kernel panic - not syncing: Fatal exception in interrupt
> 
> Found by a static analysis of interrupt-request ordering in drivers.

 NAK, this is rubbish.

 You can't get an interrupt from the hardware until a source has been 
unmasked, and fza_do_shutdown() called beforehand ensures all have been 
masked by means of a device reset.

 The lone fact that the handler has been wired does not cause it to be 
ever invoked.  Indeed if a device interrupt were live at this point, then 
it would be a driver coding error causing a spurious interrupt to be 
delivered, so the sequence is correct: wire the handler first then enable 
sources, and not the reverse.

 And interrupt sources are only unmasked in fza_do_reset() called in this 
context via fza_reset() right after `fp->ring_rmc_tx_size' has been set, 
so this code is correct.

 You can figure this out easily just from a cursory look at the code, and 
the comment referred clearly documents it too.

 Oh dear, where did we get to!

  Maciej
