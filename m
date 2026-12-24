Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798117499;
	b=fw5qqmN3CEv2Xe0mpgpjoNoQbZuWyLabVUY5iQ0iXMfc+GYQvWXjdZrbw6WYl3f9AVwp
	 IXDCVfvgFeXcwkkCbUnocTW1mgmhXLSdpldlQIFM49fx8Auwkg6h4LuY6m0c53imITLRz
	 vYO4i21Qdmpf+LxL9AiPWtUUvQDGkLnlt3bRvDwHPt+1rOYf+ItDU4lmR0GHKtUNPmtBE
	 s/KzrJj17Sz1/sEokkUfNhDNk+sGBfps8Ahz+j5ZTnswx6Kt5vqpbz3MtLvfiRFHHL/KF
	 IJ0pBJs9XgbaQggcYj/jkUoS8tengAk6iCbZkWOziQuvaRGLEvhWUCe01GUcSOeqMxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4y8D1F872VsmDY/lYe9IeJxRuw1Rw4CICot9VcNMKPY=;
	b=ajytocuAeWRvFRY/S9Uaabv+/eU1Ld0rM429xmq14x9OtIhCQJ1AncOIooAkugCJJAmk
	 b76Ee4AX4g2f7Mx3ZVKmLo2o6YrutmnO6r4pAOZ+EuibwofrBsHW2Z0rliYz/zKFqoDpN
	 L8SCD36o+juQ1iadVlZSAfMAieftO5B16BsIBtauqu48WSKXXYEzGsYFpLl2PP0zRmwav
	 O5PM6FXDwBwca55KAtVSfrAXg3EO+5tNUuTLRuiwx0t7ngL6A9qqEnl3cWJybvWZlZows
	 aooXayrJugdcFCRCZj1DVGF3yjwIck0YmzJCgVi0xsMusrqK9JDCDmY2OlgJMsVH/XA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qhTP8D6J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DAC5606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DAC5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qhTP8D6J
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-6820c8356e4so2430933d50.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 05:04:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798117498; cv=none;
        d=google.com; s=arc-20260327;
        b=nObgV1BxZjF7Rs1FV3/sCPaMTyLWae3akOq8Y3Ojy/AHLDtYjmDDAeIfQjCuHBwtLB
         8WWvwgItLXi5Vo/KKnPVCeW+RlNrowwL+gDhWPH5K4xqsMUj1TglNGpEL1bqvyOjRpc0
         4NTsFpMDFjwzNvFzASOn1X+2kS0g1wDtud8+aJAcR1yHkV0uh7jFtYnjsz0LyKhGih6e
         ZIczvCCWdwi+a+eUpk2TUjO+daBbwegDpIYbN7LO+y2CvWpj4P/27yGoc97Yi3xNLBlL
         odriIg1ecRjTynNFwA4JOtKKrMpJYAbWGWVmDudNh3HCXKWTe0KfNhtiaHn++RJeqrk2
         u0WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4y8D1F872VsmDY/lYe9IeJxRuw1Rw4CICot9VcNMKPY=;
        fh=3JgIgyO6teGzjh6db0VMM4Oe2FfMkHFOwWhLqVD1C70=;
        b=BXAbXV0qnsBbY1ioe0XmW3cIUuWgVK8Wv0q0ZXBiYOR6PKkwvqudCkd9pMJ/+eTWvj
         0ffAIIp4n99WVhWR/Sm50IPmWhaYus7ehLcldjNI0HRWZ1U0XphViiswgxCIhdN1dU7N
         napHzsTbs8DP1tKbZijW8IIjZT9Dq/nUpcZ+nthxce+NiOmkdER4jIajm8FCHVNGKTvz
         Td6MzaeeXao8yUETx0Tjo1nm6YFlz0kjIBV6F284RZa9F+P9XOs1GfXLhkeEfL31epEI
         CxwPRDDgzuNIb5qI9bpyKz3qW+Jjs1FlEm7PGD3ejgcUwfF/tMoEi4Fw1XENt/QmupA6
         nASA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798117498; x=1798722298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4y8D1F872VsmDY/lYe9IeJxRuw1Rw4CICot9VcNMKPY=;
        b=qhTP8D6JXt+SCAJBIQiRv5wPzofrjV+uOMNSrlNocVaKhJDTffEH+DeFtXB56wGHdJ
         JqE1rtEJKRKVWksrU3My6Y90WTdThlOWSgZpRkj62ccmBaGAOm1jf9VzM9qBH3KFMWk9
         WfiIBX61l5Z7bQblTy5wMIMWLmIJQ55eHjXsjS0qHhklG+IZIacAabcEvpGSy+yER/pR
         gvJpPbiigC1NQZe+N+aU1wDtQxPCcsraguBmZ14i0+vLTo1hFQzAnJUhSyfO/+7Uo3X3
         UcWQ/PTy9BYAIssDkw+l9pjLUtKiavVxWBIhZDGTOBj2ECfobzVcki3kc0jiEHh1KR6b
         avxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117498; x=1798722298;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4y8D1F872VsmDY/lYe9IeJxRuw1Rw4CICot9VcNMKPY=;
        b=G30S/M4HTXN8yhj4TeO36CgdfkCil5wDrN2p4pIZR44IYIlU0E9glEPBhpLtJipjGz
         xiJlISpitRUvt9M4RCAB+ipBUDJThrbGpGleR4rEqg8En/7W9GXZ//r4QK9Cd8JYOKpD
         8DMOQb2/82S+IHHJKFRj23lIp8QS+FBRrloGufsFgoD3c53/NTi6okrh+nuKs0u8llxC
         gxQ/bKWOJwxrJUrd0c36H2c33HYHkMVp2cwYA5extxH/pIk98HyJaSatWxzLRanZBK7I
         UVLiDVrZqeFqqCFJ1kyvaqjJ5xuLxe+rCR8W19CB0sykBz/UrBavo5H4YPJICU7JquxM
         CV0A==
X-Forwarded-Encrypted: i=1; AL+hErHjrPVm5KkqX01rR8Y/a9wDH1LlfGWv7/aA8EEb42NbmhUAyb+rFvpK1pIZ14wxOeU3PUcJErw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOj1EliQKLfV1UGsRfZ29UlkD+nWB8aumnNeAkzImxvvFNGapt
	09z3Gay3HD6N97c8eqbte8fAJi8cGiazzSI6DJt6S/Wa7TB64L1ejTLUHv4vLKhGD9alsoVQ13W
	V3eN2idLLuVJ76rwA5NRnh2aNBEpNL40=
X-Gm-Gg: AZFdTZfxKE3gg942Vq+LHEB1PfBrP+fKePxP5ezXqmWXc4MM7wN785DXYRCvEJK5gbX
	WaG6XJg3DdApoCSOxnjdOciIG4UX2L7WBpncrNj/F2tOF04VEnQt9MmUiX6Y2DlIDWy/UdMV7G7
	dmhTJeTPsg5dSstOpYvw4GqrF27cBmlEpJlP09KuD7SZyDtka184yWDl7lH/rrdJYGvagGYicYV
	fhl5GXLnaBwRRVoFa5s8Qqfs1MqE0ScI/KMdOJNVRXVoRhi1MG3mblYh9pE6fyE0B15Pekxk8R9
	r5j5n6sjKFNGA8ty0aRV76RtmrVATpDp22RWo/Pb0lOxLLVcMgM6ppf71ev07V1nwC0CJcGO785
	cq7CuBxlYeTklEEiabbQbBr0BvfLPRSeJnjm34frAZy7IP0LeuAl/xvuJzRiSC3+4pafVqjcSfV
	L2nDbgnAm5zTjP
X-Received: by 2002:a05:690e:a42:b0:682:29ef:1627 with SMTP id
 956f58d0204a3-68229ef1c38mr979718d50.31.1798117497965; Thu, 24 Dec 2026
 05:04:57 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221180854.2398402-4-bestswngs@gmail.com> <179809259157.179043.1785032580392231265@kernel.org>
In-Reply-To: <179809259157.179043.1785032580392231265@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Thu, 24 Dec 2026 21:04:21 +0800
X-Gm-Features: Aa3M54rLUoTLlDVL8kHhow3oJnLpVjv-Pd6Ly0_T-CnNDLCKclKqz6zp7THbQwY
Message-ID: <CANgPUi2SoikKG=_B4d2CfpSbVsan2KnpL=RXVGV7Yk9QYj8GEw@mail.gmail.com>
Subject: Re: [PATCH net] gre: derive GSO outer header length from GRE entry mac_header
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	netdev@vger.kernel.org, co+e2314469e27fe82e@bugs.sh, xmei5@asu.edu, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 2:09=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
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
> - [High] The fix covers GRE but leaves the UDP-tunnel sibling with the
>   same bug.
>
> --
>
> gre: derive GSO outer header length from GRE entry mac_header
>
> The patch moves the outer_hlen and gre_offset calculation in
> gre_gso_segment() so it runs before skb_mac_gso_segment(), and derives it
> from skb->mac_header - mac_offset instead of skb_tnl_header_len(). This
> stops the NSH layer from being counted twice when GRE is stacked with
> nsh_gso_segment(), which caused an out-of-bounds write after __skb_push()
> moved skb->data below skb->head.
>
> > diff --git a/net/ipv4/gre_offload.c b/net/ipv4/gre_offload.c
> > index c8129782d39de..3272622852199 100644
> > --- a/net/ipv4/gre_offload.c
> > +++ b/net/ipv4/gre_offload.c
> > @@ -54,6 +54,9 @@ static struct sk_buff *gre_gso_segment(struct sk_buff=
 *skb,
> >       offload_csum =3D !!(need_csum && !need_ipsec &&
> >                         (skb->dev->features & NETIF_F_HW_CSUM));
> >
> > +     outer_hlen =3D skb->mac_header - mac_offset;
> > +     gre_offset =3D outer_hlen - tnl_hlen;
> > +
> >       /* segment inner packet. */
> >       segs =3D skb_mac_gso_segment(skb, features);
> >       if (IS_ERR_OR_NULL(segs)) {
> > @@ -64,8 +67,6 @@ static struct sk_buff *gre_gso_segment(struct sk_buff=
 *skb,
> >
> >       gso_partial =3D !!(skb_shinfo(segs)->gso_type & SKB_GSO_PARTIAL);
> >
> > -     outer_hlen =3D skb_tnl_header_len(skb);
> > -     gre_offset =3D outer_hlen - tnl_hlen;
>
> [Severity: High]
>
> This fixes GRE, but does __skb_udp_tunnel_segment() in
> net/ipv4/udp_offload.c have the same problem? It still calculates the
> outer header length after the inner segmentation returns:
>
> net/ipv4/udp_offload.c:__skb_udp_tunnel_segment() {
>     ...
>         segs =3D gso_inner_segment(skb, features);
>     ...
>         outer_hlen =3D skb_tnl_header_len(skb);
>         udp_offset =3D outer_hlen - tnl_hlen;
>         skb =3D segs;
>         do {
>     ...
>                 __skb_push(skb, outer_hlen);
>                 skb_reset_mac_header(skb);
>                 skb_set_network_header(skb, mac_len);
>                 skb_set_transport_header(skb, udp_offset);
>     ...
> }
>
> VXLAN, VXLAN-GPE and Geneve use ENCAP_TYPE_ETHER. For that type,
> skb_udp_tunnel_segment() sets gso_inner_segment to skb_mac_gso_segment(),
> which sends ETH_P_NSH to nsh_gso_segment().
>
> A TEB frame whose inner Ethernet type is ETH_P_NSH ends up there. So does
> VXLAN-GPE, because vxlan_build_skb() sets inner_protocol =3D skb->protoco=
l
> and tun_p_from_eth_p() accepts ETH_P_NSH.
>
> nsh_gso_segment() moves the parent skb's mac_header past NSH. It pushes
> NSH back only onto the segments:
>
> net/nsh/nsh.c:nsh_gso_segment() {
>     ...
>         __skb_pull(skb, nsh_len);
>
>         skb_reset_mac_header(skb);
>     ...
>         for (skb =3D segs; skb; skb =3D skb->next) {
>                 skb->protocol =3D outer_proto;
>                 __skb_push(skb, nsh_len + outer_hlen);
>                 skb_reset_mac_header(skb);
>     ...
> }
>
> When NSH is inside the UDP tunnel, skb_tnl_header_len() measures from
> SKB_GSO_CB(skb)->mac_offset to the moved parent mac_header. outer_hlen
> then also counts the inner Ethernet header and the NSH header, which
> nsh_gso_segment() has already put back on each segment.
>
> When NSH is outside the tunnel, mac_offset still points at the frame star=
t
> before NSH. outer_hlen then counts NSH, and nsh_gso_segment() pushes it a
> second time.
>
> In both cases, can __skb_push(skb, outer_hlen) in the segment loop move
> skb->data below skb->head once the excess is larger than the segment's
> headroom?
>
> If it does, skb_reset_mac_header() stores a truncated negative offset in
> the 16-bit mac_header. The udp_set_len_short() and uh->check writes, and
> the outer inet_gso_segment()/ipv6_gso_segment() header writes, then land
> out of bounds. That matches the KASAN splat in the commit message.
>
> The Fixes: tag names c411ed854584 ("nsh: add GSO support") as the root
> cause, and that cause affects the UDP tunnel path the same way. Does
> __skb_udp_tunnel_segment() need the same "outer_hlen =3D skb->mac_header =
-
> mac_offset" calculation before gso_inner_segment()? Alternatively, could
> the parent mac_header handling be fixed in nsh_gso_segment(), so both
> tunnel handlers are covered?
>
> >       skb =3D segs;
> >       do {
> >               struct gre_base_hdr *greh;
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261221180854.2398402-4-bestswngs%40gmail.com

Hi,

Yes, __skb_udp_tunnel_segment() has the same issue (fixing
nsh_gso_segment() alone would miss outer NSH). I sent a separate
fix for the UDP tunnel path here:

https://lore.kernel.org/all/20261224130228.2545831-2-bestswngs@gmail.com/

Thanks,
Weiming
