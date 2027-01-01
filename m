Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798771556;
	b=aFbA/wxtX+wBBVnlSFnowTdA3sHw+tSD86/prBUV21QUfSyqZmqo4V+7jB6tFHS47zSV
	 3U5R7/RYU5wF2bgucrWGWg1hyU3y3HcJu6Zh7cmUx04Fz9Rnvv54EMhvcH4pVxQSh4Uyl
	 yLp5/Cw3ROAS8MgbJDemJWKFDKFSAmQ/5rqcL8yRFcceZ19JQd2UdHk80mX7yAlcRWiC8
	 Nh7Oxq1hijJX3VG+lwYuuN5mJgBwEOY/UzOG17R2mRtHGu8iMVKH2H82LOwYxGxInoBzd
	 8FM65Bits0xlstZ4ZqUVzEeB+d41ZyUaKk4mkupr7q5Mg2TbKREK6y3isuJOTKA+VHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798771556;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=QoeY/LIbWFVpMMJG9MJMHUj8L3Yfblenos3kYc7SfEQ=;
	b=eftHacnW/+8zoLQXZqrU5UhB4SSE+gdDsDlIX7C5XNSGBIIzUer933xyawesr0uD4Yqd
	 HEFEXKM16FxN53zpLtsANWXDYUMUbTGey8HviX5p8IERUWpw0go0EDwRIs49Xvkdswf1E
	 MigDJXre3E4jGgy1BE9bSRE/jT8uBnCZxYLv+6bUv2nIZDD90odrxgZqK2lEQTnJrV+6V
	 u9iY/jxp9QFwv3NQ+tB27EBer/qCKt/uN+2KQLr/+Gl9d5TcSw37e9VwaCls0jq38V9h5
	 s6akZPzYpQcrjbKp5E6eWtnWoXyQ0KnojLyHp548j2rY6hhAoS8IBP1zg7Whefjjmnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJiTtuFU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D804606A686;
	Fri,  1 Jan 2027 02:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJiTtuFU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D60F1F000CA;
	Fri,  1 Jan 2027 02:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798771556;
	bh=QoeY/LIbWFVpMMJG9MJMHUj8L3Yfblenos3kYc7SfEQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aJiTtuFU8m42JU6O2mBy6AVNVaN89Y5gOmsl97qQsqRiII4dGVyX8Kye6/8Ea9flZ
	 qNvUA5vncArMtQrffh/8PGadWPH+TcLAU/H2pazmcRFemm/KYu1nCblo6ie1z9p5/T
	 4+jYSwbdqTkB4mgFRAkpD/ooL8b1P62/jfbxOXW4aYcANo/aMtX1cegyJiFU2G9PPx
	 DddjiMMsT8fadm8tUwbjiEVwmDcTg+rnNaj16uFMM3LLE53iVOT0V9s2rFdpDlbCZt
	 kUN6NWs9GPydYaTarGnKHPVaWh21Rq9i8OhESpzORg7Br4U/RVNO6OEzPWV9XyUzXm
	 eeSb323m+vRcA==
Subject: Re: [PATCH net v2 3/3] gre: compare the key, not the checksum, in
 gre_gro_receive()
From: netdev-bot+sashiko@kernel.org
To: james@jamessawyer.co.uk
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 alice.kernel@fastmail.im, alexanderduyck@fb.com, bradfitz@tailscale.com,
 netdev@vger.kernel.org, stable@vger.kernel.org, sashiko-bot@kernel.org
Date: Fri, 01 Jan 2027 02:45:55 +0000
Message-ID: <179877155517.2435140.19410271608278575@kernel.org>
In-Reply-To: <20261229-gre-gro-csum-v2-3-5ce71096ac65@jamessawyer.co.uk>
References: <20261229-gre-gro-csum-v2-3-5ce71096ac65@jamessawyer.co.uk>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The fix in gre_gro_receive() (net/ipv4/gre_offload.c:218-227)
  is only safe together with the preceding patch in the series, commit…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the comment in
  gre_gro_receive() (net/ipv4/gre_offload.c:203-210) that lists the…

--

gre: compare the key, not the checksum, in gre_gro_receive()

This commit makes gre_gro_receive() skip the checksum word, if there is one,
before comparing GRE keys. Previously, packets with both a checksum and a key
had their checksum words compared and their keys ignored. GRO could then merge
packets of different tunnels, and did not merge a segment of another length
into its own flow.

Closes: https://lore.kernel.org/netdev/179849878938.2435140.8491465395640622703@kernel.org/

> diff --git a/net/ipv4/gre_offload.c b/net/ipv4/gre_offload.c
> index b5dbde09fd1e4..8a92cd3572200 100644
> --- a/net/ipv4/gre_offload.c
> +++ b/net/ipv4/gre_offload.c
> @@ -216,8 +216,11 @@ static struct sk_buff *gre_gro_receive(struct list_head *head,
>  			continue;
>  		}

[Severity: Low]
This isn't a bug introduced by this patch, but the comment just above this
hunk in gre_gro_receive() lists the criteria for "the same tunnel", and item 2
looks inaccurate:

	 * 2) same protocol (we only support ETH_P_IP for now)

The function looks up the handler by the GRE protocol field and accepts any
type with a registered gro_receive callback:

	type = greh->protocol;

	ptype = gro_find_receive_by_type(type);
	if (!ptype)
		goto out;

That includes ETH_P_IPV6, registered in net/ipv6/ip6_offload.c, and ETH_P_TEB,
registered in net/ethernet/eth.c.

Since this patch corrects the code for item 4 of the same list, could the
parenthetical in item 2 be dropped as well?

>  		if (greh->flags & GRE_KEY) {
> -			/* compare keys */
> -			if (*(__be32 *)(greh2+1) != *(__be32 *)(greh+1)) {
> +			/* compare keys, which follow the checksum if any */
> +			int i = (greh->flags & GRE_CSUM) ? 1 : 0;
> +
> +			if (((__be32 *)(greh2 + 1))[i] !=
> +			    ((__be32 *)(greh + 1))[i]) {

[Severity: Medium]
Does this comparison depend on the preceding patch in the series, "gre: set
SKB_GSO_GRE_CSUM when completing GRO"? If so, could the commit message or the
stable tag say that?

With this change in gre_gro_receive() (net/ipv4/gre_offload.c), a short last
segment with both GRE_CSUM and GRE_KEY set is merged into its flow. If a tree
has this patch but not the preceding one, forwarding that traffic would go
like this:

gre_gro_complete()
    marks the skb SKB_GSO_GRE only, even though GRE_CSUM is set

gre_gso_segment()
    need_csum = !!(skb_shinfo(skb)->gso_type & SKB_GSO_GRE_CSUM);
    ...
    if (!need_csum)
            continue;

Every segment then keeps the GRE checksum of the first packet. Wouldn't the
short segment leave with a wrong checksum and be dropped by a receiver that
verifies it?

Before this patch, the checksum comparison kept that segment out of the merge,
so it was forwarded intact.

This series is fine as posted, because the other patch is the direct parent of
this one. The stable tags differ, though. This patch has:

    Fixes: bf5a755f5e91 ("net-gre-gro: Add GRE support to the GRO stack")
    Cc: stable@vger.kernel.org

while the preceding patch has:

    Cc: stable@vger.kernel.org # 6.1+

A tree older than 6.1 could therefore pick up only this patch. v5.15, for
example, has the same key comparison and already takes need_csum only from
SKB_GSO_GRE_CSUM.

The two could also be separated in 6.1+ trees. v6.1, v6.6 and v6.12 have a
plain assignment in gre_gro_complete():

	skb_shinfo(skb)->gso_type = SKB_GSO_GRE;

The preceding patch expects the |= form from commit 718f364a20ec ("gre: keep
the UDP tunnel GSO type when completing GRO"), which has no stable tag. Where
that commit was not backported, the preceding patch would not apply as is,
while the key comparison replaced here is the same.

The current state of the stable branches was not checked.

Would it make sense to note the dependency and use the same version annotation
on both patches?

>  				NAPI_GRO_CB(p)->same_flow = 0;
>  				continue;
>  			}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-gre-gro-csum-v2-0-5ce71096ac65%40jamessawyer.co.uk
