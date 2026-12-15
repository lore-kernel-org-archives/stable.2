Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797361994;
	b=WBkD2hJfxk2oWVqUM89U1rqzpu8CFU/VhvHUlnm3MWHUBj84sokD4ysZXZand1oh7FmC
	 TNsLDp4e2ykqZYq+4uNXIr5AjJ+ljoHlEHjPUqnYYWDLmKCby/gFNZHIYEW9pXf4Ax8py
	 SukBnUOJVeXqDvND5PpkmuN1t3heZdoorhoBw0TZp9ibmr8fYxpFHpsQKlhanVOa/JKeb
	 HFFE5VXBLgKMZSL4devuV4OgdI0PU1sf7vhGx/h1aUOt1t7YYOADFfX9Mhk8Z5EPKYUOd
	 1Qq/yZq6k4y04tGYcFS2PCzZ6lZqcjlGeHa00+RbvJnbBA2kjrNAnriE3QGOcelikWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yuQBboML0Y6J8l91JROPY83PucQe/Mew74k3EpeJ5wk=;
	b=kVMGQLXBU1hSmdZfiLNYkAu9nS+3jVHB8+uJ24nqkBSW3SUWJf55d+zYULG4lSaOTvKo
	 tQcwxfvTjG4fqAVay1WXNXzoe9EwGCvxgwblLxAFYBSlYCDTudZzpPE6gDWAnvMO3pYxs
	 TiFf811BQc81wKUb9znadqPxIBv2FIA8Tt8l6gUDwGdPQK6x+ySYOFi+hjbOT8YJynTya
	 M9MyDdVt6ZXJWDOVAyVMH9or4BaFT6JRh73Luqcx7Vwn9zGkOc6pN94nZpCQWLQU0hNp6
	 gaVKyX74hQx4aT749OuzwR6KtampEdlcp5TeDyfsHnTGwqu3km/UyOzWH1+LBiMY5Ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="L/CYoHiI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA35C606A322
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 19:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA35C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L/CYoHiI
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso1421232a12.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 11:13:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797361992; cv=none;
        d=google.com; s=arc-20260327;
        b=azlssocp9mbfwGRzoFwuc+8hioWw467A6PNJQs7zeEmi9mJtMFD01ljMYcifzLSFzH
         amph4epl/ePcpV97tOVl6791erchv/VgMFcWlyRwgAl9O04SNC5UEpThtBYelpfu3Amu
         TcbRGfQ+UkOTpKUeZQrCNFmIm9qgM29wEhHdOoqq47iPeyVdPBIUb9Voq4fb3mERKzhG
         SaDBt5Gs3lefzPuWVwVPLVDufoMAfB87uwHxsAGbEaORRnoOjelMh+ssk3oTCrESdi+/
         e3A7ZYUh3pzL9PBPCx7Jya5PQM0qxQfLy3YXervpLsKZ8EO+b9Qd+HuMk4vYySMj/6SP
         cPGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yuQBboML0Y6J8l91JROPY83PucQe/Mew74k3EpeJ5wk=;
        fh=c1i+Xt+v5qE59Ro/6k8YleiYQYU5WHGxlOeg/qchZjU=;
        b=Yg+hafx1ghjj7xS0UlLCfdQ3g2ToSTQdKuZZQUciPj9SR8RKtXVexfVRQPea/ym3Ix
         R4uSdvRlzH4fsfxWwGupOU5+z+CQPv1MfgBH6+d66cW3cDALNNtsurA1RHO4/UaeaUTJ
         D/VhpI1KZbCagsz6DbJUCb8Ve7tCAGZV1jydq1jU9hFLmSXwdjPDypXlEFrMkZSXuu8E
         N7xxGhZLo+dgbUEJlH79nIep+6ZzlPgRi1lGjRQ+PhNj0CNWQVUIJqi0m3P1UsAnrM3L
         sfQE/s6Ccbd7DgQfadPcgjsRLjVs/0aPc+MbeuJpbTU0AUjGJ8cN6fM6gtHox1HdXNxZ
         5hFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797361992; x=1797966792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yuQBboML0Y6J8l91JROPY83PucQe/Mew74k3EpeJ5wk=;
        b=L/CYoHiIdCfhQU2iCu9vKt4eCErCQQhj5MQw1t5AHWLCKmSXwi+zVda8SGWVpou3Qk
         uPbg1bSi1OlkK7wrdqpvHtLbmHPpRK7S0px5CEZ8R53TLyc8spxxupnbzCE2Ajwcjq/L
         XwiJ3kLgaEm/UpLAMUlV5t9kHIes21pu6C3Ex/Wl8Hti2S3jSRcPZRCcq9xXk9qhUOih
         nXMyW8Wy8TCbu7x89Xoj+Zbe+TJbPASBEjC+T9ZsJl7dnznMIjM1sqUoJRDMViOmUDei
         JvjYwnXv4DYE0GV6Q25w8h2EW/ynxw+Zag4ZA88sg4j5oDEhnMP0KXR/23zpnIpSzF8g
         IEeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361992; x=1797966792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yuQBboML0Y6J8l91JROPY83PucQe/Mew74k3EpeJ5wk=;
        b=2ulEjPKDvpILxP3Op5EtVS1bm8/vUv8HIHXBD1vCt5NtfN7Sf1Ny1maFI91ArXJG1K
         rKjxvIorSXfhP9PXvnshpdO6rM8EraWJVUYXPbjloUWV7Tx8XfuX3EIkYwCW0zdA+o3j
         pWiPBwEyMm/AOnZY3ohDsxpvWc6B1dUA0GWyWTGXyAt3WRKH3UMEDi3LbHeqnAyEZenP
         0P1sO7hfLgYvdOzttVcqma6lpeHbFpF4C223medytMbW2GgJMElMDfNp3HXTUX2VUliw
         x/tAzqbjACvqmuPP0wmqeSutP62dU3CwiHb3kYIkB5JH4JvXa54JH+21jTfrpdi3m6Pm
         hH7A==
X-Forwarded-Encrypted: i=1; AL+hErE49lvoD5pfqQ5vQNFEVwVcOyig7eqcg2FjlIub62f7VB7jWmojsAAC8KXpC5nmHuDRioudVFk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPBh7Vi3hEyV2gwm77eTQqBCMmAGFlIlo9iNf+mILdqPsb0V4n
	lDtOo5ZG/7KUgoUotjnBXOqCXZoifnRE+L3iFyPcBxCKpcc1D2lKV4jb9+CUfolTDBtNfJ5lwOR
	LvMuL6GJqNvvS84goF7B9NPXlSxmGx0DgOXZ1hCxg
X-Gm-Gg: AZFdTZcFYLuWxj7Zom/ZQC8TStrAd7OtOO/MoQf5Wt0NlAH1hB8vZvUEs5aCq/USuot
	SMrAbFZSXIurKK08Jgajww7tZP8ZlbX+5rtTkBNprH6Mvvsef1goPBh/fN304Fs8qTOIpOpYns+
	RtSyVmARhexcu2DIC4fgMvwczrpZUZ5e65qA3gSb5JwSb+ahbzIRb8dC/ydKduKtAE7Dbh/S8Wh
	Zabwj2b8LFjxQv+zzNGMFV5zZlhvTBjEJo5xTfrbO5lBye1YTEw/k4ZZsSQEfDnUGME7sp1J/B9
	roTVem7/b+1IePfWqXO0op/CQuIIcNM1Pyv1e0DNTOijGpVMIBVxnF9XPMrQz9WyULz+xH814WR
	0tpqpPyqml61JYldbobG+X43VV8XG2GbddxBPCbx0nTXh65FQpFRWQhtELunLetPDbvrHnbvPaQ
	3FiWJ0iyClrT8t
X-Received: by 2002:aa7:c514:0:b0:6bd:69a:6366 with SMTP id
 4fb4d7f45d1cf-6c93295e6c8mr285118a12.23.1797361991834; Tue, 15 Dec 2026
 11:13:11 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026121527-lego-unsubtly-f63f@gregkh>
In-Reply-To: <2026121527-lego-unsubtly-f63f@gregkh>
From: Ankit Garg <nktgrg@google.com>
Date: Tue, 15 Dec 2026 11:12:59 -0800
X-Gm-Features: Aa3M54o24BHeJ70_gtb3cgAxmMscwP9fLNYQjERwR568StNRPw6cihTkT47GT2Y
Message-ID: <CAJcM6BF99AKPZRRKZ-gA4xPVkY0f5M=e3meYsHK2jNVxquwQKw@mail.gmail.com>
Subject: Re: FAILED: patch "[PATCH] gve: fix checksum state and gso_segs of
 HW-GRO packets" failed to apply to 6.18-stable tree
To: gregkh@linuxfoundation.org
Cc: edumazet@kernel.org, jordanrhee@google.com, joshwash@google.com, 
	pabeni@redhat.com, pkaligineedi@google.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 5:14=E2=80=AFAM <gregkh@linuxfoundation.org> wrote:
>
>
> The patch below does not apply to the 6.18-stable tree.
> If someone wants it applied there, or to any other stable or longterm
> tree, then please email the backport, including the original git commit
> id to <stable@vger.kernel.org>.
>

Hi Greg,

This patch failed because it depends on prerequisite changes that were
not initially picked up for 6.18-stable (as they were not standalone
fixes). A 6.18.y backport series addressing this has since been posted by S=
asha:

- [PATCH 6.18.y 1/3] gve: fix SW coalescing when hw-GRO is used
- [PATCH 6.18.y 2/3] gve: pull network headers into skb linear part
- [PATCH 6.18.y 3/3] gve: fix checksum state and gso_segs of HW-GRO packets

Thanks,
Ankit Garg

> To reproduce the conflict and resubmit, you may use the following command=
s:
>
> git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.gi=
t/ linux-6.18.y
> git checkout FETCH_HEAD
> git cherry-pick -x bda3c8381653343f1b94d26853f531f30b3ddfc9
> # <resolve conflicts, build, test, etc.>
> git commit -s
> git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121527-=
lego-unsubtly-f63f@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'
>
> Possible dependencies:
>
>
>
> thanks,
>
> greg k-h
>
> ------------------ original commit in Linus's tree ------------------
>
> From bda3c8381653343f1b94d26853f531f30b3ddfc9 Mon Sep 17 00:00:00 2001
> From: Ankit Garg <nktgrg@google.com>
> Date: Wed, 18 Nov 2026 13:20:45 -0800
> Subject: [PATCH] gve: fix checksum state and gso_segs of HW-GRO packets
>
> With HW-GRO enabled, gve_rx_complete_rsc() turns a coalesced packet into
> a GSO skb by setting gso_size, gso_segs and gso_type, but leaves it
> CHECKSUM_UNNECESSARY with th->check as the device wrote it. Unlike
> tcp4_gro_complete() and tcp6_gro_complete() for a SW-GRO packet, it does
> not seed th->check with the TCP pseudo-header checksum or set
> CHECKSUM_PARTIAL.
>
> The GRO stack completes a HW-GRO skb itself only if it holds the skb for
> merging (since commit 5eddb24901ee ("gro: add support of (hw)gro packets
> to gro stack")). Otherwise the skb is delivered as is, e.g. with rx-gro
> off or for a packet that is flushed immediately (e.g. with PSH set). If
> such an skb is forwarded out of a TSO-capable device, netif_needs_gso()
> accepts it as CHECKSUM_UNNECESSARY and the device segments it with a
> bogus checksum seed, so every segment is dropped by the receiver. This
> blackholes forwarded TCP traffic on VMs acting as routers or NAT
> gateways and was observed on VMs in real use.
>
> Fix it in a manner consistent with other drivers with HW-GRO: set the
> network and transport headers and, for packets whose checksum the device
> verified, seed th->check with the pseudo-header checksum and call
> tcp_gro_complete(), passing gso_segs through NAPI_GRO_CB(skb)->count.
> skb->data points at the Ethernet header on the napi_gro_frags() path and
> at the IP header on the header-split and copybreak paths, so account for
> that when setting the network header. Since the header layout now
> matters, tell IPv4 from IPv6 by the EtherType, as qede and bnx2x do,
> rather than by the packet type.
>
> The device only coalesces TCP directly over IPv4 or IPv6, without VLAN
> tags, IPv6 extension headers or encapsulation, so the IP header always
> follows the Ethernet header and the TCP header always follows the IP
> header. The IP and TCP header lengths are read from the packet, so check
> that the headers are in the linear part before using them, and drop the
> packet otherwise.
>
> Also compute gso_segs from the TCP payload length. It was computed from
> skb->data_len, which is 0 for a packet that rx_copybreak copied whole
> into the linear part, leaving such packets with gso_segs 0 and a
> non-zero gso_size. Such small packets usually carry a single segment, so
> deliver a packet with at most one segment of payload as a non-GSO skb.
>
> Fixes: e637c244b954 ("gve: Advertise NETIF_F_GRO_HW instead of NETIF_F_LR=
O")
> Cc: stable@vger.kernel.org
> Reviewed-by: Jordan Rhee <jordanrhee@google.com>
> Reviewed-by: Praveen Kaligineedi <pkaligineedi@google.com>
> Signed-off-by: Ankit Garg <nktgrg@google.com>
> Signed-off-by: Joshua Washington <joshwash@google.com>
> Reviewed-by: Eric Dumazet <edumazet@kernel.org>
> Link: https://patch.msgid.link/20261118212045.3575303-1-joshwash@google.c=
om
> Signed-off-by: Paolo Abeni <pabeni@redhat.com>
>
> diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/e=
thernet/google/gve/gve_rx_dqo.c
> index 82ed5e48b00a..b4dbfb1ba39b 100644
> --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> @@ -13,6 +13,7 @@
>  #include <linux/ipv6.h>
>  #include <linux/skbuff.h>
>  #include <linux/slab.h>
> +#include <net/gro.h>
>  #include <net/ip6_checksum.h>
>  #include <net/ipv6.h>
>  #include <net/tcp.h>
> @@ -1000,13 +1001,34 @@ static int gve_rx_dqo(struct napi_struct *napi, s=
truct gve_rx_ring *rx,
>         return -ENOMEM;
>  }
>
> +/* Prepare a HW-GRO packet the way tcp4/6_gro_complete() prepare a SW-GR=
O
> + * packet, so that it can be resegmented by GSO or TSO if it is forwarde=
d:
> + * seed th->check with the TCP pseudo-header checksum and set CHECKSUM_P=
ARTIAL.
> + */
> +static void gve_rx_fixup_gro_checksum(struct sk_buff *skb)
> +{
> +       int len =3D skb->len - skb_transport_offset(skb);
> +       struct tcphdr *th =3D tcp_hdr(skb);
> +
> +       if (skb_shinfo(skb)->gso_type & SKB_GSO_TCPV4)
> +               th->check =3D ~tcp_v4_check(len, ip_hdr(skb)->saddr,
> +                                         ip_hdr(skb)->daddr, 0);
> +       else
> +               th->check =3D ~tcp_v6_check(len, &ipv6_hdr(skb)->saddr,
> +                                         &ipv6_hdr(skb)->daddr, 0);
> +
> +       NAPI_GRO_CB(skb)->count =3D skb_shinfo(skb)->gso_segs;
> +       tcp_gro_complete(skb);
> +}
> +
>  static int gve_rx_complete_rsc(struct sk_buff *skb,
>                                const struct gve_rx_compl_desc_dqo *desc,
>                                struct gve_ptype ptype)
>  {
>         struct skb_shared_info *shinfo =3D skb_shinfo(skb);
> -       int rsc_segments, rsc_seg_len, hdr_len;
> +       int rsc_seg_len, hdr_len, nhoff, thoff, gso_type, payload;
>         skb_frag_t *frag;
> +       __be16 proto;
>         void *va;
>
>         /* HW-GRO only coalesces TCP. */
> @@ -1017,20 +1039,11 @@ static int gve_rx_complete_rsc(struct sk_buff *sk=
b,
>         if (!rsc_seg_len)
>                 return 0;
>
> -       switch (ptype.l3_type) {
> -       case GVE_L3_TYPE_IPV4:
> -               shinfo->gso_type =3D SKB_GSO_TCPV4;
> -               break;
> -       case GVE_L3_TYPE_IPV6:
> -               shinfo->gso_type =3D SKB_GSO_TCPV6;
> -               break;
> -       default:
> -               return -EINVAL;
> -       }
> -
>         if (skb_headlen(skb)) {
> -               /* With header-split, payload is in the non-linear part *=
/
> -               rsc_segments =3D DIV_ROUND_UP(skb->data_len, rsc_seg_len)=
;
> +               /* With header-split or copybreak, eth_type_trans() has a=
lready
> +                * pulled the Ethernet header.
> +                */
> +               nhoff =3D 0;
>         } else {
>                 /* HW-GRO packets are guaranteed to have complete TCP/IP
>                  * headers in frag[0] when header-split is not enabled.
> @@ -1039,7 +1052,6 @@ static int gve_rx_complete_rsc(struct sk_buff *skb,
>                 va =3D skb_frag_address(frag);
>                 hdr_len =3D
>                         eth_get_headlen(skb->dev, va, skb_frag_size(frag)=
);
> -               rsc_segments =3D DIV_ROUND_UP(skb->len - hdr_len, rsc_seg=
_len);
>                 skb_copy_to_linear_data(skb, va, hdr_len);
>                 skb_frag_size_sub(frag, hdr_len);
>                 /* Verify we didn't empty the fragment completely as that=
 could
> @@ -1049,10 +1061,50 @@ static int gve_rx_complete_rsc(struct sk_buff *sk=
b,
>                 skb_frag_off_add(frag, hdr_len);
>                 skb->data_len -=3D hdr_len;
>                 skb->tail +=3D hdr_len;
> +               /* napi_gro_frags() pulls the Ethernet header later. */
> +               nhoff =3D ETH_HLEN;
>         }
> -       shinfo->gso_size =3D rsc_seg_len;
> -       shinfo->gso_segs =3D rsc_segments;
>
> +       /* The header lengths come from the packet, so make sure the head=
ers are
> +        * in the linear part before reading them and writing th->check.
> +        */
> +       if (unlikely(skb_headlen(skb) < nhoff + sizeof(struct iphdr)))
> +               return -EINVAL;
> +
> +       skb_set_network_header(skb, nhoff);
> +       proto =3D nhoff ? ((struct ethhdr *)skb->data)->h_proto : skb->pr=
otocol;
> +       switch (proto) {
> +       case htons(ETH_P_IP):
> +               gso_type =3D SKB_GSO_TCPV4;
> +               thoff =3D nhoff + ip_hdrlen(skb);
> +               break;
> +       case htons(ETH_P_IPV6):
> +               gso_type =3D SKB_GSO_TCPV6;
> +               thoff =3D nhoff + sizeof(struct ipv6hdr);
> +               break;
> +       default:
> +               return -EINVAL;
> +       }
> +       if (unlikely(skb_headlen(skb) < thoff + sizeof(struct tcphdr)))
> +               return -EINVAL;
> +       skb_set_transport_header(skb, thoff);
> +       if (unlikely(skb->len < thoff + tcp_hdrlen(skb)))
> +               return -EINVAL;
> +
> +       /* With at most one segment of payload, this is not a GSO packet.=
 */
> +       payload =3D skb->len - thoff - tcp_hdrlen(skb);
> +       if (payload <=3D rsc_seg_len)
> +               return 0;
> +
> +       shinfo->gso_type =3D gso_type;
> +       shinfo->gso_size =3D rsc_seg_len;
> +       shinfo->gso_segs =3D DIV_ROUND_UP(payload, rsc_seg_len);
> +
> +       if (!IS_ENABLED(CONFIG_INET) ||
> +           unlikely(skb->ip_summed !=3D CHECKSUM_UNNECESSARY))
> +               return 0;
> +
> +       gve_rx_fixup_gro_checksum(skb);
>         return 0;
>  }
>
>
