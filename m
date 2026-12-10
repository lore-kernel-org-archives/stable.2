Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938747;
	b=DJ6TwpdR0T3GiJG9MxkQfeqeT0xHWF7FYvvj1wx6CCb9ausvm2VvRKnHZJgHGimXxl47
	 zWsktfSXac1oKUBZEoBSiBKqFCztWdoUqiyzr+IKWqxWMcUbv/swiwdpHcPF9DmhvvByP
	 mZowDKNWp5NcP5l9+eAsg0FdazwqJzFN+RdJh/UrPSIarMcDr1nkkaU1dwi+HnsTYkNrS
	 qZ/E1N+yf6TidAQZGQlMmMnmCxRpNsKS2Uc/dlXIzxqOqQvkOvkbp3CqlmnjEqyedg0NF
	 skTOtHt6pkeUZBST/3mWLbAFms98OU2f6bLoH4/gDzsS87BqeyJmWPkSzYsnECTdQeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938747;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1HxIRvIxMojgMNbEn/Eqcm9Og4X9HYWcbOo+K+oxr78=;
	b=p8w/Vm8QK/BKb1Tlt2vDVoKuwr0AZICn/wQXuD9xtCny13De+C7j44fpTPKvyffEHYFq
	 OXfuhoSIKO/pNnx87GJon+bCPlIJS3HVgzxt3eVpqtoUdx2qoPqd8MgdDmj1XqJDFYp2P
	 ubv5Pga8vLIBXaRqYZZz4VncRjJd+scB2pTBDNZ5xNHdKHC9SzTZvhLKf5zwHIuZ5tSZs
	 p86GK2RFCfv0QJr0Uj1X94/rqccl1zqNN2FITsqw3q5Y0XZwWBawjmHyQlt44BOsdeQ/d
	 tfuuBsvBccyYB/yHnixx0LKUTI/wAaDQpvVwPy9IjwHJhfj0PdgUwlWoE8jXt7fNBbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Tucc/RHt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9030606A68C;
	Thu, 10 Dec 2026 21:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tucc/RHt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13EFC1F00A06;
	Thu, 10 Dec 2026 21:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938746;
	bh=1HxIRvIxMojgMNbEn/Eqcm9Og4X9HYWcbOo+K+oxr78=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Tucc/RHtCNI2q5D0ScfZ1Ls4xPrfMf5HjBVg9HoDJ66DG5KwTT+hk6pt6/anDXBut
	 g6bzCJnXzuPfhKtXG5akMxC4YYJf7omGjpRZ51vUIbWeOtC1q226fY087kYuwsp4xp
	 ETNmAaDznc6kuqWx/y1oBTzO2qqrugWHvWY00v5rfqun3VrnVxWyR+5ELk1L+ZLQ/j
	 2y2PyVD5TAAhiPeS1kEGZkfP1ywHJNZETSQCl/LHmVx3og8ODIbVJKu42VV4DXUody
	 g5JIqHGqJ5/8eBh3uJmYL+Pv3pFpVkXwXdlgH3GseM/MgyVjY96cEXcxlHpe+VsMrS
	 PgsLYmieECzJA==
Subject: Re: [PATCH net v11 2/3] net: hsr: detect transmit recursion
From: netdev-bot+sashiko@kernel.org
To: xiexinet@gmail.com
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 willemb@google.com, shuah@kernel.org, kees@kernel.org, petr.wozniak@gmail.com,
 qingfang.deng@linux.dev, fmaurer@redhat.com, luka.gejak@linux.dev,
 bigeasy@linutronix.de, xiaoliang.yang_1@nxp.com, skhawaja@google.com,
 liuhangbin@gmail.com, stable@vger.kernel.org, sdf.kernel@gmail.com,
 lukma@denx.de, fmancera@suse.de, danishanwar@ti.com
Date: Thu, 10 Dec 2026 21:39:04 +0000
Message-ID: <179693874458.3148.13482043038921596155@kernel.org>
In-Reply-To: <20261207213652.1989-3-xiexinet@gmail.com>
References: <20261207213652.1989-3-xiexinet@gmail.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] Concern: hsr_seqnr_lock() acquires seqnr_lock conditionally and
  hsr_seqnr_unlock() releases it, with no __cond_acquires/__releases…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the new per-
  CPU/per-task mark does not cover it: hsr->seqnr_lock is still held…
- [Medium] This problem wasn't introduced by this patch, but: in
  send_prp_supervision_frame() (net/hsr/hsr_device.c), *interval is…

--

net: hsr: detect transmit recursion

This patch replaces the spin_lock_bh(&hsr->seqnr_lock) sections in master
TX, interlink input and both supervision senders with hsr_seqnr_lock() and
hsr_seqnr_unlock(). These helpers mark the locked section in a per-CPU byte
in struct netdev_xmit (per task on PREEMPT_RT), and a frame that reaches
such a section while the mark is set is dropped and counted on its entry
device. This addresses the syzbot recursive locking report for an HSR
device stacked through a bridge onto a second HSR master.

Closes: https://syzkaller.appspot.com/bug?extid=fbf74291c3b7e753b481

> diff --git a/net/hsr/hsr_device.c b/net/hsr/hsr_device.c
> index 2521a72280aca..a3c53ef0fc7c1 100644
> --- a/net/hsr/hsr_device.c
> +++ b/net/hsr/hsr_device.c

[ ... ]

> @@ -396,7 +399,10 @@ static void send_prp_supervision_frame(struct hsr_port *master,
>  	set_hsr_stag_HSR_ver(hsr_stag, (hsr->prot_version ? 1 : 0));
>  
>  	/* From HSRv1 on we have separate supervision sequence numbers. */
> -	spin_lock_bh(&hsr->seqnr_lock);
> +	if (!hsr_seqnr_lock(hsr)) {
> +		hsr_drop_nested(skb, master);
> +		return;
> +	}

[Severity: Medium]
This isn't a bug introduced by this patch, but can hsr_announce() arm the
PRP announce timer with an uninitialized interval?

In send_prp_supervision_frame(), *interval is only written after
hsr_init_skb() succeeds:

net/hsr/hsr_device.c:send_prp_supervision_frame() {
    ...
	skb = hsr_init_skb(master, extra);
	if (!skb) {
		netdev_warn_once(master->dev, "PRP: Could not send supervision frame\n");
		return;
	}

	*interval = msecs_to_jiffies(HSR_LIFE_CHECK_INTERVAL);
    ...
}

hsr_announce() then uses its local unconditionally:

net/hsr/hsr_device.c:hsr_announce() {
	unsigned long interval;
    ...
	hsr->proto_ops->send_sv_frame(master, &interval, master->dev->dev_addr);

	if (is_admin_up(master->dev))
		mod_timer(&hsr->announce_timer, jiffies + interval);
    ...
}

If the GFP_ATOMIC allocation fails, the timer expiry comes from stack
garbage, so supervision frames could go out at an arbitrary time or
effectively stop. send_hsr_supervision_frame() sets *interval before the
allocation and is not affected.

The new early return after hsr_seqnr_lock() fails comes after *interval
is assigned, so it doesn't add another case.

[ ... ]

> diff --git a/net/hsr/hsr_forward.c b/net/hsr/hsr_forward.c
> index de820b8e21005..2860fb7fcc2ec 100644
> --- a/net/hsr/hsr_forward.c
> +++ b/net/hsr/hsr_forward.c
> @@ -798,6 +798,64 @@ void hsr_forward_skb(struct sk_buff *skb, struct hsr_port *port)

[ ... ]

> +/* Returns false, without the lock, when called from inside the section. */
> +bool hsr_seqnr_lock(struct hsr_priv *hsr)
> +{
> +	u8 *busy;
> +
> +	local_bh_disable();
> +	busy = hsr_xmit_busy();
> +	if (unlikely(*busy)) {
> +		local_bh_enable();
> +		return false;
> +	}
> +	*busy = 1;
> +	spin_lock(&hsr->seqnr_lock);
> +	return true;
> +}

[Severity: High]
This is a pre-existing issue, but does the per-CPU mark cover an ABBA
between seqnr_lock and a port's qdisc root_lock across two CPUs?

hsr->seqnr_lock is still held across dev_queue_xmit() to the ports, and
the busy byte only reflects the local CPU (or the current task on
PREEMPT_RT).

Take hsr1 whose slave is a bridge br0, as in the syzbot report. br0 has
ports Z and W, and Z has a classful qdisc (prio, for example) with a
filter doing "mirred egress redirect dev hsr1":

CPU0
hsr_dev_xmit(hsr1)
  hsr_forward_input()
    hsr_forward_frame()
      hsr_seqnr_lock()                <- takes hsr1->seqnr_lock
      hsr_forward_skb()
        dev_queue_xmit(br0)
          br_dev_xmit()
            dev_queue_xmit(Z)
              __dev_xmit_skb()
                spin_lock(root_lock)  <- waits for CPU1

CPU1 (frame received on W and bridged to Z)
__dev_xmit_skb()
  spin_lock(root_lock)                <- held across dev_qdisc_enqueue()
  dev_qdisc_enqueue()
    classifier
      tcf_mirred_forward()
        tcf_dev_queue_xmit(skb, dev_queue_xmit)
          hsr_dev_xmit(hsr1)
            hsr_seqnr_lock()
              spin_lock(&hsr->seqnr_lock)  <- waits for CPU0

The busy byte on CPU1 is 0, so hsr_seqnr_lock() goes straight to
spin_lock(). Would both CPUs then spin forever with BH disabled?

A similar case seems possible on one CPU when the classful filter sits
directly on an HSR slave and the sender is LAN B to LAN A ring
forwarding, which takes neither the lock nor the mark. The redirected
frame would reach the same slave qdisc again while its root_lock is still
held.

The baseline hsr_dev_xmit() also held spin_lock_bh(&hsr->seqnr_lock)
across hsr_forward_skb(), so this predates the patch. However, the commit
message says:

  When the frame comes back into the same device, for example through a
  tc redirect from a port's egress to the master, the same lock is taken
  again and the CPU deadlocks.

Is that example fixed only for clsact/tcx egress hooks, which run before
the qdisc lock is taken, and not for a classful qdisc filter? There is no
q->owner qdisc recursion guard in this tree, and act_mirred's loop
detection only tracks mirred target devices.

> +
> +void hsr_seqnr_unlock(struct hsr_priv *hsr)
> +{
> +	spin_unlock(&hsr->seqnr_lock);
> +	*hsr_xmit_busy() = 0;
> +	local_bh_enable();
> +}

[Severity: Low]
This isn't a bug, but hsr_seqnr_lock() takes seqnr_lock conditionally and
hsr_seqnr_unlock() releases it, and neither has a lock context annotation.

The runtime locking looks balanced, including the skb_put_padto() failure
paths. Nothing warns today either: sparse lock-context annotations expand
to nothing in this tree, and net/hsr does not opt into Clang context
analysis.

Would it be worth adding __cond_acquires(true, &hsr->seqnr_lock) and
__releases(&hsr->seqnr_lock) to these helpers, in case net/hsr opts in
later?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207213652.1989-1-xiexinet%40gmail.com
