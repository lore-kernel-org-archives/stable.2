Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790765;
	b=A7oMM2KscrXZMOxNofcbK4R4CQXygpsJPHsvnubgYbkDBHRunSIa3uGiZD+pUAuv51qj
	 D5/8UiyFPHrSzmjGFXWVQuhMxekxsu5claME9fxo9TeCTyq9xotrPiMi7B+YKgFmYfeKc
	 VoFwwViPMCOwoen20rDAN5+1qZQ12re3dj9dKXvLS5IFNLW0A6aGoQDbza0v7YgPORnhF
	 raetuI/qd1IlCmLh5Qu7rT2JicGMNRn7u52ipj6iE4BbWQVSQtUfI5Yf3ggjZduVwMFej
	 nIwCNlCoyoG/7PuLeku4+ZU9YTxYlytUYMLXqLYLSwLqia9Y0GQ/aQUFq0PpfboiR6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790765;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qsxbsanseML6vZ+So0oK5g7hqsOAwvjMsActdPAlHjE=;
	b=G3kxzgnpwakZIzCrtKukz//e3LDUX56q2DVxhwcSZ+1qli0JMjVldrmdWMzvCVCxkc6B
	 I5uWabZZSAgm1VDnEPUMJEvbReoy8QNOiES6l2AAgYGI0wlm5ruFbyqxeRTdGL/74BBUf
	 o/gLL3eTj545nmaxPrKkYz1V3gkJEELoPbA7kkqxn3e2MfOgOLNB/BzBNb/VhfdYpHWbh
	 129WGs0GHkslwUk057GtEWhgDcoH2KhsFS61Sh293oaCjaAqa7cZ5Z+V+uba+A4yjk2Za
	 u9RIBYn+rcKVO/zfVqpzZoQEifOaFOeta/YCnXr4HAkCBHFd6nkxw8sRSdX5CRA991A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQmUcE7g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7762606A320;
	Wed,  9 Dec 2026 04:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQmUcE7g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1D741F0092B;
	Wed,  9 Dec 2026 04:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796790764;
	bh=qsxbsanseML6vZ+So0oK5g7hqsOAwvjMsActdPAlHjE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jQmUcE7gDflNZItIDzd2ihTfALX6I1JmQCjtcgCw1zik3MLOUesUdIekxmvRnh4F/
	 PMECAXQARdBpPfM6uUxp9zRHQvPZFInTEWMyoGW6VE4v5W7os4ThknpC3wBtmXfKQP
	 r5e+0PTKApW7KYjDC/zkFoHcjVUoBia3tDIvxWeVwUymTB+QDeAGX65GXx8Gdq4br+
	 WzM7L+Uyug5YecEmKtZ0Uspo8xCsp8bSGIbYDi5hCoVBUozcr7re/vRktfFSsIBLum
	 3ruWwLgVk092VQoUmJUralCZWpnOnVV0/Z4PFTGnds/CI+9yoYPFPWKtuRcTsiuKbr
	 VdrYHSYt3YS7w==
Subject: Re: [PATCH ipsec v2] xfrm: iptfs: give a runt-started inner packet a
 MAC header
From: netdev-bot+sashiko@kernel.org
To: opensource@andrii.net
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, chopps@labn.net, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, stable@vger.kernel.org
Date: Wed, 09 Dec 2026 04:32:43 +0000
Message-ID: <179679076346.3148.303514404159719269@kernel.org>
In-Reply-To: <1c38647f-c20d-4046-9956-ee0a926c9778@mid.andrii.net>
References: <1c38647f-c20d-4046-9956-ee0a926c9778@mid.andrii.net>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] xfrm: iptfs: h_proto write corrupts non-Ethernet or tagged L2
  headers
- [Low] The comments added to iptfs_reassem_cont()
  (net/xfrm/xfrm_iptfs.c, around lines 849-856) point at things that do…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch adds
  headroom and ETH_HLEN guards to the runt path and leaves the same MAC-…

--

xfrm: iptfs: give a runt-started inner packet a MAC header

When an inner packet's IP header is split across two outer packets (a
runt), iptfs_reassem_cont() allocates a new skb but never sets its MAC
header, so packet taps and GRO push or read past the skb head. This patch
rebuilds the MAC header on the new skb from the outer packet. It grows
the headroom with pskb_expand_head() when mac_len exceeds it, and writes
h_proto only when mac_len >= ETH_HLEN.

> diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
> index 76272b0a18296..2564e1c74c78b 100644
> --- a/net/xfrm/xfrm_iptfs.c
> +++ b/net/xfrm/xfrm_iptfs.c

[ ... ]

> @@ -845,6 +846,31 @@ static u32 iptfs_reassem_cont(struct xfrm_iptfs_data *xtfs, u64 seq,
>  		}
>  		xtfs->ra_newskb = newskb;
>  
> +		/* Rebuild the mac header from the outer packet, as
> +		 * __input_process_payload() does for the skbs it allocates;
> +		 * packet taps push back to it on receive.
> +		 */
> +		if (skb_mac_header_was_set(skb)) {
> +			/* C1 grows this headroom centrally; stay safe when
> +			 * this fix lands first.
> +			 */

[Severity: Low]
Could these comments be reworded so they still make sense once this is
merged?

"C1 grows this headroom centrally" seems to refer to an unmerged
companion patch. Nothing in the tree grows the receive-side headroom.
iptfs_alloc_skb() with l3resv == false always does:

	resv = XFRM_IPTFS_MIN_L2HEADROOM;

and that is a fixed 64 or 80 bytes. The words "when this fix lands first"
also stop making sense once either patch is merged. The v2 notes say the
C1 dependency was dropped, but this comment still refers to it.

The comment above, "as __input_process_payload() does for the skbs it
allocates", suggests the two sites are equivalent. However, the rebuild
in __input_process_payload() has neither the headroom growth nor the
ETH_HLEN check.

Two behaviour changes from v2 are described only below the "---":

- the reassembly is abandoned and LINUX_MIB_XFRMINBUFFERERROR is
  counted when pskb_expand_head() fails
- h_proto is written only when mac_len >= ETH_HLEN

This patch is tagged for stable. Would it be worth moving these into the
commit message so they end up in git history?

> +			if (skb->mac_len > skb_headroom(newskb) &&
> +			    pskb_expand_head(newskb, skb->mac_len -
> +					     skb_headroom(newskb), 0,
> +					     GFP_ATOMIC | __GFP_NOWARN)) {
> +				XFRM_INC_STATS(xs_net(xtfs->x),
> +					       LINUX_MIB_XFRMINBUFFERERROR);
> +				goto abandon;
> +			}
> +			skb_set_mac_header(newskb, -skb->mac_len);
> +			memcpy(skb_mac_header(newskb), skb_mac_header(skb),
> +			       skb->mac_len);
> +			if (skb->mac_len >= ETH_HLEN)
> +				eth_hdr(newskb)->h_proto =
> +					(xtfs->ra_runt[0] >> 4) == 6 ?
> +					htons(ETH_P_IPV6) : htons(ETH_P_IP);
> +		}

[Severity: Medium]
The mac_len >= ETH_HLEN test keeps the store inside the copied header,
but does it guarantee that bytes 12-13 are an EtherType?

skb->mac_len here is whatever the ingress device left between
mac_header and network_header. The new pskb_expand_head() branch exists
so that headers longer than an Ethernet header can be copied. For any of
those headers, eth_hdr(newskb)->h_proto can land on some other field.

IPoIB is one concrete case. ipoib_ib_handle_rx_wc() calls
skb_add_pseudo_hdr(), which does three things:

- pushes a zeroed 20-byte ipoib_pseudo_header in front of the 4-byte
  ipoib_header
- resets the mac header to the start of the pseudo header
- pulls IPOIB_HARD_LEN

__netif_receive_skb_core() then ends up with mac_len == IPOIB_HARD_LEN
(24). Offset 12 is inside ipoib_pseudo_header.hwaddr, so this store
writes ETH_P_IP or ETH_P_IPV6 into the pseudo address. The real
protocol field at offset 20 keeps whatever the outer packet carried.

A frame that still has an 802.1Q or 802.1ad tag in front of the network
header has a similar problem. The TPID at offset 12 is replaced, so a
tap would parse the TCI as the start of the L3 header.

The inner IP data is not touched. However, AF_PACKET taps on the device
see a corrupted link-layer header for runt-started inner packets, and
the rewritten bytes are the ones gro_list_prepare() compares.

Would it be better to rewrite h_proto only when skb->dev->type ==
ARPHRD_ETHER and skb->mac_len == ETH_HLEN, and otherwise copy the
header unchanged? Or is there a reason to fix up the protocol field at
a device-specific offset instead?

[Severity: High]
This isn't a bug introduced by this patch, but the same MAC header
rebuild in __input_process_payload() has neither of these guards:

net/xfrm/xfrm_iptfs.c:__input_process_payload() {
    ...
			skb->protocol = protocol;
			if (old_mac) {
				/* rebuild the mac header */
				skb_set_mac_header(skb, -first_skb->mac_len);
				memcpy(skb_mac_header(skb), old_mac, first_skb->mac_len);
				eth_hdr(skb)->h_proto = skb->protocol;
			}
    ...
}

The skb there comes from iptfs_pskb_extract_seq() or
iptfs_pskb_add_frags(). Both call iptfs_alloc_skb(..., false), so the
headroom is only XFRM_IPTFS_MIN_L2HEADROOM.

When mac_len is 0, does the h_proto store overwrite bytes 12-13 of the
inner IP header? A point-to-point GRE ingress device is one way to get
there:

  __ipgre_rcv()
    skb_reset_mac_header()   /* header_ops != &ipgre_header_ops */
  ip_tunnel_rcv()            /* network header at offset 0 */
  __netif_receive_skb_core()
    skb_reset_mac_len()      /* mac_len == 0 */

In that case eth_hdr(skb) is skb->data, so the store lands on the inner
IPv4 saddr or on IPv6 source address bytes.

iptfs_complete_inner_skb() sets CHECKSUM_NONE, so inner IPv4 packets
fail the header checksum in ip_rcv_core() and are dropped. IPv6 packets
are either dropped by L4 checksum checks or delivered with a wrong source
address.

This affects every inner packet that takes the allocate path, for
example every non-first inner packet in an aggregated outer packet.

When first_skb->mac_len is larger than the headroom, can skb->mac_header
(a u16) wrap so that the memcpy() writes outside the skb head? With
ipgre_header_ops, skb_pop_mac_header() sets mac_len to the outer IP
header plus the GRE header, which can be up to 76 bytes. The headroom is
only 64 bytes when L1_CACHE_BYTES > 64:

  #define XFRM_IPTFS_MIN_L2HEADROOM (L1_CACHE_BYTES > 64 ? 64 : 64 + 16)

The reuse path a little earlier in __input_process_payload() uses yet
another check:

				skb_mac_header_rebuild(skb);
				if (skb->mac_len)
					eth_hdr(skb)->h_proto = skb->protocol;

The commit message doesn't mention the sibling path. A stable backport
of this patch alone would leave the non-runt path open to both problems
that the v2 notes call Issue 1 and Issue 2.

Should the rebuild in __input_process_payload() get the same headroom
and ETH_HLEN guards?

> +
>  		/* Copy the runt data into the buffer, but leave data
>  		 * pointers the same as normal non-runt case. The extra `rrem`
>  		 * recopied bytes are basically cacheline free. Allows using

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/1c38647f-c20d-4046-9956-ee0a926c9778%40mid.andrii.net
