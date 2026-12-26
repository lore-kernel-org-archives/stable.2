Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278799;
	b=mHmxjOikmgUBBMw06ncPdT18vkvtis4eTPNaQFEVow+O9mkw/iLx58ByrwOASv+sRx/e
	 yF21AgcSt91tT6GSqBlA2XSy+Pbsu3ewpH1K52uNJ9pgf/UwBBsKhkPNU5uzXRS+Tskye
	 x2wwCayfEeXOw6JjjOpaGC/tZYSsbWkqvyFmYnpGtFz99sZ0M3fuA/t9nELRV5/Ny65Hg
	 0aKG7QGL+zJBkyAexEjGYG55zmSA/nx80IQDfteQdF9QWn9PG1lxaO9Dq12NDPLPIKLo0
	 T6g20uJvHkO3mex3KQMiH2UH3dUcInF0Xo/TRXHsAvPlQ6ZTTfZnKKUxNgks4aGyrPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278799;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=X9rPdZqzonI2qRrO/oLMs7J8fkycGoHM/w3lFeIjpJw=;
	b=uI5ldH0b6vc9ZZmvDR1tBAUgVp035+PBsMKmreX3q5gSiPOPva8IXGx+Q0de3VWlJ8TY
	 5PuIc0aMZSvMKvpaM6fVHw0aGyeyjUmprrYJXt25JbD/wTgZflEDNC6i8kBS+RhiWn4rD
	 3gv7j/4S7rsK9TfHFrtlbqEnpQMn3PNrgjkq5kuIa6FYnThmLxq7HZFS2yUITpZF+Pya+
	 BSfa3anWqPSXYstOKoatvXhnB56zCV0Rl22EduTCgkXCc21TS0BDhU9rUfp+a1Ys2Q7c9
	 N4zTQHXvquHhkMdtsLEWteB2GlLkVrZgF/UfPjN62enV0E7RjRfo/Ht8uNiEh6/msYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9vQOaxf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CAA606A31A;
	Sat, 26 Dec 2026 09:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9vQOaxf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69F661F000DA;
	Sat, 26 Dec 2026 09:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798278799;
	bh=X9rPdZqzonI2qRrO/oLMs7J8fkycGoHM/w3lFeIjpJw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=K9vQOaxfGPoG06ysrgoxREBkibP0t77OEIbyqXZEPnyG5zxanYk7R/MtKJRLIdmBG
	 TZ7idHKSd12L7J16FDWZP+/4Xs5GHDAsCZZGf9nk4+IZ+Kr9Qq2LO27Hn2nSrNb3Xd
	 cgQy9rGrkPMqFkiZ6jMD9GP3luPAvdbYvcLWAEdkObpoiwqMc1eVeNqHQa+8FlMrrW
	 RuZEseRUeztPIIf91cdfQfI5ZWHqRRFwD40MoQUtnrc4V/1O3H8+imAlH2pTW7qMZx
	 VNzrjm+SJKybH2hC0fr21+a0lE3wfGtR7CPv7xhhQf64I6hNKUC236OlNvwxYq4Qzl
	 aEr9/dMTvwV/A==
Subject: Re: [PATCH can v2 1/2] can: vxcan: set can_iif and reset the hop
 counter only across namespaces
From: netdev-bot+sashiko@kernel.org
To: benjamin.aregger@kognetwork.ch
Cc: mkl@pengutronix.de, mailhol@kernel.org, socketcan@hartkopp.net,
 shuah@kernel.org, luca.niederhauser@joluna.ch, linux-kernel@vger.kernel.org,
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Sat, 26 Dec 2026 09:53:17 +0000
Message-ID: <179827879792.3130.2587878797289372111@kernel.org>
In-Reply-To: <20261224205231.1118914-2-benjamin.aregger@kognetwork.ch>
References: <20261224205231.1118914-2-benjamin.aregger@kognetwork.ch>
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

Critical: 0 · High: 0 · Medium: 3 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] vxcan_xmit() no longer resets can_gw_hops when both vxcan ends
  are in one network namespace.
- [Medium] On every network namespace crossing, vxcan_xmit() now
  overwrites can_iif and also resets can_gw_hops.
- [Medium] A can-gw job behind a same-namespace vxcan pair now silently
  ignores its configured CGW_LIM_HOPS for frames that were already…
- [Low] The kernel-doc for struct can_skb_ext in include/net/can.h still
  defines can_iif as the 'ifindex of the first interface the CAN frame…
- [Low] The comment above skb_ext_add() in vxcan_xmit() still justifies
  the private extension copy only by the need 'to start with a fresh…

--

can: vxcan: set can_iif and reset the hop counter only across namespaces

This commit makes vxcan_xmit() set can_iif to the peer's ifindex when a frame
enters another network namespace, so that can-gw no longer compares interface
indexes from two different namespaces. It also limits the reset of the can-gw
hop counter to namespace crossings, so that max_hops can stop loops across a
vxcan pair with both ends in one namespace.

Link: https://lore.kernel.org/linux-can/c589afaf-7ace-4055-b2c8-2dac4bc6bae7@hartkopp.net/

> diff --git a/drivers/net/can/vxcan.c b/drivers/net/can/vxcan.c
> index 51148a81d1d9d..8475e283061a6 100644
> --- a/drivers/net/can/vxcan.c
> +++ b/drivers/net/can/vxcan.c
> @@ -77,11 +77,17 @@ static netdev_tx_t vxcan_xmit(struct sk_buff *oskb, struct net_device *dev)
>  		goto out_unlock;
>  	}
>  
> -	/* reset CAN GW hop counter */
> -	csx->can_gw_hops = 0;
> -	/* start with new CAN skb UID in the other namespace */
> +	/* start with a new CAN skb UID for the peer */
>  	csx->can_skb_uid = 0;

[Severity: Low]
This isn't a functional bug, but should the comment above skb_ext_add() in
vxcan_xmit() be updated as well? It still gives only the hop counter as the
reason for the private copy:

drivers/net/can/vxcan.c:vxcan_xmit() {
    ...
	/* the cloned skb points to the skb extension of the already cloned
	 * oskb with an increased refcount. skb_ext_add() creates a copy to
	 * separate the skb extension data which is needed to start with a
	 * fresh can_gw_hops counter in the other namespace.
	 */
	csx = skb_ext_add(skb, SKB_EXT_CAN);
    ...
}

The hop counter is now reset only on a namespace crossing, while can_skb_uid
is cleared on every transmit, so the copy is also needed for a pair within one
namespace.

Could the comment name all the fields that are modified after the copy
(can_skb_uid, can_gw_hops and can_iif)?

>  
> +	/* reset the hop counter and update the incoming interface only
> +	 * when crossing network namespace boundaries
> +	 */
> +	if (!net_eq(dev_net_rcu(dev), dev_net_rcu(peer))) {
> +		csx->can_gw_hops = 0;

[Severity: Medium]
Can this stop existing same-namespace setups from forwarding with the default
can-gw parameters?

Take a pair vx0/vx1 with both ends in one namespace, and the jobs
bus0 -> vx0 and vx1 -> bus1:

can_can_gw_rcv()             job bus0 -> vx0
    ncsx->can_gw_hops = csx->can_gw_hops + 1;      now 1
vxcan_xmit()                 vx0 to vx1
    net_eq() is true, can_gw_hops stays 1
can_can_gw_rcv()             job vx1 -> bus1
    if (csx->can_gw_hops >= max_hops) {            1 >= 1
        atomic_inc(&gwj->deleted_frames);
        return;
    }

CGW_DEFAULT_HOPS is 1, so every frame routed by the first job would be deleted
by the second one. Before this patch the reset in vxcan_xmit() was
unconditional and these frames were forwarded.

max_hops is a 0444 module parameter, so recovering means reloading can-gw with
a higher value, which also removes the configured jobs.

The commit message says:

    a frame that is routed on both sides needs max_hops of at least 2

but it doesn't say that setups which work today with the default stop
forwarding after the update.

Since this is tagged for stable, could that be stated explicitly for
backporters, or could the hop counter change be split from the cross-namespace
can_iif fix into its own patch?

[Severity: Medium]
Does a job behind a same-namespace pair now silently ignore its configured
CGW_LIM_HOPS for frames that were already routed once?

can_can_gw_rcv() applies the private limit only on the first hop:

net/can/gw.c:can_can_gw_rcv() {
    ...
	/* first processing of this CAN frame -> adjust to private hop limit */
	if (gwj->limit_hops && ncsx->can_gw_hops == 1)
		ncsx->can_gw_hops = max_hops - gwj->limit_hops + 1;
    ...
}

For example, with max_hops=3:

- A first job without a private limit forwards into the pair, and
  can_gw_hops is 1.

- vxcan_xmit() keeps that value, because both ends are in one namespace.

- The job behind the pair has CGW_LIM_HOPS=1 and echo enabled. It increments
  the counter to 2, so the limit is skipped.

- can_send() echoes the frame on the destination, and a third job there
  accepts it because 2 < 3.

Before this patch the job behind the pair set the counter to 3, and the third
job deleted the frame.

The first-hop condition itself is older and already affected job chains
without vxcan, but this patch extends it to jobs behind such a pair.

The commit message mentions the effect, but include/uapi/linux/can/gw.h still
describes CGW_LIM_HOPS without any first-hop restriction:

 * CGW_LIM_HOPS (length 1 byte):
 * Limit the number of hops of this specific rule.

Should the private limit still be honoured in this case, or should the uAPI
description be updated to match?

> +		csx->can_iif = READ_ONCE(peer->ifindex);

[Severity: Medium]
Can a single frame now circulate forever between two namespaces?

can_gw_hops and can_iif are the only two values can_can_gw_rcv() uses to stop
circular routes, and both are now rewritten on every namespace crossing.

Take the pairs a0<->b0 and a1<->b1, with a0/a1 in namespace A, b0/b1 in
namespace B, and distinct ifindexes. The jobs are b0 -> b1 in B and a1 -> a0
in A:

socket sends on a0           can_iif = a0
vxcan_xmit()  a0 to b0       can_gw_hops = 0, can_iif = b0
job b0 -> b1                 can_gw_hops = 1
vxcan_xmit()  b1 to a1       can_gw_hops = 0, can_iif = a1
job a1 -> a0                 passes both checks, sends on a0 again

Before this patch can_iif was still a0 in the last step, and
can_can_gw_rcv() returned here:

	if (!(gwj->flags & CGW_FLAGS_CAN_IIF_TX_OK) &&
	    csx->can_iif == gwj->dst.dev->ifindex)
		return;

Now the frame keeps going through netif_rx() until an interface goes down or a
job is removed, and each further frame sent on a0 adds another circulating
skb.

Creating the jobs needs CAP_NET_ADMIN, but once they exist any ordinary frame
sent on a0 starts the loop. Frames entering the circle from a third interface
could already loop before this patch.

The commit message acknowledges this:

    Until now the stale index stopped such a circle when a job was about to
    send the frame to the interface it was first sent on. With this patch it
    no longer does.

but no replacement limit is added. Would a crossing counter that is not reset
at the namespace boundary bound this loop while keeping the can_iif fix?

[Severity: Low]
This isn't a functional bug, but should the kernel-doc for struct can_skb_ext
in include/net/can.h be updated along with this assignment? It still says:

 * @can_iif: ifindex of the first interface the CAN frame appeared on
 [ ... ]
 * @can_gw_hops: can-gw CAN frame time-to-live counter

With this change can_iif holds the first interface within the current network
namespace, and can_gw_hops restarts when vxcan_xmit() moves the frame into
another namespace.

> +	}
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224205231.1118914-1-benjamin.aregger%40kognetwork.ch
