Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239274;
	b=Z70vm4UYapy28DKMXiRw5R7eJPbWLHD7OfN3tfCFLVlNv4irVP8ISiC4B5Q3ArNysGi5
	 9Rnm3j6f3n0L2Xx72F0yR531dH583xvm3yc4JLMi97LwPcWsyeQ8noywj938RWgtyLUmX
	 HjsjmYDO0LoLHYDNSrjCU9I5yKghLT9CTHCMzVucnKFs6dmGK4Cw4nBC/OF/vBE+9Bvhn
	 9PN4y/zrxdNXIgE0GjaHJujGj3iqw7b9Fl7ZahiqDmW8BDUfiloGJfkbTsDNhYaKEL5qa
	 ilsOS6Hl2Z7KBREwP+MlPHrTx/G/7nAeLkAMcfLrCKvu+ClqNi7Ws6xVQMKPJ8zmQcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239274;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HDh9K1izFddSKuvJqQngTEAV5HYVu7XbQA4qwU+ROKM=;
	b=WpI4LdvcbWTQBoprtvzlTkWXEQCXCY4IFqqx2TgZA9C4t5SvUm5QqvacmIzpyZ3mYLfb
	 /kJXXjqbwwulxs3sg0Ez/YPAVR3mbKUht+uKvgRaSmaeBNEUNKlE0bdqlFB07b8sqh2Wy
	 Nndtx+dEXPXDz8T3WdUY8v9i3dnUaQ93ewQO/CUaHOl7nKvp9gJwNtSMj+3PZR9tuTYwK
	 SGxiPRx4inJ4NfDG2UnRySpLHd8vJHHyOphiDVvcTgjEi0/GlOKmXZY80s6jH7kn86HT1
	 Sg954Q6hv5jVCTidFmIvquyQdCXapm86xZRXL5lA38BWeHrnNrta92VV9bJGH5uvuew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PB+L2bUe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0720160A5BC5;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PB+L2bUe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E83DA1F01574;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239273;
	bh=HDh9K1izFddSKuvJqQngTEAV5HYVu7XbQA4qwU+ROKM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PB+L2bUeYGZmMck/OFe976RQAcEtdU+Z3LmNY9XkU37iCpGXCwuz/qC2eFro8FdVL
	 4eMpmDnJPW4xl1xzsV2tpgrQydvkKdXatKpDkT4zHSz6wLtXMnk88498M5JQ3I+JiT
	 Db2nkxWVOJneozZvXvWRqSGCzNXXntaobNPvj9tQQj9Tt3K022WxI7uyvBYBg55jel
	 p3xqDHbjxPGLTkpd8pwoDtxMdD1HgKaIESavG+Q5AH5SUoLFpk8k8Jt0A0IA1fy3v9
	 FGC5fY0NfhOiR6/NqMd4i1MX3pgv93iPlx2ftXIP64KZHmtV08kWkbopIjBEDclZTG
	 GRwZTWwC/CK0g==
Date: Mon, 14 Dec 2026 10:07:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Paolo Abeni <pabeni@redhat.com>, 
	stable@vger.kernel.org, "Maciej W . Rozycki" <macro@orcam.me.uk>, 
	"David S . Miller" <davem@davemloft.net>, netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>
Subject: Re: [PATCH net] FDDI: defza: Initialise ring_rmc_tx_size before
 requesting the IRQ
Message-ID: <20261214-elfish-sophisticated-squid-3b8b3e@quoll>
References: <20261212044326.2938711-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212044326.2938711-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 12:43:25 +0800, Yuanfu Xie wrote:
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
> 
> Move the existing initialisation of fp->ring_rmc_tx_size (with its
> comment) above the request_irq() call.  The assignment only writes the
> constant FZA_RING_TX_SIZE and is later overwritten with the value read
> back from the adapter's init command, so moving it changes nothing
> else.
> 
> Fixes: 61414f5ec983 ("FDDI: defza: Add support for DEC FDDIcontroller 700 TURBOchannel adapter")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on the v7.3-based debugging kernel (KASAN + LOCKDEP) used to
> reproduce the bug.  The natural window is only the few microseconds
> between request_irq() and the assignment, so the test widens it: a
> test-only kprobe module busy-waits 5 s on return from
> request_threaded_irq(), and a stub TURBOchannel device raises a
> TX_DONE interrupt every 20 ms so one lands inside the window.
> Without the patch, three consecutive runs of this test each hit the
> divide error in fza_interrupt() shown above and panicked; with only
> this change applied, the same run no longer hits it (the probe then
> fails on the simulated hardware with the expected -EIO from the reset
> timeout).  On torvalds/master b83b037f934ea2bc I
> verified that the patch applies and passes checkpatch --strict; the
> driver is unchanged there since v7.3.  A reproducer (a stub
> TURBOchannel bus module plus a device simulator) can be provided
> privately on request.
> 
>  drivers/net/fddi/defza.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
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




