Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051792;
	b=uLPqRpVfWAyNgNYU6wEslZIjKOXx05X9yOEygIB3lOQT9TDvNRPsii/ZKilU9Fj3yIn8
	 fSIzIlklkIJzkplKQkPAti5KV37vOgdN7b5EPhoQpWpEHS8Dr/3Bqf0yjBgwPC73Z08Us
	 x2AcEvDeeaU+QX9Oz7oew1W19Jio5fjJXDftawr/Fqb/IlrPqGQ4QiNDKamKHjlj5nYiM
	 0AVKDBnIQuF3iuBGtHTNNW1s3XAF6UciobA6sufaLLQxI2Xl7xMtfgKyKmf00a7LsHhVf
	 UpyVccLsR2HLtKQSR4HNreFkWTw+41LCF7KT1W2UD0KYAwu0L/mwawzlRtYlLg5yu0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051792;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ysy+p7Zf1fhWryM3VEYjJHnusEMchtdlAIU82gJGXlQ=;
	b=kPb5kUXV0j6sx1Egp3KXCSA0PLhKugshWZctBQuKH+p1eo5ntI1BO9TuAYiD8Wav/52W
	 Y7pY3WE+YVvvZBWWu8rdh0y9xTaRfjeX7v/f1AniuP39DBQGVYX3FU5l5it/OaN389R0p
	 hwDzy/Q/HNI0ufAbM4kDzpLo7hwkDRqgpojMKfp/z4ZAM5xg+7Vbam5uBFzyfDvbBYO/i
	 HmfGbEreOJY740aNjf1PhLaRqldHyyJYaIZ5PO6tT33RDHVitZX+0P9aF+9vIhWnsk1uY
	 xtd1uA7E5C/hB31VwpLwXHri9jXnTpBVwFObghfs7UFHIO1ga1bPg5qjhqKuC59AycQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UV+WdFqX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2B5606A31A;
	Wed, 23 Dec 2026 18:49:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UV+WdFqX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56D9D1F000DA;
	Wed, 23 Dec 2026 18:49:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798051792;
	bh=ysy+p7Zf1fhWryM3VEYjJHnusEMchtdlAIU82gJGXlQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UV+WdFqX3Ndlg4qer4J9Is1lJ3wyHZWZkDptBeUCMXXhcQQ9QpPjRoUxMfvUBBPdr
	 2shI+kZSufcdt7PInQJYI70/+Kqt7JMNcf+2YiRKGEKodNx7EdY3OqYIQKAtNSAioY
	 IJvg/SuvgcVST3YGUo3ZiSm4wTDbqqerOsS1FsAcMHWQR91cdkVCfAJwXr9vO/eipV
	 uaHuHT+A2IpPcPq9gc177qxKhNK0JqgGnq+/uX3hnHRagcMd2KYI8LXqyN2DEgB+Rr
	 HQa0DSxJIZtQYBlXBihbxKevlvEgPnTHKHcTYyzr7vLtZp+07rrLJ9R52n+IdHbIpd
	 yNp0aJkOdtJ7g==
Subject: Re: [PATCH net v3 1/2] net: stmmac: Explicitly limit normal
 descriptor buffer sizes
From: netdev-bot+sashiko@kernel.org
To: wens@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 aiyengar1990@gmail.com, david.laight.linux@gmail.com,
 james.hilliard1@gmail.com, lorenzo.bianconi@oss.qualcomm.com,
 stable@vger.kernel.org
Date: Wed, 23 Dec 2026 18:49:50 +0000
Message-ID: <179805179088.179043.10855891034718382255@kernel.org>
In-Reply-To: <20261221184837.3003136-2-wens@kernel.org>
References: <20261221184837.3003136-2-wens@kernel.org>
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

- [High] The patch fixes only the RX half of the normal-descriptor
  problem.

--

net: stmmac: Explicitly limit normal descriptor buffer sizes

The patch caps normal-descriptor RX buffers at a 16-byte-aligned 11-bit
limit (NDESC_RX_BUF_MAX, 2032 bytes). It also removes the RBS2
programming from ndesc_rx_set_on_ring(), since no RDES3 buffer 2
address is ever set. On the TX side it only replaces BUF_SIZE_2KiB - 1
with FIELD_MAX(TDES1_BUFFER1_SIZE_MASK) in
norm_set_tx_desc_len_on_ring().

> diff --git a/drivers/net/ethernet/stmicro/stmmac/descs_com.h b/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> index 9d1a94a4fa49c..9ac37f53d556f 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> @@ -55,16 +55,8 @@ static inline void enh_set_tx_desc_len_on_ring(struct dma_desc *p, int len)
>  }
>  
>  /* Normal descriptors */
> -static inline void ndesc_rx_set_on_ring(struct dma_desc *p, int end, int bfsize)
> +static inline void ndesc_rx_set_on_ring(struct dma_desc *p, int end)
>  {
> -	if (bfsize >= BUF_SIZE_2KiB) {
> -		int bfsize2;
> -
> -		bfsize2 = min(bfsize - BUF_SIZE_2KiB + 1, BUF_SIZE_2KiB - 1);
> -		p->des1 |= cpu_to_le32(FIELD_PREP(RDES1_BUFFER2_SIZE_MASK,
> -						  bfsize2));
> -	}
> -
>  	if (end)
>  		p->des1 |= cpu_to_le32(RDES1_END_RING);
>  }
> @@ -80,7 +72,7 @@ static inline void ndesc_end_tx_desc_on_ring(struct dma_desc *p, int end)
>  /* The maximum buffer 1 size is 2KiB - 1, limited by the mask width */
>  static inline void norm_set_tx_desc_len_on_ring(struct dma_desc *p, int len)
>  {
> -	unsigned int buffer1_max_length = BUF_SIZE_2KiB - 1;
> +	unsigned int buffer1_max_length = FIELD_MAX(TDES1_BUFFER1_SIZE_MASK);
>  
>  	if (unlikely(len > buffer1_max_length)) {
>  		p->des1 |= cpu_to_le32(FIELD_PREP(TDES1_BUFFER2_SIZE_MASK,

[Severity: High]

The RBS2 programming is removed from ndesc_rx_set_on_ring() above
because the buffer 2 address is never programmed for normal
descriptors. Does the same problem remain on the TX side here?

FIELD_MAX(TDES1_BUFFER1_SIZE_MASK) and BUF_SIZE_2KiB - 1 are both 2047,
so this hunk doesn't change behavior. For len > 2047,
norm_set_tx_desc_len_on_ring() still writes a non-zero TBS2.

In stmmac_xmit(), the jumbo path is only taken for enhanced
descriptors:

	if (enh_desc)
		is_jumbo = stmmac_is_jumbo_frm(priv, skb->len, enh_desc);

This means every normal-descriptor frame goes through
stmmac_set_desc_addr()->ndesc_set_addr(), which only writes des2.
stmmac_prepare_tx_desc() is then called with the full nopaged_len, or
with frag_size for each frag.

Nothing on this path writes TDES3. It is either 0 (zeroed memory, or
reset by clean_desc3()) or a timestamp value written back by the
hardware.

In ring mode, would the DMA fetch TBS2 bytes from that TDES3 bus
address? If so, those bytes go on the wire in place of skb bytes
2047..len-1. Without an IOMMU this reads memory near physical address
0. With an IOMMU it would fault.

In chain mode, for example dwmac-sun8i, norm_set_tx_desc_len_on_chain()
only masks the length:

	p->des1 |= cpu_to_le32(len & TDES1_BUFFER1_SIZE_MASK);

A 2048-byte buffer becomes 0 and a 3000-byte buffer becomes 952. Is
the frame silently truncated there?

This looks reachable. For normal descriptors, max_mtu is
SKB_MAX_HEAD(NET_SKB_PAD + NET_IP_ALIGN), about 3.7KiB.
stmmac_change_mtu() only checks the TX FIFO size, which is 2048 on
dwmac-rk and 4096 on dwmac-sun8i.

With an MTU above roughly 2033, any local UDP or ICMP sender can
produce a linear skb with headlen > 2047. The listed tests only cover
RX frames of 2032..2047 bytes at MTU 2022/2030 on RK3328. None of them
put more than 2047 bytes into a single TX buffer.

The mode-specific jumbo_frm() helpers in chain_mode.c and ring_mode.c
would not help even if they were reached. They use bmax =
BUF_SIZE_2KiB, which also does not fit the 11-bit TBS1 field.

The commit message says the patch will:

  explicitly limit normal descriptor buffer sizes from their 11-bit
  descriptor masks

It also says the TX buffer 1 limit "is likewise derived directly from
the 11-bit mask".

Could normal-descriptor TX buffers be limited to 2047 bytes and split
across descriptors, each with its own des2? Alternatively, could
max_mtu be capped for normal descriptors? Either way, TBS2 would no
longer be programmed without a TDES3 address.

This matters because the patch is tagged for stable, and the TX
corruption would go there with it.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221184837.3003136-1-wens%40kernel.org
