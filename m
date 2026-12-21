Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797877816;
	b=ZFIdHJCFu06gDVSucOAYgPfamWKrfdASdwwnZmylirCNlG5NsmKPAbjSn/Q3k44EJgHd
	 8kyIIVx6XS41KhK5b9Ta1ur/TpS0m+B4S9yECciY9EDj9KWEwfHD937r82yyCB3px4ukl
	 9F9cl1b0184g2mpofQRNQlf7KSvZikyeSZg+Qav+cziqsm9CNTg9owbYsjIe2QCuedAsl
	 R5Ms7MxGX8K6KzidO/GZtmKFvBqmPPI/hj3wm41IfvHX665WPzGwU2FZjhA9gQI0IZV6f
	 G0hZtd31vbvLkujQ4Zg27CMwmKlNPLyOAn+TwohhOHBK/aj1M3TH7LgFVnhFA8BUHcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0msLphpJTsKobrcWWqa0V+T74s00W2Ws6uy6Ov8o9WM=;
	b=lyzoYHRnmsYXYp1IA8URrlA5lelXnnt0YHQG0q4MpDClhw+Nff7ahFNz0TX1kRP0kBkX
	 y1inwOaQjX0cLEwBcxMzNxf0KMtHn/bBmAE/4VGY9Ni9brH5ULhqvuWV65w3FOB68zjAs
	 egznorS6mRLw7NC20QsAuluz+UllJVhZl69zJDfXuMAVIz4LBPgwjmgPd+H5y76ektOlq
	 NrzK03PlLBgRVs9bBSC0xvZIKOG+TBzFT+CvwRCQIvcDgSETOH+bqtWkV1cfAwr36LLxr
	 ayd/bisSbkWViTLZfvCx5k+WOx+za16nW0o1aptu6gOGKNhKdNywi7lGTN/D/tv5A2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJbwtlFI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DA0606CB78
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 18:30:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90DA0606CB78
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJbwtlFI
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-681f48a0295so78909d50.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 10:30:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797877815; cv=none;
        d=google.com; s=arc-20260327;
        b=ZW2mfhcTtnpgZSFIawS4CuSuGQ5+Ut07AWnTBgPRIMaANVccpJfR3zjeM+J/VdC6d9
         C6KNA0C6ho5cXwKaYKGVHOJcRBPKBLtXSOFafIid/Vw/IaZ4/Eg2ZNBdnXeVtgiK+Nk+
         a87phOmybJCMUlDh9qTjGd43ze0TrD3ZKoNnUdRfApXD0h6m8AwmedsXsqUib+Ir1zZP
         ZyCCv/b9sjQbtpWZ6azt+WaJRznYgEKCRrrxo7LYn7OAhurhc4razHCVNr5j5WT3YhJS
         V9qJzyvrCFmwLu47Abtlf1w/xIEz28gP5lRz7dysg+lzvIPschEvx0YKxpx4zxZ2Q+dN
         umWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0msLphpJTsKobrcWWqa0V+T74s00W2Ws6uy6Ov8o9WM=;
        fh=cFYbIaptO4fnZ5T+QRcxbbsw7Ko84xWa7SaaJJvarPo=;
        b=hrwrpJ3PURuUW5d01w953JhO0R5fpoks4+nzwtC5KRvaNOK9tzxVZlCrwDI4nxR1Fv
         G8lLNGtIlrVSAD42Ny2bmT/M57HrPUH9AH66/quWgC2vZYeoEmAGmbI+R9gwGhXx+E4x
         8SW08A+v6gtsK2JixG5iVZiP1D4zohxCisOyBPoETmz33r7y+28P24z+7VcyW/CWELS8
         stOTyyLnun1Zb5PPMHYMZsPxjoqUDJe6x4u23tMm5pMzYLmirGXzgKuCfYZd5tLikLpD
         +R5IfyB/FhQE/9VumFsXEmtTuohUC1ou+gWBM1QziqWbgSTbx5eUbQsh5WHBoO/p5TmQ
         TChQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797877814; x=1798482614; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0msLphpJTsKobrcWWqa0V+T74s00W2Ws6uy6Ov8o9WM=;
        b=AJbwtlFIV2n6icjtkpQvdsysgKqVEbav8R5CFFvx2N1PRcKG7QpJE5Is//5g1uiGZR
         iP3qz+nN5OnYKEKp7e2UfUBTwqH4HsaOwrwhn2Wq8YCAO0Ew6ofJczd42ZL5uF7e024A
         +Xw2/z+eZGmHks3XRSGmlCZvudcGpJuWquGHFM6aJUAA+SwpeIzHQGHtKuvSA3atPxx+
         7ucxZoMp/+TgptaJNjgebY+w4WWUOen6DxgDpKMOGnH+fvMV4kicz9nxW5o62xZhGsFY
         7WxE5d8pCmuXE8mGk5iRAjXn1QgJsgtiSF/WeQysT+e4VSQQ1JYrYYgF4Z0H8cd2XRee
         Sw/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877815; x=1798482615;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0msLphpJTsKobrcWWqa0V+T74s00W2Ws6uy6Ov8o9WM=;
        b=VJfdRAplYW+qAFTFcMMJmIxRvWht8uSfRezlWm1WCorrD73eXWgJZ/GPWvYL7T0okG
         sZ8ZPonkoQ6IqBhmUmSMZ44mFymbXvp2EXkZkiybS4S72eLRoug8pGNbqnaFFq96njol
         yYoDiFC5MrH6EOU/RNhF52iSERerHlV7YtAUb8kSt2Kxxb8Jd0J3t99cDLGAoHN8d+vu
         o8XTbu4Mrb6UwMMsJFN9CdS88ukO4r8H4Lv2og5NExXbn4uWKSrfY1ERPjY9cVH1r0yL
         6p65omJx0fIPeDHPUh9QRrIeUsdGsqVlJ1+9kOdN26vyYktjezkcHqyglbmmuZwDlldP
         H1jg==
X-Forwarded-Encrypted: i=1; AL+hErHwFJC2jVW1QRxQYYMwI8ziBPAv09OhlHt6QpSd5sw0gltVflrBry2M7XR6E9/NMuI9pYiBEv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyS4qhwI1HZWredh4fxO/W/7CoIDfd1KnTacmmJ6ILIkCG+Ov1
	6nyHH0RmXlPGxxaMLEP6eLifvocm8eduJSDWX5vnYv/asrgtogTV0hMq7EANaDb33Lkgfjl/RxX
	dh4tf2OOg7DsBGx2YudFF8R7SEP0Kdec=
X-Gm-Gg: AZFdTZdeLq5M3tAKmGOiJG/niLbwt45gqlhv0Lt1gpBjxBxcOdKT2TUlf+3FnT+PPaU
	Q30aFW17gaDEBftgQW/glSw59AEgDwMqP9Yna3lbptUIvoyquTrtW4H0dSY6IZw2Yor2oaT/np2
	b5vCu+/hn+kzd6YpaqHCvEnX/s3nyaimEcWj9q1BL9ca2HNvBsXzdTKmvwKf+DBz3/xp4XYCQu8
	PQG4bUmQBbmOoJdWUy0vEtfFT509ANFPHQNQLkl2/l7xyZPV/cFHmbA7epadBwMoDvN+OkjlBiv
	axzf1WK9Zh2wwApQEdiIE2oMq0qEreM3akahFf9meZnHmcn5/r0VNVg2qJ2W3ofdRNyb7ZSdM8U
	vjfv1UgcCbYmxMpQtG1WEJr2AtLHxZ0L9ouw6GxuHwxjK4A7FTk25L6QkpnToCnzt8Uc5ZLwtXn
	1gd3Y7aW7vab+RxQ==
X-Received: by 2002:a05:690e:4850:b0:67d:a3f0:7d94 with SMTP id
 956f58d0204a3-681d9722494mr1446343d50.4.1797877814434; Mon, 21 Dec 2026
 10:30:14 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220132659.75794-4-bestswngs@gmail.com> <20261220163328.GC473753@shredder>
In-Reply-To: <20261220163328.GC473753@shredder>
From: Weiming Shi <bestswngs@gmail.com>
Date: Tue, 22 Dec 2026 02:29:38 +0800
X-Gm-Features: Aa3M54qiI4goEJGHWdql6qxH6aAjzK5MgpSoUGnwuSxV_xzMlqS3PHclTN7qSsk
Message-ID: <CANgPUi278xsDW=CaPGgeEz=NM4RaDumfg8XLCOr0Ft9SWFy7SQ@mail.gmail.com>
Subject: Re: [PATCH net] net: neighbour: reject invalid skb network offset
 before __skb_pull()
To: Ido Schimmel <idosch@nvidia.com>
Cc: razor@blackwall.org, daniel@iogearbox.net, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org, 
	co+388b6aaeaf83499b@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 12:33=E2=80=AFAM Ido Schimmel <idosch@nvidia.com> w=
rote:
>
> On Sun, Dec 20, 2026 at 05:27:02AM -0800, Weiming Shi wrote:
> > neigh_resolve_output() and neigh_connected_output() pass
> > skb_network_offset(skb), a signed int, directly to __skb_pull(), which
> > takes an unsigned int length. When LL_RESERVED_SPACE(dev) exceeds
> > U16_MAX (for example on a netkit device created with
> > IFLA_NETKIT_HEADROOM =3D 65535 under userns CAP_NET_ADMIN),
> > skb_reset_network_header() truncates the 16-bit skb->network_header
> > offset, leaving skb_network_offset(skb) negative (-65536). __skb_pull()
> > converts that to 0xffff0000 and moves skb->data ~4 GiB past skb->head
> > before dev_hard_header() writes the link-layer header out of bounds:
>
> It's a known problem:
>
> https://lore.kernel.org/netdev/20260804115240.GA1035024@shredder/
>
> IP tunnels were fixed by commit 6b222adeb934 ("net: cap advertised IP
> tunnel headroom") and netkit is what remains. Please limit
> IFLA_NETKIT_{HEAD,TAIL}ROOM in the netkit policy instead of adding
> checks to the data path. Daniel / Nik can probably come up with
> reasonable limits.
>
> The fix should then have:
>
> Fixes: b9ed315d3c4c ("netkit: Allow for configuring needed_{head,tail}roo=
m")
>
> >
> >   BUG: unable to handle page fault for address: ffffed1040930001
> >   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> >   RIP: 0010:eth_header (net/ethernet/eth.c:86)
> >   Call Trace:
> >    neigh_resolve_output (net/core/neighbour.c:1632)
> >    ip_finish_output2 (include/net/neighbour.h:554 net/ipv4/ip_output.c:=
236)
> >    ip_output (include/linux/netfilter.h:314 net/ipv4/ip_output.c:437)
> >    ip_send_skb (include/net/dst.h:471 net/ipv4/ip_output.c:131 net/ipv4=
/ip_output.c:1536)
> >    udp_send_skb (net/ipv4/udp.c:1212)
> >    udp_sendmsg (net/ipv4/udp.c:1494)
> >    __sys_sendto (net/socket.c:798 net/socket.c:816 net/socket.c:2281)
> >    __x64_sys_sendto (net/socket.c:2288 net/socket.c:2284)
> >    do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall=
_64.c:89)
> >    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> >   Kernel panic - not syncing: Fatal exception
> >
> > Validate that skb_network_header(skb) lies within the linear data regio=
n
> > before pulling in neigh_resolve_output() and neigh_connected_output(),
> > dropping malformed skbs with -EINVAL and SKB_DROP_REASON_NEIGH_HH_FILLF=
AIL
> > (device paths that allow oversized headroom need their own fixes). Foun=
d
> > with LLM-assisted review, reproduced on an unmodified kernel in QEMU, a=
nd
> > tested against IPv4/IPv6 reproducers and tools/testing/selftests/net
> > neighbour and FIB selftests.
> >
> > Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct sk=
buff")
> > Cc: stable@vger.kernel.org
> > Reported-by: <co+388b6aaeaf83499b@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> > ---
> >  net/core/neighbour.c | 18 ++++++++++++++++++
> >  1 file changed, 18 insertions(+)
> >
> > diff --git a/net/core/neighbour.c b/net/core/neighbour.c
> > index ae2db3912454..fe6e485f709c 100644
> > --- a/net/core/neighbour.c
> > +++ b/net/core/neighbour.c
> > @@ -1614,10 +1614,22 @@ static void neigh_hh_init(struct neighbour *n)
> >
> >  /* Slow and careful. */
> >
> > +static bool neigh_network_offset_valid(const struct sk_buff *skb)
> > +{
> > +     const unsigned char *nh =3D skb_network_header(skb);
> > +
> > +     return skb->data >=3D skb->head && nh >=3D skb->data &&
> > +            nh <=3D skb_end_pointer(skb) && skb->len >=3D skb->data_le=
n &&
> > +            (size_t)(nh - skb->data) <=3D skb_headlen(skb);
> > +}
> > +
> >  int neigh_resolve_output(struct neighbour *neigh, struct sk_buff *skb)
> >  {
> >       int rc =3D 0;
> >
> > +     if (unlikely(!neigh_network_offset_valid(skb)))
> > +             goto out_kfree_skb;
> > +
> >       if (!neigh_event_send(neigh, skb)) {
> >               int err;
> >               struct net_device *dev =3D neigh->dev;
> > @@ -1627,6 +1639,8 @@ int neigh_resolve_output(struct neighbour *neigh,=
 struct sk_buff *skb)
> >                       neigh_hh_init(neigh);
> >
> >               do {
> > +                     if (unlikely(!neigh_network_offset_valid(skb)))
> > +                             goto out_kfree_skb;
> >                       __skb_pull(skb, skb_network_offset(skb));
> >                       seq =3D read_seqbegin(&neigh->ha_lock);
> >                       err =3D dev_hard_header(skb, dev, ntohs(skb->prot=
ocol),
> > @@ -1655,6 +1669,10 @@ int neigh_connected_output(struct neighbour *nei=
gh, struct sk_buff *skb)
> >       int err;
> >
> >       do {
> > +             if (unlikely(!neigh_network_offset_valid(skb))) {
> > +                     err =3D -EINVAL;
> > +                     break;
> > +             }
> >               __skb_pull(skb, skb_network_offset(skb));
> >               seq =3D read_seqbegin(&neigh->ha_lock);
> >               err =3D dev_hard_header(skb, dev, ntohs(skb->protocol),
> >
> > base-commit: a970e67a3d506df5cde346100bfa6a81ff32ca72
> > --
> > 2.56.1
> >

Thanks Ido, I'll move the fix to netkit_policy in v2.

Daniel, Nik, does capping IFLA_NETKIT_{HEAD,TAIL}ROOM at 1024 (or 512 to
match IP tunnels) sound reasonable to you?

Thanks
