Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269360;
	b=RDuPiL/OMP9cAjcgvx0Upts7eX3qD4wLN5nEhxWDJpyrzRvg/ZDYmLcEdkXT0dajmlCB
	 KLRhSRMa11U3yBxVyEo28LdOtzSeTLkHgLYtBzu0/pebovjeDlWZd8bvUz6PJB1SqgoAU
	 03ivX2bZ+ihXRajrq2Z/03FgHtCrmZjg2fb2WADwL2zVxPg8U6vWx+6rgKgwQb5ecZm3C
	 mtn4orGCISb9TdJKpiGtVw3Y+au9plQzis1i03z0vgxZhkJUQXHhUoBlmDVW5DX9ZiTdz
	 0uSyBGH9aE3xf7vggamrbKHm71WhhgqcOSv1P8djTdKYshA9hXnZbOCCqBFHgtEeH9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=l2ewSeDSR2ewxgQzZCBYAMzUEOozDwfbDs6P/OemqGY=;
	b=GH5Q9Un7aUi4+36Z1tAbJQ7ldiHjLlO+4r2e5Ub3//t6nc7pbUrNEifN0SaDNFt+uGiy
	 HuQAoqdkcbQ95xAE7ihQNlEbIL/iNKQVBOTb6zKJHxQcgByl6jk64fu48RjQNNd1trqnL
	 f9qFNZY2JbDIH5YsmC+vmwHahORnW/Zwf2WSdiE3IozLsQQVsnqnOsKSP4yfdyERAeKPP
	 trN/xOA6uFuy8thwHcmeb7afTMW5EfH+NQXIKbM4rpsrtsGmEiMkdoU6dqQ65HwHwSf7M
	 FcjGe4rzUyn9DuCLvKckH9IxIxuZJTPBQdihPwWCnIQ9n1iyKhCUgSVpJIxp3bSAfYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBlJKhku;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15571606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 17:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15571606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBlJKhku
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e647b688a3so174449b3a.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 09:29:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269359; cv=none;
        d=google.com; s=arc-20260327;
        b=McXyVeTk1YwErkrKmWyARsEgEuJkF3aXtOBPBE5PjatxCMcyjXZNPhSDSF9K/4Q5Ha
         DzNoWKiPL/LknUhwWdfI0rSOht9gcZU0fT8X69Sl9ynD5Jl025fAL0RExdpLUdrLszMy
         Hkcz1zW4ZXZdUs2+QzVFfvgdTKVg6SLu2d+wZzOSSjcYW47S1z196kpvnSyDoXN0mVId
         Sy+3s+fHqBFr7AlI/ON/zN/Zq2Hb/R0KwI0DNKVAsBg4JK8ohMYM5/LWCcSbSSczDFW9
         kucprrctCaNjbxwTkpktXJ28asAb7qBtGha7ysDhcrXq5mlkeypv6XqtLvOEP3+Hajtn
         Ci/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l2ewSeDSR2ewxgQzZCBYAMzUEOozDwfbDs6P/OemqGY=;
        fh=G7sxDUJoNhJJNujqiGOlczyEkHhbYy3a7OQRoDlrYdw=;
        b=TVrdncz21eDxt0x7RNpYo8jgWSRqo3B6N4mfIWSRDslxUW/L3qlPUiFKLM86Hvs0Wc
         TIncXvOeKHWAkkTI2l6y8NVMt9KibSIdRarUPqohema8Mwlch6ylX5JObfJoc2y/HajV
         ZrrmiD0xLwktZYTWr6i5PcqLGSEU/TjMo/t3DPGSmdNunEMRuBthC//rnrGhNufiH0Fu
         fX50Ap6ba7L4BvqmO8YXfHZyEISfHmVVuZD1xAzssZDjiYnxRqYgg4YNUbVuP3TNfYF9
         1R6uzmh9glZsqFVZPQ1hAEY+xI9FP3b1oj9M6K/lKYlM2BAbIIFzo7X3OB2d3VFcSWp8
         xnrQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269359; x=1797874159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l2ewSeDSR2ewxgQzZCBYAMzUEOozDwfbDs6P/OemqGY=;
        b=bBlJKhkud0b3IIxMeGmdCanItw9HsKnJFa2UEsvOx0HgyYUOH7AEGkeaZRU0aPYmp/
         W3lUSEn5nImCvKfBdsF091NxaehuIrjBB48NyGob8LgmulOclXLO09EmXu0h+ISGjO/h
         yXqrKD218TONsg5ad2sEcOZYdMBzbu8LmtZn0Xr1UKHCS+jQyESyd3pqhoJYsdvnMHyk
         KWOJcraILwXEsHVgMVn8VCidDRcZVViOk+uTjFrsuuKX7EuqVdId6vhxqOP8bjlQmo7T
         9/ItQR+oKh3NPLaKH24BPBR1DKq/h4Bg8RKKb10rRMSx/lZ4bbRNSlj/5B1iug86dJYJ
         RAwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269359; x=1797874159;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l2ewSeDSR2ewxgQzZCBYAMzUEOozDwfbDs6P/OemqGY=;
        b=vVa4JS7tyF2ehq66koV7K1mSzB9FKQIyoNGiPJgHZY4HWqbFdUb1HMRyJ/AI6oGNd/
         voQ7ZhSl1nP1gsigxgFhcz6IiaWfJaIVIwyzizy5QYirCZP+Scsq26fAecl4leH//Djj
         AkHaUZ7k4hRn45fdYKaWCGJUzRnzQ1ONRDwanZB9BwDSLBFxnCdplI2CuWb4YZ+wibht
         qiH2NsNUhr/JPf2sOcCf4YiocQyDwfVCojeIH20IYwt8R968gyKI10Hyich1keB4Z85m
         BO5LTmeTKAri21vnXUO7RTwfvw1ry+NwHZxT7Q0Cid04gK3j4FUp5wO0J04BL3OOxSEF
         EDYg==
X-Forwarded-Encrypted: i=1; AL+hErGz0lXxd7lR/kqyTqgwKG3+Wf3UDU3hluGzKZr99B06jyRQMTm72Rs8i4vE7eUvPHV+JnxG1AE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUufWGG1MJrpyUJVwv+TAzOrbrGpr7cAdmccIi3m1mF48hr3cB
	V00VVQ9QgmarLaBrJQXazknGQAUpCwe9ZURrmMnSeA1qa2HRxNLThkda8od0aQYJ+9HXobmBMGh
	LBkAsu5VjZFvWjNl/fqGl9y0bsTcRq1g=
X-Gm-Gg: AZFdTZfb+SC0QvUiAtojnxzfqhmS4up5jKbuWcsa+sPPsghn+XTE4cXgV5vKl7Z37pO
	OP+bIdS+MdLPkC/yNFt0SA0UDpvlCXBfhObeEgc1F5gnrriAS5sy9q+SgLO37B4x6nAjHLadr2n
	FCOR29Sm5OkLZs5iO77LLmAMc8QRfkEp3AZM4SengnV4Ev/o8XjT85dMzV3j6YYHNv3GXXkAt28
	axldWHEZTYEx4gYF+UKU47wDQrRLtxwlQn5anhkH/YCUw3GOb63dl9voy8cnkDNe8jtwmdBohTE
	G56Kl/+RQdIQpUP43iyJWcrhsXXGH6TC0jML9DmcwboBgk9F6f59/KPflijZpVIx9PAOmHOxQdz
	l5tXNL/LyKBqkjD3Xuv9bILGP7RTG9JZ42G5dgW5kLJ5Xiy9C/j3uQl1j1A==
X-Received: by 2002:a17:90b:1b0d:b0:3ac:3cdc:49c3 with SMTP id
 98e67ed59e1d1-3b92b48e9f6mr561678a91.21.1797269359181; Mon, 14 Dec 2026
 09:29:19 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210155502.270174-1-pierpaoloiannelli18@gmail.com> <179726568202.3136.2282152950229257696@kernel.org>
In-Reply-To: <179726568202.3136.2282152950229257696@kernel.org>
From: Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>
Date: Mon, 14 Dec 2026 18:29:06 +0100
X-Gm-Features: Aa3M54qp4b5jqaVlTMCmrD46hl0GUrMotXDuhmQejg30h1Fh_da8yY9ztiazOqo
Message-ID: <CAMUy8CRc3mGLiYRO5f14DsFkn54mGu6xASDx3kWF9BGr7eVUcg@mail.gmail.com>
Subject: Re: [PATCH net] octeontx2-pf: Do not add headroom to XSK buffers in
 the CN9K refill
To: netdev-bot+sashiko@kernel.org
Cc: sgoutham@marvell.com, gakula@marvell.com, rkannoth@marvell.com, 
	sbhatta@marvell.com, bbhushan2@marvell.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org, sumang@marvell.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Thanks for the detailed review.

On the identity assumption ( pool->xdp[--xdp_top] ): agreed that it is
pre-existing, not introduced here. The stack exists because the NPA
pool is LIFO ( otx2_pf.c:3299 : "NPA's pool is a stack"), and tracking
buffers that way is shared across otx2_rq_aura_pool_init(), CN9K and
CN10K. Replacing that driver-wide tracking with a  cqe->sg.seg_addr
lookup is a separate change; this patch is intentionally scoped to
removing the spurious  + OTX2_HEAD_ROOM  offset in the CN9K refill
path so it matches init and CN10K.

On the commit message: agreed that the pre-fix DMA window started 128
bytes deeper in the UMEM chunk and could run past the chunk end when
combined with UMEM headroom; this patch removes that 128-byte shift,
while bounding  lpb_sizem1  by the XSK frame size is a separate issue.

On the pre-existing issues on the same path: I agree they are real,
and they matter more than the offset this patch removes. This fix is
simple and self-contained, whereas the zero-copy verdict bugs
(uninitialised  xdp , missing copy on  XDP_PASS , unconverted frame on
 XDP_TX , and missing  xsk_buff_free()  on a failed  XDP_REDIRECT )
are more involved and belong in a dedicated 3-patch series. I have
that series ready and will send it next; like this one, it is not
tested on hardware, only by reading the code and with the userspace
model. If you would rather review everything together, I will repost
this patch and those three as one series of four.

Reachability: confirmed, and thank you for checking it.  otx2_probe()
advertises  NETDEV_XDP_ACT_XSK_ZEROCOPY  on every device and the CN9K
ops table routes refills to  otx2_refill_pool_ptrs , so CN9K can reach
the code this patch changes.

Thanks,
Pierpaolo

Il giorno lun 14 dic 2026 alle ore 17:28
<netdev-bot+sashiko@kernel.org> ha scritto:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 (1) =C2=B7 High: 1 (2) =C2=B7 Medium: 0 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The fix assumes the xdp_buff popped from the software stack
>   (`pool->xdp[--xdp_top]`, otx2_txrx.c:1518) is the buffer the NIX=E2=80=
=A6
> - [Low] The commit message understates what the CN9K bug did.
>
> Pre-existing issues:
> - [Critical] In otx2_xdp_rcv_pkt_handler() (otx2_txrx.c), `struct
>   xdp_buff xdp` is declared with no initializer (line 1505).
> - [High] Teardown frees stale XSK buffer slots.
> - [High] The NIX write window is not limited to the AF_XDP frame.
>
> --
>
> octeontx2-pf: Do not add headroom to XSK buffers in the CN9K refill
>
> When the RQ is backed by an xsk pool, this patch makes
> otx2_refill_pool_ptrs() push the raw XSK buffer address into the aura
> instead of bufptr + OTX2_HEAD_ROOM. This matches cn10k_refill_pool_ptrs()
> and otx2_rq_aura_pool_init(). The aim is for the CN9K zero-copy receive
> path to read packets from the address the hardware wrote to.
>
> > The zero-copy receive path ignores cqe->sg.seg_addr and uses xdp->data =
as
> > the start of the packet, so on CN9K every packet received after the fir=
st
> > refill is read 128 bytes before the address the hardware wrote to: the
> > program sees stale UMEM content at the front of the packet and data_end
> > cuts off the tail.
>
> [Severity: Low]
> Does this description leave out part of the pre-fix impact?
>
> Before this patch the NIX was handed xdp->data + 128. Separately,
> otx2_rq_init() tells the hardware each buffer holds DMA_BUFFER_LEN(rbsize=
)
> bytes, whatever the XSK frame size is:
>
> otx2_rq_init() {
>     ...
>         aq->rq.lpb_sizem1 =3D (DMA_BUFFER_LEN(pfvf->rbsize) / 8) - 1;
>     ...
> }
>
> Take a 2048-byte aligned chunk with any non-zero UMEM headroom. xdp->data
> is then at chunk + 384 or later, so the pre-fix write started at
> chunk + 512 or later.
>
> A full-size XDP frame is around 1530 bytes: MAX_XDP_MTU plus
> OTX2_ETH_HLEN, plus an 8-byte timestamp when enabled. So the device write
> could run past the end of the chunk into the next one.
>
> Jumbo MTUs don't trigger this, because otx2_xdp_setup() and
> otx2_change_mtu() cap the MTU at MAX_XDP_MTU while XDP is attached. The
> trigger is UMEM headroom.
>
> Could the commit message mention that the bug also caused device writes
> outside the UMEM chunk? It could also say that this patch reduces that
> overrun by 128 bytes rather than removing it. That would help stable
> triage.
>
> > diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c b/d=
rivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
> > index 90af9b9044aa0..e0eca3e9126dd 100644
> > --- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
> > +++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
> > @@ -442,7 +442,9 @@ int otx2_refill_pool_ptrs(void *dev, struct otx2_cq=
_queue *cq)
> >       while (cq->pool_ptrs) {
> >               if (otx2_alloc_buffer(pfvf, cq, &bufptr))
> >                       break;
> > -             otx2_aura_freeptr(pfvf, cq->cq_idx, bufptr + OTX2_HEAD_RO=
OM);
> > +             otx2_aura_freeptr(pfvf, cq->cq_idx,
> > +                               cq->rbpool->xsk_pool ? bufptr :
> > +                               bufptr + OTX2_HEAD_ROOM);
>
> [Severity: High]
> Does this fully fix packets being read from the wrong address? The ZC
> receive path still picks the buffer by popping the software stack, not
> by looking at cqe->sg.seg_addr:
>
> otx2_xdp_rcv_pkt_handler() {
>     ...
>         if (pool->xsk_pool) {
>                 xsk_buff =3D pool->xdp[--cq->rbpool->xdp_top];
>     ...
> }
>
> otx2_xsk_pool_alloc_buf() tracks buffers only by their position on the
> stack:
>
>         pool->xdp[pool->xdp_top++] =3D xdp;
>
> The two only stay in step if the hardware consumes aura pointers in
> exactly the order software pops them.
>
> otx2_napi_handler() handles the pend_cqe count that
> otx2_nix_cq_op_status() snapshotted, and only then refills:
>
>         if (rx_cq && rx_cq->pool_ptrs)
>                 filled_cnt =3D pfvf->hw_ops->refill_pool_ptrs(pfvf, rx_cq=
);
>
> Suppose a packet arrives after the snapshot but before the refill. With
> the same LIFO aura model the test harness uses:
>
>   software stack [A,B,C], aura [A,B,C]
>   pkt1: hardware takes C, NAPI pops C
>   pkt2 arrives after the snapshot: hardware takes B, aura is [A]
>   refill allocates D: software [A,B,D], aura [A,D]
>   next poll: pkt2's CQE pops D, but pkt2 was written into B
>
> D then delivers stale UMEM content to the socket. Its DMA address is
> still posted in the aura, so the NIC can later write into a frame that
> userspace owns. If userspace reposts D through the fill ring, can it end
> up in the aura twice?
>
> Would looking up the xdp_buff from cqe->sg.seg_addr be more robust here?
> After this patch this applies to CN9K as well as CN10K.
>
> [Severity: High]
> This isn't a bug introduced by this patch. Now that CN9K also hands the
> hardware xdp->data directly, is the NIX write window bounded by the XSK
> frame size on either chip?
>
> otx2_rq_init() programs:
>
>         aq->rq.lpb_sizem1 =3D (DMA_BUFFER_LEN(pfvf->rbsize) / 8) - 1;
>
> otx2_get_rbuf_size() returns either ALIGN(rbuf_size, 2048) or
> rx-buf-len + 128. So the hardware assumes at least 1920 bytes per buffer,
> and xsk_pool_get_rx_frame_size() is never consulted.
>
> otx2_xsk_pool_alloc_buf() also rounds the start address up by as much as
> 127 bytes:
>
>         *dma =3D OTX2_DATA_ALIGN(xsk_buff_xdp_get_dma(xdp));
>
> xdp_umem_reg() allows UMEM headroom up to roughly 1344 bytes for
> 2048-byte chunks. With a headroom of 300, xdp->data lands at chunk + 640,
> which leaves 1408 bytes. A full-size XDP frame is around 1530 bytes.
>
> Can the NIC then DMA past the end of the chunk into the next chunk, or
> past the end of the page or the UMEM? Without an IOMMU that would land in
> an unrelated physical page.
>
> The ZC path also doesn't clamp data_end to the frame:
>
>         xsk_buff->data_end =3D xsk_buff->data + cqe->sg.seg_size;
>
> Could a BPF program then access memory up to data_end beyond the frame,
> possibly past the end of the UMEM vmap?
>
> [Severity: Critical]
> This is a pre-existing issue on the same ZC receive path. The XSK branch
> of otx2_xdp_rcv_pkt_handler() never initializes the local xdp:
>
>         struct xdp_buff xdp, *xsk_buff =3D NULL;
>         ...
>         if (pool->xsk_pool) {
>                 xsk_buff =3D pool->xdp[--cq->rbpool->xdp_top];
>                 ...
>                 act =3D bpf_prog_run_xdp(prog, xsk_buff);
>                 goto handle_xdp_verdict;
>         }
>
> The verdict code then uses xdp instead of xsk_buff:
>
>         case XDP_PASS:
>                 *metasize =3D xdp.data - xdp.data_meta;
>                 break;
>         case XDP_TX:
>                 ...
>                 xdpf =3D xdp_convert_buff_to_frame(&xdp);
>
> For XDP_TX, xdp_convert_buff_to_frame() dereferences xdp.rxq and writes
> an xdp_frame at xdp.data_hard_start. Both are uninitialized stack. Can
> this oops, or write to arbitrary kernel memory?
>
> XDP_PASS returns false, and so does a failed xdp_do_redirect() on
> xsk_buff. In both cases otx2_rcv_pkt_handler() goes on to build an skb
> from the UMEM page:
>
>   - otx2_skb_add_frag() calls skb_add_rx_frag() on that page without
>     get_page().
>   - The skb is marked for recycle.
>   - skb_metadata_set() gets the garbage metasize.
>
> The UMEM page isn't a page_pool page, so freeing the skb drops a page
> reference the driver never took. Can repeated XDP_PASS packets underflow
> the refcount of a pinned user page and free it while it is still mapped?
>
> The popped xsk_buff is also never freed or returned, so the UMEM frame
> appears to leak.
>
> XDP_PASS is the usual fallback in AF_XDP programs, for example
> bpf_redirect_map(&xsks_map, idx, XDP_PASS). So once a ZC socket is bound,
> ordinary remote traffic looks able to reach this.
>
> [Severity: High]
> This is also a pre-existing issue. Can teardown free XSK buffers that the
> driver no longer owns? The receive path pops a buffer without clearing
> its slot:
>
>         xsk_buff =3D pool->xdp[--cq->rbpool->xdp_top];
>
> otx2_free_aura_ptr() then frees every non-NULL slot up to xdp_cnt:
>
>         for (idx =3D 0 ; idx < pool->xdp_cnt; idx++) {
>                 if (!pool->xdp[idx])
>                         continue;
>
>                 xsk_buff_free(pool->xdp[idx]);
>         }
>
> Slots above xdp_top still point at buffers that were already redirected
> to the AF_XDP socket, or already freed. For a redirected buffer,
> xp_free() puts it back on pool->free_list.
>
> The XSK pool stays bound across ifdown/ifup, ethtool -G/-L and MTU
> changes. That gives this sequence:
>
>   otx2_stop()->otx2_free_hw_resources()->otx2_free_aura_ptr()
>   otx2_open()->otx2_rq_aura_pool_init()->xsk_buff_alloc()
>
> which can hand a user-owned chunk back to the NIC. Could the NIC then DMA
> into a frame that userspace is still reading? And if userspace also
> reposts that frame through the fill ring, could it be posted twice?
>
> In unaligned mode the same head might also be handed out twice. Releasing
> it twice could then push free_heads_cnt past the end of free_heads.
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261210155502.270174-1-pierpaoloiannelli18%40gmail.com
