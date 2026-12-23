Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996760;
	b=0VMAZruuAGak3bhahWHPS8mYGdXoA1uVp1cVbfaeFKN6kVos94cQ1RDOog8bPK0lnRh6
	 d+wFdJP5sp8H7eckmI6R9p3VUISUrwZTTUV7fPFHFydh2dzkw87f3YUa008/Qld7GpZsC
	 OTVq05gDvKYPZBBSrWGJNDmh3BO5sveiWaHqtijlAxrhqrG1ZkHvPO2rf36LQ/tiqQhqu
	 pwrsIJKj1onzPrLSHCBjBjN3pYnNwtAiusxDz7U0+UVn1lSMuNMUKz6wRzhUI439lg8c8
	 +QoRWJzUmBQqBZhpbevTngEsfOasXTUoU1K2PN4BFU/d7cwHIyRM1uGz7cYwGGM5Gzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996760;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LHlaqW2AjeyV3Tq+J6TH7C72+FruVoJdOscFcXRpsr0=;
	b=FYbxiOYiq4TM/It/dsFlxUEcDb+wnwXFT5a/2unvhK1Xd0AZmHt8W1m1HCEYA40Mow6J
	 aS5tLQsXVAGFX3SQ15vGC/F6UIaSKft05KxzA58FXf560U/MTph512b56JZ73aAMpRuZC
	 bb2J32C9LGSQpylgKJb9jvwg3Fdf3ZkstWNGdGBNfaqtvvFApqan3K9Bw6ZKfrs7UHX4E
	 /X6ApGpSu2LdxZQuf/bZFhfkfpI5KV5GEFo+mRup+4sr/NDmK/lR+pFObnrSGGw54PZer
	 GPyvBk3I+le1y+SVgaW4euzyfBXOPMhxE2zin/e+RnJzKg/kIZtfJr8bSwTJmTdFx7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foyCboYL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D9E606B9EE;
	Wed, 23 Dec 2026 03:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foyCboYL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ADE81F00ACA;
	Wed, 23 Dec 2026 03:32:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996760;
	bh=LHlaqW2AjeyV3Tq+J6TH7C72+FruVoJdOscFcXRpsr0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=foyCboYLldbImtAeTR1dGStm0yT1hJJTls0qpF0urRfn0DIsWPK4CKcpvnoLqML5/
	 XbyqEGO9XkO1WXLws0rPqy2D0s2J0b2IuEj2fjQynRgti0vt5LQtb3Wd6KVSjz3SyM
	 VQjIKTYARuaMVvJ34IONkx4nOs30klveYd/Ap3ITTzAceiaJU0D/08Bgv8ab4iNTo/
	 oo6xDIel9IZ3nDsWxhPaRQyuO4jVq1HXAPk/4/pvwRSCtxzOSfCwFmKHSSOM5Qo4Lj
	 BfMSBKyAfP2IREMg8D1gRX576kvzxf73n791dY9R1QMgL5l64Jve2ib+UXDw3lNDVB
	 vb6OZFfrgpIaA==
Subject: Re: [PATCH net] net: neighbour: reject invalid skb network offset
 before __skb_pull()
From: netdev-bot+sashiko@kernel.org
To: bestswngs@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, xmei5@asu.edu,
 stable@vger.kernel.org, co+388b6aaeaf83499b@bugs.sh
Date: Wed, 23 Dec 2026 03:32:38 +0000
Message-ID: <179799675894.179043.17587769658767716755@kernel.org>
In-Reply-To: <20261220132659.75794-4-bestswngs@gmail.com>
References: <20261220132659.75794-4-bestswngs@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 0 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [High] The patch treats a symptom, not the cause.
- [Low] The Fixes tag names 1a37e412a022 ("net: Use 16bits for *_headers
  fields of struct skbuff", May 2013).
- [Low] The new invalid-offset drops in neigh_resolve_output() and
  neigh_connected_output() use SKB_DROP_REASON_NEIGH_HH_FILLFAIL.
- [Low] neigh_network_offset_valid() was inserted between the existing
  `/* Slow and careful.

--

net: neighbour: reject invalid skb network offset before __skb_pull()

This patch adds neigh_network_offset_valid(). It is called in
neigh_resolve_output() and neigh_connected_output() before __skb_pull(),
and drops skbs whose network header is outside the linear data. The
problem it targets is a negative skb_network_offset(), caused by a
truncated 16-bit network_header on a netkit device created with
IFLA_NETKIT_HEADROOM = 65535.

> Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct skbuff")

[Severity: Low]
Is this the right Fixes target? 1a37e412a022 made the truncation
possible in principle.

The trigger that users can actually reach is the unbounded
IFLA_NETKIT_HEADROOM parsing. That came in with b9ed315d3c4c ("netkit:
Allow for configuring needed_{head,tail}room").

With the tag as written, stable would take this into trees that have no
known trigger. The netkit commit is also not referenced.

> diff --git a/net/core/neighbour.c b/net/core/neighbour.c
> index ae2db3912454a..fe6e485f709ca 100644
> --- a/net/core/neighbour.c
> +++ b/net/core/neighbour.c
> @@ -1614,10 +1614,22 @@ static void neigh_hh_init(struct neighbour *n)
>  
>  /* Slow and careful. */
>  
> +static bool neigh_network_offset_valid(const struct sk_buff *skb)
> +{
> +	const unsigned char *nh = skb_network_header(skb);
> +
> +	return skb->data >= skb->head && nh >= skb->data &&
> +	       nh <= skb_end_pointer(skb) && skb->len >= skb->data_len &&
> +	       (size_t)(nh - skb->data) <= skb_headlen(skb);
> +}

[Severity: High]
Does this check close the bug the commit message describes? The same
unchecked pull of a possibly negative network offset exists in
dev_loopback_xmit():

net/core/dev.c:dev_loopback_xmit() {
	skb_reset_mac_header(skb);
	__skb_pull(skb, skb_network_offset(skb));
	skb->pkt_type = PACKET_LOOPBACK;
	...
	netif_rx(skb);
}

On the same netkit setup, loopback clones reach that function before the
original skb gets to neigh_output():

IPv4 broadcast (RTCF_BROADCAST) or multicast loop:

  ip_mc_output()
    skb_clone()
    NF_HOOK(NF_INET_POST_ROUTING, ..., ip_mc_finish_output)
      ip_mc_finish_output()
        dev_loopback_xmit()

IPv6 multicast:

  ip6_finish_output2()
    NF_HOOK(NF_INET_POST_ROUTING, ..., dev_loopback_xmit)

With an offset of -65536, __skb_pull() computes skb->len -= 0xffff0000.
That wraps to len + 0x10000, which is still >= data_len, so BUG() is not
hit. skb->data ends up about 4 GiB past skb->head.

On receive, skb_reset_network_header() truncates the offset to 16 bits
again, so ip_hdr() and udp_hdr() still point at the real headers in the
headroom. The checksum is treated as unnecessary, because
dev_loopback_xmit() sets CHECKSUM_UNNECESSARY or the skb is
CHECKSUM_PARTIAL. udp_recvmsg()->copy_linear_skb() then copies from the
wild skb->data to userspace.

Could an unprivileged user in a user namespace use this for an
out-of-bounds kernel read, which either leaks memory to userspace or
oopses? Two examples are a UDP broadcast with SO_BROADCAST, and IPv6
multicast to ff02::1 with the default mc_loop.

br_arp_send() has the same pattern before netif_rx():

net/bridge/br_arp_nd_proxy.c:br_arp_send() {
	...
	skb_reset_mac_header(skb);
	__skb_pull(skb, skb_network_offset(skb));
	skb->ip_summed = CHECKSUM_UNNECESSARY;
	skb->pkt_type = PACKET_HOST;

	netif_rx(skb);
	...
}

A bridge takes on a port's needed_headroom through update_headroom(), so
a bridge with a netkit port looks exposed as well.

[Severity: High]
Would it be better to fix this where the oversized headroom comes from?
netkit accepts the full u16 range for IFLA_NETKIT_HEADROOM, while the
neighbouring scrub attribute has an upper bound:

drivers/net/netkit.c:netkit_policy[] {
	...
	[IFLA_NETKIT_HEADROOM]		= { .type = NLA_U16 },
	[IFLA_NETKIT_TAILROOM]		= { .type = NLA_U16 },
	[IFLA_NETKIT_SCRUB]		= NLA_POLICY_MAX(NLA_U32, NETKIT_SCRUB_DEFAULT),
	...
}

netkit_new_link() and netkit_set_headroom() then store the value without
clamping in dev->needed_headroom and the peer's needed_headroom.

With headroom 65535 and hard_header_len 14, LL_RESERVED_SPACE() is
((14 + 65535) & ~15) + 16 = 65552. That does not fit in a 16-bit header
offset. skb_reset_network_header() states that invariant:

	DEBUG_NET_WARN_ON_ONCE(offset != (typeof(skb->network_header))offset);

So every builder that calls skb_reserve(LL_RESERVED_SPACE()) and then
sets header offsets truncates them silently. For example,
__ip_append_data() writes the IP and UDP headers via ip_hdr() and
udp_hdr() inside the headroom. The bytes at skb->data where those
headers belong stay uninitialized.

Anything that runs before, or instead of, the neighbour pull sees this:

- netfilter POST_ROUTING: NFQUEUE or NFLOG copying skb->data to
  userspace would expose the uninitialized header bytes.
- the dev_loopback_xmit() paths above.
- helpers based on csum_start.

The commit message says "device paths that allow oversized headroom need
their own fixes", but the patch is still Cc'd to stable.

Would capping the headroom so that LL_RESERVED_SPACE() stays at or below
U16_MAX remove the need for a per-packet check in neigh_resolve_output()
and neigh_connected_output()? The cap could go in netkit's netlink
policy and netkit_set_headroom(), or centrally wherever needed_headroom
is set.

Several terms in the helper also look redundant:

- skb->data >= skb->head and skb->len >= skb->data_len always hold for
  a sane skb.
- nh <= skb_end_pointer(skb) follows from the skb_headlen() term.
- The second check inside the do loop in neigh_resolve_output() repeats
  the check at function entry. network_header does not change in
  between, and after dev_hard_header() the offset is positive.

[Severity: Low]
This isn't a bug, but the new helper now sits between the
"/* Slow and careful. */" comment and neigh_resolve_output(), so the
comment describes the wrong function. That comment pairs with
"/* As fast as possible without hh cache */" above
neigh_connected_output(). Could the helper go above the comment instead?

> +
>  int neigh_resolve_output(struct neighbour *neigh, struct sk_buff *skb)
>  {
>  	int rc = 0;
>  
> +	if (unlikely(!neigh_network_offset_valid(skb)))
> +		goto out_kfree_skb;
> +

[Severity: Low]
The new invalid-offset drops here and in neigh_connected_output() both
end up in:

	kfree_skb_reason(skb, SKB_DROP_REASON_NEIGH_HH_FILLFAIL);

include/net/dropreason-core.h documents that reason as:

	/** @SKB_DROP_REASON_NEIGH_HH_FILLFAIL: failed to fill the device hard header */

On this path neither neigh_event_send() nor dev_hard_header() has run.
Should a different drop reason be used here? As it is, drop monitor and
kfree_skb tracepoint users would see a corrupted network_header reported
as a hard header fill failure.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220132659.75794-4-bestswngs%40gmail.com
