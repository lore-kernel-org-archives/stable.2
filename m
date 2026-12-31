Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678628;
	b=HfmQzAs5365YoNhXR0yhE788mIx1fIsTfPn3+oCE2iiVEvL5cLUS/l1sKs2nmAvUiRUp
	 3NUnvwxSL7pz0a1845wURTFgQMt+llecX8KubnCNqEdd/P6wXHfxPldC1IRdn5Kjhf7ej
	 Gd39GCryb5pOEL7rbatZQJ81aqtwWCErlTLHS4HaQpL2TMGbOeSwtUNiFvbZ69VTAr3jI
	 R87d9QwFeug7vwVxHZh981QgJV857KPaxYx8n48gE7sopDdK45DqRF81Mz5cjj3OGe9Uh
	 273q4W5TFwtKXQ/JnGryCJkSJP8RRI/d5vU0tchgkNuqGhyOoNezbJNFvfw5r9RnQXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678628;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hA4IOmm5uXPIyyCSVTXXNMI3TaWCLIKK2MuVig+Xnrk=;
	b=dfKJOHVu1EKfB4WBhQZPOvHI8k9PbTFFvX2Zl5If3+Ooo4TSSipMWnr315a618C9nYQ9
	 k6QyP9LWmWD/LKZ3fgTxK5PIEfuTperOFmE2BFdlTWSL6niygc84zxBfUsn0HyCg0wdKn
	 iJRcOdeIuYDxxR+B8OeRhtP65jYrwNDzEaNo+ErpP7CdXLUZUbMMYuzC3hV9Wx7az/1hc
	 5B1rElcRwH2BQvG7WxBx+nX6PIqLUQ+BXGJhLzRF2S3F6vPKmCDZ7WexOeJJZsFOBT64w
	 NCKAUAkaVqskNVA3KoNgRrwfGvyOEQMcZmWxzUpFRXTln5jh8q1R5cUDXrD/pktTxiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iFV6Zn3w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E658606A31F;
	Thu, 31 Dec 2026 00:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iFV6Zn3w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43E0F1F000DA;
	Thu, 31 Dec 2026 00:57:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798678627;
	bh=hA4IOmm5uXPIyyCSVTXXNMI3TaWCLIKK2MuVig+Xnrk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iFV6Zn3wkhGif9WieoglgQwP3Od2YGjLmOgz7UM9mG2F5WjHnbK2FyLf5h/COTik7
	 TSsYUkvZrBBV4JN1kSIbU/q5U0kYirkMKcXStK3kKNKZtEFwnS8Wa/ua9j/QhbwfkR
	 3rGnFRynfS+WD5J0uxvKoDdBgjkR2vmokBncjTI51bimsq7d9e9D4cU7SpCH7f+XtG
	 rC2g60sbhcbfqSoGk0UztTrbuOImj7jyAdtReEJWx0CUGj2DjeNrLVzrop5ajatDsm
	 sRTlxbQJDSUC+eYWYaivomL1RIa+g+jibrmWsUKsT3KWjLYdYAZXp9b+UQVjsyOfY1
	 AN+0jccflQH1g==
Subject: Re: [PATCH net] net/sched: act_ife: update the network header when
 encoding at ingress
From: netdev-bot+sashiko@kernel.org
To: sbfmt06@gmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 31 Dec 2026 00:57:06 +0000
Message-ID: <179867862679.2435140.2888832916133938441@kernel.org>
In-Reply-To: <20261228125539.1483-1-sbfmt06@gmail.com>
References: <20261228125539.1483-1-sbfmt06@gmail.com>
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

Critical: 0 · High: 2 · Medium: 0 · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix covers only half of tcf_ife_encode().
- [High] tcf_ife_encode() at ingress now sets skb->protocol to the IFE
  type and moves network_header to the IFE header for GSO skbs too, and…
- [Low] tcf_ife_encode() now assigns skb->protocol directly from
  oethh->h_proto, i.e. htons(p->eth_type) (net/sched/act_ife.c:876).

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the IFE
  datapath reads its control action and its params without a consistent…

--

net/sched: act_ife: update the network header when encoding at ingress

This commit makes tcf_ife_encode() set skb->network_header and skb->protocol
to those of the new outer packet when the action runs at ingress. Before it,
both fields still described the inner packet, so the IP receive code could
access data beyond what pskb_may_pull() had checked. It also lets act_mirred
push the outer Ethernet header on an ingress to egress redirect.

> diff --git a/net/sched/act_ife.c b/net/sched/act_ife.c
> index e04c59291b3aa..7517e28a89012 100644
> --- a/net/sched/act_ife.c
> +++ b/net/sched/act_ife.c
> @@ -869,8 +869,12 @@ static int tcf_ife_encode(struct sk_buff *skb, const struct tc_action *a,
>  		ether_addr_copy(oethh->h_dest, p->eth_dst);
>  	oethh->h_proto = htons(p->eth_type);
>  
> -	if (skb_at_tc_ingress(skb))
> +	if (skb_at_tc_ingress(skb)) {
>  		skb_pull(skb, ETH_HLEN);

[Severity: High]
Does the egress side of tcf_ife_encode() in net/sched/act_ife.c need the same
update?

ife_encode() in net/ife/ife.c prepends at least 24 bytes and resets only the
mac header. At egress, skb->protocol then stays at e.g. ETH_P_IP and
skb_network_offset() becomes 38 or more instead of 14. The egress code is not
changed by this patch, but it has the same mismatch between pskb_may_pull()
and ip_hdr() that the commit message describes.

With "ife encode" on clsact egress of a VRF device, vrf_xmit() dispatches on
the stale skb->protocol and reaches this code:

drivers/net/vrf.c:vrf_process_v4_outbound() {
	...
	if (!pskb_may_pull(skb, ETH_HLEN + sizeof(struct iphdr)))
		goto err;

	ip4h = ip_hdr(skb);
	...
	if (!ip4h->saddr) {
		ip4h->saddr = inet_select_addr(skb_dst(skb)->dev, 0,
					       RT_SCOPE_LINK);
	}
	...
}

The check covers 34 bytes from skb->data, while ip_hdr() is at data + 38 or
more.

If the skb is nonlinear and only its 14 byte Ethernet header was linear before
the encode, can this read the IP header from beyond the linear area, and also
write saddr there when it reads as zero?

vrf_process_v6_outbound() looks similar. It checks 54 bytes, but the IPv6
header ends at offset 78 or more.

There is also a question about "ife encode" at egress followed by a mirred
redirect or mirror to ingress:

net/sched/act_mirred.c:tcf_mirred_to_dev() {
	...
	at_nh = skb->data == skb_network_header(skb);
	if (at_nh != expects_nh) {
		mac_len = at_ingress ? skb->mac_len :
			  skb_network_offset(skb);
		if (expects_nh) {
			/* target device/action expect data at nh */
			skb_pull_rcsum(skb_to_send, mac_len);
	...
}

Would this pull the outer Ethernet header, the IFE header and the inner
Ethernet header, so that the target device receives the bare inner packet?

tcf_ife_decode(), which the commit message cites as the model, updates both
fields in both directions. Could the egress path set skb->protocol to the
outer type and the network header to ETH_HLEN past skb->data? GSO and checksum
offload would need care there, since software GSO relies on these fields.

This comes from reading the code and was not reproduced.

> +		/* data is at the IFE header now, not at the old L3 header */
> +		skb_reset_network_header(skb);
> +		skb->protocol = oethh->h_proto;

[Severity: High]
What happens to GSO skbs after these two assignments in tcf_ife_encode()
(net/sched/act_ife.c)?

If a GRO or TSO skb is encoded at ingress of a bridge port and then forwarded,
the egress device may need software GSO:

validate_xmit_skb()
  __skb_gso_segment()
    skb_mac_gso_segment()

skb_mac_gso_segment() looks up the offload by skb->protocol. This is now
ETH_P_IFE by default, and no packet_offload is registered for it.

Does this return -EPROTONOSUPPORT, so that validate_xmit_skb() drops the whole
GSO packet?

This path is taken when the egress device has no TSO. It is also taken when
the device has only NETIF_F_IP_CSUM or NETIF_F_IPV6_CSUM, because
harmonize_features() then clears the GSO features for this protocol.

Before this patch, both fields still described the inner IP packet. Software
GSO treated all the outer headers as one mac header and copied them into every
segment, which gave valid IFE frames. That makes this look like a regression
for TCP traffic encoded at ingress of a bridge port. The ingress encode plus
mirred egress redirect path would drop GSO skbs in the same way.

On devices with NETIF_F_HW_CSUM and TSO, the skb goes to the driver instead.
In ixgbe_tso(), for example, ip.hdr is skb_network_header(skb), which is now
the IFE header:

	ip.v6->payload_len = 0;

Can this clear the length field of the first IFE TLV?

Would it make sense to handle GSO skbs explicitly here, for example by
segmenting them before the protocol and the network header are changed? The
pings mentioned in the commit message would not exercise this path. This also
comes from reading the code and was not reproduced.

[Severity: Low]
Can skb->protocol end up with a value here that is not a valid EtherType?

oethh->h_proto is htons(p->eth_type), and p->eth_type comes from TCA_IFE_TYPE.
The policy accepts the full 16-bit range, and tcf_ife_init() stores the value
without a lower bound:

	[TCA_IFE_TYPE] = { .type = NLA_U16},

Values below 0x600 are 802.3 lengths on the wire. In skb->protocol they are
pseudo protocol IDs such as ETH_P_802_2, ETH_P_SNAP or ETH_P_CAN.

If the action is configured at ingress with such a type,
__netif_receive_skb_core() would dispatch the packet to a handler that a real
receive of the same frame would not select. eth_type_trans(), which
tcf_ife_decode() uses, maps these values to ETH_P_802_2 instead.

Could tcf_ife_init() reject types that fail eth_proto_is_802_3(), as
tcf_mpls_init() does for its protocol, or could this line follow the
eth_type_trans() rule?

> +	}
>  
>  	return action;

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but can the
action returned here come from a different configuration than the params used
for the encode?

tcf_ife_act() loads ife->params first, and tcf_ife_encode() then reads the
control action with a plain load and no lock:

	int action = ife->tcf_action;

On a replace, tcf_ife_init() updates the two in separate stores under
tcf_lock, which the datapath does not take:

	goto_ch = tcf_action_set_ctrlact(*a, parm->action, goto_ch);
	p = rcu_replace_pointer(ife->params, p, 1);

A packet in flight during "tc actions replace" could then be encoded with the
old params and return the new action.

tcf_ife_decode() has the same plain load. It also dereferences ife->params a
second time, after tcf_ife_act() has already used it to choose decode. Could
it then walk the metalist of params that were configured for encode?

The lifetime of the old params looks fine, since they are freed through
call_rcu(). Would a follow-up that keeps the action inside struct
tcf_ife_params, and passes the same pointer to tcf_ife_decode(), make sense?

>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228125539.1483-1-sbfmt06%40gmail.com
