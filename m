Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795885480;
	b=R/IbQx+cFGIuOG8yaGR3ednMPL+uJVgZzNoi92RmPq5M+t0gPOUSi/Ug+AKi+K0S/pfb
	 lVC7Nh2AB4CRvP8FIOZ4Tymna4c2VKnhqeKcHuwCpN7gvtXNyC+QkTTctbzSbpiWstoGV
	 sIFBhXDhrx5Ira5oRrXX/LMAXS1InWRAuOE148a819P4R1wtQ9CQ3KHgfqh5Mjs/qrz1c
	 7wGUA/IRYD4AD2AutQgk/NWiL10kI9gVlB5AEvAfIz1E9pAx93UX3v1rocg5u5Ay3uWmy
	 fNkXKA3fIc+xvUC1sUVlCIefPfCL7l+oqPgU6FaNyXPo9JvmUEfQTM6U0/WDsBiRYmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795885480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YFk6Za4CYwXIVVpxUdtvGqdseF42wvFF5V+WRnpuZmQ=;
	b=HIlodh8oRap2xKmF4MPZOyVdSYEq9tJiqXxSsY2S+7BrFvl5f0ZyCKYB+p0n5rjDn5AF
	 Fssnf9kIr+qZ8ksh9+fVW6cfV6gwqG8AL92bcEMRtYkkZgoxBJ1u1+EBbnfDj+OBF2rXp
	 lWYV1ogAC1TT5ciu3VxnQ66/8zkwyADSv+OCAMk2+dsJvu9u7kNoF7J1vRC5387aoBHP2
	 IiTHezJdRJtFeMc7Z14eDvhAPQQgQfxEB/aQE1tJwYX+XyVuuwG9GNqOSC6cI/vJa9w1b
	 VenDl42vfWXmAvnRZEeWeRE4jjuuRuQmi3yazbobM5sKEaveLXhWIClbx/XfLriMUKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rz7iziIF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.72
Received: from mail-lr2-f8.google.com (mail-lr2-f8.google.com [74.125.230.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A9B606A323
	for <stable@vger.kernel.org>; Sat, 28 Nov 2026 17:04:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A9B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rz7iziIF
Received: by mail-lr2-f8.google.com with SMTP id 38308e7fff4ca-3adf2030cdbso40190041fa.0
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 09:04:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795885478; cv=none;
        d=google.com; s=arc-20260327;
        b=C+V4DcgT5paeF8ZYAvfQa2P02gvn62RqAkX1es5YI02VNgRTrXxfSteKBa87VAdYrJ
         5FuqO4raCBQRe1vRpdXeeAEERsFMw32wYntuHmYckhmXT+sZ4GQKw/Li72aLGP/e7Pk0
         o0g9FiO5uGbTqX6wchpy1mjoxSmqRfMaH8H3CJXlleC7vMf6Hggx5pOke4r76Rr21nsB
         HbLTS/d2CB7iuMeA+1eDJPfgQby7r/TzVcolrKJ+2CL12ZlREcuXpLFYrhZ5sK1FBumd
         wIPoq9BOxrwFYYHb+G6drUPBZ1YPOluLOEHt9Ma7GRKAKKwgOx/z9xaofjWZ+ropGhyO
         9NZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YFk6Za4CYwXIVVpxUdtvGqdseF42wvFF5V+WRnpuZmQ=;
        fh=dtXLNwp3WbfEYshbnbuIl+jaS8ZjJ0ll8+FM31v3Yho=;
        b=P1pEJCWamJYF8jwYWZuRsPmS5ViGDnXgQCpn2rxfTXYnIBpPpRkSnR2xsrLmg/1KYS
         d2lNN/JAHPADAAZ7UvAzLfk0A239c1MUrWaJTTst/tTUIOII9CLfIannMbhXjedOQhCo
         U6CAPY5qqhSOy02T0xgnhuJzPjn8swQW8CmPSwnVijnqhriGTzN6Q9EWM/q/FsNeNXyK
         LpWRixw/FQZjTgzAu/uFLgPiagMmt6LoC//iYgQ7xdyADCjNVgtM5MHgNPdFJE2FozvQ
         V1wt4hkBBeVeLKQj49w5ypTzvc2kNcApmsKgeI5est6Xri2h/p+6p11PigJYmuR4e19I
         HNfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795885478; x=1796490278; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YFk6Za4CYwXIVVpxUdtvGqdseF42wvFF5V+WRnpuZmQ=;
        b=Rz7iziIFE1nPpNcIHczT3U3TqLFlE1boSvszBAoE9Abu+y3M0l695MSdXxJr7drNKE
         8A//vfZ52z0K63ZB/1eM9rnUrXn1z+UZHnP1+FQrmXa4/k3SzBhNya3U6BPioxtLtvJa
         s/gfeQYzWe7aiJfs+f5xlegXRDAMlzf65dgnF7e+xh7SEl/ikvgTV9hKrxJacHQmMCRU
         SM/RnWo8dOQOtN0BBhaHBRUoI2X3VdQCddEbelGSoY/N2YdyV5bEwmkn0tABQbqA9P12
         +mF57fO2OFEGI4EzexZ2Hprrp+BTeONfKpGjFpaPUD/gQg6fksEN3JCXiZneB4bXTllg
         vM/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795885478; x=1796490278;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YFk6Za4CYwXIVVpxUdtvGqdseF42wvFF5V+WRnpuZmQ=;
        b=pV/kVxjhLM6+DVKBRnIHYEtQe2mgu+/zbgj36jPUasjWFGmgxDpIrWJWVhHptiLfXl
         2eL8/806+nxStj0MelGJXZUHjHfd221M9tipmIu/f9JZiPrf8TTtuKov6/OL7krS+G5U
         dd25HUgTSaC/uGOOedSqI52VWpc2u0zznQtdegMeICyq5CYcGLCWtXDDPpgGmYduY36g
         coCt+NgI//OpOinJ/d50FytAr0gEfVcupgpQj7DZsT4FISerI8skuLD/e75xPfE1+YCx
         eokNsNZH+fINnVdcSfuMCa65WLI1wAlEre94N2nwOxOhVuI+FZhldtbPygjYjfgg0Kwq
         AtRQ==
X-Forwarded-Encrypted: i=1; AL+hErHsJ012ryKUWwsQj0p6M+8m2TDOu/Zm/zfTD2F/up/kKThUFHxmwZ1LVoU/BzaoWFzcrVD4E/0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oMe7Px60qRmPt5asudqnn0oR/kNfUTAxwG8Um3pXWMTw7Fzn2
	0vqy/bcweOLURWwLLiz/INg8BBDk34RsClr7kREOCV20xplfH8in223PemMzBLX907+sUZdA3SL
	Fu2enEbxcJ2JBWB4ZplIC437Xk4S3bvA=
X-Gm-Gg: AZFdTZdAP1Bx/NHt5EI+bDJUVu/Jm80MF8OwWDjIT0UhDRTFWKcgGFKolrWDUUKbQwn
	cAsmo/XPDCfdtRckBrJjhoEffvXe38lCIHz4vY7hxaOUzOlTpXvvtEpe6H1hySrHyp67cgj1Fvu
	Sv/a1QinAExwtonSM4yp5h+S1iEr9xJ9PifmvFu6pAoYVedLHX3xOG1q+imOWleOLOSEP2nydkp
	ciJm9zl9te42WiZCRJPi2798+S59nY9JxT2Xw2MTUCYxDfQlTPZUU4lzvu8XPYsbC7DOJzPpTEk
	RcIElR9cxZst3GPZDPnh0TgB4JqCGarOWu8m4n24qCLIw0Js1NyK+uXwHPveobR4xlCV7PhRaL/
	EL6ErDimKzQWgGq4HNBtllOgSpN0wLTFK7NTDFg==
X-Received: by 2002:a05:6512:3187:b0:5c1:9752:4a4a with SMTP id
 2adb3069b0e04-5c1bc85a157mr7454419e87.65.1795885477641; Sat, 28 Nov 2026
 09:04:37 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128143710.811389-1-bsdhenrymartin@gmail.com>
In-Reply-To: <20261128143710.811389-1-bsdhenrymartin@gmail.com>
From: henry martin <bsdhenrymartin@gmail.com>
Date: Sun, 29 Nov 2026 01:04:26 +0800
X-Gm-Features: Aa3M54r4mxqw4hOwuSyAiB_We0PbACcqTXIjRA3xrvM7mv69PygmogMNYPuod0s
Message-ID: <CAEnQdOpWPRRjNepc4zoL56hQqPFr32UoUbuaGmHKj8TPRkADjg@mail.gmail.com>
Subject: Re: [PATCH net] netfilter: ipv6: fix out-of-bounds write in fragment reassembly
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
	Peter Oskolkov <posk@google.com>
Cc: netdev@vger.kernel.org, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sorry for the noise - this posting is a duplicate of

    https://lore.kernel.org/netdev/20261128144437.819730-1-bsdhenrymartin@g=
mail.com/

 Please disregard this copy and follow up in the other thread instead.
 The patch content is identical in both postings.

 Thanks,
 Henry

Henry Martin <bsdhenrymartin@gmail.com> =E4=BA=8E2026=E5=B9=B411=E6=9C=8828=
=E6=97=A5=E5=91=A8=E5=85=AD 22:37=E5=86=99=E9=81=93=EF=BC=9A
>
> nf_ct_frag6_queue() trusts the on-wire payload_len, which IPV6_HDRINCL
> lets diverge from the real packet length.  A fragment whose payload_len
> is smaller than its extension header chain yields end < offset.  Only
> end =3D=3D offset was rejected, pskb_trim_rcsum() takes the negative leng=
th
> as a huge unsigned value and does not trim, and the lying fragment is
> queued as is.
>
> inet_frag_queue_insert() walks the rb-tree by offset, so a fragment with
> end < offset lands on the wrong side and breaks the invariant that
> rb_first() is the first fragment.  When the queue completes,
> nf_ct_frag6_reasm() mistakes a small later fragment for the head and
> stores the trailing nexthdr byte at
> skb_network_header(skb)[fq->nhoffset].  nhoffset is controlled through
> the extension header chain and can point far beyond the head buffer.
>
> The result is a one-byte controlled out-of-bounds write past a heap
> object, which corrupts neighbouring slab objects and panics the kernel,
> e.g. on mainline v7.4.0-rc4 (KASAN build):
>
>  Oops: general protection fault, probably for non-canonical address
>  0xed6d696d6d6d6d6d: 0000 [#1] SMP KASAN NOPTI
>  CPU: 0 UID: 1000 PID: 78 Comm: poc Tainted: G        W
>  RIP: 0010:skb_release_data+0x1e7/0x640
>  Call Trace:
>   <IRQ>
>   sk_skb_reason_drop+0xbd/0x320
>   nf_ct_frag6_gather+0x13f2/0x28a0
>   ipv6_defrag+0xa6/0x190
>   nf_hook_slow+0xa5/0x1c0
>   ipv6_rcv+0x147/0x260
>  Kernel panic - not syncing: Fatal exception in interrupt
>
> Fix the class rather than a single comparison:
>
>  * reject a payload_len that promises more than the skb holds before it
>    is used to derive end;
>  * reject end <=3D offset right after the range check and before the
>    MF/LAST_IN state machine, so a dropped fragment cannot leave
>    fq->q.len and INET_FRAG_LAST_IN modified;
>  * apply the same ordering to ip6_frag_queue() and ip_frag_queue(),
>    which share the check and the rb-tree invariant.
>
> end =3D=3D offset was already rejected; end < offset is never a valid
> fragment.
>
> This issue was discovered by Tencent CodeBuddy Security.
>
> Cc: stable@vger.kernel.org
> Fixes: fa0f527358bd9 ("ip: use rb trees for IP frag queue.")
> Signed-off-by: Henry Martin <bsdhenrymartin@gmail.com>
> ---
>  net/ipv4/ip_fragment.c                  | 13 +++++++++++--
>  net/ipv6/netfilter/nf_conntrack_reasm.c | 18 +++++++++++++++---
>  net/ipv6/reassembly.c                   | 17 ++++++++++++++---
>  3 files changed, 40 insertions(+), 8 deletions(-)
>
> diff --git a/net/ipv4/ip_fragment.c b/net/ipv4/ip_fragment.c
> index 0688be8142c4b..3cc12e8b1786b 100644
> --- a/net/ipv4/ip_fragment.c
> +++ b/net/ipv4/ip_fragment.c
> @@ -294,6 +294,17 @@ static int ip_frag_queue(struct ipq *qp, struct sk_b=
uff *skb, int *refs)
>         end =3D offset + skb->len - skb_network_offset(skb) - ihl;
>         err =3D -EINVAL;
>
> +       /* A fragment must carry at least one byte after its IP header,
> +        * otherwise end < offset and the rb-tree ordering breaks.  Rejec=
t
> +        * before touching any qp state.
> +        */
> +       if (end <=3D offset)
> +               goto discard_qp;
> +
> +       /* tot_len must fit in the skb; IP_HDRINCL lets it diverge. */
> +       if (ntohs(ip_hdr(skb)->tot_len) > skb->len - skb_network_offset(s=
kb))
> +               goto discard_qp;
> +
>         /* Is this the final fragment? */
>         if ((flags & IP_MF) =3D=3D 0) {
>                 /* If we already have some bits beyond end
> @@ -317,8 +328,6 @@ static int ip_frag_queue(struct ipq *qp, struct sk_bu=
ff *skb, int *refs)
>                         qp->q.len =3D end;
>                 }
>         }
> -       if (end =3D=3D offset)
> -               goto discard_qp;
>
>         err =3D -ENOMEM;
>         if (!pskb_pull(skb, skb_network_offset(skb) + ihl))
> diff --git a/net/ipv6/netfilter/nf_conntrack_reasm.c b/net/ipv6/netfilter=
/nf_conntrack_reasm.c
> index f25ff2a12a824..953eb25e440c7 100644
> --- a/net/ipv6/netfilter/nf_conntrack_reasm.c
> +++ b/net/ipv6/netfilter/nf_conntrack_reasm.c
> @@ -184,6 +184,14 @@ static int nf_ct_frag6_queue(struct frag_queue *fq, =
struct sk_buff *skb,
>
>         payload_len =3D ntohs(ipv6_hdr(skb)->payload_len);
>
> +       /* IPV6_HDRINCL allows payload_len to differ from the real packet
> +        * length.  Never let it promise more than the skb actually holds=
.
> +        */
> +       if (payload_len + sizeof(struct ipv6hdr) > skb->len) {
> +               pr_debug("payload_len exceeds skb length.\n");
> +               goto err;
> +       }
> +
>         offset =3D ntohs(fhdr->frag_off) & ~0x7;
>         end =3D offset + (payload_len -
>                         ((u8 *)(fhdr + 1) - (u8 *)(ipv6_hdr(skb) + 1)));
> @@ -193,6 +201,13 @@ static int nf_ct_frag6_queue(struct frag_queue *fq, =
struct sk_buff *skb,
>                 return -EINVAL;
>         }
>
> +       /* A fragment must carry at least one byte after its fragment
> +        * header, otherwise end < offset and the rb-tree ordering breaks=
.
> +        * Reject before touching any fq state.
> +        */
> +       if (end <=3D offset)
> +               goto err;
> +
>         ecn =3D ip6_frag_ecn(ipv6_hdr(skb));
>
>         if (skb->ip_summed =3D=3D CHECKSUM_COMPLETE) {
> @@ -236,9 +251,6 @@ static int nf_ct_frag6_queue(struct frag_queue *fq, s=
truct sk_buff *skb,
>                 }
>         }
>
> -       if (end =3D=3D offset)
> -               goto err;
> -
>         /* Point into the IP datagram 'data' part. */
>         if (!pskb_pull(skb, (u8 *) (fhdr + 1) - skb->data)) {
>                 pr_debug("queue: message is too short.\n");
> diff --git a/net/ipv6/reassembly.c b/net/ipv6/reassembly.c
> index 91a65fe673500..2f20b0f745cf5 100644
> --- a/net/ipv6/reassembly.c
> +++ b/net/ipv6/reassembly.c
> @@ -124,6 +124,13 @@ static int ip6_frag_queue(struct net *net,
>         }
>
>         err =3D -EINVAL;
> +
> +       /* IPV6_HDRINCL allows payload_len to differ from the real packet
> +        * length.  Never let it promise more than the skb actually holds=
.
> +        */
> +       if (ntohs(ipv6_hdr(skb)->payload_len) + sizeof(struct ipv6hdr) > =
skb->len)
> +               goto discard_fq;
> +
>         offset =3D ntohs(fhdr->frag_off) & ~0x7;
>         end =3D offset + (ntohs(ipv6_hdr(skb)->payload_len) -
>                         ((u8 *)(fhdr + 1) - (u8 *)(ipv6_hdr(skb) + 1)));
> @@ -138,6 +145,13 @@ static int ip6_frag_queue(struct net *net,
>                 return -1;
>         }
>
> +       /* A fragment must carry at least one byte after its fragment
> +        * header, otherwise end < offset and the rb-tree ordering breaks=
.
> +        * Reject before touching any fq state.
> +        */
> +       if (end <=3D offset)
> +               goto discard_fq;
> +
>         ecn =3D ip6_frag_ecn(ipv6_hdr(skb));
>
>         if (skb->ip_summed =3D=3D CHECKSUM_COMPLETE) {
> @@ -178,9 +192,6 @@ static int ip6_frag_queue(struct net *net,
>                 }
>         }
>
> -       if (end =3D=3D offset)
> -               goto discard_fq;
> -
>         err =3D -ENOMEM;
>         /* Point into the IP datagram 'data' part. */
>         if (!pskb_pull(skb, (u8 *) (fhdr + 1) - skb->data))
> --
> 2.53.0
>
