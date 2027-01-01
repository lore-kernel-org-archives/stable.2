Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798771555;
	b=s8b6e8jLuxWmmOgWKvlXukmug/+Fb5HzXRcIvpTpcT3vngcf4kCYCm5pna3Q1Mg0NmeB
	 4HrIf+nmDQ+d4a+hIq1IQgviliYk1uHv8ezARPjcgyKczssnIs7P54cwOxOus0fEpFAyd
	 Us48xVyG9suaViB1RM0WL6eM1SbDq4wJuGB+BUIijx22jIP5xjmlIMxqvN5Bk5QFlfLzj
	 rX21iTdMlv+eiwR621CAqVAck2lewCxz+h9kJoJL3IUOQBmmxx4NBUDrAQaPf5DEVGFHD
	 9gAbY1rIJla+lT921Qcfv19R3PxRiyK/AUxx2xyflpmRttkWnMa5qeob+8IDDC8Ygrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798771555;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LI7YCMYOJ89k1LJqW0lkZ/ijrb1DZfzxNpOQ2KrnLyU=;
	b=R0/pgBarh0jKCS+lQgSKnXzllIctO+gFxiqWQjK5Go0VpisCwUtiVO4Sjlg7zUFm0LDN
	 VZgJ1GXuEWKzBjs0y7iUhcIKVEgSg5U3+Miz8caEonMlJ8aZW3Trf7PYz9faW4MlczcjJ
	 P4OWlfwh/QaRBlaFicL2ZTBx5HMRLFCsx1UiXBgBAEK3LGlnbjHohGx8O1C+Pcmc6dXbI
	 7MznqlO7GhagJ+ScSJbON6tkApOVDyO5Qqw82oWTooGTeov9Jj9IG0DthXxxwYpco/vGR
	 hHcZt/851MsdI90mZIaOKr/vQdn6xVFf9GBZrRtggXMXGG/y+2PFnNpfjdSFSAo7/cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfQXfryV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 533F0606A68F;
	Fri,  1 Jan 2027 02:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfQXfryV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 389071F000C4;
	Fri,  1 Jan 2027 02:45:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798771555;
	bh=LI7YCMYOJ89k1LJqW0lkZ/ijrb1DZfzxNpOQ2KrnLyU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OfQXfryVY11SWgeSTEgHWjU6Zb62mcMDJSaYeS2HMcPsYcZ9IKV+lnqoaFJ+fkC+A
	 5Fs+P++VndYx9GzbfGtUMRpUG+/YiYWE3xhLCu7P6MmBiqH69dmYt6LUJ+vgz3dC/Z
	 UKcTZOkyjt9FVGKDCOQin14tgKdSUSMBIFLlVIz/xM77bfuBozsNVFlLR7DXwkCGRR
	 snzV6GXobXfzRSLWAwOrFT8EYnnn/DKMr1+Ad0nl14+60t/pKzOn1/8szmTYSPP+PC
	 +7/BAD3iO4bFtrGfCvB4j752pZ2IbOaY2TU2jQd0W86cbxMHsICzRIARmEuCDUGZVq
	 sNFH1HJzb4EJw==
Subject: Re: [PATCH net v2 2/3] gre: set SKB_GSO_GRE_CSUM when completing GRO
From: netdev-bot+sashiko@kernel.org
To: james@jamessawyer.co.uk
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 alice.kernel@fastmail.im, alexanderduyck@fb.com, bradfitz@tailscale.com,
 netdev@vger.kernel.org, stable@vger.kernel.org, sashiko-bot@kernel.org
Date: Fri, 01 Jan 2027 02:45:53 +0000
Message-ID: <179877155374.2435140.6779165606810834673@kernel.org>
In-Reply-To: <20261229-gre-gro-csum-v2-2-5ce71096ac65@jamessawyer.co.uk>
References: <20261229-gre-gro-csum-v2-2-5ce71096ac65@jamessawyer.co.uk>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] gre: SKB_GSO_GRE_CSUM breaks inner UDP and GRE csums on ice/iavf
  GSO_PARTIAL

Confirmed issues, not fixed yet:
- [Low] The patch is tagged `Cc: stable@vger.kernel.org # 6.1+` without
  naming its functional prerequisite for rx-gro-list, ab5b219a7340…

--

gre: set SKB_GSO_GRE_CSUM when completing GRO

This commit makes gre_gro_complete() set SKB_GSO_GRE_CSUM instead of
SKB_GSO_GRE when the GRE header carries a checksum. gre_gso_segment() then
recomputes the GRE checksum of each segment when a merged packet is
forwarded, which fixes the wrong checksum on a shorter last segment.

> With this patch all 640 packets of each test are correct. This
> was the same for inner TCP and UDP, for GRE over IPv4 and IPv6, and
> with rx-gro-list.

[ ... ]

> Fixes: 2e598af7135d ("gre: Use GSO flags to determine csum need instead of GRE flags")
> Cc: stable@vger.kernel.org # 6.1+

[Severity: Low]
This isn't a problem in the tree the patch targets, but should the stable
tag name a prerequisite for the rx-gro-list case?

The rx-gro-list result seems to depend on commit ab5b219a7340 ("net: gso:
fall back to skb_segment when fraglist cannot satisfy checksum"), which
added this check to skb_gso_fraglist_ok() in include/net/gso.h:

	/* Tunnel headers and outer checksums are not rebuilt */
	if (skb->encapsulation || skb_tnl_header_len(skb))
		return false;

In a stable tree that has TCP fraglist GRO but not that commit, could this
patch cause wrong GRE checksums on every segment of a forwarded train,
rather than only on a short last one?

With rx-gro-list enabled, inner TCP merged as a fraglist, and an egress
device without NETIF_F_HW_CSUM (or a dst with an xfrm), the path would be:

gre_gso_segment()                  need_csum is now true
  tcp4_gso_segment() or tcp6_gso_segment()
    skb_segment_list()             does not set SKB_GSO_CB()->csum
                                   or SKB_GSO_CB()->csum_start
  gso_make_checksum()              reads those stale fields

The affected range looks narrower than 6.1+. In v6.1 and v6.6 only UDP has
fraglist GRO, and udp4_gro_complete() skips SKB_GSO_FRAGLIST while
encap_mark is set, which gre_gro_receive() does.

v6.12 and v6.18 have TCP fraglist GRO without the tunnel check. Commit
ab5b219a7340 is itself tagged for stable, so it may already be present or
queued in those branches, but this review could not check them.

Would it make sense to list the dependency in the tag, for example:

Cc: stable@vger.kernel.org # 6.1+: ab5b219a7340: net: gso: fall back to skb_segment when fraglist cannot satisfy checksum

or to mention it in the commit message?

[ ... ]

> diff --git a/net/ipv4/gre_offload.c b/net/ipv4/gre_offload.c
> --- a/net/ipv4/gre_offload.c
> +++ b/net/ipv4/gre_offload.c
> @@ -247,7 +247,11 @@ static int gre_gro_complete(struct sk_buff *skb, int nhoff)
>  	__be16 type;
>  
>  	skb->encapsulation = 1;
> -	skb_shinfo(skb)->gso_type |= SKB_GSO_GRE;
> +	/* gre_gso_segment() only updates the GRE checksum of the segments
> +	 * if SKB_GSO_GRE_CSUM is set.
> +	 */
> +	skb_shinfo(skb)->gso_type |= (greh->flags & GRE_CSUM) ?
> +				     SKB_GSO_GRE_CSUM : SKB_GSO_GRE;
>  
>  	type = greh->protocol;
>  	if (greh->flags & GRE_KEY)
>

[Severity: High]
Can this break forwarded inner UDP on ice and iavf, where only a short
last segment was wrong before?

Both drivers have NETIF_F_GSO_GRE_CSUM in gso_partial_features, but not
NETIF_F_GSO_GRE. Before this patch, a merged GRE packet with a checksum
was marked SKB_GSO_GRE, so gso_features_check() kept the offload enabled
and the skb went straight to ice_tso() or iavf_tso(). At that point
uh->check was still seeded with the aggregate length from
udp4_gro_complete() or udp6_gro_complete(), which matches the paylen the
driver subtracts.

With SKB_GSO_GRE_CSUM set, gso_features_check() strips
NETIF_F_GSO_GRE_CSUM and the skb takes the GSO_PARTIAL path instead:

__skb_gso_segment()                features has NETIF_F_GSO_PARTIAL
  gre_gso_segment()
    __udp_gso_segment()            seeds uh->check with
                                   newlen = sizeof(*uh) + mss
ice_tso() or iavf_tso()
  paylen = skb->len - l4_start     still the aggregate length
                                   (l4_offset in iavf)
  csum_replace_by_diff(&l4.udp->check, htonl(paylen))

The seed handed to the hardware is then off by (gso_segs - 1) * mss, so
every full-sized segment would leave with a wrong inner UDP checksum.
The outer GRE checksum is computed on the assumption that the inner one
is valid, so it would be wrong as well, and a receiver that checks
either of them drops the packet.

This needs rx-udp-gro-forwarding on the forwarding host, checksummed GRE
carrying UDP, and an ice or iavf egress device. With those in place it
looks deterministic.

Patch 1 of this series clears partial_adj for SKB_GSO_UDP_L4 in
gre_gso_segment(), but that only affects the GRE checksum. It does not
change uh->check or what the drivers subtract, and patch 3 does not
seem to address this either.

Where should this be fixed? Should ice_tso() and iavf_tso() subtract the
single-MSS length for SKB_GSO_PARTIAL skbs with SKB_GSO_UDP_L4, or
should __udp_gso_segment() seed uh->check differently in the partial
case? Other drivers may rely on the current seed, so the second option
would need a wider audit. Either way, should that fix come before this
patch in the series, and be named as a prerequisite for stable?

Was the forwarding test also run with a GSO_PARTIAL egress device, or
only with the devices in the VM?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-gre-gro-csum-v2-0-5ce71096ac65%40jamessawyer.co.uk
