Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494351;
	b=RhxR93M4Ye668o97gbI5pxzo1Ol0FDgOfSHGOqUfxqY8hLW6I88rofRj5TPNUwbjrDQ1
	 6VIgUKNbOwXe1nGLT29AACkNBRgT6hjfcBFnW/rGVjxn/EVeQ67r1Qpyoj0k3Wzw65wIb
	 9TFcsLimYEdTkErnW4oUYEi31PBHLZcZleCJdV2vjKwUv+7FBwTCEDTcuygGQZnAMb72b
	 yq14m1mYk1mv/Gic0s1in4karJzC71MFhkGtU5+l5Nj+JZ52xKOpcpcbkPizaAZ14f0ZT
	 iMk1VjCjAF8BVxyNSfVkn2jjnRXci5MzzIALPY3gB8taqXvrf6AZG3EryHvTy81LnFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494351;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy;
	bh=maf0VM1roUZG0pMlkzIAdrrK/Kl5jjzir50SqCVK9Fw=;
	b=q18siCjtPxRNUBsahLvayBJJG6SVetmfryo0YjmhfqKmRY47OqfC/SxtdRPBDf79A2Ys
	 cxrl6EXW1yg2Sx6Qsgbnw/CQihJZ7+w8iNiBifKa9xdeYoG6s1wtCXFwp5Id/qRX2LMOY
	 suc4ddzee4qnSgC2ytaximzw4wfw+lHjePz0GO661GjDAIybw4zyw+/b6QZoWhgJYfKms
	 FmJwOo/1ibg8/HU2GDnCLACzne9OV2bB+Fanl6SNksXYMDP3PnFxnyatKA6nXi70lLYyd
	 ylol1nGcOH1D4+Jd6GS3B3m8KnFXmIuK2wM6k5RO0ooifNy/4ePl9LrQjBYVMRq3yIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=CrjaV3HS;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCE0606A32C;
	Thu, 17 Dec 2026 07:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDCE0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=CrjaV3HS
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id ADD19207FC;
	Thu, 17 Dec 2026 08:59:07 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id OIAh47tJb1OQ; Thu, 17 Dec 2026 08:59:06 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 68DC42067F;
	Thu, 17 Dec 2026 08:59:06 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 68DC42067F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1797494346;
	bh=maf0VM1roUZG0pMlkzIAdrrK/Kl5jjzir50SqCVK9Fw=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=CrjaV3HSE/bkNaFW+KbNel9B0+chmMAOR9VWH+4V9MPNeI+4hDvs/oG7MDi1oPoA+
	 eq6jrNdXMq9XSesu1XK/WywHuqORcrxNQ8nohPKcggZysRHhrP+s7CyRqN517GnWml
	 GaUmU++UgG/arwlw5F/CHXTP4pChV4cT6XIKj7Y6CL39fUiKtaiaGIz3k5oOCantEa
	 j3yNppYXKECLz7EorrAxt7PKQBTaVzOuTyvIXn2ZEZswYbq4lGQllhoOIRpLs3xCoo
	 zoC64YlobmSIQFMWobTciVB/qF+fyVT5ReOuu3ie+/sAdnv4TRfkRZ088Hd3+bixCe
	 m+w94KJX9WxjA==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Thu, 17 Dec
 2026 08:59:05 +0100
Received: (nullmailer pid 2840152 invoked by uid 1000);
	Thu, 17 Dec 2026 07:59:04 -0000
Date: Thu, 17 Dec 2026 08:59:04 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <opensource@andrii.net>, <herbert@gondor.apana.org.au>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>, <horms@kernel.org>,
	<chopps@labn.net>, <netdev@vger.kernel.org>, <ipsec@lists.linux.dev>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH ipsec v2] xfrm: iptfs: give a runt-started inner packet a
 MAC header
Message-ID: <ayOWSKXnvGsbFhAr@gauss4>
References: <1c38647f-c20d-4046-9956-ee0a926c9778@mid.andrii.net>
 <179679076346.3148.303514404159719269@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179679076346.3148.303514404159719269@kernel.org>
X-ClientProxiedBy: EXCH-04.secunet.de (10.32.0.184) To EXCH-01.secunet.de
 (10.32.0.171)

On Wed, Dec 09, 2026 at 04:32:43AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 (1) · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] xfrm: iptfs: h_proto write corrupts non-Ethernet or tagged L2
>   headers

Can you please have a look at this?

Thanks!

> - [Low] The comments added to iptfs_reassem_cont()
>   (net/xfrm/xfrm_iptfs.c, around lines 849-856) point at things that do…
> 
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but the patch adds
>   headroom and ETH_HLEN guards to the runt path and leaves the same MAC-…
> 
> --
> 
> xfrm: iptfs: give a runt-started inner packet a MAC header
> 
> When an inner packet's IP header is split across two outer packets (a
> runt), iptfs_reassem_cont() allocates a new skb but never sets its MAC
> header, so packet taps and GRO push or read past the skb head. This patch
> rebuilds the MAC header on the new skb from the outer packet. It grows
> the headroom with pskb_expand_head() when mac_len exceeds it, and writes
> h_proto only when mac_len >= ETH_HLEN.
> 
> > diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
> > index 76272b0a18296..2564e1c74c78b 100644
> > --- a/net/xfrm/xfrm_iptfs.c
> > +++ b/net/xfrm/xfrm_iptfs.c
> 
> [ ... ]
> 
> > @@ -845,6 +846,31 @@ static u32 iptfs_reassem_cont(struct xfrm_iptfs_data *xtfs, u64 seq,
> >  		}
> >  		xtfs->ra_newskb = newskb;
> >  
> > +		/* Rebuild the mac header from the outer packet, as
> > +		 * __input_process_payload() does for the skbs it allocates;
> > +		 * packet taps push back to it on receive.
> > +		 */
> > +		if (skb_mac_header_was_set(skb)) {
> > +			/* C1 grows this headroom centrally; stay safe when
> > +			 * this fix lands first.
> > +			 */
> 
> [Severity: Low]
> Could these comments be reworded so they still make sense once this is
> merged?
> 
> "C1 grows this headroom centrally" seems to refer to an unmerged
> companion patch. Nothing in the tree grows the receive-side headroom.
> iptfs_alloc_skb() with l3resv == false always does:
> 
> 	resv = XFRM_IPTFS_MIN_L2HEADROOM;
> 
> and that is a fixed 64 or 80 bytes. The words "when this fix lands first"
> also stop making sense once either patch is merged. The v2 notes say the
> C1 dependency was dropped, but this comment still refers to it.
> 
> The comment above, "as __input_process_payload() does for the skbs it
> allocates", suggests the two sites are equivalent. However, the rebuild
> in __input_process_payload() has neither the headroom growth nor the
> ETH_HLEN check.
> 
> Two behaviour changes from v2 are described only below the "---":
> 
> - the reassembly is abandoned and LINUX_MIB_XFRMINBUFFERERROR is
>   counted when pskb_expand_head() fails
> - h_proto is written only when mac_len >= ETH_HLEN
> 
> This patch is tagged for stable. Would it be worth moving these into the
> commit message so they end up in git history?
> 
> > +			if (skb->mac_len > skb_headroom(newskb) &&
> > +			    pskb_expand_head(newskb, skb->mac_len -
> > +					     skb_headroom(newskb), 0,
> > +					     GFP_ATOMIC | __GFP_NOWARN)) {
> > +				XFRM_INC_STATS(xs_net(xtfs->x),
> > +					       LINUX_MIB_XFRMINBUFFERERROR);
> > +				goto abandon;
> > +			}
> > +			skb_set_mac_header(newskb, -skb->mac_len);
> > +			memcpy(skb_mac_header(newskb), skb_mac_header(skb),
> > +			       skb->mac_len);
> > +			if (skb->mac_len >= ETH_HLEN)
> > +				eth_hdr(newskb)->h_proto =
> > +					(xtfs->ra_runt[0] >> 4) == 6 ?
> > +					htons(ETH_P_IPV6) : htons(ETH_P_IP);
> > +		}
> 
> [Severity: Medium]
> The mac_len >= ETH_HLEN test keeps the store inside the copied header,
> but does it guarantee that bytes 12-13 are an EtherType?
> 
> skb->mac_len here is whatever the ingress device left between
> mac_header and network_header. The new pskb_expand_head() branch exists
> so that headers longer than an Ethernet header can be copied. For any of
> those headers, eth_hdr(newskb)->h_proto can land on some other field.
> 
> IPoIB is one concrete case. ipoib_ib_handle_rx_wc() calls
> skb_add_pseudo_hdr(), which does three things:
> 
> - pushes a zeroed 20-byte ipoib_pseudo_header in front of the 4-byte
>   ipoib_header
> - resets the mac header to the start of the pseudo header
> - pulls IPOIB_HARD_LEN
> 
> __netif_receive_skb_core() then ends up with mac_len == IPOIB_HARD_LEN
> (24). Offset 12 is inside ipoib_pseudo_header.hwaddr, so this store
> writes ETH_P_IP or ETH_P_IPV6 into the pseudo address. The real
> protocol field at offset 20 keeps whatever the outer packet carried.
> 
> A frame that still has an 802.1Q or 802.1ad tag in front of the network
> header has a similar problem. The TPID at offset 12 is replaced, so a
> tap would parse the TCI as the start of the L3 header.
> 
> The inner IP data is not touched. However, AF_PACKET taps on the device
> see a corrupted link-layer header for runt-started inner packets, and
> the rewritten bytes are the ones gro_list_prepare() compares.
> 
> Would it be better to rewrite h_proto only when skb->dev->type ==
> ARPHRD_ETHER and skb->mac_len == ETH_HLEN, and otherwise copy the
> header unchanged? Or is there a reason to fix up the protocol field at
> a device-specific offset instead?
> 
> [Severity: High]
> This isn't a bug introduced by this patch, but the same MAC header
> rebuild in __input_process_payload() has neither of these guards:
> 
> net/xfrm/xfrm_iptfs.c:__input_process_payload() {
>     ...
> 			skb->protocol = protocol;
> 			if (old_mac) {
> 				/* rebuild the mac header */
> 				skb_set_mac_header(skb, -first_skb->mac_len);
> 				memcpy(skb_mac_header(skb), old_mac, first_skb->mac_len);
> 				eth_hdr(skb)->h_proto = skb->protocol;
> 			}
>     ...
> }
> 
> The skb there comes from iptfs_pskb_extract_seq() or
> iptfs_pskb_add_frags(). Both call iptfs_alloc_skb(..., false), so the
> headroom is only XFRM_IPTFS_MIN_L2HEADROOM.
> 
> When mac_len is 0, does the h_proto store overwrite bytes 12-13 of the
> inner IP header? A point-to-point GRE ingress device is one way to get
> there:
> 
>   __ipgre_rcv()
>     skb_reset_mac_header()   /* header_ops != &ipgre_header_ops */
>   ip_tunnel_rcv()            /* network header at offset 0 */
>   __netif_receive_skb_core()
>     skb_reset_mac_len()      /* mac_len == 0 */
> 
> In that case eth_hdr(skb) is skb->data, so the store lands on the inner
> IPv4 saddr or on IPv6 source address bytes.
> 
> iptfs_complete_inner_skb() sets CHECKSUM_NONE, so inner IPv4 packets
> fail the header checksum in ip_rcv_core() and are dropped. IPv6 packets
> are either dropped by L4 checksum checks or delivered with a wrong source
> address.
> 
> This affects every inner packet that takes the allocate path, for
> example every non-first inner packet in an aggregated outer packet.
> 
> When first_skb->mac_len is larger than the headroom, can skb->mac_header
> (a u16) wrap so that the memcpy() writes outside the skb head? With
> ipgre_header_ops, skb_pop_mac_header() sets mac_len to the outer IP
> header plus the GRE header, which can be up to 76 bytes. The headroom is
> only 64 bytes when L1_CACHE_BYTES > 64:
> 
>   #define XFRM_IPTFS_MIN_L2HEADROOM (L1_CACHE_BYTES > 64 ? 64 : 64 + 16)
> 
> The reuse path a little earlier in __input_process_payload() uses yet
> another check:
> 
> 				skb_mac_header_rebuild(skb);
> 				if (skb->mac_len)
> 					eth_hdr(skb)->h_proto = skb->protocol;
> 
> The commit message doesn't mention the sibling path. A stable backport
> of this patch alone would leave the non-runt path open to both problems
> that the v2 notes call Issue 1 and Issue 2.
> 
> Should the rebuild in __input_process_payload() get the same headroom
> and ETH_HLEN guards?
> 
> > +
> >  		/* Copy the runt data into the buffer, but leave data
> >  		 * pointers the same as normal non-runt case. The extra `rrem`
> >  		 * recopied bytes are basically cacheline free. Allows using
> 
> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/1c38647f-c20d-4046-9956-ee0a926c9778%40mid.andrii.net
