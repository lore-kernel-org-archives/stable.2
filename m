Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795950863;
	b=sC9M5XT1n6zIGisNYHS43K21I5kVYnhAo1F1++HmUYzyGZUr726hk64oxo0iQ/MXmRto
	 JmpSY6KvIowBE3Lio/+b9qKKH2wqYKbRYwgdqUiGCSeSOtVSd5zi/T0dfM8VIB6PDg0Jm
	 eXH2cJH689ukYfHRNDQBBKbBWHBNQzn0DWOp0O8TAjxBVQi4xSLfWUKcZKksWm6Ovwjvc
	 BTAR/KjT6skxjWRPAjVHjd9wgFFPrupnRGNAZl5Fdwj0B1X2BHPfioFyzkJ4L6evBtE1z
	 b54nYbC8y2L1gvaCWQaFHcx2ew/PHkZxT8pA3PdPE/rcsf85w2Tichf+8IVNKI8BWzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TV4C7XB3LNi4p7z1zIxCb2MeUti9wInUHmeOo6FpAFI=;
	b=2sPNIYzE0OLlK2pUYdRDsPYJfp55LFs432cRVk2y43GRg0lGZWD6Iur/hASzH32E0C4O
	 k1XgOkqFC7Sjdy7hXM4HKKGjbJz8hbLVG9hDNOLcVzp1DDx45gLsGqDOqLcw7m+mf7qdc
	 +pyilj0VABs4BnfjYACsyIVUV7q62WGgjs7wVm3Oh2QrTcgrqa6UJirXMa/a0CPhjuRsz
	 QonUSSyPrHDmbg14JCCgfhfZSRwd/NtQVC42OGxLModR6273RZobNBhddt+z6x00XUOEM
	 uzRyOlb5MYsyfY5R4BabU6YF+G7kq3Cw0nu08oQjR2Va18U0k8GE8Qx8QzYuDTdFR1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozalfGVV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6562C606A323
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 11:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6562C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozalfGVV
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c14a204305so6345408e87.3
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 03:14:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795950860; cv=none;
        d=google.com; s=arc-20260327;
        b=YMEjrBFSvgYz1pyfAIlL/SNMWd91Kze3tCdXA2lwhTs6vR7ZIIE8J8VTl/bNA2LLNn
         H2SHJuR+u4lzy0f2+eXUfYPMtKSuflzoXArGdGTvDZmY1TDwEMm1ghA3ZILxQppRMiqc
         skN1hRVm2Qf51EHQzdXEL9fOcWrqFc0j7z5gtb3QO1kHu3ieFmHtLcUQkbY2Jv1TiMd1
         y25DPekX2C77gNq2C1Wr0kdjs6WJBZibAvQdlRZ0WTytSrxnfu5EkIENE0lPsfnsEaeS
         pwxd9a2uGgZeIyMh9zBQ8i4tcWDsy//WhV82ZbJpVTjnn34HuZ4Nm1YcW0X/QyiaESJz
         163Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TV4C7XB3LNi4p7z1zIxCb2MeUti9wInUHmeOo6FpAFI=;
        fh=Jr3lxfSGeW4ecxX9wr0L88zjp3PmKafVVlxrk2pMvvM=;
        b=A+y3E35qYw0eYP95vZEq7YrLm8sAVpRArQBjZNdi8moTfMt3rYx6Myl3qHt3zpSMoy
         YFmPrk0uBqqHqdMUPaq2UhBPCcMuvqUu/XAYek4IloC6dXA/Fa/5XtTCOKyPLLuMP6iw
         SSjkefH8ofgReFXJ+Lqnwac2pKNkw+kmvGPVQw/+M72tJszlPE2UHJbTB/hjHWXGSZ9z
         PGtmoSLB/96gCH4i9egvarDcpLQb76R26maQL1CuXaWpLhCHbellZVC9vFk0d7A2BGA4
         1XfXYhJP9ZvH1IePmVEOpmopNx0nm96AR6acIE5tscaT33amIrbTYcQPk/4jpbGTOQnv
         hbJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795950860; x=1796555660; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TV4C7XB3LNi4p7z1zIxCb2MeUti9wInUHmeOo6FpAFI=;
        b=ozalfGVVEN4cNGasTJ197ol50FgBDvEC26FiYss2DAMFFps+2YzMAuZesJVQ/rcd83
         S4G1137HbJiSQPTAUe3RwTyIYdojV36w4bt71elCgal8eINgRHlQT7+4JxuQm7jKe6vt
         bREYz5bM4xJRWa3Ymn8eYNeGz3l/mUsgFWpEmN78JwcynqWY0b00L2And3Ne0kpncz0t
         q20EXAq60GPzt7DPc6sZZud36mYTn5GhZvteQ1kE++fiuJLtl0nrn/SWNaUplRnB3r7Y
         V4MsTWVBgOOBQ4Cmvl5yVqHEv38Ws29plz1nL+TGK+hkc0ZJgSXdJp/OpYTNEGRdnQDQ
         /UNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795950860; x=1796555660;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TV4C7XB3LNi4p7z1zIxCb2MeUti9wInUHmeOo6FpAFI=;
        b=RjzQFgpzmVzhiuTV/AirH3ydwmS/e5Y+d61AIigEj4+lQw9U0PMneORBQBSoEFQUfd
         pFVbj1aEoPfUbL5Zzj3YJtP1vi/g8vdKWlr6gbs4lyUoM7XKycF6gHwYFxp0snJ4Y2i6
         0Ds/s9FZu+UpHxD3lw2kEpBRptb0zgahSwC/5U+hLJmQP4lIs4DKhSbdoxdCqcLAvvEm
         Qm61XnkWk4ZKt5PyfzdtSUZsoWOxdyqmJ3ZRusQBTE8bPgiB/Ei9YGkqjeSKHMUASDq/
         fXdANWbWYcoIVA25OmJqGnqkPdfDwavE0Znqdq/aJ/2Aei8c/hhhAI9Po8aDkx8G1ppZ
         LYOQ==
X-Forwarded-Encrypted: i=1; AL+hErFBf36FttJi8A8FLVjIPREj/sxbgv+zmuIcZn7NMnQgqdVeHzzqeykK3w8pBaAPvmHmOs0Zl5s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mSFQAX9p3PTcsS7sOS1hCKhJKjRZsJfjiFRsYD6Ot+M9EJH1n
	UXNN2UDCUgctWotha+Gf/a+tf3gDRNJI1lo/lWuYHemxuBgql0YPE3mzFg/PfiT4hCyWJNRBZq9
	j5GFoMKAyGu2poo7QAQqIGswQ4IM/p6E=
X-Gm-Gg: AZFdTZc50JWNNKK1E7A+acKxy94ajLw9rQL+WspTuo8fLWQ6BOth3aNTlW3kEjgemj3
	fEF7fctiWBv7rHLizzcEbv4rPTdCUBrWo8of5gBLlKwqmj2kK3eTuPvAIMX03wcBfTm0J79stQH
	d3Z9/PljblZk3nkfGodRpHsu3dcF4Q3z1d13cbRBb4Ftqtbn4GVBJ77g/mgPgBxm7WRBGlkzZhh
	boXH/jp6KhXZXFzjPsGVgx/+Ri3+hfo0jb4+/n8duz/nlY5F6ygFu9e+FUHzhrJP4sp5W0Zj9zN
	2edwjRFZB6SIsYFzy/GYpe6PR1JTlGpMSbtGe1RVfq6UVuMky5/mSgTOj1dCD+w4mH+q4Q5sSsO
	mD6VnEQI431yEW0BrMwmIMetcqTs1WcthyvStNftTq2E5++xlc2Sy4T0rPQwevJ4pNdik9wUQkk
	Kds+lc30Jl18v1PLQcnsUB1BIkJOtnQrXfw2y4hBUbStfo09FOQEIbMG/PXjAKZp4g1VBX/a4s
X-Received: by 2002:a05:6512:3b89:b0:5c3:3dfd:c4e8 with SMTP id
 2adb3069b0e04-5c33dfdc807mr2290862e87.2.1795950860276; Sun, 29 Nov 2026
 03:14:20 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127105347.72997-3-kerneljasonxing@gmail.com> <179586644541.3135.15029891543705593854@kernel.org>
In-Reply-To: <179586644541.3135.15029891543705593854@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sun, 29 Nov 2026 19:13:41 +0800
X-Gm-Features: Aa3M54oLFgXMEdynoHHlbejl34tkA8DSIILADboFP_RA3CPxZ99yrRk12zgJlr8
Message-ID: <CAL+tcoCoKJyD1zv2NBaECyuCjFpa+mSp_gzV1wF588cPfFpC-g@mail.gmail.com>
Subject: Re: [PATCH net v2 2/2] xsk: fill in header offsets for TX checksum offload
To: netdev-bot+sashiko@kernel.org
Cc: willemb@google.com, magnus.karlsson@intel.com, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, bjorn@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 7:47=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 3 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] This patch adds `skb_checksum_help()` calls in
>   `xsk_skb_sw_csum()` (net/xdp/xsk.c) that run even when=E2=80=A6
> - [Medium] When `pool->tx_sw_csum` is false, `xsk_skb_sw_csum()` now
>   checksums on the CPU every Ethernet CHECKSUM_PARTIAL frame it cannot=E2=
=80=A6
> - [Medium] `xsk_skb_sw_csum()` now sets skb->protocol, network_header and
>   transport_header from a frame fully controlled by user space.
> - [Medium] `xsk_skb_sw_csum()` now passes AF_XDP copy-mode
>   CHECKSUM_PARTIAL frames to protocol-aware or unit-constrained hardware=
=E2=80=A6
>
> --
>
> xsk: fill in header offsets for TX checksum offload
>
> This patch makes xsk_skb_sw_csum() parse the Ethernet and VLAN headers of
> CHECKSUM_PARTIAL AF_XDP copy-mode frames. It then sets skb->protocol and
> the network and transport headers so the checksum request can be offloade=
d
> to hardware. Frames whose L2 header can't be parsed, that aren't IPv4/IPv=
6,
> or whose csum_start leaves no room for an L3 header fall back to
> skb_checksum_help().
>
> > diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> > index 18cbd50047d80..3827d8e4b642a 100644
> > --- a/net/xdp/xsk.c
> > +++ b/net/xdp/xsk.c
>
> [ ... ]
>
> > @@ -1028,9 +1032,48 @@ static int xsk_skb_metadata(struct sk_buff *skb,=
 void *buffer,
> >
> >  static int xsk_skb_sw_csum(struct sk_buff *skb, struct xsk_buff_pool *=
pool)
> >  {
> > -     if (unlikely(pool->tx_sw_csum &&
> > -                  skb->ip_summed =3D=3D CHECKSUM_PARTIAL))
> > +     struct ethhdr eth_buf, *eth;
> > +     int nhoff =3D ETH_HLEN;
> > +     unsigned int l3_min;
> > +     __be16 proto;
> > +
> > +     if (unlikely(skb->ip_summed !=3D CHECKSUM_PARTIAL))
> > +             return 0;
> > +
> > +     if (unlikely(pool->tx_sw_csum))
> > +             return skb_checksum_help(skb);
> > +
> > +     if (unlikely(skb->dev->type !=3D ARPHRD_ETHER))
> > +             return 0;
> > +
> > +     eth =3D skb_header_pointer(skb, 0, sizeof(*eth), &eth_buf);
> > +     if (unlikely(!eth))
> > +             return skb_checksum_help(skb);
>
> [Severity: High]
> Can this fallback, and the other new skb_checksum_help() fallbacks below,
> break copy-mode transmit on IFF_TX_SKB_NO_LINEAR devices such as
> virtio_net?
>
> On those devices xsk_build_skb() goes through xsk_build_skb_zerocopy(),
> which only reserves headroom in the linear area:
>
> net/xdp/xsk.c:xsk_build_skb_zerocopy() {
>     ...
>                 skb =3D sock_alloc_send_skb(&xs->sk, hr, 1, &err);
>                 ...
>                 skb_reserve(skb, hr);
>     ...
> }
>
> That leaves skb_headlen() at 0. All of the payload sits in page frags
> attached with skb_fill_page_desc(), which doesn't set SKBFL_SHARED_FRAG.
> So skb_checksum_help() doesn't linearize, and it hits this check:
>
> net/core/dev.c:skb_checksum_help() {
>     ...
>         if (unlikely(offset >=3D skb_headlen(skb))) {
>                 DO_ONCE_LITE(skb_dump, KERN_ERR, skb, false);
>                 WARN_ONCE(true, "offset (%d) >=3D skb_headlen() (%u)\n",
>     ...
> }
>
> It then returns -EINVAL, so __xsk_generic_xmit() drops the frame and
> sendmsg() fails:
>
>                 err =3D xsk_skb_sw_csum(skb, xs->pool);
>                 if (unlikely(err)) {
>                         xsk_drop_skb(skb);
>                         goto out;
>                 }
>
> User space can reach every one of these fallbacks, because
> xsk_skb_metadata() only checks csum_start + csum_offset + 2 <=3D desc->le=
n.
> Any of these frames will do:
>
> - a frame shorter than ETH_HLEN
> - an unparsable VLAN stack
> - a non-IPv4/IPv6 ethertype
> - a csum_start below nhoff + 20 (IPv4) or nhoff + 40 (IPv6)
>
> Before this patch, these frames returned 0 here when tx_sw_csum was off.
> xp_assign_dev() also refuses tx_sw_csum on these devices, precisely so
> that skb_checksum_help() is never reached for them:
>
>         if (pool->tx_sw_csum && (netdev->priv_flags & IFF_TX_SKB_NO_LINEA=
R))
>                 return -EOPNOTSUPP;
>
> virtio_net advertises NETIF_F_HW_CSUM, so the device computed the
> checksum. With this patch the frame is dropped instead, and the user can
> trigger a WARN_ONCE plus skb_dump. On panic_on_warn systems that is a
> panic.
>
> The commit message says these frames "keep being checksummed in software
> exactly as before". Would returning 0 in the fallback cases work better?
> That would leave the decision to validate_xmit_skb() as it was before.

Right, Bjorn also flagged this.

>
> > +
> > +     proto =3D eth->h_proto;
> > +     if (eth_type_vlan(proto)) {
> > +             proto =3D __vlan_get_protocol(skb, proto, &nhoff);
> > +             if (unlikely(!proto))
> > +                     return skb_checksum_help(skb);
> > +     }
> > +
> > +     switch (proto) {
> > +     case htons(ETH_P_IP):
> > +             l3_min =3D sizeof(struct iphdr);
> > +             break;
> > +     case htons(ETH_P_IPV6):
> > +             l3_min =3D sizeof(struct ipv6hdr);
> > +             break;
> > +     default:
> >               return skb_checksum_help(skb);
>
> [Severity: Medium]
> Leaving the non-linear case aside, does this take checksum offload away
> from frames that were offloaded before this patch?
>
> Even with skb->protocol =3D=3D 0, a NETIF_F_HW_CSUM device still offloade=
d
> the frame:
>
> include/linux/netdevice.h:can_checksum_protocol() {
>     ...
>         if (features & NETIF_F_HW_CSUM) {
>                 /* Can checksum everything */
>                 return true;
>         }
>     ...
> }
>
> skb_csum_hwoffload_help() also returns 0 for NETIF_F_HW_CSUM. On
> virtio_net, veth and other HW_CSUM devices, non-IP or unparsable frames
> are now checksummed on the CPU instead.
>
> The policy also looks inconsistent. Non-ARPHRD_ETHER devices return 0
> and keep offload, but Ethernet devices with an unknown L3 type are forced
> into software.
>
> Documentation/networking/xsk-tx-metadata.rst says XDP_TXMD_FLAGS_CHECKSUM
> asks the device to compute the checksum. It describes CPU checksumming as
> the XDP_UMEM_TX_SW_CSUM option.
>
> For HW_CSUM devices the commit message doesn't match this behaviour
> either:
>
>   However skb->protocol stays 0, the offload never actually reaches
>   the hardware and checksum ends up being computed in software every time
>
> and:
>
>   ... cannot be described to the hardware, so it keeps being checksummed
>   in software exactly as before.
>
> Since this is tagged for stable, could the commit message describe the
> behaviour change accurately? Alternatively, could these fallbacks return
> 0 so the core path keeps making the decision?

Will return 0 here.

>
> > +     }
> > +
> > +     if (unlikely(skb_checksum_start_offset(skb) < nhoff + l3_min))
> > +             return skb_checksum_help(skb);
>
> [Severity: Medium]
> Is checking only the minimal L3 header size enough before handing the
> frame to protocol-aware driver checksum paths?
>
> xsk_skb_metadata() only guarantees csum_start + csum_offset + 2 <=3D
> desc->len. Nothing guarantees that a full L4 header exists at
> csum_start.
>
> Before this patch, harmonize_features() or ice_features_check() kept
> these frames away from the driver offload path. Now take ice E810, which
> has IP_CSUM|IPV6_CSUM but no HW_CSUM. ice_tx_csum() takes the L4 protocol
> from the user-controlled ip.v4->protocol, and for TCP it reads:
>
> drivers/net/ethernet/intel/ice/ice_txrx.c:ice_tx_csum() {
>     ...
>         case IPPROTO_TCP:
>                 /* enable checksum offloads */
>                 cmd |=3D ICE_TX_DESC_CMD_L4T_EOFT_TCP;
>                 l4_len =3D l4.tcp->doff;
>     ...
> }
>
> For example, take eth(14) + IPv4 with protocol=3DTCP, csum_start=3D34,
> csum_offset=3D6 and desc->len=3D42:
>
> - skb_csum_hwoffload_help() accepts it, since csum_offset 6 equals
>   offsetof(struct udphdr, check)
> - ice_features_check() accepts MACLEN 14 and IPLEN 20
>
> doff is then read at transport_header + 12, up to 5 bytes past
> skb->tail. The read stays inside the skb head allocation, but that memory
> is uninitialized and KMSAN would flag it.
>
> The value read is programmed into the descriptor's L4LEN field. Whether
> a bogus L4LEN can trigger NIC malicious driver detection or TX hangs
> hasn't been verified.
>
> AF_PACKET with vnet_hdr has a similar weakness, but this patch newly

yes

> exposes the AF_XDP path to it.
>
> Should this require a full TCP/UDP header past csum_start, consistent
> with csum_offset, before setting the transport header and skipping the
> software checksum?

Same here.

>
> > +
> > +     skb->protocol =3D eth->h_proto;
> > +     skb_set_network_header(skb, nhoff);
> > +     skb_set_transport_header(skb, skb_checksum_start_offset(skb));
>
> [Severity: Medium]
> Can the hardware end up writing the checksum somewhere other than the
> requested csum_start/csum_offset?
>
> Only the ethertype and csum_start >=3D nhoff + l3_min are checked here.
> Drivers, though, program these offsets in coarser units or take the L4
> type from the packet itself. Three cases on ice show this.
>
> First, the legacy path (E810) programs IPLEN in dwords:
>
>         l3_len =3D l4.hdr - ip.hdr;
>         offset |=3D (l3_len / 4) << ICE_TX_DESC_LEN_IPLEN_S;
>
> ice_features_check() only rejects odd or oversized lengths:
>
>         len =3D skb_network_header_len(skb);
>         if (len > ICE_TXD_IPLEN_MAX || len & 0x1)
>                 goto out_rm_features;
>
> An L3 length of 22 therefore becomes 5 dwords, and the L4 checksum starts
> 2 bytes before csum_start.
>
> Second, the L4 type comes from ip.v4->protocol or the IPv6 nexthdr, not
> from csum_offset. skb_csum_hwoffload_help() only requires csum_offset to
> be 16 or 6.
>
> With protocol=3DTCP and csum_offset=3D6, the device writes the TCP checks=
um
> at L4+16 rather than L4+6. With protocol=3DSCTP (csum_not_inet is 0), it
> writes a CRC32c at L4+8 rather than a 16-bit Internet checksum.
>
> Third, the GCS path (E830, HW_CSUM) uses:
>
>                 u16 csum_offset =3D skb->csum_offset / 2;
>
> That rounds an odd csum_offset down, so the result lands one byte early.
>
> Before this patch, skb_checksum_help() computed all of these at exactly
> csum_start/csum_offset. With this patch, other bytes of the transmitted
> frame get overwritten. So the commit message's "exactly as before" claim
> doesn't hold for these frames either.
>
> Would it make sense to add these checks, or else leave the decision to
> the core path?

I don't think we need to parse each section in the header to do the
strong check here.

Thanks,
Jason

>
> - IPv4 ihl * 4 (or the IPv6 header plus extension headers) equals
>   csum_start - nhoff
> - the L4 protocol is TCP or UDP with a matching csum_offset (16 or 6)
> - the offsets are even
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261127105347.72997-1-kerneljasonxing%40gmail.com
