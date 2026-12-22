Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797966206;
	b=nAib0Jc853h6HUiEEltUdtKcI9mQVCNt26PKE/wT9sS4oQobrLoxjRuLxIFFl9YtAD7y
	 YzEZVPIsVopdjq3Z9Eck5zVRLVBqjzpHXjMnzSu9q5EVk3VZ+IhdJoatBTWccGH1KbyXG
	 nGbHi57f8QR1TO2Z0ik+gioYNMozsswWG8TfxpqGgeSjJZHJSWjyM0maFhYvE2oU9r3s2
	 aXow6peVCGf/KOjmKrbGCZNPWN2JI8C6XRwWbuavuEoXNZkkirsHn/SIC5DocemshCvvl
	 tpuvnOFIRk82zD7nEX1vauxLdnnIvtfT15sCLgRuaEi+a43OkVrrDdmr1yRrpY0BS9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Z2r47HpYTx4Nx7XzMO5qdAbcujhZviheFciOkgnDU7c=;
	b=LO8Y77KfoqswH08O3EC1iMhsrAT3izuZYxNPHEDM9QjbSz7F2FQqp55f3F/4ZqrP7kSi
	 SN5vYTbXrK1KO0Sz9aNzl7O9odeIXKhoiu7uhFEvuT9N1UaU5NHVeRiFyqA483hYE7A6m
	 +Xadk/XfS3dI0pSu3SjlCxuVjHETne9AXAaueAGT8xwjqpB5TPLNtDjqGsuLpLQ687/TP
	 ias+mDYT1f8pB3TAi5Ehwkw+/8ZIAPBWwP6rAolgnVbW02RK0lapHlsqn/DrzL8OP+fJ/
	 +fZU7gtJKOEquzJ+jDC1qdDosMKdbYwjfSOM0Dmqgdwg7wnwOx5q5dmnEa7qc3aGL1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgHGHetM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D54606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 19:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D54606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgHGHetM
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b7d5547177so10097947b3.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 11:03:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797966204; cv=none;
        d=google.com; s=arc-20260327;
        b=NIOIflpyrxXSaEH9/L6PQ/d/a6ALeobiNsE99hGd/V6JIKM6qb+mMvmX816/5RxItm
         s1oz0kJMk/vuOUFH2hbNHjWdf3FXxRY1Kdf8Iomi0rTO5fpC//zVE1vwgZ4Bx/z1t3N/
         K0T0eH0tSvw9RzATO83BM0YU1CcdZ4hea9hG27UTcY0IMh1eDPHQjp/AHLALFsZc8bUL
         nqSU3+O8V4FdyP2dMFJTkvY+cD/tXpeQStuBx5lDgtr4ZVBjHIZqG9Q8fAxY9ckbTE+9
         gR+TZfQcHjybftTcFL9o4IOKucNwUuc9uPPE+MCMsu6tURSx9fGXfG4zbr2mVOPOwFkP
         Z0PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z2r47HpYTx4Nx7XzMO5qdAbcujhZviheFciOkgnDU7c=;
        fh=OUN6yLBL/tah66qLF513LIbVQ1gLF64z7Idr4WVftfY=;
        b=WocyWqaAsiLc0dpazFhMf8AxgUKYn+wozIFdrmCHPJFTxGtxLsqvktnkZvb6LPjVzw
         8ipQkhwOqq8MZrgjy9iq8E3dcYjHcr3wrjA/czzm4TMgW8fRdRnDoHccqXSI2s7SwiAC
         jWaHH3jTjK/3au55zsqfT9hcHChXersXRNlXaG1oNVXxtv8ZgqdKkWcH1FmZrDgQSOqI
         3wjLNauA4RURgQjUepU9PON+h6Von1NzRk0VsedP2iGeQgOw61wETshQQmdThK+uSoWz
         ehInoXBVT0LoxeEd2HmNKVSQOkuiVQKiTV+qdeDD5775l6G4g7dlLs3ZcIWCAcsTrYOh
         mLQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966204; x=1798571004; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z2r47HpYTx4Nx7XzMO5qdAbcujhZviheFciOkgnDU7c=;
        b=GgHGHetMn7cD4D35iEqGLtClBry5y05gusMHc6qM2b8lzgJALt3TJyDwCaFvIROWM2
         05vKJxukBGOz0AU5YL02tsMCK2BKgYwDw/FUnueCrYZoDzhkw7FHhJFI0ihQCq5X164d
         XBgtOqkpT6O9sMISQMBNqTeZw8FjkqOhSrcZQUOtiC18e9vQtsaI2FOH1uiq3sP2uT2O
         fKUcHMF8Wp0XVyEh5EFqoCBtLV9r+cG3UuvYPJBILz74LSWX5rr4RODZQ3DN8e6wVD1D
         8RNS1YelHMuwrrsgNheR+BrhiCB5UOOCzYiNO7Kd3gAE+jZN4ObJLaLymr4bfe+3KU1a
         OecQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966204; x=1798571004;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z2r47HpYTx4Nx7XzMO5qdAbcujhZviheFciOkgnDU7c=;
        b=jRJRki9ZP3U37S7+DPRIIM+Chc9C/Rwgw6zfCRvzW3noM3YWDleQ+rxZfLvMeaSfCq
         voGhn4wtni3nyPmaXJ+L+8NFihEyhJ6jOYJv+rAu0fWcXVXawjYvyB/kFryCHFKxD4Zx
         KqIhaIse0j4gWDiRDzrcQO0iu4aGeL+pzHL9it7I9+V3Y/hl66kdl/wIs2AdQEvlpe2M
         zyR6ef1biE5EMFq08v8QD92R2W9dehDMfzbNm5YIhrrc1CQAN23W4jpTGclfmAwhyRea
         ZJ3RUYf/Aw8IdKmfM0Ok2MdXWtHU9YjrZaPSGx0+FTZbaN1Ow33BIh2rsV/LXsH9CYng
         BRvw==
X-Forwarded-Encrypted: i=1; AL+hErHwnsSqzaelyGq9WiK2zNOoIHozLXKoaDAvj+5HKViGbfMztFY+OZnXxdH2+LVGWMiLFEn3bJg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMM22s+8SHLb96P1onuvFUM54GEE45FVJCS/MiLsF4nM0tM+lt
	6hxI1KGFElFpRW/CIZyZkpihiqk/7KNK7u0Y1wiitdpPan3HY5fb/jFmyzKRqwfVNIIUJ0hSjPZ
	cUiRTRveYkTDzgQA/1LBKUMzube4f+y0=
X-Gm-Gg: AZFdTZdSOOgLRLVWQgQwDZOSWREHMcbGg9q4f1pk80gm9gJUH5N0KwmpEUbaMx2E7oF
	AevlrZsr8M3lPVprJVngDzliaYD9/VUZFUxXS3sI51DtDWlsoWJ1600gMPY9gupGLTSpqWAIkqi
	J+4xYKaot5XfH7xPCIJvLohCITALmJd1ovJnMdcy9sAza7rOmWKFprjwq6gjlKVpMiIVpy2GzUC
	K9QovfSKCWx7aK4Tr4s4GS2dB9oIm+kuX85/PcMupdd9+j8F10AfIsKcr8XjaloXCs0JQylDA7D
	gnt8vKJIxOnv1/Yz5rCzzYFSWJzNTE4CmCnZtioC2mvy7rl4mLkTwv9W4Cs4EKzwEilIRlEkENx
	8jkAw783ZZxvrxp4jcWq/hZ5zFNlQVg5hyz+IKDEJLUp0HnKXEC8JqxRe0QJzUj62tgwD5zeGfK
	q5/wxalXvVxm3K
X-Received: by 2002:a05:690e:138e:b0:680:abd7:d4ae with SMTP id
 956f58d0204a3-6820eb9e6e0mr1017911d50.94.1797966204077; Tue, 22 Dec 2026
 11:03:24 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111170528.495116-3-bestswngs@gmail.com> <20261115112058.GA3951124@shredder>
In-Reply-To: <20261115112058.GA3951124@shredder>
From: Weiming Shi <bestswngs@gmail.com>
Date: Wed, 23 Dec 2026 03:02:47 +0800
X-Gm-Features: Aa3M54qb3cY0ZuFwiwzFGVL0qZ8OEGrJQ4V65J7l3axEg6G7Ms2qILnvRNm-mPc
Message-ID: <CANgPUi3ntQ=ni1kbr-krNw7C=UO2GxifQD1JwPYx1obfOybPnw@mail.gmail.com>
Subject: Re: [PATCH net] net: initialize ICMP error queue opt_stats
To: Ido Schimmel <idosch@idosch.org>
Cc: "David S . Miller" <davem@davemloft.net>, David Ahern <dsahern@kernel.org>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Kees Cook <kees@kernel.org>, 
	"Gustavo A . R . Silva" <gustavoars@kernel.org>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
	bpf@vger.kernel.org, Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org, 
	co+beaa1ed2d7aaec16@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 15, 2026 at 7:21=E2=80=AFPM Ido Schimmel <idosch@idosch.org> wr=
ote:
>
> On Wed, Nov 11, 2026 at 09:05:30AM -0800, Weiming Shi wrote:
> > ip_icmp_error() and ipv6_icmp_error() clone a received ICMP skb before
> > building its error queue entry.  skb_clone() preserves the complete con=
trol
> > buffer, while the IP receive paths initialize only the portion aliased =
by
> > sock_exterr_skb::header.  The two functions initialize ee, addr_offset,=
 and
> > port, but leave the final byte containing opt_stats and unused untouche=
d.
> > A TCX classifier can leave bpf_skb_data_end::data_end across that byte,
> > forging opt_stats and making __sock_recv_timestamp() pass skb->len byte=
s
> > from skb->data to put_cmsg().  For a non-linear ICMP skb, this reads be=
yond
> > its linear head.
> >
> > Initialize both bitfields in the two clone-based producers.  Do not cle=
ar
> > the whole sock_exterr_skb because the error receive paths consume the s=
aved
> > IP control-buffer header.
> >
> >   usercopy: Kernel memory exposure attempt detected from SLUB object
> >             'skbuff_small_head' (offset 72, size 59964)!
> >   kernel BUG at mm/usercopy.c:102!
> >   Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
> >   RIP: usercopy_abort (mm/usercopy.c:102)
> >   Call Trace:
> >    __check_heap_object (mm/slub.c:8146)
> >    __check_object_size (mm/usercopy.c:258)
> >    put_cmsg (net/core/scm.c:276)
> >    __sock_recv_timestamp (net/socket.c:1061)
> >    ip_recv_error (net/ipv4/ip_sockglue.c:550)
> >    udp_recvmsg (net/ipv4/udp.c:2034)
> >    inet_recvmsg (net/ipv4/af_inet.c:896)
> >    sock_recvmsg (net/socket.c:1159)
> >    ____sys_recvmsg (net/socket.c:2918)
> >    ___sys_recvmsg (net/socket.c:2961)
> >    __sys_recvmsg (net/socket.c:2993)
> >    do_syscall_64 (arch/x86/entry/syscall_64.c:94)
> >    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:130)
> >   Kernel panic - not syncing: Fatal exception
> >
> > With HARDENED_USERCOPY enabled, the reproducer aborted the unpatched ke=
rnel
> > on its first packet.  With runtime usercopy checks disabled and KASAN l=
eft
> > in report mode, the same recvmsg() returned 59,964 control-message data
> > bytes sourced past a 704-byte skb head.  Beyond offset 1,024, 58,932 by=
tes
> > differed from the prefilled userspace marker, including 6,288 nonzero
> > bytes.  The patched build completed 2,000 packets under both configurat=
ions
> > without a forged SCM_TIMESTAMPING_OPT_STATS message or sanitizer report=
.
> > Networking selftests were not run.
> >
> > Fixes: 4ef1b2869447 ("tcp: mark skbs with SCM_TIMESTAMPING_OPT_STATS")
> > Cc: stable@vger.kernel.org
> > Reported-by: <co+beaa1ed2d7aaec16@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> >
> > ---
> >  net/ipv4/ip_sockglue.c | 2 ++
> >  net/ipv6/datagram.c    | 2 ++
> >  2 files changed, 4 insertions(+)
> >
> > diff --git a/net/ipv4/ip_sockglue.c b/net/ipv4/ip_sockglue.c
> > index a55ef327ec93..3ab84a4c31e5 100644
> > --- a/net/ipv4/ip_sockglue.c
> > +++ b/net/ipv4/ip_sockglue.c
> > @@ -429,6 +429,8 @@ void ip_icmp_error(struct sock *sk, struct sk_buff =
*skb, int err,
> >       serr->addr_offset =3D (u8 *)&(((struct iphdr *)(icmp_hdr(skb) + 1=
))->daddr) -
> >                                  skb_network_header(skb);
> >       serr->port =3D port;
> > +     serr->opt_stats =3D 0;
> > +     serr->unused =3D 0;
> >
> >       if (skb_pull(skb, payload - skb->data)) {
> >               if (inet_test_bit(RECVERR_RFC4884, sk))
> > diff --git a/net/ipv6/datagram.c b/net/ipv6/datagram.c
> > index ca3605acb433..85f646f8d059 100644
> > --- a/net/ipv6/datagram.c
> > +++ b/net/ipv6/datagram.c
> > @@ -330,6 +330,8 @@ void ipv6_icmp_error(struct sock *sk, struct sk_buf=
f *skb, int err,
> >       serr->addr_offset =3D (u8 *)&(((struct ipv6hdr *)(icmph + 1))->da=
ddr) -
> >                                 skb_network_header(skb);
> >       serr->port =3D port;
> > +     serr->opt_stats =3D 0;
> > +     serr->unused =3D 0;
> >
> >       __skb_pull(skb, payload - skb->data);
>
> How about [1] instead?
>
> Allows us to avoid potential issues in the future.
>
> [1]
> diff --git a/net/ipv4/ip_sockglue.c b/net/ipv4/ip_sockglue.c
> index e06c1f48ecad..096546727c3d 100644
> --- a/net/ipv4/ip_sockglue.c
> +++ b/net/ipv4/ip_sockglue.c
> @@ -419,13 +419,12 @@ void ip_icmp_error(struct sock *sk, struct sk_buff =
*skb, int err,
>                 return;
>
>         serr =3D SKB_EXT_ERR(skb);
> +       memset_after(serr, 0, header);
>         serr->ee.ee_errno =3D err;
>         serr->ee.ee_origin =3D SO_EE_ORIGIN_ICMP;
>         serr->ee.ee_type =3D icmp_hdr(skb)->type;
>         serr->ee.ee_code =3D icmp_hdr(skb)->code;
> -       serr->ee.ee_pad =3D 0;
>         serr->ee.ee_info =3D info;
> -       serr->ee.ee_data =3D 0;
>         serr->addr_offset =3D (u8 *)&(((struct iphdr *)(icmp_hdr(skb) + 1=
))->daddr) -
>                                    skb_network_header(skb);
>         serr->port =3D port;
> diff --git a/net/ipv6/datagram.c b/net/ipv6/datagram.c
> index ff7a7ffbf983..f932d5a0d618 100644
> --- a/net/ipv6/datagram.c
> +++ b/net/ipv6/datagram.c
> @@ -324,13 +324,12 @@ void ipv6_icmp_error(struct sock *sk, struct sk_buf=
f *skb, int err,
>         skb->protocol =3D htons(ETH_P_IPV6);
>
>         serr =3D SKB_EXT_ERR(skb);
> +       memset_after(serr, 0, header);
>         serr->ee.ee_errno =3D err;
>         serr->ee.ee_origin =3D SO_EE_ORIGIN_ICMP6;
>         serr->ee.ee_type =3D icmph->icmp6_type;
>         serr->ee.ee_code =3D icmph->icmp6_code;
> -       serr->ee.ee_pad =3D 0;
>         serr->ee.ee_info =3D info;
> -       serr->ee.ee_data =3D 0;
>         serr->addr_offset =3D (u8 *)&(((struct ipv6hdr *)(icmph + 1))->da=
ddr) -
>                                   skb_network_header(skb);
>         serr->port =3D port;
>

Hi Ido,

Sorry for the late reply. Using memset_after() looks good to me.
I will send a v2 shortly.

Thanks,
Weiming
