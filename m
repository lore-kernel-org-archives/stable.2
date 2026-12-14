Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239278;
	b=ASDYsYayL99GDIN/H/2jx/4FVohE6zDVL4J3mP7xCc+fWRNRru1sSQEnEPjgK97rBYaO
	 uzslt6fMNYSReWnc4E1JqV3SOjnwf43xVDt/VuQ1QyzJR15FO4hyqihLb6qCKWqUNemIs
	 93At8K3phW+X8L/LhVQpb0Fr5jxkR8aNXMyGAzhQy/ApFmuCc1sBbmZTxd0gakr1YfwNc
	 UoxHgXch4I0i09XfdQe63YfSChPskW1hJVuHJOQzRNy6tun0q0sOSAE3VSoKtHFjq+T+l
	 DnDRT45jXNEBGxRRJebjKFABOYvnrzeQqTCaEqM8Drn8EHcJLLTlA+GJ4gF7cprbF1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239278;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nVil/05EhRO2WIroDuZrt1Ja9YJf6EskuTcOVvzJuKE=;
	b=CN+TMrWhgVmCcBiyDAxZaGgJbHY1iCjyai01xDZhEA0MVLlqD/aM8zsuOhCskOiH5/RL
	 30uULnN5Ugrodd9bGGeG1dt7liC32QHGUBeiHMkb8nMuww8CXIt3j6SnvBmdixmbBIeqM
	 dJ/ndoEQ9eEgt5oaxN4gKS5FjMVrMD1teO1oRfMhKcKPnF2Zl2dl8aaHPMXIAMizFpxuH
	 n6tXYIHzRb1W0ug4pOwYDI11CuK7Wj/6y+Y+Ekq3GC4/lAY/Igs9J5zYdZv/jZUCFkjtq
	 lDjxHHJw93b6XWBAXrXKdJqWH/CC7cM3zJ4mfrca7y5zJZRUH61cM+EtYx087GoteeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sy0xbJNU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C90606D21F;
	Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sy0xbJNU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 930A61F01D5D;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239277;
	bh=nVil/05EhRO2WIroDuZrt1Ja9YJf6EskuTcOVvzJuKE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Sy0xbJNUN+KjQp9dK7HP2RtE+ivZ6uvt9SIMT5B9eUEx1JrdElvHUqJu9kVRk7FO8
	 /ZHsBV86O59v5CchN1vzseL48mwn8zFLxMTdP9wcM9eeWcwsXvbcypKRkpOECPyrhY
	 W1X1o6weLw93y1tiXApAE9QRdhgtXBE7LhahBYNhZ5WBkeSEc7P7hen8p8W2VagfuW
	 85EiP2ftthFxf1y13h+ibzFp2SpuzvLXVpGaVh+YWkpVM16X4BDZxvLQQ0aOaJZO4H
	 BCOg1wh4GPMXn6eGaNHVw+UqmNRQyrIJojqBHGtGyGqojugHePpS0Vqi0rCvVUtSnV
	 hgQo4dcqU9cjQ==
Date: Mon, 14 Dec 2026 10:07:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: netdev@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, 
	stable@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	Paul Barker <paul@pbarker.dev>, Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>, 
	Sergey Shtylyov <s.shtylyov@omp.ru>, Eric Dumazet <edumazet@kernel.org>, linux-kernel@vger.kernel.org, 
	Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, "David S. Miller" <davem@davemloft.net>, 
	Paolo Abeni <pabeni@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>
Subject: Re: [PATCH net] net: ravb: request the IRQ after driver state is
 ready
Message-ID: <20261214-notorious-pumpkin-pig-b9a185@quoll>
References: <20261211192045.2237063-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211192045.2237063-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 03:20:44 +0800, Yuanfu Xie wrote:
> ravb_probe() calls ravb_setup_irqs() at
> drivers/net/ethernet/renesas/ravb_main.c:3060.  That registers
> ravb_interrupt() with IRQF_SHARED (:2940, :2948).  priv->addr is
> assigned at :3091, priv->lock is initialized at :3100 and
> priv->ts_skb_list at :3143, so an interrupt on the shared line can run
> the handler before any of them is ready.  The natural window is only
> the short interval between the IRQ request and those initializations;
> the test widened that interval deliberately to make it deterministic.
> 
> The handler's early-out is !pm_runtime_active() (:1270).  A device
> starts with disable_depth == 1 (drivers/base/power/runtime.c:1864) and
> pm_runtime_active() is true while disable_depth is non-zero
> (include/linux/pm_runtime.h:170-171), so the guard lets the handler
> through.  The handler then takes the zeroed priv->lock (:1273) and reads
> ISS through ravb_read() -> ioread32(priv->addr + ISS) with priv->addr
> still NULL (ravb.h:1175).  In the test kernel below, which uses the
> generic iomap path, that read warns and returns 0xffffffff; the
> all-ones status then reaches ravb_timestamp_interrupt() (:1247) and
> ravb_get_tx_tstamp() (:721), which walks the never initialized
> priv->ts_skb_list (:741) and dereferences NULL:
> 
>   BUG: KASAN: null-ptr-deref in ravb_timestamp_interrupt+0x239/0x3a0 [ravb]
>   Read of size 8 at addr 0000000000000000 by task repro/82
>   Call Trace:
>    <IRQ>
>    ravb_timestamp_interrupt+0x239/0x3a0 [ravb]
>    ravb_interrupt+0x13b/0x1e0 [ravb]
>    __handle_irq_event_percpu+0x115/0x430
>    handle_irq_event+0x59/0xc0
>    handle_simple_irq+0xdf/0x100
>    </IRQ>
>   BUG: kernel NULL pointer dereference, address: 0000000000000000
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>   RIP: 0010:ravb_timestamp_interrupt+0x239/0x3a0 [ravb]
>   CR2: 0000000000000000
> 
> On R-Car hardware ioread32() is a direct read of priv->addr + ISS, so
> the same path faults at that read.
> 
> Found by a static analysis of probe() ordering in this driver.  The
> test used loadable modules and did not modify the driver or the rest of
> the kernel.
> 
> Move ravb_setup_irqs() after netif_napi_add() and before
> register_netdev(), so priv->addr, priv->lock, priv->ts_skb_list and both
> NAPI instances are ready before the handler can run.  A failure now
> goes to out_napi_del, which undoes the NAPI registrations, the MDIO bus
> and the coherent descriptor memory exactly like the existing
> register_netdev() failure path.  INIT_LIST_HEAD(&priv->ts_skb_list)
> moves next to spin_lock_init() so the list is initialized with the
> lock.
> 
> Fixes: 32f012b8c01c ("net: ravb: Move getting/requesting IRQs in the probe() method")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on Linux 7.4-rc6 (292ac9b693fa) with KASAN, lockdep and
> DEBUG_SPINLOCK, using an unmodified out-of-tree build of ravb and the
> fixed build.  The test used loadable modules and did not modify the
> driver or the rest of the kernel:
> 
> - Unpatched: the report above appeared in 5 of 5 boots (19, 20 and the
>   earlier runs 07-09).
> - Patched: no report in 1 of 1 boot (18), and probe completed and
>   printed the base address.
> - Module build with W=1 and with default options: no new warnings.
>   checkpatch.pl --strict is clean apart from the expected Missing
>   Signed-off-by on this unsigned draft.  The patch applies to master
>   b3b75d4f18c4, and the ordering is unchanged from 7.4-rc6 to master.
> - Normal traffic was not exercised: the test used a simulated device.
>   With CONFIG_DEBUG_SHIRQ the probe error path replays the handler after
>   free_netdev(); that is a separate pre-existing devres ordering problem,
>   and the negative control above covers only the success path.
> 
> A reproducer is available privately on request.
> ---
>  drivers/net/ethernet/renesas/ravb_main.c | 12 +++++-------
>  1 file changed, 5 insertions(+), 7 deletions(-)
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




