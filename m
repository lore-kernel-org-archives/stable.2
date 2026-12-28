Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798480587;
	b=gQwi9ElocLeB7kvSaQ5UA8PuaHRWC5clJWaDcEUWcrNEvlKOao9faQGC5ht7tgNQJb8+
	 fnm6Lj3WxSl7sfJnAeoFQJDOGEgu4wgtpJfDRZ4zPJF8SJ0WN//LI1R+58UcHZRdUAt6u
	 Vt4PVOWIBWOVeqqKYC4/QgYJ0BCKDKCSUpASyS0dWpZIRQKNZyFfuvr/ceJQhHhv17Gt9
	 nOg/vNUhoDnIbW6YCzctkBCDhWfyUfOnujFVi4zqBNnKN9Lgzdaxo0gnhBTd/oRQkrasv
	 CEUiXV3NCEitvqgSVZsrgr2qQk/4S6Tr0wNcxyoxu/ETTD6tLsr0GhTue8IjKirbsIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b4j8c7sjaEPjlSUnQsQr6P2FBfnaGn9WtwLq084acQA=;
	b=rBSXRXvnhb/d7Wgp1xm0M/NDwEvbRoZXP/0rzWE3BbwALLBvcUBP3M9XqVRbM6EVT77c
	 SaemK0mIPMLKSxqbfcEJb1ZXM+CuVg61lHeIpTfbPMlL/UgeEmUeRNAykLh44i9Uy1P76
	 vHgBjnghzeMauAujldNKVTjiiUIVVQuBzmnm3klTsbLuoFa2E8izWnury6cCbayAbynjM
	 W/nRX3Q6lnogGapMOOn8IlmGZiCPsiXoVCx+EhM2IS3MhUxksNOLPxEnlMXpW3MfUnDaL
	 mjvZkdXezCIknZ8FavcG/AktABo2xRqZIMgQpM2ptVBEq0aGnR1OFeFLCLCsnHd6ggw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqSbiTGU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9FCC606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9FCC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqSbiTGU
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b7ccbd5fb2so46521477b3.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:56:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798480586; cv=none;
        d=google.com; s=arc-20260327;
        b=OWmug4wIVupxDw+ggUaZ0artO/sAk5hnDthXQEQXcUlk3P+9jBC2r9sD2OrencIqCm
         gwc/aiVjVo8MmGb0EFd8wcwZFjvM5byCIZviDSI9MvI8tHUq8od/MsKdTNBFt87jvLR6
         HdlPo6fl5ZbVcuQtaHDmnrY0NFXw9ypW8GLaA+1r1ba4YP8XbnXu45DG9AuESKS5XVMX
         oS//aHRM/SrHZtkhn9I2xn25SioNEpQasT0q6fhJ9kXlwDvvD68FuXWakSn640K10trV
         wkPOTNlIRr7Tb1BDv5sJ0pGhiOUap9tuB8W3Ql3cRBlHaNcYSIK9qEGw64m4DjRW0Llg
         Uu6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b4j8c7sjaEPjlSUnQsQr6P2FBfnaGn9WtwLq084acQA=;
        fh=YMgAh7JESYTfDKwiHp8luTkBSMUa59tTTl7R5S7KdtE=;
        b=P0sfAXTbKVArvfPfHbojspd89Yw2B6sZuB1UbvOkaFlFP/sE3ThssXvYc1Ypgn4YU9
         RjSuwvyObhjS/DAvcCaEjg5Fv2b/p6hQysa7Pty/2NL6gW7g5fL4j2QYa4pYN2VfmHgb
         V57xk9apeenkC1rIOYAkA9IWB5qYW//wdcN7ddqit/Z8wYaRYGz++oX2C1aruB+2gTi2
         yhms4m6GEl1vWdYosi2zAnENlitbl1xJ5Tcf6xnNBwLlx0ht5E/l/Dx6Ibe/wNKh0x9u
         yR+Zpoj0I7KWS5URePp422uU5gZfUeo5Lxel1AgtJiKdJIPUeiNU+BQQG7RZ6LIP527N
         sYdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798480586; x=1799085386; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b4j8c7sjaEPjlSUnQsQr6P2FBfnaGn9WtwLq084acQA=;
        b=ZqSbiTGUm9wziNjveUPkcpB0CQpPFY4RcdMkalS+AvQqLVD73Ru5WvXbjUWjUTx8Zt
         2YCDUEvy3laXtTEXA4mpL2GS7vNDYE3w6xoLG3h2UpUYBCiPjQsxQ0DMfv/0zWRf4oTk
         6JjhwjAdBpbTMJ5nsyoI9xBEU2Jf4aAK4SbyPCVWbWnYZ7uEi44yu4/DY2rMjG8mnxIn
         oB5JwoEwocS+OJi8+/jNf8/dNmWQnD4idVnCfTbWnA9uBRK9t3RF98ZNQ0ySOPhNEL/J
         DgtsXm0uOMMo7MkdOnH3gdDrHs+7qMfH1bLXuBvC9t4TPh2tJKeKmc1W6vmOMRM/hF8l
         +xPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480586; x=1799085386;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b4j8c7sjaEPjlSUnQsQr6P2FBfnaGn9WtwLq084acQA=;
        b=yl2QawB535Zmae0EFIeBiABbUkH/xqWJMWqyW1FNSynMa2TZOjS9LAaYPdcnJZBYS2
         RHnVNGSQ8346gFB+3yi69OEiQArLM4hgrbgcRLl9lEPATxjgCfltYVlagPIDtnHt0z2n
         jHJ/4C1ayeyraEmOJ5KgkzrPPcrgvAo6gOFIiqFYqkqWgTtj3rlKa5w/DtEAs5+zaZq4
         4IM5na1bHXM/Q7S89lHy67xsFCBgx3e3jOBZdtDfPVRGOsV7VMNXlZCW0BfccuU2bJyC
         uXIXOvzWcO6bkqX0qwdywLikAQh/wIT2ggMulfF0yBzqXk3ebHwuE9Hht4xVu5FP6ko2
         iPwA==
X-Forwarded-Encrypted: i=1; AL+hErFlAxJSsgydY6aFMoSh46ALAw4fBoCsAwGE+2H0qcesFF05ECGWrP6U8EsvUJcdsm01ITQN5YU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg1+xRsyCUv+VYmo5ZFxcyWdS9PmEycb7jq/FchFTtNri28ANZ
	fjPip2sHKIa/SaWGBejbA/hk+6mQuIigzK9teqvxgL0tzOoIuK57dGZeDYikDjGMH8jf8JXJ/IG
	Z1WYDgmAX1AFtwZvwnsDn4CejSUZ5oNs=
X-Gm-Gg: AZFdTZeupy+R5aNY78htqtik5uhEA2j8ZsNHtF855zNXEcOy8fZF9r6LeUui6NI1nTs
	mTFv2B5+B/a5Vetck3ifsiN0StVsDzViQ2hguB8av/Rg5zFF2ZJ/f0KezzMt5Qt6ZpWt7TnQaJD
	6LX/7j8PTPGxUxF95wHAEVqEFHXWI2l8y1wsoFsrHUV4Fy6bNG/7CuHSjrMwhycFsPWjN9v4B4C
	9U1gfnxpOJcuvQng647QKDjZizwLg8DFpLjwXj8HHmFpRTG5EPqXSimHYMbZT9AxMef0V8T5wRC
	lsxklhqfVtUOyxbfAQWsmRRUvnPNwAQiouvlzZFpkbv4kcuFKPAvxVssLGm/Z2sJLCR3Rw1dvkb
	mjJk4/cUmQS8kG1zaL6U25t3Qj3xc5CJDwAIA34U/GxLEuNdA2ZGKbAoVTGVDf1yA6iwJnZoUFb
	0rjfBdGrhl2SrzbbE=
X-Received: by 2002:a05:690c:6e83:b0:8b8:f063:b9ef with SMTP id
 00721157ae682-8b919297de3mr69815217b3.47.1798480585689; Mon, 28 Dec 2026
 09:56:25 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223191903.2113888-3-bestswngs@gmail.com> <179840003731.179043.10983153048550509504@kernel.org>
In-Reply-To: <179840003731.179043.10983153048550509504@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Tue, 29 Dec 2026 01:55:49 +0800
X-Gm-Features: Aa3M54obTZe3qZYTcxSjVbDKwMC7Wxf2FDV799WG3D4D9rS23Kul4pTDoxgfZI8
Message-ID: <CANgPUi2CvvEib2fe87hJ9otRT0FvE3Zd2jeQWLGYL3LC+c=cow@mail.gmail.com>
Subject: Re: [PATCH net v2] net: mpls: keep transport offsets valid across
 label changes
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, co+b3e1928dd33a1bd6@bugs.sh, xmei5@asu.edu, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 3:33=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 2 =C2=B7 Medium: 2 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The patch rejects encapsulated GSO skbs in skb_mpls_pop() and
>   mpls_forward() because "simultaneous tunnel and MPLS GSO is=E2=80=A6
> - [High] The new skb->encapsulation && skb_is_gso(skb) check also matches
>   ordinary, non-tunnelled MPLS GSO skbs, so valid packets are dropped.
> - [Medium] The patch claims to "keep transport offsets valid", but
>   skb_mpls_push(), skb_mpls_pop() and mpls_forward() set a stale=E2=80=A6
> - [Medium] The patch moves a stale transport_header up to network_header
>   without ensuring that a TCP header is linear there.
>
> --
>
> net: mpls: keep transport offsets valid across label changes
>
> This commit moves a transport_header that sits at or before the network
> header along with network_header in skb_mpls_push(), skb_mpls_pop() and
> mpls_forward(). It also refreshes mac_len in skb_mpls_pop() and rejects
> encapsulated GSO skbs in skb_mpls_pop() and mpls_forward().
>
> > diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> > index 5562950060c80..82f861f064cb2 100644
> > --- a/net/core/skbuff.c
> > +++ b/net/core/skbuff.c
>
> [ ... ]
>
> > @@ -7162,6 +7167,10 @@ int skb_mpls_pop(struct sk_buff *skb, __be16 nex=
t_proto, int mac_len,
> >       if (unlikely(!eth_p_mpls(skb->protocol)))
> >               return 0;
> >
> > +     /* Networking stack does not allow simultaneous Tunnel and MPLS G=
SO. */
> > +     if (unlikely(skb->encapsulation && skb_is_gso(skb)))
> > +             return -EINVAL;
> > +
>
> [Severity: High]
> Can this check in skb_mpls_pop() also match plain MPLS GSO skbs that were
> never tunnelled, and drop valid packets?
>
> The GSO unwind helper sets the encapsulation bit unconditionally:
>
> include/net/gso.h:skb_gso_error_unwind() {
>         skb->protocol =3D protocol;
>         skb->encapsulation =3D 1;
>     ...
> }
>
> and mpls_gso_segment() calls it for a successful NULL return as well as f=
or
> errors:
>
> net/mpls/mpls_gso.c:mpls_gso_segment() {
>     ...
>         segs =3D skb_mac_gso_segment(skb, mpls_features);
>         if (IS_ERR_OR_NULL(segs)) {
>                 skb_gso_error_unwind(skb, mpls_protocol, mpls_hlen, mac_o=
ffset,
>                                      mac_len);
>     ...
> }
>
> tcp_gso_segment() returns NULL when it only has to validate an SKB_GSO_DO=
DGY
> skb that the device can otherwise handle. For a TCP GSO skb from tap or
> virtio_net that gets a label pushed and is sent out a veth or netkit devi=
ce,
> the sequence looks like this:
>
> validate_xmit_skb()
>   __skb_gso_segment()
>     mpls_gso_segment()
>       tcp_gso_segment() returns NULL
>       skb_gso_error_unwind() sets skb->encapsulation =3D 1
>   the original skb is transmitted, still MPLS and still GSO
>
> peer device:
>   tcf_mpls_act()
>     skb_mpls_pop() returns -EINVAL
>   the action returns TC_ACT_SHOT
>
> Before this patch, skb_mpls_pop() accepted these skbs. The OVS pop_mpls()
> path reaches the same check, and mpls_forward() has the same condition.
>
> Would it be better to test the tunnel gso_type bits here, or to have
> skb_gso_error_unwind() restore the original encapsulation value?
>
> >       err =3D skb_ensure_writable(skb, mac_len + MPLS_HLEN);
> >       if (unlikely(err))
> >               return err;
> > @@ -7173,6 +7182,10 @@ int skb_mpls_pop(struct sk_buff *skb, __be16 nex=
t_proto, int mac_len,
> >       __skb_pull(skb, MPLS_HLEN);
> >       skb_reset_mac_header(skb);
> >       skb_set_network_header(skb, mac_len);
> > +     if (skb_transport_header_was_set(skb) &&
> > +         skb->transport_header <=3D skb->network_header)
> > +             skb->transport_header =3D skb->network_header;
>
> [Severity: Medium]
> The subject says this keeps transport offsets valid, but is the result a
> valid L4 offset?
>
> After this assignment in skb_mpls_pop(), transport_header points at the n=
ext
> label or at the IP header. The same assignment in skb_mpls_push() and
> mpls_forward() also leaves it on a label or an IP header.
>
> This stops the unsigned underflow, but for a non-encapsulated GSO skb wit=
h a
> stale transport_header, the two consumers named in the commit message sti=
ll
> seem to compute wrong lengths.
>
> In net/core/gso.c, skb_gso_network_seglen() now counts zero bytes of L3
> header:
>
>         unsigned int hdr_len =3D skb_transport_header(skb) -
>                                skb_network_header(skb);
>
>         return hdr_len + skb_gso_transport_seglen(skb);
>
> so when mpls_forward() calls mpls_pkt_too_big() on a GSO skb larger than =
the
> mtu, the segment size is underestimated by the length of the IP header.
>
> In net/core/dev.c, qdisc_pkt_len_segs_init() only rejects a negative offs=
et
> for TCP GSO:
>
>         if ((int)hdr_len < 0 ||
>             !pskb_may_pull(skb, hdr_len + sizeof(struct tcphdr)))
>                 return SKB_DROP_REASON_SKB_BAD_GSO;
>
>         th =3D (const struct tcphdr *)(skb->data + hdr_len);
>         tlen =3D __tcp_hdrlen(th);
>
> With transport_header on an IPv4 header, doff is taken from the first oct=
et
> of the source address. A 10.x source gives a length of 0 and a drop, whil=
e a
> 192.x source gives a 48 byte TCP header. skb_gso_transport_seglen() reads
> doff from the same place through tcp_hdrlen().
>
> Should the real L4 offset be recovered for these skbs, or could the commi=
t
> message at least describe this limitation?
>
> > +     skb_reset_mac_len(skb);
> >
> >       if (ethernet && mac_len >=3D ETH_HLEN) {
> >               struct ethhdr *hdr;
> > diff --git a/net/mpls/af_mpls.c b/net/mpls/af_mpls.c
> > index e2e5da8d757b8..7ea37016a3e11 100644
> > --- a/net/mpls/af_mpls.c
> > +++ b/net/mpls/af_mpls.c
> > @@ -400,6 +400,9 @@ static int mpls_forward(struct sk_buff *skb, struct=
 net_device *dev,
> >       if (skb->pkt_type !=3D PACKET_HOST)
> >               goto err;
> >
> > +     if (unlikely(skb->encapsulation && skb_is_gso(skb)))
> > +             goto err;
> > +
>
> [Severity: High]
> Does mpls_xmit() in net/mpls/mpls_iptunnel.c need handling for encapsulat=
ed
> GSO skbs as well?
>
> It is the lwtunnel MPLS push path. It has no check for
> skb->encapsulation && skb_is_gso(skb), and it overwrites the inner metada=
ta
> that the tunnel set up:
>
> net/mpls/mpls_iptunnel.c:mpls_xmit() {
>     ...
>         skb_set_inner_protocol(skb, skb->protocol);
>         skb_reset_inner_network_header(skb);
>
>         skb_push(skb, new_header_size);
>     ...
> }
>
> If the route to a VXLAN remote uses encap mpls, a TCP GSO skb gets there
> through:
>
> iptunnel_handle_offloads() sets skb->encapsulation =3D 1
> ip_finish_output2()
>   lwtunnel_xmit()
>     mpls_xmit()
>
> When the output device's mpls_features lack UDP tunnel GSO, as on veth,
> netkit or mlx5, software segmentation then runs:
>
> mpls_gso_segment()
>   inet_gso_segment()
>     skb_udp_tunnel_segment()
>       __skb_udp_tunnel_segment()
>
> That last function pulls to the inner mac header and does:
>
>         skb->mac_len =3D skb_inner_network_offset(skb);
>
> inner_network_header now refers to the outer IP header, so for VXLAN over
> IPv4 the offset is -36, which is stored in the u16 mac_len as 65500.
> skb_mac_gso_segment() then uses that as its pull depth, segmentation retu=
rns
> -EINVAL for skbs shorter than that, and validate_xmit_skb() drops the pac=
ket.
>
> mpls_xmit() isn't touched by this patch, but commit 48d2ab609b6b from the
> Fixes: tags is the one that added these assignments there. The commit mes=
sage
> doesn't mention this path.
>
> The segmentation failure was only confirmed for UDP tunnels. ipip skbs, f=
or
> example from ipip_tunnel_xmit(), don't use the overwritten fields in the =
same
> way and may still segment correctly, so a plain rejection in mpls_xmit()
> could regress them.
>
> Would segmenting before the label push be an option here?
>
> >       if ((skb =3D skb_share_check(skb, GFP_ATOMIC)) =3D=3D NULL)
> >               goto err;
> >
> > @@ -425,6 +428,9 @@ static int mpls_forward(struct sk_buff *skb, struct=
 net_device *dev,
> >       /* Pop the label */
> >       skb_pull(skb, sizeof(*hdr));
> >       skb_reset_network_header(skb);
> > +     if (skb_transport_header_was_set(skb) &&
> > +         skb->transport_header <=3D skb->network_header)
> > +             skb->transport_header =3D skb->network_header;
>
> [Severity: Medium]
> Can moving transport_header forward here in mpls_forward() cause a read p=
ast
> the linear data?
>
> Only the 4 byte label has been pulled at this point. For a non-encapsulat=
ed
> TCP GSO skb with skb->len > mtu, the MTU check that follows reads doff at
> transport_header + 12 without a length check:
>
> mpls_pkt_too_big()
>   skb_gso_validate_network_len()
>     skb_gso_network_seglen()
>       skb_gso_transport_seglen()
>         thlen =3D tcp_hdrlen(skb);
>
> As an example, take a tap user sending an MPLS frame larger than a page w=
ith
> a virtio_net_hdr using gso_type TCPV4, NEEDS_CSUM, hdr_len 40 and
> csum_start 20. That guarantees 40 linear bytes, and the label stack start=
s at
> offset 14.
>
> If act_mpls pops three labels and mpls_forward() pops a fourth,
> network_header is at offset 30. skb_mpls_pop() only ensures
> mac_len + MPLS_HLEN bytes for each pop, so nothing extends the linear are=
a
> along the way.
>
> Before the patch, transport_header stayed at offset 20 and doff was read =
at
> offset 32, inside the linear area. With the patch, transport_header becom=
es 30
> and doff is read at offset 42, in uninitialized skb head memory. The valu=
e
> then feeds the MTU decision.
>
> Should this path make sure the TCP header is linear, for example with
> pskb_may_pull(), before mpls_pkt_too_big() is called?
>
> >
> >       skb_orphan(skb);
> >
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261223191903.2113888-3-bestswngs%40gmail.com

I will send v3 to address them.

pw-bot: cr
