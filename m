Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456751;
	b=bGx+3ku0upSZeL8w5U7b9Bi2FvSRCEvldCd1zcgYJONvErRWMUQdAVtVqePFSPeQFSwe
	 G2WyJ1lciFDuGboiIRClUoOBC75Gqh0twdLBbTJIFiPP9peUp8nONE+juwvYUercx0Z1f
	 uaroeh52L/iLI8Fq3Xf9IR8wtHmMmzAjqev4wb6hFYJyv6+pJqL8DArP1wEHJV1AFs7hm
	 wEbZhEroO/4A4jbBdanX4VIwmSRBf6DrU9ijSaW2/UKyu6J2T9aCYzCo4CnTwF8nOJhZG
	 sQZl1ahULwO3mi48E6+wVGrJO19HH6W6u7NtE44pwRelGQLORebAkXN38wr5ATDokpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456751;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gxpfu8V6NCxBFJpRTNZtEEiEvewcV2a9d7jdGPRrYQ8=;
	b=Qmk56KqX83uP73yxIhi+w+kL+FAPkRAuhy6QnyUEtGckZMHd6IjyWZR08a67VEB75tAJ
	 up2nqrhCnIVm5cR/QuwT23nM3MnFNluxmhayws/9Vv2OacPy0ACQNh5kcmiNjalR3iQjn
	 1vo7gEwKNbhCnDUbXRYlEj6/jyMuqXZE501AazlxtswHnYmgdZr01SeeHv0tWyQHeZo+T
	 VJCAZjdL6yaJoJxQAd7L+rg5btg0cm4vMdvwNezwCkmDhNXEp7kkB9oV7X7uyqlSvID/f
	 FElorOcrHIEVDVqWZx84zB1SYMoAIjsggyN2lYcCRMED2burffyhtvVoPit6xWTbr/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYWa8xJK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08343606A31F;
	Mon, 28 Dec 2026 11:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYWa8xJK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAACD1F000DA;
	Mon, 28 Dec 2026 11:19:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798456750;
	bh=gxpfu8V6NCxBFJpRTNZtEEiEvewcV2a9d7jdGPRrYQ8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VYWa8xJKBOZMk0m5INsqUTG473GB95HvmxDjRCjxxby/LOEyBH1KXVld7XIdVZ0iM
	 b/yA/pZvbRleHBMDea2/Sm4wtGos4/EdVP0q+6eb4H3+hq6EcBGjLTPJenZsATThSs
	 gLKG0oivg3SMjlXJYDfBLyiI1VJ75tXnfyYO6u2Quof2DsFCfwfe8myEOIsZgYF+wR
	 REGiKK1Csjh7Lwjml6tVRfB5eQ5ycCNGi17yTabABdN50g+lG+GsuUHjLp/sHHFMHf
	 2r5bH4R0QquVxtX4oN4kk/yTOWjCNPusj8HF0pggtNzPl4iLt5o+tltj1nOW2uuoow
	 WR2ViNU9zsUvw==
Subject:
 Re: [PATCH net] udp: gso: Fix checksums of tunneled GSO_PARTIAL packets
From: netdev-bot+sashiko@kernel.org
To: danishkhateeb03@gmail.com
Cc: willemb@google.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 gal@nvidia.com, alice.kernel@fastmail.im, alexanderduyck@fb.com,
 daniel.zahka@gmail.com, anthony.l.nguyen@intel.com, sonunix@gmail.com,
 kernel-team@meta.com, netdev@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, regressions@lists.linux.dev,
 stable@vger.kernel.org
Date: Mon, 28 Dec 2026 11:19:09 +0000
Message-ID: <179845674950.179043.11924261072270977344@kernel.org>
In-Reply-To: <20261224105826.501365-1-danishkhateeb03@gmail.com>
References: <20261224105826.501365-1-danishkhateeb03@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 (1) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] __udp_gso_segment() in net/ipv4/udp_offload.c now writes a one-
  segment uh->len together with a whole-skb uh->check for every GSO…
- [Medium] mpnic_tx_lso() in drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
  now computes the UDP length to remove from the checksum as skb->len…
- [Low] The commit message does not mention a known remaining failure.
- [Low] The patch is tagged Cc: stable, but the information needed for
  backports is only in the notes below '---' and will be lost when the…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  __skb_udp_tunnel_segment() in net/ipv4/udp_offload.c computes wrong…

--

udp: gso: Fix checksums of tunneled GSO_PARTIAL packets

This commit makes __udp_gso_segment() compute the UDP checksum of a
GSO_PARTIAL skb over the whole skb again, while uh->len stays at one
segment. It also changes mpnic_tx_lso() to remove the whole UDP length from
the checksum instead of udph->len.

Closes: https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O2sWL6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com/

> udp: gso: Fix checksums of tunneled GSO_PARTIAL packets

[Severity: Low]
This isn't a runtime bug, but could the commit message mention the case that
remains broken?

The notes below the --- line say that VXLAN packets segmented a second time
in software, after GSO_PARTIAL, have a wrong outer checksum with and without
this patch. That text is dropped when the patch is applied, so the git
history would suggest that all tunneled GSO_PARTIAL checksums are now
correct.

One sentence about the remaining case in __skb_udp_tunnel_segment() would be
enough.

> Cover the whole skb again, and keep only uh->len at one segment. mpnic
> relies on the changed checksum, so adjust it too.

[ ... ]

> Cc: stable@vger.kernel.org

[Severity: Low]
This isn't a runtime bug either, but could the backport information move into
the commit message, or into a comment on the Cc: stable line?

The notes say that the mpnic_tx_lso() change is needed only since
6617d7ba6ea8 ("eth: mpnic: UDP segmentation offload"), and that stable
kernels don't need it. This is also lost when the patch is applied.

A stable tree with the Fixes: commits but without 6617d7ba6ea8 doesn't have
the UDP branch that this hunk changes, so the patch won't apply cleanly
there. A tree that has 6617d7ba6ea8 needs both parts together.

> diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
> index c5b606e390901..b3ec16421b805 100644
> --- a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
> +++ b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
> @@ -255,26 +255,25 @@ mpnic_tx_lso(struct mpnic_ring *ring, struct sk_buff *skb, __le64 *meta,

[ ... ]

>  	shinfo = skb_shinfo(skb);
>  	l4hdr = skb_checksum_start(skb);
> +	payload_len = cpu_to_be16(skb->len - skb_checksum_start_offset(skb));

[ ... ]

>  		struct udphdr *udph = (struct udphdr *)l4hdr;
>  
>  		l4len = sizeof(*udph);
> -		csum_replace_by_diff(&udph->check, (__force __wsum)udph->len);
> +		csum_replace_by_diff(&udph->check, (__force __wsum)payload_len);

[Severity: Medium]
Can payload_len include Ethernet padding here?

mpnic_xmit_frame_ring() pads short frames before mpnic_tx_lso() runs:

	if (skb_put_padto(skb, MPNIC_MIN_FRAME_LEN))
		goto err_drop;

For a UDP GSO skb shorter than 60 bytes, skb->len then includes the padding,
but the checksum seed doesn't. The old code used udph->len, which matched the
seed and didn't depend on padding.

mpnic_features_check() rejects GSO skbs below MPNIC_MIN_FRAME_LEN, but it
only sees the original skb. validate_xmit_skb() doesn't repeat the feature
check for the skbs returned by __skb_gso_segment().

If skb_segment() splits a UDP GRO skb with a frag_list, the last output stays
GSO whenever its payload is larger than gso_size. For example, with two
8-byte datagrams left over on untagged IPv4:

	frame length:  14 + 20 + 8 + 16 = 58, padded to 60
	checksum seed: UDP length 8 + 16 = 24
	payload_len:   60 - 34 = 26

Would the hardware then start from a value that is off by 2, and send both
datagrams with a wrong UDP checksum?

Could the length be taken before padding, or could such short GSO skbs be
fully segmented before they reach the driver?

> diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
> index 8c77f6f95fb1a..5823a8f768f81 100644
> --- a/net/ipv4/udp_offload.c
> +++ b/net/ipv4/udp_offload.c

[ ... ]

> @@ -545,6 +547,14 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
>  						  ip_hdr(gso_skb)->daddr, 0);
>  	}
>  
> +	/* With GSO_PARTIAL, uh->len is the length of one segment, but the
> +	 * checksum covers the whole skb.
> +	 */
> +	if (skb_shinfo(gso_skb)->gso_type & SKB_GSO_PARTIAL)
> +		oldlen = htons(gso_skb->len);

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but does
the outer UDP header need similar second-pass handling in
__skb_udp_tunnel_segment()?

On the first pass, a GSO_PARTIAL output skb gets a one-segment outer uh->len.
For encapsulated skbs with an outer checksum, the whole-length seed in
uh->check is then replaced with a finished checksum:

	uh->check = gso_make_checksum(skb, ~uh->check);

If that skb is segmented again with SKB_GSO_PARTIAL still set, the function
reads both fields back as if uh->check were still a pseudo-header seed:

	if (skb_shinfo(skb)->gso_type & SKB_GSO_PARTIAL)
		partial = (__force __wsum)uh->len;
	else
		partial = (__force __wsum)htonl(skb->len);
	partial = csum_sub(csum_unfold(uh->check), partial);

Wouldn't every output segment then get a wrong outer UDP checksum?

The common tunnel stackings don't seem to reach this, because vxlan and
geneve clear SKB_GSO_PARTIAL in udp_tunnel_handle_partial(). One path that
might is a UDP tunnel with outer checksum over IPsec crypto offload, on a
sequence number wrap:

validate_xmit_skb()              <- creates the GSO_PARTIAL skb
validate_xmit_xfrm()
  xmit_xfrm_check_overflow()     <- reports the wrap
  skb_gso_segment()              <- segments it again

This path comes from reading the code and was not tested. The notes report
the same symptom with and without this patch.

> +	else
> +		oldlen = udp_hdr(gso_skb)->len;
> +
>  	skb_pull(gso_skb, sizeof(*uh));
>  
>  	/* clear destructor to avoid skb_segment assigning it to tail */
> @@ -573,7 +583,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
>  
>  	/* compute checksum adjustment based on old length versus new */
>  	newlen = sizeof(*uh) + mss;
> -	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
> +	if (skb_is_gso(segs))
> +		mss *= skb_shinfo(segs)->gso_segs;
> +	check = csum16_add(csum16_sub(uh->check, oldlen),
> +			   htons(sizeof(*uh) + mss));

[Severity: High]
Can this produce skbs that a second pass through __udp_gso_segment() no
longer handles correctly?

The checksum is widened to the whole skb for any GSO output, while uh->len
stays at one segment. The oldlen code above recognises that format only when
SKB_GSO_PARTIAL is set. Two kinds of skb seem to have the format without the
flag.

The first is the frag_list split in skb_segment(), which is only taken
without NETIF_F_GSO_PARTIAL:

	if (!max_segs && !(features & NETIF_F_GSO_PARTIAL)) {

The outputs can still be GSO skbs, but the flag is added only if the feature
is present:

	type |= (features & NETIF_F_GSO_PARTIAL) / NETIF_F_GSO_PARTIAL * SKB_GSO_PARTIAL;

An example is UDP GRO forwarding (NETIF_F_GRO_UDP_FWD) out of a VLAN device
whose real device has SG and checksum offload, but neither NETIF_F_FRAGLIST
nor NETIF_F_GSO_UDP_L4. The VLAN device splits the skb, then the real device
needs software segmentation again.

With 17 segments of 1200 bytes per output skb:

	first pass:   uh->len = 1208, uh->check covers 20408
	second pass:  oldlen = 1208, so uh->check stays off by 19200

The second is nested UDP tunnels. A vxlan or geneve device with
tx-gso-partial enabled (off by default) partially segments an already
tunneled UDP GSO skb. The flag is then removed before the second header is
added:

vxlan_build_skb()
  udp_tunnel_handle_partial()
	if (double_encap)
		skb_shinfo(skb)->gso_type &= ~UDP_TUNNEL_STRIPPED_GSO_TYPES;

The inner UDP header keeps the one-segment uh->len and the whole-skb
checksum. If the NIC can't fully offload the result, the stack calls
__udp_gso_segment() again and oldlen comes from uh->len.

In both cases, wouldn't the segments go out with a wrong UDP checksum and be
dropped by the receiver? Before this patch, uh->len and uh->check of these
skbs both used one segment, so the second pass adjusted the checksum
correctly.

Could oldlen be derived from gso_skb->len for every skb whose checksum covers
the whole skb, or could uh->len and uh->check be kept consistent whenever
SKB_GSO_PARTIAL is not set? The nested tunnel case would need handling too,
because there the flag is removed after segmentation.

> @@ -601,9 +614,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
>  	/* Unless skb fits perfectly as GSO_PARTIAL, the trailing
>  	 * segment may not be full MSS, account for that in the checksum
>  	 */
> +	len = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
>  	if (!skb_is_gso(seg))
> -		newlen = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
> -	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
> +		newlen = len;
> +	check = csum16_add(csum16_sub(uh->check, oldlen), htons(len));

The last output skb gets the same mix of a one-segment uh->len and a
whole-skb checksum here when it is still a GSO skb, so the question above
applies to it as well.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224105826.501365-1-danishkhateeb03%40gmail.com
