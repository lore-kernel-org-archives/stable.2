Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798771554;
	b=Z8JMrnEkzBSb2vlgE1YU4fdUJYb1SZ7gnxYM6lFjC0wCQgIf+AzbBaDtQCFUcuysHsPK
	 M0AV5w6AglrMnFUYEOTDJ3BirJ2eFADEOOYG8Qx1LOICDSW/32QiN0/96rNNApcAp/5Qs
	 wwHwqndL1Wyww5wGSDi4TJOvtyODKWado1iFX5UUYp5E3WbcmVtXvW+dTFyt3sV3pwmIw
	 b+te2QKs72oPcnY0DJXibmt9uoFHy7ebZMOYav9s0EMYKbNKxVIc1w72IQgohNIuD6Bon
	 1+jvApWZ/ME056sNVVL7gYcSof1/4jvVHRi7e8n+K8PYSI/sLDyI6aRdltNET0Ma8IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798771554;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dQOfzK1AOePPOjfT2//UTqc44WBJtpNjt1pVBh5CCzs=;
	b=HkdC28UDT4Zf+97DLhxdrJAOQk3+CSoh+bWF0xI8EVowgw/fjBDW6C5bYj+uvoy85QVz
	 gIBtSkMVRXgOL6/5fFDmU0mnW3TcGmMbidDTNSTCzJ2J/VQ2NHwU9DOMRMiq5XVlgw1kk
	 dD7K4xaMnaYyhQNrKU0uVi6uil8nRN/RALYF+9njd5U/lTuzTHssq3LSw88fil7IWv7GY
	 Woix9GOEmiduzjJWus0hMJk44IZ6k3m7bdCDwzX0XmeOH6gDOpJWuYkNsac0G5BcslbLs
	 LsDiUeMQD0pLIXjyl4uwfq0Y/XQ/F84mvXJxejo6wHVClRtfFeN1Dgu7L1qNm2DLpHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qx3FdPdo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071F1606A31F;
	Fri,  1 Jan 2027 02:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qx3FdPdo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7A671F000C4;
	Fri,  1 Jan 2027 02:45:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798771553;
	bh=dQOfzK1AOePPOjfT2//UTqc44WBJtpNjt1pVBh5CCzs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Qx3FdPdoTeuSlNSGQ59IzyqSPJ9T0Sx7FUoUC2l8YhO3b/boab15KSxqyRiN2VCJi
	 aDS0Ul0+cgXo2o3PhMjI56NZb1eEjtTLdAT8N1JBsCG0HxEvEiw+LY30wHM3CDhQVE
	 HvrRLKgFGb2/ylSLWTwc0PDX9Q+EIMgG0VxyMy3oliIbnmnvQBORdMeS9SCbNLeuxb
	 2OSNgGYtJ+iQVDfGoufD2P1LQnUiIRPpSVusJRtUohmmPYnuCzLjOO0oY0aTHQG1Iz
	 La1WioFWZaTgJXBm1KTW62Qhes913S7uFLXA07AsO54NCeOCxfvLu1QdUoBWT9TavX
	 mGZHA7RZS2hnw==
Subject: Re: [PATCH net v2 1/3] gre: fix the checksum of partially segmented
 UDP packets
From: netdev-bot+sashiko@kernel.org
To: james@jamessawyer.co.uk
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 alice.kernel@fastmail.im, alexanderduyck@fb.com, bradfitz@tailscale.com,
 netdev@vger.kernel.org, stable@vger.kernel.org, sashiko-bot@kernel.org
Date: Fri, 01 Jan 2027 02:45:52 +0000
Message-ID: <179877155251.2435140.6094477618701854248@kernel.org>
In-Reply-To: <20261229-gre-gro-csum-v2-1-5ce71096ac65@jamessawyer.co.uk>
References: <20261229-gre-gro-csum-v2-1-5ce71096ac65@jamessawyer.co.uk>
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

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] Setting partial_adj = 0 for SKB_GSO_UDP_L4 in gre_gso_segment()
  (net/ipv4/gre_offload.c) makes the GRE checksum wrong on ice, i40e and…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the same
  fallout from commit 5f17ae0f595a is still present in…

--

gre: fix the checksum of partially segmented UDP packets

This commit skips the partial_adj correction of the GRE checksum seed in
gre_gso_segment() for SKB_GSO_UDP_L4 packets. The reasoning is that
__udp_gso_segment() already bases the inner UDP checksum on the MSS size
since commit 5f17ae0f595a.

Closes: https://lore.kernel.org/netdev/179849878938.2435140.8491465395640622703@kernel.org/

> diff --git a/net/ipv4/gre_offload.c b/net/ipv4/gre_offload.c
> index c8129782d39de..ef8c49145d80b 100644
> --- a/net/ipv4/gre_offload.c
> +++ b/net/ipv4/gre_offload.c
> @@ -101,6 +101,11 @@ static struct sk_buff *gre_gso_segment(struct sk_buff *skb,
>  			partial_adj = skb->len + skb_headroom(skb) -
>  				      SKB_GSO_CB(skb)->data_offset -
>  				      skb_shinfo(skb)->gso_size;
> +
> +			/* __udp_gso_segment() already uses the MSS size */
> +			if (skb_shinfo(skb)->gso_type & SKB_GSO_UDP_L4)
> +				partial_adj = 0;

[Severity: High]
Can this make the GRE checksum wrong on ice, i40e and fbnic, where it
previously matched the bytes on the wire?

Setting partial_adj to 0 in gre_gso_segment() assumes the NIC turns the
MSS-based seed from __udp_gso_segment() into a correct inner UDP checksum.
These drivers subtract the full unsegmented L4 length from udp->check
instead, for example:

drivers/net/ethernet/intel/ice/ice_txrx.c:ice_tso() {
    ...
	/* remove payload length from checksum */
	paylen = skb->len - l4_start;

	if (skb_shinfo(skb)->gso_type & SKB_GSO_UDP_L4) {
		csum_replace_by_diff(&l4.udp->check,
				     (__force __wsum)htonl(paylen));
    ...
}

i40e_tso() and fbnic_tx_lso() do the same. That needs a seed based on the
full length, which is what tcp_gso_segment() provides:

	if (skb_is_gso(segs))
		mss *= skb_shinfo(segs)->gso_segs;

__udp_gso_segment() seeds with a single MSS:

	newlen = sizeof(*uh) + mss;
	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));

For a UDP_SEGMENT send over a GRE tunnel with csum, let T be the full inner
UDP length of the partial skb, L be gso_size + 8, and P be the pseudo-header
sum without the length:

  - the stack seeds the inner checksum with P + L
  - the driver hands P + L - T to the hardware
  - the hardware adds L per segment, so the inner UDP checksum on the wire
    is off by T - L

The GRE checksum covers those inner bytes. The original partial_adj is equal
to T - L, so the old GRE checksum matched what these NICs send. With
partial_adj = 0, wouldn't both the GRE checksum and the inner UDP checksum be
wrong? With gso_size 1400 and 10 segments, the error is 14008 - 1408 = 12600.

The hardware step is inferred from the driver code and from TCP using the
same scheme with a full-length seed. It was not checked against a datasheet.

The commit message says the test used a dummy device with the same GSO
features as ice. Such a device would not run the seed fixup in ice_tso(), so
would the test have seen this?

Could the fix go in __udp_gso_segment() instead, keeping uh->len at the MSS
size but basing the checksum seed on the actual partial size? The original
partial_adj would then be right for UDP as well, and this change would not be
needed.

mpnic_tx_lso() subtracts udph->len rather than the full length for UDP, so it
would need a matching change.

The later patches in this series do not change the partial_adj logic, so this
still applies at the end of the series.

> +
>  			*pcsum = ~csum_fold((__force __wsum)htonl(partial_adj));

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but does
the same fallout from commit 5f17ae0f595a also affect UDP tunnels in
__skb_udp_tunnel_segment()?

That function sets the outer uh->len to the single-MSS length, but seeds the
outer checksum with the full length of the partial skb:

net/ipv4/udp_offload.c:__skb_udp_tunnel_segment() {
    ...
		len = skb->len - udp_offset;
    ...
		uh->check = ~csum_fold(csum_add(partial,
				       (__force __wsum)htonl(len)));

		if (skb->encapsulation || !offload_csum) {
			uh->check = gso_make_checksum(skb, ~uh->check);
    ...
}

The excess length only cancels in gso_make_checksum() if the inner checksum
seed also uses the full length. TCP still does that, but __udp_gso_segment()
now seeds with sizeof(*uh) + mss.

The case would be a UDP_SEGMENT send through a tunnel with outer checksums,
for example vxlan_build_skb() with udp_sum set, which selects
SKB_GSO_UDP_TUNNEL_CSUM. The egress device would have
NETIF_F_GSO_UDP_TUNNEL_CSUM in gso_partial_features and NETIF_F_GSO_UDP_L4 in
hw_enc_features.

Would the outer UDP checksum then be off by the total payload minus gso_size
for every full segment, so that a validating receiver drops the packets?

Which checksum ends up wrong on the wire seems to depend on the driver:

  - mpnic_tx_lso() subtracts udph->len, so the inner checksum is correct and
    the outer one is wrong
  - ice_tso() subtracts the full length, so the outer checksum happens to
    match the bytes sent and the inner one is wrong

Restoring the actual-size checksum seed in __udp_gso_segment(), while keeping
uh->len at one MSS, looks like it would cover both GRE and UDP tunnels, with
a matching change in mpnic.

The later patches in this series only touch gre_offload.c, so this is still
present at the end of the series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-gre-gro-csum-v2-0-5ce71096ac65%40jamessawyer.co.uk
