Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092593;
	b=Zu4v2bsrpFcOdGlVYjDm5/hg9TkPno4vDuGKo5CvqnxjfrN+ZshUhixbs7BaP8hrcF81
	 t2BxG+607sj3LS38L2ARMTl4YxXco+2gWRJ9kP2zIiAA8qCV1yg2zJTNaHEWS9mcXI/FE
	 mfJMAOmoBCca/n80xOIzRFwo154Vli9p0Yf6qgossKxyEwo887tZhjdj841ZOiK08SKWF
	 TT2h6BAK6pBJVtlNU6yQMcyfKszAoYSRCUNJR4lqCzU5lH+ikpg6XaoKW1ZWX7SC99nCT
	 f2G8lztMlmCXHlRXGO/DpmTQumYelgYth8czjRLPUS2TqLA9ZdZ2cUkJl7BriGbX6Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092593;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tmHSPkJW1EjfaPYPNEo3DBoBA8laVP22LyaqsqkwdkM=;
	b=deuxK0mSf4118FPrwvSXquo5lXhxlRAQAgDYr1K4RgEnwd0OBCtT94+17y9nYaOSY+4k
	 r5WpbwC/1/JyDccITY0iDM69cX7o6CHncJtvthQTXmZUUEcS9whdP0CAH4cwjQrleHQqQ
	 MDptR9w0/y/W8ZWBcqwVaLpQ0FUhiEjKxyRWF3sx4kSORkcNf8QLjKksSwweprMvDazbF
	 4SXxdnNpOU8q4UhQgcTkzScW3QNX/RgItWuvmVjTuPIu3oxT2SOBdKy4OY08I9YdN4JXu
	 hITxxmoO6mSf72kKGJ9fk2wPCtkWHrZ5V7JOF0bRcaXICjW6FTVZz6WWftTG8g4SC+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l93sdnmI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA00606A338;
	Thu, 24 Dec 2026 06:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l93sdnmI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 099471F000D9;
	Thu, 24 Dec 2026 06:09:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798092592;
	bh=tmHSPkJW1EjfaPYPNEo3DBoBA8laVP22LyaqsqkwdkM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=l93sdnmIYx5IHzIyLjJeMVQff+fyDimxrWAA9NfR3lT1IxqJujhU4ozOdeYOkwHOm
	 Ig5ecxfpZ57raZzEWtMrjdfjAsU736WKhUNqirO8ta2LocUmajsrVyNj/+KXVR22i9
	 0gH94QfzaIiKDDZeu6yjw0nKukDsv19sqKbSGVpjsyazALejjQfIaYNgXE7QcKDRTW
	 KiHwmlMqdoxvdgDizLh1uotVYV/pKl4YuHyLwm/1c7rk0uQpsa9retMucDacsNm42H
	 BzSKLEvJQqJVE25/aJqT/EMc7TSTu//p2KxtdptRiu377IK6liFRSa5IG6gkZCKjuK
	 hzkcZVQ5arU7A==
Subject:
 Re: [PATCH net] gre: derive GSO outer header length from GRE entry mac_header
From: netdev-bot+sashiko@kernel.org
To: bestswngs@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, co+e2314469e27fe82e@bugs.sh, xmei5@asu.edu,
 stable@vger.kernel.org
Date: Thu, 24 Dec 2026 06:09:51 +0000
Message-ID: <179809259157.179043.1785032580392231265@kernel.org>
In-Reply-To: <20261221180854.2398402-4-bestswngs@gmail.com>
References: <20261221180854.2398402-4-bestswngs@gmail.com>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix covers GRE but leaves the UDP-tunnel sibling with the
  same bug.

--

gre: derive GSO outer header length from GRE entry mac_header

The patch moves the outer_hlen and gre_offset calculation in
gre_gso_segment() so it runs before skb_mac_gso_segment(), and derives it
from skb->mac_header - mac_offset instead of skb_tnl_header_len(). This
stops the NSH layer from being counted twice when GRE is stacked with
nsh_gso_segment(), which caused an out-of-bounds write after __skb_push()
moved skb->data below skb->head.

> diff --git a/net/ipv4/gre_offload.c b/net/ipv4/gre_offload.c
> index c8129782d39de..3272622852199 100644
> --- a/net/ipv4/gre_offload.c
> +++ b/net/ipv4/gre_offload.c
> @@ -54,6 +54,9 @@ static struct sk_buff *gre_gso_segment(struct sk_buff *skb,
>  	offload_csum = !!(need_csum && !need_ipsec &&
>  			  (skb->dev->features & NETIF_F_HW_CSUM));
>
> +	outer_hlen = skb->mac_header - mac_offset;
> +	gre_offset = outer_hlen - tnl_hlen;
> +
>  	/* segment inner packet. */
>  	segs = skb_mac_gso_segment(skb, features);
>  	if (IS_ERR_OR_NULL(segs)) {
> @@ -64,8 +67,6 @@ static struct sk_buff *gre_gso_segment(struct sk_buff *skb,
>
>  	gso_partial = !!(skb_shinfo(segs)->gso_type & SKB_GSO_PARTIAL);
>
> -	outer_hlen = skb_tnl_header_len(skb);
> -	gre_offset = outer_hlen - tnl_hlen;

[Severity: High]

This fixes GRE, but does __skb_udp_tunnel_segment() in
net/ipv4/udp_offload.c have the same problem? It still calculates the
outer header length after the inner segmentation returns:

net/ipv4/udp_offload.c:__skb_udp_tunnel_segment() {
    ...
	segs = gso_inner_segment(skb, features);
    ...
	outer_hlen = skb_tnl_header_len(skb);
	udp_offset = outer_hlen - tnl_hlen;
	skb = segs;
	do {
    ...
		__skb_push(skb, outer_hlen);
		skb_reset_mac_header(skb);
		skb_set_network_header(skb, mac_len);
		skb_set_transport_header(skb, udp_offset);
    ...
}

VXLAN, VXLAN-GPE and Geneve use ENCAP_TYPE_ETHER. For that type,
skb_udp_tunnel_segment() sets gso_inner_segment to skb_mac_gso_segment(),
which sends ETH_P_NSH to nsh_gso_segment().

A TEB frame whose inner Ethernet type is ETH_P_NSH ends up there. So does
VXLAN-GPE, because vxlan_build_skb() sets inner_protocol = skb->protocol
and tun_p_from_eth_p() accepts ETH_P_NSH.

nsh_gso_segment() moves the parent skb's mac_header past NSH. It pushes
NSH back only onto the segments:

net/nsh/nsh.c:nsh_gso_segment() {
    ...
	__skb_pull(skb, nsh_len);

	skb_reset_mac_header(skb);
    ...
	for (skb = segs; skb; skb = skb->next) {
		skb->protocol = outer_proto;
		__skb_push(skb, nsh_len + outer_hlen);
		skb_reset_mac_header(skb);
    ...
}

When NSH is inside the UDP tunnel, skb_tnl_header_len() measures from
SKB_GSO_CB(skb)->mac_offset to the moved parent mac_header. outer_hlen
then also counts the inner Ethernet header and the NSH header, which
nsh_gso_segment() has already put back on each segment.

When NSH is outside the tunnel, mac_offset still points at the frame start
before NSH. outer_hlen then counts NSH, and nsh_gso_segment() pushes it a
second time.

In both cases, can __skb_push(skb, outer_hlen) in the segment loop move
skb->data below skb->head once the excess is larger than the segment's
headroom?

If it does, skb_reset_mac_header() stores a truncated negative offset in
the 16-bit mac_header. The udp_set_len_short() and uh->check writes, and
the outer inet_gso_segment()/ipv6_gso_segment() header writes, then land
out of bounds. That matches the KASAN splat in the commit message.

The Fixes: tag names c411ed854584 ("nsh: add GSO support") as the root
cause, and that cause affects the UDP tunnel path the same way. Does
__skb_udp_tunnel_segment() need the same "outer_hlen = skb->mac_header -
mac_offset" calculation before gso_inner_segment()? Alternatively, could
the parent mac_header handling be fixed in nsh_gso_segment(), so both
tunnel handlers are covered?

>  	skb = segs;
>  	do {
>  		struct gre_base_hdr *greh;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221180854.2398402-4-bestswngs%40gmail.com
