Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798445481;
	b=AHXidjsQLx/GnoDN+SubA78mzliuoWYd2XVxKj9pf1IaQuvmy4qJwfLCJjWrZMzjdrvI
	 6be80Pk7yd0iTzKq2czttnb6dKAbFXo6S3T2eScSN+SGMaBq/oh15NQun6DZaE7tFK7aM
	 nusKhCx8wAOdyv9IrLVtDxZ8+4f88hYDp3C/juBSUCB9oLOkfvm2GuULvHgxxNYJoW0/n
	 hJ3JTikwSf6cHLOlcOuqezb/h9b2aYAhSnD40xSR0Sy4CJFxF/JquLSsQOzgGKQuDaT+v
	 L7rxOQsNByGpEP/ynpzUZILmkeFi/gxlM5cX3P9NPMlTjlIdPUPfNf05VCsFg9gMwPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ww7SRX1so7DC9SKl2XJp/sVqbjJg0AhxeGCx82goGKI=;
	b=n4nmVX+07i+M3vVYOIaPiFRlZRT2f39AwmwCyUZ1ybZI9XpI30Ch8PzB45OHRpJao/5j
	 AqfCf24u2TUIq+r+iZaF77vvCZh35nqIzqNMyOZ1uyPtYVRV8z54zWyxIfdSNBievm/ah
	 OLta9b6jvCEQf4dblChC2OLwFMrG2kY9x3iDGSBk74zth+1IZsoLAAWsSCwKBKrH2xyi2
	 tO2ZQRT8GlZebCGMRtB0JMQF7Biq2Z7KXD+1FZ27+8bvQUYFgXkbsG3yTg8Qmf8ljSPwy
	 6LrzFz2atYdpFSUAsNLJvsiMuiKxAEo7t/x1bC9KsRgBWmS+h8hsPI5Nc4EtYGsNVcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UBfXM/oI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7477F606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 08:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7477F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBfXM/oI
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b91f27840cso15317757b3.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 00:11:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798445479; cv=none;
        d=google.com; s=arc-20260327;
        b=AUDxrwK87Ssnj6Z62nl/Ct9rS+xV2m9eYvNcqXQlF6ZCahRKVWPRdfJc8VmbQtjN2U
         ABKVbd3K9xLEis5bLh+puA1ox8nSkomhdG8XbRkMoVCmIkwGXljbdkCWm2bNhLD6iY1K
         oLVTiIHugpq9ew9N/mUxATlyL+mO4wEKA8uBlxwCzKD65LHITlYYl83oWqTmlygLse8T
         lBqweZQy5OGp1ByhvySVTOgmk5DjyKwF7pDtW6mpkH+6+/Es5qm2zw3KC9YTrUyo0ggh
         EaaSBGBI4xMqQ8FJ153idC1zaw2Je+e4xNMsVZrh5SL3+AUCruRQl67e9aMUXjQ723sC
         o0Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ww7SRX1so7DC9SKl2XJp/sVqbjJg0AhxeGCx82goGKI=;
        fh=7pUKu7L0d6HTjpPcmHUT+K6efsrGlCLPhAS6SyoZpYM=;
        b=SgtUw34irFzblqWU9VnSZTJV0OhuqaQwju+GxD6TOFT6RB21dNgmkGkitGBQ62s94R
         +BlemfNh4s4edlvKH3djyeort1TLOHvh7yktcl0pOMHGxv9LsrNAb/3KICQOE1ZwOZEv
         Qezij9Fpc4ocAiRlbykXR0pyiOXpHdUYHbB6CFrnrh9f/RT/beEqQa8dbk7DM/DRHW4H
         IfchH8Eky12vlBcygEOq0xYzsC3jGKAxnObgsxEuKY55LJNigEiRXTy/taJeNhd5+U90
         S9HIpTENdQQcn8+2so6ctbNpZF/P0hRuoRTzsq6ytT760XrNsJabdIdglGHFyiu8LhGj
         4poA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445479; x=1799050279; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ww7SRX1so7DC9SKl2XJp/sVqbjJg0AhxeGCx82goGKI=;
        b=UBfXM/oIu2+6NsbbkvuGO88JkLJalXq467Nv7rWidO6ahH+wcpN8ps4ETbT/jtvPpr
         v1gtTV1RyejibUgiHkK3Exze1gw2QitgubaPh4QBPPtVnNckdwK9HTooHPhXoIK/qOb2
         N0RBFq2ygH0wBLAm9Pjq7f/TXJgPAyOpSN/RmC7nkFXvLgWMYVbVxwkgKbnpkD85Q9s/
         0KDnHfCZFgWY/GPY/3gUh1No4dDYDH9j2qQaj/kF+tqOylILolZ30ij616Xu46RMzvPh
         2mk6UgfgCWH2zkH8+Ax6QH0MXN/YM3pFjj0LupB2lX+zZ0vKxSetriPwbsyhkHaX0FM4
         MNEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445479; x=1799050279;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ww7SRX1so7DC9SKl2XJp/sVqbjJg0AhxeGCx82goGKI=;
        b=wp1o9S03SYYCUdMgnBBmOFPO0yqnSvbK3t/+TGSw0KlSeEhRpttI8D+escQ9IbEfFv
         5r4AbQV4158V4DyGjz8Ok1f7njtgcBV4dQHL0gvyKPnfGWssuavbqTQjcVmMCDub6GQF
         YiF5Yray5Kzx8DFJLoG1O2OMrRBUgnTcpkvuDAQeHJ1fVzYzbzaxc3LtY0ieILYTerZL
         RgUsm41pDANKbr44/5o5s5B/SEoPjlFTnZURwKozaFEWOIEyUGJKGsE9uLc8Wyl9EifZ
         RhqHSMb7VD8PeYI43gsuJKe7cDKKRzXguYVlDryglBqPCjwdCrPnMT+/sClA822nwbtZ
         yEFg==
X-Forwarded-Encrypted: i=1; AL+hErEv3qgPF3lxVMu0NziKTs0jEyth5pjdgafKh+0t4eiECA4lMIn3Sk6qTivNMBveLQGC6Y1D6dg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqoCOZkzgbobACjNbm/3ucfBFlxEPW/luAAvB9d/q7Ci272FbU
	HEfULhdJ0jTHFCQMHtY1ufX6F/UoNlhhvlhnXXInr3c7hVKP5lIx4MUAvioBGaHj/H6obZ9vHYL
	oaTex7DcSZEtIGaLWo8LQ5WA0QgBxJYM=
X-Gm-Gg: AZFdTZd6PBOmhZpQ0gmQHs+QrzNgKFN70edh6TzzsHoXEiNIb6ZshpcuBqpkPj6IcRH
	n9v9Tr1XzbxVRxKYWyOC+VtgvxBTQsFYtLUvfr7chwK/2EDczXc1B+GWxnFwSuBMcxnfHcJ0/TE
	AdMITRB4WXyXMPQfdoqDy7Ue+bdBThsHsOEmgHIxzuqTieTcMF6ANjuIeHJ2afKXktnwCPRTOSk
	wqdjdXH1Hx3ZbKVxjJqRjztcwnTKi2n9SetqU3Mt2aft4myrkwWybC4W9Mud4DbLkEqR6iDpvDR
	S8Z0X9DVBZwzBchE+3xYTMXTZ6G6vy3SHmXkk59nVn9uUtYfSjH0GsS1yrntzQ3Et1Z5hz4A0QH
	6w2VLMV3HxSQ0tuNXrJPNz6R76lFB+PjQng0xgGbAEjuCE/gH+uy5ynyViSg=
X-Received: by 2002:a05:690c:304:b0:8b9:2178:efdb with SMTP id
 00721157ae682-8b9217931edmr55165487b3.43.1798445479464; Mon, 28 Dec 2026
 00:11:19 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219082030.725312-1-l1za0.sec@gmail.com> <179801484151.179043.13385521005262785384@kernel.org>
In-Reply-To: <179801484151.179043.13385521005262785384@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Mon, 28 Dec 2026 16:10:53 +0800
X-Gm-Features: Aa3M54qqHkH5q2EOk8u_4FGZ9_cJ3zYFIFZY715gjqgW8y5KARilOte4FSYrqUY
Message-ID: <CAAwbnpfZkcwQh0j+H+45g7V2b3EPTphpDU=_RjwKx+4wwaJ5_Q@mail.gmail.com>
Subject: Re: [PATCH] gve: free XSK buffer when DQO redirect fails
To: netdev-bot+sashiko@kernel.org
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
	john.fastabend@gmail.com, sdf@fomichev.me, jordanrhee@google.com, 
	nktgrg@google.com, kees@kernel.org, eddiephillips@google.com, 
	maolson@google.com, jeroendb@google.com, willemb@google.com, 
	pkaligineedi@google.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, l1zao@zju.edu.cn, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 4:34=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 (1) =C2=B7 Medium: 0 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The fix is incomplete, and its commit message gives a wrong
>   reason for leaving XDP_TX unchanged.
>
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but the patch's
>   premise, "A failed redirect leaves ownership of the XSK buffer with=E2=
=80=A6
>
> --
>
> gve: free XSK buffer when DQO redirect fails
>
> This patch frees the XSK buffer in gve_xsk_done_dqo() when
> xdp_do_redirect() fails on a DQO AF_XDP zero-copy queue. The goal is to
> stop leaking the UMEM frame. The XDP_TX error path is left as it is.
>
> > Keep XDP_TX error handling unchanged because it has separate ownership
> > and conversion failure cleanup.
>
> [Severity: High]
> Is the XDP_TX path really fine here? The conversion failure cleanup in
> gve_xdp_tx_dqo() only runs when xdp_convert_buff_to_frame() returns NULL:
>
> drivers/net/ethernet/google/gve/gve_rx_dqo.c:gve_xdp_tx_dqo() {
>         xdpf =3D xdp_convert_buff_to_frame(xdp);
>         if (unlikely(!xdpf)) {
>                 if (rx->xsk_pool)
>                         xsk_buff_free(xdp);
>                 return -ENOSPC;
>         }
>         ...
>         err =3D gve_xdp_xmit_one_dqo(priv, tx, xdpf);
>         spin_unlock(&tx->dqo_tx.xdp_lock);
>
>         return err;
> }
>
> In zero-copy mode the rxq memory model is MEM_TYPE_XSK_BUFF_POOL, so the
> conversion goes through xdp_convert_zc_to_xdp_frame(). That function:
>
>   - allocates a new page with dev_alloc_page()
>   - copies the packet into it
>   - sets mem_type to MEM_TYPE_PAGE_ORDER0
>   - calls xsk_buff_free(xdp) and returns the new xdpf
>
> After that, the caller owns the page.
>
> gve_xdp_xmit_one_dqo() can then fail without taking ownership of xdpf:
>
> drivers/net/ethernet/google/gve/gve_tx_dqo.c:gve_xdp_xmit_one_dqo() {
>         if (unlikely(!gve_has_tx_slots_available(tx, num_descs)))
>                 return -EBUSY;
>
>         pkt =3D gve_alloc_pending_packet(tx);
>         if (unlikely(!pkt))
>                 return -EBUSY;
>         ...
> err:
>         pkt->xdpf =3D NULL;
>         pkt->num_bufs =3D 0;
>         gve_free_pending_packet(tx, pkt);
>         return err;
> }
>
> On that error, gve_xsk_done_dqo() only increments xdp_tx_errors, and
> gve_rx_xsk_dqo() only calls gve_free_buf_state(). Nothing else keeps the
> xdpf pointer.
>
> Does this leak the page allocated by xdp_convert_zc_to_xdp_frame() on eve=
ry
> failed XDP_TX in zero-copy mode? One example is the XDP TX ring being ful=
l
> under load.
>
> The non-XSK path doesn't have this problem. There the xdpf lives inside
> the RX buffer, and gve_xdp_done_dqo() calls gve_free_buffer() on error.
>
> Could gve_xdp_tx_dqo() call xdp_return_frame(xdpf) when
> gve_xdp_xmit_one_dqo() fails and rx->xsk_pool is set? The commit message'=
s
> statement about XDP_TX would then need updating too.
>
> > diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net=
/ethernet/google/gve/gve_rx_dqo.c
> > index b4dbfb1ba39b0..349b42d60fc2d 100644
> > --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> > +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> > @@ -687,8 +687,10 @@ static void gve_xsk_done_dqo(struct gve_priv *priv=
, struct gve_rx_ring *rx,
> >                       goto err;
> >               break;
> >       case XDP_REDIRECT:
> > -             if (unlikely(xdp_do_redirect(priv->dev, xdp, xprog)))
> > +             if (unlikely(xdp_do_redirect(priv->dev, xdp, xprog))) {
> > +                     xsk_buff_free(xdp);
>
> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch. The
> commit message says "A failed redirect leaves ownership of the XSK buffer
> with the driver". Is that true for every redirect target?
>
> It is true for XSKMAP redirects and for conversion failure (-EOVERFLOW).
> For DEVMAP, DEVMAP_HASH and ifindex redirects, xdp_do_redirect() converts
> the buffer first:
>
> net/core/filter.c:xdp_do_redirect() {
>         ...
>         return __xdp_do_redirect_frame(ri, dev, xdp_convert_buff_to_frame=
(xdp),
>                                        xdp_prog);
> }
>
> For a ZC buffer, this conversion allocates a new page and already calls
> xsk_buff_free(xdp).
>
> __xdp_do_redirect_frame() can still fail after that, with -ENOENT, -EINVA=
L
> for a missing ifindex, or -EBADRQC. __xdp_enqueue() can also fail:
>
>   - -EOPNOTSUPP when the target lacks NETDEV_XDP_ACT_NDO_XMIT
>   - -ENETDOWN or -EMSGSIZE from xdp_ok_fwd_dev()
>
> The error label only traces and returns:
>
> net/core/filter.c:__xdp_do_redirect_frame() {
>         ...
> err:
>         _trace_xdp_redirect_map_err(dev, xdp_prog, fwd, map_type, map_id,=
 ri->tgt_index, err);
>         return err;
> }
>
> Can this leak the copied page on each failed non-XSKMAP redirect from a
> zero-copy queue? The driver never sees xdpf, so it has no way to free it.
>
> In that case, the new xsk_buff_free(xdp) here frees an xskb that was
> already freed. It does no harm only because xp_free() returns early:
>
> net/xdp/xsk_buff_pool.c:xp_free() {
>         if (!list_empty(&xskb->list_node))
>                 return;
>         ...
> }
>
> The core redirect error path seems to have been written for drivers whose
> xdpf lives inside their own RX buffer. It doesn't handle frames that the
> core allocated during ZC conversion.
>
> >                       goto err;
> > +             }
> >               break;
> >       }
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261219082030.725312-1-l1za0.sec%40gmail.com

Thanks for the review. Both findings are valid.

The XDP_TX path does leak the page returned by
xdp_convert_zc_to_xdp_frame() when gve_xdp_xmit_one_dqo() fails after a
successful conversion. v2 now has a separate gve patch that calls
xdp_return_frame() on that error path for zero-copy queues only.

The second issue is a pre-existing issue in the non-XSKMAP frame
redirect path. v2 adds a separate xdp patch: xdp_do_redirect() copies a
zero-copy buffer without releasing the XSK buffer, returns the copied
frame on error, and releases the XSK buffer only after the frame has
been redirected. A failed redirect therefore leaves the original XSK
buffer owned by the caller. xdp_convert_zc_to_xdp_frame() keeps its
existing release semantics for XDP_TX users.

The redirect patch's commit message has also been rewritten to drop the
claim that every failed redirect leaves the XSK buffer with the driver
and the XDP_TX ownership claim.

v2 is a three-patch series. It was built and exercised with a restricted
GVE/XSK runtime harness (no GVE PCI function or real AF_XDP socket);
details are in the cover letter.

pw-bot: cr
