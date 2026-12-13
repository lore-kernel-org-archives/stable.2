Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152625;
	b=tlwqVnc/+JyApj+ztwdm0/OWz34JqEfZXPiYSExiFwhf1NUEFIal7BWAfQuFDLAjnexN
	 AQ5oBRAWjBuAYE0n5OPfDazH1wPenP1i5xsaAl1mKl5TzgXQfdE3LwvT+mfyg5tHuGJsc
	 DNgmJcd4Ry5uVph62bV0nXOdyC3+VWuZRpAHlGooOqZ0TkS+4j888NH6CUbCQ7FyssVwK
	 qnngAXC3bitvUmqsimmnoJaEI2c6H7XtxICTDLmq+wdwEYwMJYw0n77YWzdYciP53Zg2h
	 SSj/+yoMZ+aev/Fbb65Z93L2Nu/0gzO0qkIX8+0PPo23kSWQk1JXwh4ccEa/+El3f3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152625;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fj5eE41Bjhnj465N1Qw54tXfLcn1jP3vSEbvd6/HYZw=;
	b=qEmiK68hIFSOvXQQzKM78R5SloCk8alTA+KH49qam7tyQfG50pa+fwLPyJBLH2lFzUMA
	 LCylSFpWMSnxb7LFyuXLN1+yadEVk2719U3Q1tBLwxaccslJz1uEO6h6g4rxb2ctwVAT7
	 Xx7PdNIkZ4I89w6c0LOUll7NjpJo7ecHJPSUSruTDslctD+VKMJG++gSCuTjVbbMhF2F3
	 /QXfZoQgWuT9uU21wwGB8ogifSBt/z1OTKt+qHdnGjSSXSncNs5fFDnMsnQm3pw9q1LZ/
	 hvBJcLDl3MxVGEDnpbl5GQAIZboZ8IPsXo7qPx+UZIGw+0xxzyyzg3Mccr2gv397yCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kX6X5ecS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2ABE606A31D;
	Sun, 13 Dec 2026 09:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kX6X5ecS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAFF11F00936;
	Sun, 13 Dec 2026 09:03:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797152625;
	bh=fj5eE41Bjhnj465N1Qw54tXfLcn1jP3vSEbvd6/HYZw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kX6X5ecS2EyZRVjnyP+POfSLWmgPywkSVbtY3S/sZE1Df4lktZYUVnEITCW3oCvD8
	 DP14D33vq4CAu4frc5aMhkM/+2V1urX88rSzJFAX/taadr/AxCdS2Qlnp6Q9E2FehM
	 v/QDyl6Jn5U2aeMwyuyHAtXlT/B6Vg7Cup4eQ2AFjXTCXOTrvyQQOagsTILZchSLuU
	 AdMsz9c7crDB2Q2gZ7QYV4LSUDJd+HKl2J8OK1L3HwVjva4jV3qxdFQk8KqhkI2nU4
	 kmavgSAx9KeQb5yHGfAkLr7FknSTw7JvYE28Sn+xN8oS9o4dh2NMHg8L6V0nCmSK+S
	 ZF71hNYfezvbA==
Subject: Re: [PATCH net] xfrm: ipcomp: clear SKBFL_MANAGED_FRAG_REFS after
 trimming skb
From: netdev-bot+sashiko@kernel.org
To: pointerliu@126.com
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, ipsec@lists.linux.dev,
 netdev@vger.kernel.org, stable@vger.kernel.org
Date: Sun, 13 Dec 2026 09:03:44 +0000
Message-ID: <179715262420.3136.9381860221874594857@kernel.org>
In-Reply-To: <20261209080949.1268029-1-pointerliu@126.com>
References: <20261209080949.1268029-1-pointerliu@126.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The Fixes: tag blames the wrong commit.

Pre-existing issues:
- [High] IPTFS output aggregation leaks page references through the same
  SKBFL_MANAGED_FRAG_REFS mechanism this patch fixes in ipcomp, and the…

--

xfrm: ipcomp: clear SKBFL_MANAGED_FRAG_REFS after trimming skb

This patch clears SKBFL_MANAGED_FRAG_REFS in ipcomp_post_acomp() right
after pskb_trim_unique(skb, 0) drops the original fragments. Without it,
skb_release_data() skips the unref for the newly allocated GFP_ATOMIC
compression pages that get attached as frags, and those pages leak.

> Fixes: 753f1ca4e1e5 ("net: introduce managed frags infrastructure")
> Cc: stable@vger.kernel.org

[Severity: Medium]
Is this the right commit for the Fixes: tag?

The sequence being fixed is pskb_trim_unique(skb, 0) in
ipcomp_post_acomp(), followed by attaching the pages that
ipcomp_setup_req() allocated as frags:

net/xfrm/xfrm_ipcomp.c:ipcomp_setup_req() {
    ...
		page = alloc_page(GFP_ATOMIC);
		if (!page)
			break;
		sg_set_page(dsg + i, page, PAGE_SIZE, 0);
    ...
}

All of that code appears to come from eb2953d26971 ("xfrm: ipcomp: Use
crypto_acomp interface"), which went into v6.15.

Before that commit, ipcomp_output() called skb_linearize_cow(skb). That
goes through __skb_linearize()->__pskb_pull_tail(), which calls
skb_zcopy_clear() once data_len reaches 0. That clears
SKBFL_MANAGED_FRAG_REFS.

ipcomp_compress() then memcpy()'d the compressed output from a per-CPU
scratch buffer into the linear area. It never attached page frags to the
outgoing skb.

With Cc: stable, the current tag points at 6.1.y, 6.6.y and 6.12.y. Those
trees have no ipcomp_post_acomp(), so the bug isn't there and the patch
won't apply.

Should this be the following instead?

Fixes: eb2953d26971 ("xfrm: ipcomp: Use crypto_acomp interface")

> diff --git a/net/xfrm/xfrm_ipcomp.c b/net/xfrm/xfrm_ipcomp.c
> index c2cc88c8c360f..3ebd6aacb4c79 100644
> --- a/net/xfrm/xfrm_ipcomp.c
> +++ b/net/xfrm/xfrm_ipcomp.c
> @@ -63,6 +63,7 @@ static int ipcomp_post_acomp(struct sk_buff *skb, int err, int hlen)
>  	dlen = req->dlen;
>  
>  	pskb_trim_unique(skb, 0);
> +	skb_shinfo(skb)->flags &= ~SKBFL_MANAGED_FRAG_REFS;
>  	__skb_put(skb, hlen);

[Severity: High]
This is a pre-existing issue, not one introduced by this patch. Does the
IPTFS output aggregation path leak page references through the same
SKBFL_MANAGED_FRAG_REFS mechanism?

In iptfs_output_queued(), the head skb can share frags without any check
for managed frags. Only skb2 goes through skb_zcopy():

net/xfrm/xfrm_iptfs.c:iptfs_output_queued() {
    ...
		if (shi->frag_list || skb_cloned(skb) || skb_shared(skb))
			share_ok = false;
    ...
			if (share_ok &&
			    (shi2->frag_list ||
			     (!skb2->head_frag && skb_headlen(skb)) ||
			     skb->pp_recycle != skb2->pp_recycle ||
			     skb_zcopy(skb2) ||
			     (shi->nr_frags + shi2->nr_frags + 1 > MAX_SKB_FRAGS)))
				share_ok = false;
    ...
			if (share_ok) {
				iptfs_consume_frags(skb, skb2);
    ...
}

iptfs_consume_frags() then takes a real page reference on skb2's head. It
also moves skb2's refcounted frags into the head skb:

net/xfrm/xfrm_iptfs.c:iptfs_consume_frags() {
    ...
		iptfs_skb_head_to_frag(from, &toi->frags[toi->nr_frags]);
		skb_frag_ref(to, toi->nr_frags++);
    ...
	memcpy(&toi->frags[toi->nr_frags], fromi->frags,
	       sizeof(fromi->frags[0]) * fromi->nr_frags);
    ...
}

If the head skb still has SKBFL_MANAGED_FRAG_REFS set, it now holds both
unrefcounted user frags and refcounted pages from skb2. If the flag is
still set at free time, skb_release_data() skips the unref for all of
them:

net/core/skbuff.c:skb_release_data() {
    ...
		bool skip_unref = shinfo->flags & SKBFL_MANAGED_FRAG_REFS;

		skb_zcopy_clear(skb, true);
		if (skip_unref)
			goto free_head;
    ...
}

ESP may downgrade first, in the esp_output_head() frag-append path or in
pskb_expand_head(). In that case __skb_zcopy_downgrade_managed() adds a
reference to every frag, including the ones already refcounted from skb2.
So doesn't each page that came from skb2 still keep one extra reference?

One possible trigger is an IPv6 UDP socket with UDP_NO_CHECK6_TX sending
through io_uring IORING_OP_SEND_ZC with a registered buffer:

- io_sg_from_iter() sets SKBFL_MANAGED_FRAG_REFS.
- udp_v6_send_skb() sets CHECKSUM_NONE.
- iptfs_first_skb() then skips skb_checksum_help() and does not
  linearize the skb.

A following queued packet with head_frag set, matching pp_recycle and no
zerocopy then gets aggregated into it. A forwarded TAP packet is one
example.

Would either of these avoid the leak:

- calling skb_zcopy_downgrade_managed(skb) on the head skb before
  iptfs_consume_frags()
- clearing share_ok when skb_zcopy_managed(skb) is true

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209080949.1268029-1-pointerliu%40126.com
