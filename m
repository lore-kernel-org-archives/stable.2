Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633008;
	b=15cSqEai/70NP1O707NRbaAzs+2pvN8j6SSJxpY3lmTQqJFa8lPApLn81Qq4CF2PDKFe
	 GXxxDbIwARz1qVaHXBXISUU5/YkUNeKlChnelAbhkqqtx251H2mo4VFzBK7eoNIAtXqlf
	 XydSLRECO3TcKik+1GEeCHEzF90eOQ0ttXOaOvhu08ldm3CZZDHGUEY9oshW5Cu+hZTDQ
	 IijfWc3ed6dJP/cMb0PhG8+YXgxV6tUGG9nEqyZu1LgjIiNYbK8WtmHWjRf00CkP3W0Tt
	 lMY4+HMoUSiJ+UomnckSKdfvSqLuQftG/0k6SmudzP17VKxHVGYPjlUB9CajguX6qFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633008;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HHTNXsybBLptxI0BD5EVpqeKGIfqONnRMSckn9kNUHM=;
	b=rc/3AjhN6aXw1+qb8BE6UcoekNj/NybcakJjqtZ7dogGvNrNZ+FnfcASjDk9xouJHeG6
	 20ceEATQYZOTTFMT7rvSrZIvjsgIP6leCZX19aQV67Qrpc2qm3Kg12ss6Uekiy6qxoFwP
	 ewcN3QJTJ/5e0R0qTneM5cJG6SjFHGdCHwayQXbuMsKTBGZhfj16C6kTyq53cMoFv1h/F
	 IG4qWHqSW0U/Kk7IOZxSeAAf59YTAh2aWZPDMVAKazM39OPqsi+wADfdHHe4Oraz1ay9x
	 BqR376TnMsD8M8NaEgXNp872LdZWoJV7eYmbb7yybAam08rQWrXZ9LUqitk9Fw/V61A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YREG0awX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74126606A682;
	Wed, 30 Dec 2026 12:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YREG0awX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B67541F000D9;
	Wed, 30 Dec 2026 12:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798633008;
	bh=HHTNXsybBLptxI0BD5EVpqeKGIfqONnRMSckn9kNUHM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YREG0awXqzc3yGYgFJUXNC/ngN6S018nzu5AooND4tssA1cicMi4sKSMqoT8BFpGe
	 G3IGpEfL7GAVTuDtbBnaHrGePIS2Gi9huusUmqEeJRhYbfvERjE124EFcQHAp9ZDFv
	 NR7ZwMl1Kg/Zsc2Fw2ZAE6c1YpfCCS3OmDoFMGXPFgJZOeIDoGSXdEGWWaCYCCXink
	 c32JnCs09Fy6FFSX0TtnkoYW6cPgAluMV/+mIrc1/y/LYng8uICFWnosmYTVQhv3L8
	 KIkRkRbmgPGOaucQIEFvTvRrAg+hZCIsdk4VRfqW7a5WPZtK9Y5CaZVADXDBrpH/Ov
	 vg6IYshJZbQcg==
Subject: Re: [PATCH net] net: qualcomm: rmnet: fix out-of-bounds write in
 uplink checksum offload
From: netdev-bot+sashiko@kernel.org
To: sbfmt06@gmail.com
Cc: subash.a.kasiviswanathan@oss.qualcomm.com,
 sean.tranchetti@oss.qualcomm.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 netdev@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 30 Dec 2026 12:16:47 +0000
Message-ID: <179863300726.2435140.18149907504285220455@kernel.org>
In-Reply-To: <20261228121530.1107-1-sbfmt06@gmail.com>
References: <20261228121530.1107-1-sbfmt06@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 1 · High: 0 · Medium: 1 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] The fix does not close the out-of-bounds write it claims to
  fix, and in one path it makes the write reach much further.
- [Medium] net: rmnet: unaligned __sum16 access in
  rmnet_map_complement_csum_field()

Pre-existing issues:
- [Low] rmnet_map_complement_csum_field() carries a new unconditional
  comment: 'The hardware wants the pseudo header checksum inverted'.

--

net: qualcomm: rmnet: fix out-of-bounds write in uplink checksum offload

With MAPv4 uplink checksum offload, rmnet inverts the transport checksum
field, which it used to locate from the IP header length in the packet without
checking that the field was still in the linear data. This patch locates the
field through csum_start and csum_offset instead, using one helper for both
IPv4 and IPv6.

> diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_data.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_data.c
> index e4867e5829c0c..03ee595d6a129 100644
> --- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_data.c
> +++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_data.c
> @@ -164,16 +164,16 @@ rmnet_map_ipv6_dl_csum_trailer(struct sk_buff *skb,
>  }
>  #endif
>  
> -static void rmnet_map_complement_ipv4_txporthdr_csum_field(struct iphdr *ip4h)
> +/* The hardware wants the pseudo header checksum inverted. Don't look for it
> + * with the header length in the packet, that can point past the data.
> + */
> +static void rmnet_map_complement_csum_field(struct sk_buff *skb, u8 protocol)
>  {
> -	void *txphdr;
> -	u16 *csum;
> -
> -	txphdr = (void *)ip4h + ip4h->ihl * 4;
> +	__sum16 *csum;
>  
> -	if (ip4h->protocol == IPPROTO_TCP || ip4h->protocol == IPPROTO_UDP) {
> -		csum = (u16 *)rmnet_map_get_csum_field(ip4h->protocol, txphdr);
> -		*csum = ~(*csum);
> +	if (protocol == IPPROTO_TCP || protocol == IPPROTO_UDP) {
> +		csum = (__sum16 *)(skb_checksum_start(skb) + skb->csum_offset);
> +		*csum = ~*csum;

[Severity: Medium]
Can csum be an odd address here?

The old helpers added ihl * 4 or sizeof(struct ipv6hdr) to the IP
header, so the checksum field was 2-byte aligned whenever the IP header
was. rmnet_map_complement_csum_field() now takes the address from
skb->csum_start, which can come from userspace, and nothing on the way
seems to require it to be even.

For example, an IPv4 packet sent through a tap device or an AF_PACKET
socket with PACKET_VNET_HDR can have a virtio_net_hdr with NEEDS_CSUM,
GSO_NONE, csum_start=21 and csum_offset=6:

__virtio_net_hdr_to_skb()
  skb_partial_csum_set()       <- checks the range, not the alignment
...
validate_xmit_skb()
  skb_csum_hwoffload_help()    <- IPv4 with NETIF_F_IP_CSUM, only looks
                                  at csum_offset, returns 0
...
rmnet_map_ipv4_ul_csum_header()
  rmnet_map_complement_csum_field()
    *csum = ~*csum;            <- 16-bit load and store at an odd
                                  address

x86-64 and arm64 handle this in hardware, but CONFIG_RMNET has no
architecture dependency. On strict-alignment architectures such as
sparc64 this would take an unaligned access trap in the transmit path,
which is either emulated or fatal depending on the architecture. With
CONFIG_UBSAN_ALIGNMENT it would also produce a splat. As the commit
message says, an unprivileged user can get here with a user and network
namespace.

Would it make sense to use get_unaligned() and put_unaligned() for this
access? Or should a packet with an odd csum_start not be offloaded at
all, given that no valid TCP or UDP header would start there?

[Severity: Critical]
Can this still write outside the skb head when csum_start is stale?

The commit message says about csum_start and csum_offset:

    They were checked when the checksum was requested, and for packets from
    the stack they point to the same field.

rmnet_map_complement_csum_field() doesn't compare the resulting address with
skb_headlen(), and the rmnet receive path looks able to invalidate the
earlier check. This comes from reading the code, it has not been reproduced.

A tap writer can send a frame with a virtio_net_hdr that has NEEDS_CSUM,
csum_start=2000 and csum_offset=16. skb_partial_csum_set() accepts it because
the field is inside the linear data at that point.

If the tap is the rmnet real device and the port was created without
RMNET_FLAGS_INGRESS_DEAGGREGATION, rmnet_map_ingress_handler() passes on the
original skb instead of a fresh copy:

drivers/net/ethernet/qualcomm/rmnet/rmnet_handlers.c:rmnet_map_ingress_handler() {
    ...
		if (rmnet_map_validate_packet_len(skb, data_format))
			__rmnet_map_ingress_handler(skb, port, data_format);
    ...
}

With a MAP pkt_len of about 40, __rmnet_map_ingress_handler() then shortens
the skb and leaves ip_summed and csum_start alone:

	skb_trim(skb, len);
	rmnet_deliver_skb(skb);

csum_start + csum_offset now points about 2 KB past the tail.

ip_rcv_core() doesn't seem to catch this. When tot_len == skb->len,
pskb_trim_rcsum() returns early, so the CHECKSUM_PARTIAL offset check in
pskb_trim_rcsum_slow() never runs.

An nftables dup rule or xt_TEE can then send a copy out through an rmnet
device with MAPv4 checksum offload enabled:

nf_dup_ipv4()
  pskb_copy()
    __pskb_copy_fclone()     <- new head sized from skb_headlen + headroom,
                                stale csum_start copied
  ...
  validate_xmit_skb()
    skb_csum_hwoffload_help()  <- IPv4 with NETIF_F_IP_CSUM, only looks at
                                  csum_offset, returns 0
  ...
  rmnet_map_egress_handler()
    rmnet_map_v4_checksum_uplink_packet()
      rmnet_map_ipv4_ul_csum_header()
        rmnet_map_complement_csum_field()

The range checks in skb_checksum_help() are not reached on this path.

Wouldn't this invert two bytes about 2 KB past the start of a much smaller
head allocation, or up to about 64 KB with a larger csum_start?

On the same path the old code used ihl * 4 from the IP header, which
ip_rcv_core() limits to tot_len, so the write stayed within about 18 bytes of
the tail. Does the patch make the reachable offset larger here?

Could the offset be checked before the write, with a fallback to software
checksumming or a drop when it fails? For example, treating this as invalid:

	skb_checksum_start_offset(skb) < 0 ||
	skb_checksum_start_offset(skb) + skb->csum_offset +
		sizeof(__sum16) > skb_headlen(skb)

Separately, should __rmnet_map_ingress_handler() use pskb_trim_rcsum(), or
reset ip_summed, when it decapsulates?

>  	}
>  }
>  
> @@ -194,24 +194,10 @@ rmnet_map_ipv4_ul_csum_header(struct iphdr *iphdr,
>  
>  	skb->ip_summed = CHECKSUM_NONE;
>  
> -	rmnet_map_complement_ipv4_txporthdr_csum_field(iphdr);
> +	rmnet_map_complement_csum_field(skb, iphdr->protocol);

[Severity: Low]
This is a pre-existing issue, not introduced by this patch, but is the
checksum field left without the inversion for protocols other than TCP and
UDP?

rmnet_map_ipv4_ul_csum_header() and rmnet_map_ipv6_ul_csum_header() request
the offload and clear CHECKSUM_PARTIAL for every protocol:

	val = MAP_CSUM_UL_ENABLED_FLAG;
	...
	skb->ip_summed = CHECKSUM_NONE;

rmnet_map_complement_csum_field() only inverts the field for two of them:

	if (protocol == IPPROTO_TCP || protocol == IPPROTO_UDP) {

An IPv4 packet with another protocol, for example IPIP or GRE from virtio
without skb->encapsulation set, can get here because
skb_csum_hwoffload_help() only looks at csum_offset for IPv4.

The new comment says the hardware wants the pseudo header checksum inverted.
If that holds for every request with MAP_CSUM_UL_ENABLED_FLAG, which can't be
confirmed from the code, would such a packet be sent with a wrong checksum?

The MAPv5 path in rmnet_map_v5_checksum_uplink_packet() only requests the
offload when rmnet_map_get_csum_field() returns a field, and takes the
sw_csum path otherwise. Should the MAPv4 path also avoid requesting the
offload for other protocols?

>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228121530.1107-1-sbfmt06%40gmail.com
