Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052123;
	b=k9RqovGrLM1KmY96Q1mTf5OQXs1tfJjEydU5wUv9qvQKHJDTBreg9BYB3GTAI0+Ua0id
	 By+BxPls75Uhs6pQquGdz5+8vYrb5LU3u23FCCGclXHCIr2f4PyrraEAnRRoz0LrP393u
	 oFW5JItN/nj/C0nZ+PewaeT+sVf0O7I+XYp/j7SfVrUo1YWfc5N+aLRi6akFxku8NPLFV
	 ig4bEa38ibWqjbSVi318EHV/yCEueHaZWnSl3vpjnuW8LgiQQr/rciw60AW2UwEE6WUJ0
	 NcOxP13fXe5tqNg8drpM24QYzj1s2P9pHjI16SjrrNglhS3OpZsW2VGTzi1VvvXS69A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052123;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Et/8vqkWjyI9Wab9XutqHqi3daLJnSQQVpWJ6eZHbuI=;
	b=3Q0mYEugsz7fpocjKVyrLepFePlGn8u7n4Zp6wv2UbO1qFN8gyV4CU3i1842tczRKuW0
	 eY2EPaHr2RdB9SIKkXLszr4tVip/FQzYW8XZkrRmjsj9kGGB5nrZ35bniIRJ9oNCYpyPm
	 u08wU+KPxcKn+CV7DHZViofvjnNZ3Y0KBoU8uH2LfroWbtmso4XcAhf3epG1dVeklQTAX
	 dxTAaXr8hHSIH0t1VAZnwjwVRP+nsZHH1UU5YDjRNTXXBQxT0M+HxoWeNXfaK71sLcFRc
	 htO/mi7paue3Dq5sWsDYM3iFMOeHvF1070V+iKWDV/M13BD7gjPsuzPv5rOOJTQkrQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiuFXSd9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2573606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 18:55:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiuFXSd9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B27BE1F008B0
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 18:55:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798052122;
	bh=Et/8vqkWjyI9Wab9XutqHqi3daLJnSQQVpWJ6eZHbuI=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=QiuFXSd9AjObONc7KG+J8YWm6gPxVmxCeRRCIZgRPRNZXGSCoS9ItaPvhUKBT26JB
	 FAMFpE2nKA9N17s0sMcc0lzkGl9O8MDnR9PtGXPOrXArivrEhA2fymIkoOwwqFzPoJ
	 pOONMjlNB3/U2IVAyX8wrPm0TeLahe/TZ+HQDxRZZUxWsZnafO7zTkPbf12uUWkHBY
	 zThwJVbS1LMhgQwpCnEkeBdRCG+R4/x50hYwXY4ZnPRAYID8dZWXI4fzkIn5S4Vzak
	 TD9P4lzMMugKeYLmXkEets+CKEcHPCC2ZDPtpzgL+1HRdcdnEH8UPP20UzVtUiVFVE
	 we8F5efy81HpQ==
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f1c50656d8so711492e0c.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 10:55:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG4nJrni7MLIzknbDXV81Rn/OgAfu6/b0XwuKqKq38HWebKOjkQjoATudJ+p/zhjkuWnRv7p7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFY0JolHnvlj9TlcYNsUrKT94aM8g1ZlZrGvv9DdpiNAmS0Rz/c
	vDGSjv3ICPL+MudXfwWSDPWcmIv5TUiOwybimfxamzExi+xPx5sMMmNezQTH2JnABA3bPVVIfpo
	zKIhHtKY8Mk3dYNK4fRu4/rh02pASZUM=
X-Received: by 2002:a05:6122:8f89:b0:5ef:f645:f785 with SMTP id
 71dfb90a1353d-5f1f4b07805mr2033740e0c.3.1798052121865; Wed, 23 Dec 2026
 10:55:21 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221184837.3003136-2-wens@kernel.org> <179805179088.179043.10855891034718382255@kernel.org>
In-Reply-To: <179805179088.179043.10855891034718382255@kernel.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 24 Dec 2026 02:55:07 +0800
X-Gmail-Original-Message-ID: <CAGb2v64vjAPmaphc09am=37ZpMZf4pzVYTDEGU_RQZHUdSbrzg@mail.gmail.com>
X-Gm-Features: Aa3M54qit8b4jPgvw2vOL02f9O3UdInwuJ2kV8Oxr-0gHOjrQdwc7L7QVE26t4U
Message-ID: <CAGb2v64vjAPmaphc09am=37ZpMZf4pzVYTDEGU_RQZHUdSbrzg@mail.gmail.com>
Subject: Re: [PATCH net v3 1/2] net: stmmac: Explicitly limit normal
 descriptor buffer sizes
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	aiyengar1990@gmail.com, david.laight.linux@gmail.com, 
	james.hilliard1@gmail.com, lorenzo.bianconi@oss.qualcomm.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 2:49=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The patch fixes only the RX half of the normal-descriptor
>   problem.
>
> --
>
> net: stmmac: Explicitly limit normal descriptor buffer sizes
>
> The patch caps normal-descriptor RX buffers at a 16-byte-aligned 11-bit
> limit (NDESC_RX_BUF_MAX, 2032 bytes). It also removes the RBS2
> programming from ndesc_rx_set_on_ring(), since no RDES3 buffer 2
> address is ever set. On the TX side it only replaces BUF_SIZE_2KiB - 1
> with FIELD_MAX(TDES1_BUFFER1_SIZE_MASK) in
> norm_set_tx_desc_len_on_ring().
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/descs_com.h b/drivers/=
net/ethernet/stmicro/stmmac/descs_com.h
> > index 9d1a94a4fa49c..9ac37f53d556f 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> > @@ -55,16 +55,8 @@ static inline void enh_set_tx_desc_len_on_ring(struc=
t dma_desc *p, int len)
> >  }
> >
> >  /* Normal descriptors */
> > -static inline void ndesc_rx_set_on_ring(struct dma_desc *p, int end, i=
nt bfsize)
> > +static inline void ndesc_rx_set_on_ring(struct dma_desc *p, int end)
> >  {
> > -     if (bfsize >=3D BUF_SIZE_2KiB) {
> > -             int bfsize2;
> > -
> > -             bfsize2 =3D min(bfsize - BUF_SIZE_2KiB + 1, BUF_SIZE_2KiB=
 - 1);
> > -             p->des1 |=3D cpu_to_le32(FIELD_PREP(RDES1_BUFFER2_SIZE_MA=
SK,
> > -                                               bfsize2));
> > -     }
> > -
> >       if (end)
> >               p->des1 |=3D cpu_to_le32(RDES1_END_RING);
> >  }
> > @@ -80,7 +72,7 @@ static inline void ndesc_end_tx_desc_on_ring(struct d=
ma_desc *p, int end)
> >  /* The maximum buffer 1 size is 2KiB - 1, limited by the mask width */
> >  static inline void norm_set_tx_desc_len_on_ring(struct dma_desc *p, in=
t len)
> >  {
> > -     unsigned int buffer1_max_length =3D BUF_SIZE_2KiB - 1;
> > +     unsigned int buffer1_max_length =3D FIELD_MAX(TDES1_BUFFER1_SIZE_=
MASK);
> >
> >       if (unlikely(len > buffer1_max_length)) {
> >               p->des1 |=3D cpu_to_le32(FIELD_PREP(TDES1_BUFFER2_SIZE_MA=
SK,
>
> [Severity: High]
>
> The RBS2 programming is removed from ndesc_rx_set_on_ring() above
> because the buffer 2 address is never programmed for normal
> descriptors. Does the same problem remain on the TX side here?

This is a pre-existing issue, unrelated to this patch.

> FIELD_MAX(TDES1_BUFFER1_SIZE_MASK) and BUF_SIZE_2KiB - 1 are both 2047,
> so this hunk doesn't change behavior. For len > 2047,

So Sashiko already says that behavior isn't changed. Great.

> norm_set_tx_desc_len_on_ring() still writes a non-zero TBS2.
>
> In stmmac_xmit(), the jumbo path is only taken for enhanced
> descriptors:
>
>         if (enh_desc)
>                 is_jumbo =3D stmmac_is_jumbo_frm(priv, skb->len, enh_desc=
);
>
> This means every normal-descriptor frame goes through
> stmmac_set_desc_addr()->ndesc_set_addr(), which only writes des2.
> stmmac_prepare_tx_desc() is then called with the full nopaged_len, or
> with frag_size for each frag.
>
> Nothing on this path writes TDES3. It is either 0 (zeroed memory, or
> reset by clean_desc3()) or a timestamp value written back by the
> hardware.
>
> In ring mode, would the DMA fetch TBS2 bytes from that TDES3 bus
> address? If so, those bytes go on the wire in place of skb bytes
> 2047..len-1. Without an IOMMU this reads memory near physical address
> 0. With an IOMMU it would fault.
>
> In chain mode, for example dwmac-sun8i, norm_set_tx_desc_len_on_chain()
> only masks the length:
>
>         p->des1 |=3D cpu_to_le32(len & TDES1_BUFFER1_SIZE_MASK);
>
> A 2048-byte buffer becomes 0 and a 3000-byte buffer becomes 952. Is
> the frame silently truncated there?
>
> This looks reachable. For normal descriptors, max_mtu is
> SKB_MAX_HEAD(NET_SKB_PAD + NET_IP_ALIGN), about 3.7KiB.
> stmmac_change_mtu() only checks the TX FIFO size, which is 2048 on
> dwmac-rk and 4096 on dwmac-sun8i.
>
> With an MTU above roughly 2033, any local UDP or ICMP sender can
> produce a linear skb with headlen > 2047. The listed tests only cover
> RX frames of 2032..2047 bytes at MTU 2022/2030 on RK3328. None of them
> put more than 2047 bytes into a single TX buffer.
>
> The mode-specific jumbo_frm() helpers in chain_mode.c and ring_mode.c
> would not help even if they were reached. They use bmax =3D
> BUF_SIZE_2KiB, which also does not fit the 11-bit TBS1 field.
>
> The commit message says the patch will:
>
>   explicitly limit normal descriptor buffer sizes from their 11-bit
>   descriptor masks
>
> It also says the TX buffer 1 limit "is likewise derived directly from
> the 11-bit mask".
>
> Could normal-descriptor TX buffers be limited to 2047 bytes and split
> across descriptors, each with its own des2? Alternatively, could
> max_mtu be capped for normal descriptors? Either way, TBS2 would no
> longer be programmed without a TDES3 address.
>
> This matters because the patch is tagged for stable, and the TX
> corruption would go there with it.

It's pre-existing. Out of scope for this patch.

> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261221184837.3003136-1-wens%40kernel.org
