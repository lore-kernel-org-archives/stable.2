Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830851;
	b=Ot4VfLNxExAYlNxF3kcScUnTdp9JWZtK14nzcru0yOczzJ3NpVzGl+elW9TY22qI7U11
	 xbNsAPHCtlUAsp2WX6bLCnpEuX3uNYH/pzZhvlFfnDFFZHwk1p0T9eOjw+BrJWqS5/s39
	 1rBzHyg3AcNKi57KaiUY1kvEDFvBAsK/LjH/eroMpdz20zoWzEEzz52ofHPLsDbDOnVKm
	 m5k6/FevMddbsANaNdw1AB4G3R+aBKLzhaZqjNfx7LXK2JrAh8mOKTDSEcvRbMk24WSPl
	 p6HSH+iSABA4+ovA1LcA19OhoZg66grnbKO1ckm4KTQOOw3oxxWqsOvxamklIYvdA2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830851;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=987LbDvPKVZu9R3VwgemEMMVhWHSDzmb05ajvf6O9Pc=;
	b=kUUS0bWx0fQu1O0uYxJLxovrTyL9LYo39nLGTTEJFQpL7hq5t8Jvu8iA3YfiwTXa9sJa
	 CSaeuVJ+aY2om0HrFJFilH30A6mJK4KjomThKvNP/+H6ybiXSa8LF/x+Faa1OZe4zLY5m
	 mIsxlCb3CMMVP1eD/tk4w595PCp91PLF8pXWk7V1bekJLgJRwMCP+U4cG8HqhTdaHiPh3
	 S5UKaHz30Zu5p7s0zNcSMTMcyuPmDL1PBRBRlHcPKWcTlZQpckxmdfCBrj699c2X4WXTG
	 llNAIsQoS9+JRfOHmQf6rRaBshe3P+bStDnPQ6182UTkqjoufRTJkD+IIRRvJS8oAIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4T1yjwE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B1E4606A31D;
	Wed,  9 Dec 2026 15:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4T1yjwE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB4E41F00936;
	Wed,  9 Dec 2026 15:40:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830851;
	bh=987LbDvPKVZu9R3VwgemEMMVhWHSDzmb05ajvf6O9Pc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=W4T1yjwE8r/OhPA+j/Sw40J2GQ2ixCtHL/0xgbrsbp735IiQmmawlXD36U/zUTbnO
	 WLfalsaVvTH1qWPKJS3MTmU53iJ7cafjbuHX5qM89NNUbjcWRNbLoNOKpRR8v6Dlon
	 OvcUOQOQ6Wyg4P0OpDQMtK77L7SPTIs/wjpxoccTqKEbwKG55oXCJJ4JJ9CdXr3gRZ
	 692rf8hu00dOmkZOMAlPqzGJRLqtKOJzLAlxba+KgZAheRGNa76PjsArdCvGSXYJNu
	 3wVAvQB6NAhWTyM3YuDthNlEZBWJcGZdoK9gEojpzUUXTXKBqWXZzBcRmG8SNpEg8k
	 UOIUMW4u1Q6KQ==
Subject: Re: [PATCH ipsec] xfrm: don't encrypt two copies of an ESP packet
 under one sequence number
From: netdev-bot+sashiko@kernel.org
To: opensource@andrii.net
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, stable@vger.kernel.org
Date: Wed, 09 Dec 2026 15:40:50 +0000
Message-ID: <179683085020.3148.4160837479505816542@kernel.org>
In-Reply-To: <d55acc67-0062-44e8-98df-69592dbeeade@mid.andrii.net>
References: <d55acc67-0062-44e8-98df-69592dbeeade@mid.andrii.net>
X-sashiko-severity: Critical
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 1 · High: 2 (1) · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] xfrm: missing linear bounds check in xfrm_dev_seq_unshare()
- [High] xfrm_dev_seq_unshare() decides a copy needs new numbers only
  from `refcount_read(&skb->extensions->refcnt) == 1`…
- [High] Copies made at a lower device's qdisc under bonding with crypto
  offload are never checked.
- [Medium] xfrm_dev_seq_unshare() takes new output sequence numbers with
  xfrm_replay_overflow() under x->lock (xfrm_device.c:137-139).
- [Medium] validate_xmit_xfrm() reloads `xo = xfrm_offload(skb)` after
  xfrm_dev_seq_unshare() (line 233), but not after the reroute/overflow…
- [Medium] xfrm: TX_SCHED timestamp clones falsely trigger
  xfrm_dev_seq_unshare()
- [Low] The commit message gets the mechanism wrong in its main example.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch now
  hands GSO segments explicit numbers, and ->xmit() still mishandles…

--

xfrm: don't encrypt two copies of an ESP packet under one sequence number

The patch adds xfrm_dev_seq_unshare(). When an skb's extension block is
still shared, it gives the skb a private secpath and new output sequence
numbers before ESP encryption. It is called from validate_xmit_xfrm()
and esp4/esp6_gso_segment().

The patch also adds xfrm_dev_segs_unshare(), which gives each GSO
segment its own secpath and explicit sequence numbers.

> A copy made after xfrm_output() shares the original's secpath and
> so its ESP sequence numbers; both copies then encrypt under one
> nonce. That exposes the XOR of the two plaintexts under any
> sequence-derived nonce (AES-GCM and the other seqno-nonce AEADs),
> and yields GCM's authentication key; CBC and NULL only drop the
> replayed copy.

[Severity: Low]
Is this description accurate for the main example? netem_enqueue() makes
its duplicate with skb_clone(), so the copy has the same data as the
original:

    skb2 = skb_clone(skb, GFP_ATOMIC);

Both copies have the same SPI, sequence-number AAD and nonce, so they
produce identical ciphertext. The XOR of the plaintexts is then zero,
and the GHASH key can't be recovered. For an unmodified copy, the only
effect is a replay that the receiver drops.

Two different plaintexts end up under one nonce only in other cases.
Before this patch, for GSO, esp_xmit() and esp6_xmit() advance the
xo->seq.low that the original and the clone share. The duplicate's
segments then get N+k..N+2k-1, which is the range already reserved for
the next packet.

The other case is a copy that is modified after the copy point, for
example netem corrupt calling skb_unshare() and then flipping a byte.

Only the notes below the --- line hint at this, and those don't land in
git or stable. Could the commit message name the packets that actually
collide?

> diff --git a/net/xfrm/xfrm_device.c b/net/xfrm/xfrm_device.c
> index 3bbb970cd337f..3421aab06f924 100644
> --- a/net/xfrm/xfrm_device.c
> +++ b/net/xfrm/xfrm_device.c

[ ... ]

> @@ -112,6 +113,75 @@ static inline bool xmit_xfrm_check_overflow(struct sk_buff *skb)
>  	return false;
>  }
>  
> +/* A copy of the skb made after xfrm_output(), such as a qdisc's duplicate,
> + * shares its secpath and so the sequence numbers in xo->seq. Two different
> + * packets encrypted with them would reuse the nonce. Give a copy that is
> + * still shared a private secpath and new sequence numbers, and its ESP
> + * header the new number if @hdr (GSO segments take theirs in ->xmit()).
> + */
> +int xfrm_dev_seq_unshare(struct xfrm_state *x, struct sk_buff *skb, bool hdr)
> +{
> +	struct xfrm_skb_cb *cb = XFRM_SKB_CB(skb);
> +	typeof(cb->seq) seq = cb->seq;
> +	int err;
> +
> +	if (x->xso.type == XFRM_DEV_OFFLOAD_PACKET ||
> +	    refcount_read(&skb->extensions->refcnt) == 1)
> +		return 0;

[Severity: Medium]
Does the extension refcount also go above 1 for copies that are never
encrypted?

__dev_queue_xmit() handles SKBTX_SCHED_TSTAMP before
validate_xmit_skb() runs:

	__skb_tstamp_tx(skb, NULL, NULL, skb->sk, SCM_TSTAMP_SCHED);

Without SOF_TIMESTAMPING_OPT_TSONLY, __skb_tstamp_tx() builds the
timestamp skb with skb_clone(orig_skb, GFP_ATOMIC). __skb_ext_copy()
then takes a reference on the original's extension block.

sock_queue_err_skb() queues that clone on sk->sk_error_queue with the
extensions still attached. The reference is therefore held until the
application reads MSG_ERRQUEUE.

When the original reaches validate_xmit_xfrm() or
esp4/esp6_gso_segment(), its refcount is 2 and xfrm_dev_seq_unshare()
treats it as a duplicate. Every packet from such a socket then pays
for all of the following:

- a secpath COW, including the xfrm_state holds in the copy
- an skb_cow_head() on the non-GSO path
- a second x->lock section
- a second xfrm_replay_overflow()

The numbers allocated in xfrm_output_one() are discarded, so the SA
uses two sequence numbers per packet. That has three effects:

- it leaves a gap after every packet
- it halves the number of packets the SA can carry before its
  sequence space runs out
- it doubles the per-packet replay notification and ESN advance work

No nonce is reused, and the clone on the error queue is never sent.
However, SOF_TIMESTAMPING_TX_SCHED is available to unprivileged
sockets, and the notes say uncopied traffic is unaffected.

The ext refcount is also raised by clones that never reach the
encryption path. Is it the right signal for "this copy will be
encrypted again"?

[Severity: High]
Is the extension refcount a reliable sign that the sequence allocation is
shared?

Suppose one copy gets skb_ext_add() for some other extension between the
copy point and validate_xmit_xfrm() or esp4/6_gso_segment(). Then
skb_ext_maybe_cow() gives that copy a private block:

net/core/skbuff.c:skb_ext_maybe_cow() {
    ...
	memcpy(new, old, old->chunks * SKB_EXT_ALIGN_VALUE);
	refcount_set(&new->refcnt, 1);
    ...
	__skb_ext_put(old);
    ...
}

The sec_path and ovec[].seq are copied unchanged, and the old and new
blocks both end up with refcnt 1. Neither copy is renumbered here.

One egress path that does this is tcf_classify() -> tc_skb_ext_alloc() ->
skb_ext_add(skb, TC_SKB_EXT) after a chain miss, when
tc_skb_ext_tc_enabled() is set. Any flower filter matching ct state, or
OVS, turns that on.

netem re-enqueues its duplicate at the root qdisc:

	rootq->enqueue(skb2, rootq, to_free);

With an htb or prio root that uses goto chain filters and a netem child,
the duplicate is classified again and its block is COWed.

Now suppose netem corrupt has also modified the original (skb_unshare()
plus a byte flip keeps the ext reference shared). Wouldn't two different
plaintexts then be encrypted under one GCM nonce?

Since xfrm_dev_segs_unshare() still gives GSO segments private secpaths,
the overlap with the next packet's range doesn't come back. The duplicate
and the original would simply share numbers.

Would it be more robust to track who owns the sequence allocation rather
than relying on the ext refcount?

> +
> +	if (!secpath_set(skb) || (hdr && skb_cow_head(skb, 0))) {
> +		XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTERROR);
> +		return -ENOMEM;
> +	}
> +
> +	spin_lock_bh(&x->lock);
> +	err = xfrm_replay_overflow(x, skb);
> +	spin_unlock_bh(&x->lock);

[Severity: Medium]
Should this path do the same checks as xfrm_output_one()? There, the
sequence numbers are allocated in the same x->lock section as the state
and lifetime checks:

net/xfrm/xfrm_output.c:xfrm_output_one() {
    ...
		spin_lock_bh(&x->lock);

		if (unlikely(x->km.state != XFRM_STATE_VALID)) {
			XFRM_INC_STATS(net, LINUX_MIB_XFRMOUTSTATEINVALID);
			err = -EINVAL;
			goto error;
		}

		err = xfrm_state_check_expire(x);
    ...
		x->curlft.bytes += skb->len;
		x->curlft.packets++;
		x->lastused = ktime_get_real_seconds();

		spin_unlock_bh(&x->lock);
    ...
}

A copy can be renumbered long after the original passed
xfrm_output_one(), for example after a netem delay. If
xfrm_state_delete() marks the SA dead in that window,
xfrm_dev_state_delete() calls xdo_dev_state_delete() but leaves xso->dev
set.

In crypto offload ESN mode, xfrm_replay_overflow_offload_esn() would then
still run:

		replay_esn->oseq = oseq;
		xfrm_dev_state_advance_esn(x);

		if (xfrm_aevent_is_on(net))
			xfrm_replay_notify(x, XFRM_REPLAY_UPDATE);

on an SA that has already been removed from the hardware.

Renumbered copies are also never counted in curlft. Can they push an SA
past its soft and hard packet and byte limits, or be sent after hard
expiry?

[ ... ]

> +struct sk_buff *xfrm_dev_segs_unshare(struct sk_buff *segs)
> +{
> +	struct xfrm_offload *xo;
> +	struct sk_buff *seg;
> +	u32 low, hi;
> +
> +	if (IS_ERR_OR_NULL(segs))
> +		return segs;
> +
> +	xo = xfrm_offload(segs);
> +	low = xo->seq.low;
> +	hi = xo->seq.hi;
> +	for (seg = segs; seg; seg = seg->next) {
> +		if (!secpath_set(seg)) {
> +			kfree_skb_list(segs);
> +			return ERR_PTR(-ENOMEM);
> +		}
> +		xo = xfrm_offload(seg);
> +		xo->seq.low = low;
> +		xo->seq.hi = hi;

[Severity: High]
This isn't a bug introduced by this patch, but ->xmit() changes these
per-segment numbers again before it computes the nonce. esp6_xmit() still
does:

net/ipv6/esp6_offload.c:esp6_xmit() {
    ...
	if (xo->flags & XFRM_GSO_SEGMENT) {
		esp.esph->seq_no = htonl(seq);

		if (!skb_is_gso(skb))
			xo->seq.low++;
    ...
	esp.seqno = cpu_to_be64(xo->seq.low + ((u64)xo->seq.hi << 32));
    ...
}

So a segment whose ESP header says N is encrypted with IV/nonce N+1,
because esp6_output_tail() copies esp->seqno into the IV.

Take a GSO packet with header numbers M+1..M+k. Its last segment's nonce
is M+k+1. The next non-GSO packet is assigned oseq M+k+1, so its nonce is
also M+k+1.

Doesn't that put two different plaintexts under one AES-GCM nonce on the
software ESP6 GSO path?

esp_xmit() has a related problem. For the segment with low == 0xffffffff,
it puts the post-wrap hi into esp.seqno and into the ESN AAD
(esp_output_set_extra() reads xo->seq.hi). xfrm_dev_segs_unshare(), by
contrast, assigned it the pre-wrap hi:

	if (xo->seq.low < seq)
		xo->seq.hi++;

	esp.seqno = cpu_to_be64(seq + ((u64)xo->seq.hi << 32));

The behaviour is the same before and after this patch. The patch notes
leave output-path nonce reuse without a copy to Jeremy Jean's pending ESP
IV/ESN series.

> +		low += skb_is_gso(seg) ? skb_shinfo(seg)->gso_segs : 1;
> +		if (low < xo->seq.low)
> +			hi++;
> +	}
> +	return segs;
> +}
> +EXPORT_SYMBOL_GPL(xfrm_dev_segs_unshare);

[ ... ]

> @@ -155,6 +225,14 @@ struct sk_buff *validate_xmit_xfrm(struct sk_buff *skb, netdev_features_t featur
>  		return skb;
>  	}
>  
> +	/* A segment's transport header is not the ESP header yet. */
> +	if (xfrm_dev_seq_unshare(x, skb, !(xo->flags & XFRM_GSO_SEGMENT))) {

[Severity: Critical]
Is the ESP header known to be in the linear area here?

This stores 4 bytes at skb_transport_header(skb) + 4. Before that,
skb_cow_head(skb, 0) only unclones the header. Nothing checks that
skb_transport_offset(skb) + sizeof(struct ip_esp_hdr) fits within
skb_headlen(skb), or even within skb->len.

IPv4 fragments look like they reach this with hdr == true. An ESP
offload packet can be fragmented after xfrm_output(), for example when
the path MTU shrank after xfrm_dev_offload_ok() checked
xdst->child_mtu_cached. ip_frag_next() then builds each fragment like
this:

	ip_copy_metadata(skb2, skb);
	skb_reserve(skb2, state->ll_rs);
	skb_put(skb2, len + state->hlen);
	skb_reset_network_header(skb2);
	skb2->transport_header = skb2->network_header + state->hlen;

ip_copy_metadata() calls skb_ext_copy(), and ip_do_fragment() keeps
the original skb until the last fragment has been output. Each fragment
therefore reaches validate_xmit_xfrm() with an ext refcount of 2 and
without XFRM_GSO_SEGMENT.

For a trailing fragment with only a few bytes of payload, the seq_no
store lands past skb->tail.

ll_rs + hlen can also put the transport header 4 bytes before
skb->end. A large LL_RESERVED_SPACE from stacked tunnel devices plus
IP options is enough. The store then goes into the start of
skb_shared_info:

- once seq.low is 256 or more, nr_frags becomes non-zero while
  frags[] is uninitialised, and skb_release_data() later walks those
  entries
- tx_flags gets the low byte of the sequence number

For non-first fragments the transport header isn't an ESP header at
all. Even an in-bounds store there overwrites payload.

This seems reachable with CAP_NET_ADMIN in a user namespace. A TC
egress program can also leave the transport header at the end of the
linear data. It clears encapsulation with bpf_skb_adjust_room() and a
decap flag, then shortens the skb with bpf_skb_change_tail().

The store is new with this patch. Should the hdr case use something
like skb_ensure_writable(skb, skb_transport_offset(skb) +
sizeof(struct ip_esp_hdr)) instead of skb_cow_head()? And should
fragments that still carry ESP offload state be renumbered here at
all?

[Severity: High]
Can copies made at a lower device's qdisc still reach the hardware with
the same xo->seq?

With bonding and crypto offload, bond_ipsec_add_sa() sets
xs->xso.real_dev to the slave, while xso.dev stays the bond. The bond is
IFF_NO_QUEUE and advertises BOND_XFRM_FEATURES, so validate_xmit_xfrm()
runs on the bond.

There, esp_xmit() (and likewise esp6_xmit()) sees xso.dev == skb->dev,
takes the hw_offload path and sets XFRM_XMIT:

		xo->flags |= XFRM_XMIT;
		return 0;

The skb then goes through dev_queue_xmit() on the slave and through the
slave's qdisc. A copy made there (a netem duplicate, optionally with
corrupt) reaches the slave's validate_xmit_xfrm(). That function returns
before the new call:

	if (!xo || (xo->flags & XFRM_XMIT))
		return skb;

Both copies would then reach the NIC with the same xo->seq.
mlx5e_ipsec_set_iv() builds the IV from it:

	seqno = cpu_to_be64(xo->seq.low + ((u64)xo->seq.hi << 32));

If the copy on the slave was modified by netem corrupt, wouldn't that be
GCM nonce reuse with a different plaintext?

The patch notes say this covers copies made later, at the qdisc, and that
no hardware offload device was tested.

> +		kfree_skb_list(skb);
> +		dev_core_stats_tx_dropped_inc(dev);
> +		return NULL;
> +	}
> +	xo = xfrm_offload(skb);
> +
>  	if (skb_is_gso(skb) && (unlikely(x->xso.dev != dev) ||
>  				unlikely(xmit_xfrm_check_overflow(skb)))) {
>  		struct sk_buff *segs;

[Severity: Medium]
Is xo still valid in the single-segment path after the reroute or
overflow segmentation? It is reloaded above, but not after the
segmentation block that follows:

		} else {
			consume_skb(skb);
			skb = segs;
		}
	}

	if (!skb->next) {
		esp_features |= skb->dev->gso_partial_features;
		xfrm_outer_mode_prep(x, skb);

		xo->flags |= XFRM_DEV_RESUME;

Before this patch, the segments shared the original skb's extension
block, so the block survived consume_skb() and the flag reached the
segment.

Now esp4/esp6_gso_segment() call xfrm_dev_segs_unshare(). Its
secpath_set() on each segment COWs the block and drops that segment's
reference, so the original skb is the only holder left.

If skb_gso_segment() returns a single segment, does consume_skb() free
the block, so that the XFRM_DEV_RESUME write lands in freed skb_ext
memory?

The segment that is actually sent would also never get XFRM_DEV_RESUME.
With async crypto, esp_output_done() would then take the
x = skb_dst(skb)->xfrm / xfrm_output_resume() branch instead of the
device resume path.

TCP rejects single-segment GSO, and one super-segment seems to need
GSO_PARTIAL with SG. esp6_gso_segment() always strips SG.
esp4_gso_segment() keeps it only when skb->dev->gso_partial_features has
NETIF_F_HW_ESP, which no in-tree driver appears to set. So there may be
no in-tree trigger today.

Even so, the multi-segment loop reloads xfrm_offload(skb2), while this
path keeps the stale xo.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/d55acc67-0062-44e8-98df-69592dbeeade%40mid.andrii.net
