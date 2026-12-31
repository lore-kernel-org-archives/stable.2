Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731494;
	b=dRvlGMzi+3P0+hzIIPGFCP11s2ldKXQ4hTjLk7cLlwloJFt9RnkP+MJA/GfTdvBZUXPt
	 3qJbj5yTLVZ34m+BKdjJ6hUxBr6r2mKGB327XKrsvqsqgKwDgWRAz68ADIZAFTP0qd0OL
	 aA0XV62Jr+TQFsaEvNHaBL+BLKsEItGO+2BSjcns/Eo2O0k6tgjpmgZJV/AgnWMcQ00/Y
	 Ums2uB+Vml1CQ/w+xD8IhgTnVX1Jmjcx9nUA/5u+nq7i1j78Jz9wRlbtgbMJVL0Yzt5Ks
	 QNH8+LdbGyNByE6tADTw9u/K+3MZcj32sMtxWMECXPsMVOhYcfFl2toS7Wm+6TEAGwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731494;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PavUqVPC+OXWFyrShmu7LaIxF9e/FzxdsRHGiagKgpQ=;
	b=CZXkJL611l1RE3uT1pESO3W21iw83jdHKWTHoWiQxRWx217ca1pztsjFZLS1runOzfjE
	 7TJY/3tXdQde7JNbTpfa7COEPYWZulnCckjJqUKGSfRAZGW8yoT7vdz71MuH9T9mv/6XZ
	 W8F5oaABBzgl15nGzZdF5DAXU0fpC4eyLWkgfDn8cbaxPgd6UFRDQZKc4QpDbS6fbhWqe
	 0xC0tRIzQML+/yWV4k/fh2kvwdUK7O/EHaMAkot/rd8cqPr92GuNkchb7dGcqMzCmo/Pu
	 aZYs2NrdNDszWB72YwHujYGZAgPOJU6a21BfIZYK1o18VBUvIlEeUKr0VsHKBUosx7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEDHQpML;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003D6606A68B;
	Thu, 31 Dec 2026 15:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEDHQpML
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 279661F000C4;
	Thu, 31 Dec 2026 15:38:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798731493;
	bh=PavUqVPC+OXWFyrShmu7LaIxF9e/FzxdsRHGiagKgpQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iEDHQpMLo6beakF7uxNUUtROtKHNmv8iav21FRkVbkOpI59C+GfKqed6Y7dE6Nasc
	 9hkbp9F1YWkak7VgZy2ek/jzxy4fkvumXEgcvkvR7DVA5ZJa+oyzRsyGfLWvSoNI1w
	 UeVZ4UntASRuXrRwsOo9xS5hvREMfxpsa/ZL2Ez9PI9qBgCNPBqtGdwqPKJuwJjpo0
	 cyEF1Etr3DS6IA9jSl+APlBaRHoS6pnE44JbmjJWnVA5T2CmQQiEAElmdgHDqTS8Xh
	 tCyuS6cCVXxbyLtdBdNCVpdKe+PaSZDXrrxt6h5jhLF2DQpjDwMgcn7xTEqxJNmRIV
	 ejVPOIz7DXCQQ==
Subject: Re: [PATCH net 2/2] net/sched: cls_flow: fix reading of the VLAN tag
From: netdev-bot+sashiko@kernel.org
To: james@jamessawyer.co.uk
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, stephen@networkplumber.org, netdev@vger.kernel.org,
 stable@vger.kernel.org, syzbot+433fcdf30a7bbd08fe2f@syzkaller.appspotmail.com
Date: Thu, 31 Dec 2026 15:38:12 +0000
Message-ID: <179873149271.2435140.2494492271743376641@kernel.org>
In-Reply-To: <20261230-tc-vlan-ingress-v1-2-80bb9c34e2b4@jamessawyer.co.uk>
References: <20261230-tc-vlan-ingress-v1-2-80bb9c34e2b4@jamessawyer.co.uk>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] flow_get_vlan_tag() (net/sched/cls_flow.c:236) now returns 0 for
  a frame that has a real 802.1Q tag in the payload whenever…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the user
  namespace restriction in flow_change() (net/sched/cls_flow.c:441) does…

--

net/sched: cls_flow: fix reading of the VLAN tag

This commit replaces vlan_get_tag() with tcf_vlan_get_tag() in
flow_get_vlan_tag(). The aim is to classify on both accelerated and payload
VLAN tags regardless of device features, and to avoid reading skb->data as a
VLAN Ethernet header without a length check.

Closes: https://lore.kernel.org/all/6b2fbdf1.61d2ff64.2be1a.0016.GAE@google.com/

> diff --git a/net/sched/cls_flow.c b/net/sched/cls_flow.c
> index 2e1825f09ea17..e3661fa72fcad 100644
> --- a/net/sched/cls_flow.c
> +++ b/net/sched/cls_flow.c
> @@ -233,7 +233,7 @@ static u32 flow_get_vlan_tag(const struct sk_buff *skb)
>  {
>  	u16 tag;
>  
> -	if (vlan_get_tag(skb, &tag) < 0)
> +	if (tcf_vlan_get_tag(skb, &tag))
>  		return 0;

[Severity: High]
Can this regress classification to VLAN 0 for frames that carry a real 802.1Q
tag in the payload, but whose skb->protocol is not a VLAN EtherType?

tcf_vlan_get_tag() returns before it looks at the MAC header in that case:

include/net/pkt_cls.h:tcf_vlan_get_tag() {
	...
	if (!eth_type_vlan(skb->protocol))
		return -ENODATA;

	veth = skb_header_pointer(skb, skb_mac_offset(skb), sizeof(_veth),
				  &_veth);
	...
}

and flow_get_vlan_tag() in net/sched/cls_flow.c turns the -ENODATA into 0.

Two in-tree egress paths appear to produce such frames.

The first is the DSA tag_8021q taggers, ocelot_xmit() in
net/dsa/tag_ocelot_8021q.c and vsc73xx_xmit() in
net/dsa/tag_vsc73xx_8021q.c:

ocelot_xmit()
  dsa_8021q_xmit(skb, netdev, ETH_P_8021Q, ...)
    vlan_insert_tag()      <- skb->protocol is not updated

dsa_enqueue_skb() in net/dsa/user.c then queues the skb on the conduit:

	/* Queue the SKB for transmission on the parent interface, but
	 * do not modify its EtherType
	 */
	skb->dev = dsa_user_to_conduit(dev);
	dev_queue_xmit(skb);

An IPv4 packet therefore reaches the conduit's qdisc with an 802.1Q tag at
the MAC header and skb->protocol == ETH_P_IP.

The second is an AF_PACKET SOCK_RAW sender that supplies htons(ETH_P_IP) with
an 802.1Q frame. packet_parse_headers() in net/packet/af_packet.c only
derives the protocol from the frame when it is 0:

	if (!skb->protocol && sock->type == SOCK_RAW)
		skb->protocol = dev_parse_header_protocol(skb);

On a device without NETIF_F_HW_VLAN_CTAG_TX, the old code read the tag from
skb->data and returned the right VLAN ID for these frames. With this change
they get key 0.

On a device with NETIF_F_HW_VLAN_CTAG_TX, the payload tag in these frames is
still ignored, as it was before.

The commit message says:

    Use tcf_vlan_get_tag(), which handles all of these.

Is that accurate given the skb->protocol condition?

The preceding patch, "net/sched: em_meta: do not read the VLAN tag from the
network header", says "Only a packet socket that sets the wrong protocol
should produce that", which the DSA path seems to contradict.

Could the helper handle payload tags whose skb->protocol was not updated when
a valid Ethernet MAC header is known to be present? If not, could the commit
message describe the limitation and the behaviour change?

>  	return tag & VLAN_VID_MASK;
>  }

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but does
the user namespace restriction in flow_change() in net/sched/cls_flow.c test
the wrong bits?

net/sched/cls_flow.c:flow_change() {
	...
	if ((keymask & (FLOW_KEY_SKUID|FLOW_KEY_SKGID)) &&
	    sk_user_ns(NETLINK_CB(in_skb).sk) != &init_user_ns)
		return -EOPNOTSUPP;
	...
}

The FLOW_KEY_* constants in include/uapi/linux/pkt_cls.h are sequential enum
indices, not bit masks. FLOW_KEY_SKUID is 14 and FLOW_KEY_SKGID is 15, so the
expression tests 0xf, which covers the SRC, DST, PROTO and PROTO_SRC keys.

A filter using only the SKUID and/or SKGID keys has keymask bits 14 and/or 15
set, so it passes this check from a non-initial user namespace.

flow_get_skuid() and flow_get_skgid() then classify on initial namespace IDs:

	return from_kuid(&init_user_ns, skuid);
	...
	return from_kgid(&init_user_ns, skgid);

Can the owner of a user and network namespace learn those IDs from the
selected class, for sockets whose packets cross its qdiscs or ingress hooks?

The same check also rejects SRC, DST, PROTO and PROTO_SRC with -EOPNOTSUPP
from those namespaces.

Should the mask be the following instead?

	(1 << FLOW_KEY_SKUID) | (1 << FLOW_KEY_SKGID)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-tc-vlan-ingress-v1-0-80bb9c34e2b4%40jamessawyer.co.uk
