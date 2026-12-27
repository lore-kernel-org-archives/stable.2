Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408970;
	b=b7KJYVOFJ00rXA+Nw8x7nlVPGvFjmWvj3fCruCzaUXjquaNX2+T/DjkoAipRvT8Vi1hj
	 7QzYnegLoxmK6wik5FJV3Ewrvxu1sZIrwIn+g7TYR4cVlG1LITmBLmElo/7lSH3gvVP7s
	 JucBFGpsnZ2mbB6VWTZ2Nfb3VrIKGZxe/NKguKh+ClplC3MsYFZW+AmaLvYp4VidXNJHV
	 sqBcSPOqo71iMtXr9fmgBXhJoShCaw6dNKHI5de1KzXCBz6ITFRzsO71PijvUSvAJD52m
	 8uGAaelEp+wWCrk1idYma37uXBQ8EGqoybO25B3neiTA+HrYSOAR9W/V14kJ5Mv9RJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408970;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0BFPXjQQk8E4les1G4+mrG+e2Ab+dWnOwVvHXv1K5gQ=;
	b=jRpGCPSx6sC1mz204U6UV9mlT6qLTzAvdu3lJKp6WT22v9fjQ2P8aSZLdcqWMDMysUUg
	 Nc/Eh9twkJxgZKEzk9XI6cXygJ8etD7SXUPIFlwXDrvZfBXDurMXC672HV2IamVPAmbcA
	 I5onhLdvV8d6JWCob5SPGPtuf6YQkgT2rno/2Shjyu03pX1E1Bk/1oscS6Go7yCTK8P7Z
	 TqyrfsrXZslk5kD6jHlNG0WYgCZPgkIQsao47ao4BT+0K43hnKGE56/2a93FeQXwpb0G4
	 p5PKRSRj4XUofTNdas6cJVqKs5YEqoNRwBOm4TnuVyG1otliKYPa17xT0ICw984aOEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqpWdNJM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F01606A31F;
	Sun, 27 Dec 2026 22:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqpWdNJM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 424761F000D9;
	Sun, 27 Dec 2026 22:02:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798408970;
	bh=0BFPXjQQk8E4les1G4+mrG+e2Ab+dWnOwVvHXv1K5gQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UqpWdNJMaVmzpxWLp9OwaA4FK3MXVy5v8MKzTBKKVmEqi6ne7i9dZH4f1/D2VqKu6
	 ETFAlawKEvrQaxFOWhQVcZ6xIZslgJz7rko6wSNT/dspHaNioYPo5yFz0/k4xAqdpM
	 CDRQoxyzCUZ+y/HmFQOBt6V5LNv5464pGfTQBpm8PwVKfJ2E5/oXOFWhuNIFVycSac
	 5KkakTKFXRBS0iGtql7uUDqqdH0J/71bz3My025YNtQyxmUiF/i+ut58AlUDCtulCd
	 jh3ScY6fAXBvRg/ZovMhao7BADL0+YpORvK+j89c6tly9cJ37Po0TJdB4tGvgv62wb
	 iDqFRDM5UQ8Ng==
Subject: Re: [PATCH net] net: lwtunnel: bound the headroom on input
From: netdev-bot+sashiko@kernel.org
To: eritque-arcus@ikuyo.dev
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, dsahern@kernel.org, idosch@nvidia.com,
 andrea.mayer@uniroma2.it, willemb@google.com, horms@kernel.org,
 david.lebrun@uclouvain.be, carges@cloudflare.com, netdev@vger.kernel.org,
 stable@vger.kernel.org
Date: Sun, 27 Dec 2026 22:02:48 +0000
Message-ID: <179840896882.179043.6476881880377811301@kernel.org>
In-Reply-To: <20261223225613.1998114-1-eritque-arcus@ikuyo.dev>
References: <20261223225613.1998114-1-eritque-arcus@ikuyo.dev>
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

- [High] The new headroom check in lwtunnel_input()
  (net/core/lwtunnel.c:448) runs once, before ops->input().

--

net: lwtunnel: bound the headroom on input

This commit adds a headroom check on entry to lwtunnel_input(), so that
packets passing through several SRv6 behaviors cannot accumulate enough
stripped headers to wrap the 16-bit skb header offsets. Packets whose headroom
exceeds SKB_MAX_RX_HEADROOM are dropped with SKB_DROP_REASON_SKB_RX_HEADROOM.

> diff --git a/net/core/lwtunnel.c b/net/core/lwtunnel.c
> index f2f4d1ace0e9c..7936167282dc3 100644
> --- a/net/core/lwtunnel.c
> +++ b/net/core/lwtunnel.c
> @@ -445,6 +445,11 @@ int lwtunnel_input(struct sk_buff *skb)
>  		goto drop;
>  	}
>  
> +	if (unlikely(skb_headroom(skb) > SKB_MAX_RX_HEADROOM)) {
> +		kfree_skb_reason(skb, SKB_DROP_REASON_SKB_RX_HEADROOM);
> +		return -EINVAL;
> +	}

[Severity: High]
Can the header offsets still wrap when the behavior is End.BPF?

This check in lwtunnel_input() runs once, before ops->input(), so it relies on
a single pass stripping less than about 32 KiB. The changelog gives that bound
for "a built-in behavior", but SEG6_LOCAL_ACTION_END_BPF takes the same path
and does not appear to satisfy it.

An End.BPF program can call bpf_lwt_seg6_action() with
SEG6_LOCAL_ACTION_END_DT6 more than once in the same run, and the helper does
not look at skb_headroom():

net/core/filter.c:bpf_lwt_seg6_action() {
    ...
	case SEG6_LOCAL_ACTION_END_DT6:
		if (!seg6_bpf_has_valid_srh(skb))
			return -EBADMSG;
    ...
		__skb_pull(skb, hdroff);
		skb_postpull_rcsum(skb, skb_network_header(skb), hdroff);
		skb_reset_network_header(skb);
		skb_reset_transport_header(skb);
    ...
		bpf_update_srh_state(skb);
    ...
}

With the extension header limit, hdroff can be up to 40 + 12 * 2048 = 24616
bytes. bpf_update_srh_state() then marks the SRH of the exposed inner packet
as valid, so the next END_DT6 call is accepted if the inner packet also
carries a valid SRH.

Starting from the largest headroom this check permits:

    32767 + 24616 = 57383    after the first call
    57383 + 24616 = 81999    after the second call, above 65535

Three calls would also get there from a small initial headroom on a packet
close to 64 KiB.

After the program returns, input_action_end_bpf() in net/ipv6/seg6_local.c
calls dst_input() without checking the headroom. If the route is an ordinary
forwarding route, lwtunnel_input() is not entered again and the new check
never sees the packet.

The wrapped network_header could then reach neigh_resolve_output() or
neigh_connected_output() in net/core/neighbour.c, when the cached hardware
header path is not taken:

	__skb_pull(skb, skb_network_offset(skb));

Wouldn't the negative offset be converted to unsigned int here and move
skb->data far outside the buffer?

This needs a BPF_PROG_TYPE_LWT_SEG6LOCAL program that repeats END_DT6, which
an administrator has to install, so it is not the unprivileged user namespace
case from the changelog. On a router running such a program, the packet could
come from a remote sender.

Could the END_DT6 case return an error before __skb_pull() when
skb_headroom(skb) is already above SKB_MAX_RX_HEADROOM, or when
skb_headroom(skb) + hdroff would exceed the chosen limit?

> +
>  	dst = skb_dst(skb);
>  	if (!dst) {
>  		ret = -EINVAL;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223225613.1998114-1-eritque-arcus%40ikuyo.dev
