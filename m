Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731493;
	b=YWl3JZEZuG2tbUQ5x7ksQSjD2jOwqDz3lr/SY8X4qwXppYKQ7r9g2ti2nWCyDyn4F7rh
	 mJniECVYqxtLxeQPlj+9Pt3ApAMiLfTYl8/HGIgnHVMUZlf7r2afl1EHg4adfs397vwWw
	 ROprYubH5AnTbBu50lznHenoKhc6Zx7pOWFGIiyESwMB6EZ41LwpgtAMKTYoRRRw4L05z
	 AjfsZFjur2FKsNu3DnGrJDBnVO5a+wZ+3aogg8qFQ/wTJYM3Pfpt6z806rbJTkcTZKi8x
	 W4Ij60yg1aOPv44mLVv/LlOKJg/hLBwVZwqEhVFjBt3FVsnLKRebfVKcXoyfSuUa94A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731493;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9FRVPt6Nr1s6xiUWL5BgEe94FPo+eKz4WmUxtpwAcck=;
	b=W1ezRF18OaMuo2hfYF6DfdG6OAA9VvAu9euUbhr2m4MDcd5jyH2QpSyN/PYb7OKzrh93
	 wolQop/ngbRSmrmPDCKlVCYhiYjNLWKBsfgyCPBfBtTB8S3LHF0iOlCQDw/5FhY8HPp9f
	 nYqdXnpsaXvL3vY4AlOFICWWaAGs6iSV0uOr+2l84TjdfN1UBfhlXuh6OfhQ21xkp1gKk
	 79wMzjgt2QKl744FN53hRQtmrJZFIlTUz4yI2rEF7n86uXbGoLwq/OINdDWfmpQE4lwLR
	 E3FLOJVePpnd6pDvMm81wgDEXiBaiBi7UvIjgYs+uyzUEw8JN5Bndeh8abL2lUQv01g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPnpmdMO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05179606A31F;
	Thu, 31 Dec 2026 15:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPnpmdMO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E05961F000C4;
	Thu, 31 Dec 2026 15:38:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798731492;
	bh=9FRVPt6Nr1s6xiUWL5BgEe94FPo+eKz4WmUxtpwAcck=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RPnpmdMOnuYMx8OeZLliCruUn0zOdG1ZbjViLw6fucsxlklwBPyQkY6Iu1lFOoqDL
	 u5mcktt1YdzsvMvrAxBZNB186e6KPcXhVDW9zp+s3A34+dOapl3tSmOngoYPSS5F/q
	 k3h/AewtB2ffTGxJD7pkia6PqkbmCTA9lcwhSvxzEbLaoDv3vQmYZMPtesfddlNYoO
	 BT8ImBtSoL3g2HpWnupfmK0IKg3XXkelUcyYKpsrU8DyAoUPvfjVVtOD1VdAozgEW5
	 yiZasDYLyA/RcVHwJSaBILuMJW1tkxfRhiXyUZoidbexGcleX5cCqe5/YPFm5NDObR
	 E4tCuUXI+zE7w==
Subject: Re: [PATCH net 1/2] net/sched: em_meta: do not read the VLAN tag from
 the network header
From: netdev-bot+sashiko@kernel.org
To: james@jamessawyer.co.uk
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, stephen@networkplumber.org, netdev@vger.kernel.org,
 stable@vger.kernel.org, syzbot+433fcdf30a7bbd08fe2f@syzkaller.appspotmail.com
Date: Thu, 31 Dec 2026 15:38:11 +0000
Message-ID: <179873149148.2435140.8798696780403407074@kernel.org>
In-Reply-To: <20261230-tc-vlan-ingress-v1-1-80bb9c34e2b4@jamessawyer.co.uk>
References: <20261230-tc-vlan-ingress-v1-1-80bb9c34e2b4@jamessawyer.co.uk>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] tcf_vlan_get_tag() (include/net/pkt_cls.h, lines 28-29) returns
  -ENODATA whenever there is no accelerated tag and skb->protocol is not…
- [Medium] net/sched: tcf_vlan_get_tag() parses vlan_ethhdr on non-
  Ethernet devices

Pre-existing issues:
- [Medium] At this commit, flow_get_vlan_tag() in net/sched/cls_flow.c
  (line 236) still calls vlan_get_tag().

--

net/sched: em_meta: do not read the VLAN tag from the network header

This commit stops meta(vlan) from reading skb->data as a VLAN Ethernet header
when there is no accelerated tag. It adds tcf_vlan_get_tag(), which uses the
accelerated tag if present, and otherwise requires a VLAN skb->protocol and
reads the tag at the MAC header with a length check.

> diff --git a/include/net/pkt_cls.h b/include/net/pkt_cls.h
> index 68ea87271c4c9..a4abdd115c9d5 100644
> --- a/include/net/pkt_cls.h
> +++ b/include/net/pkt_cls.h

[ ... ]

> @@ -13,6 +14,29 @@
>  
>  /* Basic packet classifier frontend definitions. */
>  
> +/* skb->data is the network header on ingress and on devices without an
> + * Ethernet header, so __vlan_get_tag() must not be used by classifiers.
> + */

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but does
cls_flow still break the rule stated in this comment?

At this commit, flow_get_vlan_tag() still calls vlan_get_tag():

net/sched/cls_flow.c:flow_get_vlan_tag() {
	u16 tag;

	if (vlan_get_tag(skb, &tag) < 0)
		return 0;
	return tag & VLAN_VID_MASK;
}

When skb->dev->features lacks NETIF_F_HW_VLAN_CTAG_TX, the call chain with
the vlan-tag key configured is:

flow_classify()
  flow_key_get()
    flow_get_vlan_tag()
      vlan_get_tag()
        __vlan_get_tag()

__vlan_get_tag() in include/linux/if_vlan.h reads skb->data as a struct
vlan_ethhdr, with no skb->protocol or length check.

On tc ingress, or on egress of a device without an Ethernet header, can IPv4
source address bytes then be taken as the TPID and TCI, giving a wrong flow
key? A short frame can also cause a read of uninitialized data.

This is resolved later in the series by the commit "net/sched: cls_flow: fix
reading of the VLAN tag", which replaces the call with tcf_vlan_get_tag().

> +static inline int tcf_vlan_get_tag(const struct sk_buff *skb, u16 *vlan_tci)
> +{
> +	const struct vlan_ethhdr *veth;
> +	struct vlan_ethhdr _veth;
> +
> +	if (!__vlan_hwaccel_get_tag(skb, vlan_tci))
> +		return 0;
> +
> +	if (!eth_type_vlan(skb->protocol))
> +		return -ENODATA;

[Severity: High]
Can this check in tcf_vlan_get_tag() (include/net/pkt_cls.h) cause meta(vlan)
to stop matching frames that really are tagged?

With no accelerated tag and a non-VLAN skb->protocol, it returns -ENODATA
without looking at the MAC header. int_vlan_tag() in net/sched/em_meta.c then
sets *err = -1, and em_meta_match() reports no match.

On Ethernet egress skb->data is the MAC header, so the old __vlan_get_tag()
call read an in-payload tag correctly whatever skb->protocol was. Filters
using 'protocol all' or 'protocol ip' matched those frames before this patch.

The commit message says:

> A frame with a VLAN header in the payload but another skb->protocol no
> longer matches. Only a packet socket that sets the wrong protocol should
> produce that.

Is this accurate? There appear to be other in-tree paths that produce this
state.

1) DSA conduit egress, for ordinary IP traffic:

dsa_8021q_xmit()
  vlan_insert_tag()       <- documented not to change skb->protocol
dsa_enqueue_skb()
  dev_queue_xmit()        <- on the conduit

net/dsa/user.c:dsa_enqueue_skb() {
	...
	/* Queue the SKB for transmission on the parent interface, but
	 * do not modify its EtherType
	 */
	skb->dev = dsa_user_to_conduit(dev);
	dev_queue_xmit(skb);
	...
}

For ocelot-8021q and vsc73xx-8021q, and for sja1105 when it is VLAN-aware, an
IP packet reaches the conduit's tc egress with a real VLAN header and
skb->protocol == htons(ETH_P_IP).

2) An AF_PACKET SOCK_DGRAM sender on a VLAN device with REORDER_HDR off.
vlan_dev_hard_header() builds the in-payload tag and sets skb->protocol to
the VLAN protocol. packet_snd() then overwrites it with the sender's payload
protocol, which is the correct one for that socket type.

This affects filters on the VLAN device, and also on the real device if it
lacks VLAN TX offload.

3) An ingress mirred redirect from a VLAN device with REORDER_HDR off to the
egress of an Ethernet device. vlan_do_receive() puts the tag back in the
payload and clears the accelerated tag, but does not update skb->protocol.
tcf_mirred_to_dev() then restores the MAC header and forwards the frame.

The packet socket case also seems relevant to filtering policy. packet_snd()
copies sll_protocol into skb->protocol without comparing it to the frame, and
macvlan_queue_xmit() passes the skb to the lower device unchanged.

Can a container with CAP_NET_RAW in its own user namespace then send a tagged
frame marked ETH_P_IP over macvlan, and skip a host-side meta(vlan) drop or
police rule that matched before this patch?

The flow dissector also starts from skb->protocol, so flower already misses
these frames, but meta(vlan) did match them on Ethernet egress. The testing
listed in the commit message (veth, tun, routed sender) does not cover the
paths above.

For devices with an Ethernet header, could the helper validate the ethertype
at the MAC header, keeping the length check, and require a VLAN skb->protocol
only where there is no Ethernet header?

The helper is unchanged at the end of the series, and the later cls_flow
commit extends the same check to flow_get_vlan_tag().

> +
> +	veth = skb_header_pointer(skb, skb_mac_offset(skb), sizeof(_veth),
> +				  &_veth);
> +	if (!veth || !eth_type_vlan(veth->h_vlan_proto))
> +		return -ENODATA;

[Severity: Medium]
Can this still read network header bytes as a VLAN tag on devices
without an Ethernet header?

The comment above tcf_vlan_get_tag() mentions such devices, but once
eth_type_vlan(skb->protocol) passes, the helper reads a struct
vlan_ethhdr at skb_mac_offset(skb) without checking that skb->dev uses
Ethernet framing.

On egress, __dev_queue_xmit() calls skb_reset_mac_header() before the
classifiers run. On an L3 device (tun, ipgre, ppp, ...) the MAC header
offset is then 0 and points at the network header. For IPv4, bytes
12..15 are the source address, so 129.0.x.y is read as h_vlan_proto ==
ETH_P_8021Q with x.y as h_vlan_TCI.

The skb->protocol check does not rule this out, as there appear to be
several ways to get a VLAN skb->protocol on such a device with no
accelerated tag:

1) A mirred egress redirect from an Ethernet or VLAN device to an L3
device, for a packet with an in-payload tag (for example from a VLAN
device with REORDER_HDR off):

tcf_mirred_to_dev()
  skb_pull_rcsum(skb_to_send, mac_len)  <- drops Ethernet + VLAN headers
                                           skb->protocol stays 802.1Q
  dev_queue_xmit()
    __dev_queue_xmit()
      skb_reset_mac_header()            <- now the IP header

2) An AF_PACKET sender on a non-Ethernet device with sll_protocol set to
ETH_P_8021Q or ETH_P_8021AD. packet_parse_headers() only looks for a
VLAN header on ARPHRD_ETHER, and skb->protocol is left as given.

3) An act_mpls pop on an L3 device with a VLAN protocol configured.
skb_mpls_pop() resets the MAC header to the payload and sets
skb->protocol to next_proto.

In these cases meta(vlan) can match a packet that has no VLAN tag at
that point, if bytes 12..13 happen to be 0x8100 or 0x88a8. This is the
same misclassification the commit message describes, in a narrower form.
skb_header_pointer() bounds the access, so the result is a wrong match
and not an out-of-bounds read.

Should the helper return -ENODATA when skb->dev is not Ethernet framed,
before reading the header? tcf_ife_is_eth_skb() in net/sched/act_ife.c
accepts only ARPHRD_ETHER and ARPHRD_LOOPBACK before it treats the MAC
header as Ethernet. Would a similar check work here, or is there a
non-Ethernet device type where an in-payload tag is expected to match?

The later commit "net/sched: cls_flow: fix reading of the VLAN tag" adds
cls_flow as a second caller without changing the helper, so the vlan-tag
flow key would be affected in the same way.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-tc-vlan-ingress-v1-0-80bb9c34e2b4%40jamessawyer.co.uk
