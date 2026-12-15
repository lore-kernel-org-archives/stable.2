Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797361690;
	b=hVey1hsQThTGUIYrapTYaemUYfLFD/C3+N/rGrt+KAq/gkjAwiCjZEVkCeRRKADQyXc3
	 74TsuKCfMNz7lDtQ7vcTrdFK+LidV84z0jonlY/8pKtrgAKaaElpIA2mx/0scFD/V9ynB
	 FCG3it05VpTMOxdG+j0BrTbxD1B5KvJcSGkB7iKYrKOx6+4RmER6MMi/QsJuyFqzWTgJ0
	 bDDNDRzDDj9QhPun0RgmyZGWPO33SBMYR6b3+xvkhGsHMY529flSXK+mKM3hFN+Tdwu6y
	 o6ZzrcJSqCT+MoFX7MS7KIPEfAgT4x70dIJYxXdYLIkX+NdGMfl1nbftnPXk+ipO3pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C0/Nk73mgs5BHz/+oqVXyabuDk8GcW76bRRcu0EgGS8=;
	b=zaj/d1VlnV64CXYMtxJeO7E8BMGyt/M2s7VdqdRBhtveGcgBKllqEzKv7zr/gsLfpIMd
	 BOWBG5s7Jc+ugdeqfS/Xx6G5wMmf3NaYnmmYDDU6K2o+0XkmvUAxF8lgD3Fz1fNQNsbSn
	 KyKhbx6ju+haJi5S/M7tcOb0zNl4ln1vEZubLYXf6fMmBHE1bRty5QWLXGq6nDm57SymE
	 PUkUOi+xYmb36MIvLQNlOlKWLIyMioaLFWQcU0vrOb5Bb9IkkHQrKNWguD2PgCM4Oh521
	 61xdcD/xIYrCPbgc/GMQlQEn5DgakHBep4VFklpZLq7CaE0xyGdI2dHnCKa/8+RpPeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=YwkDhhwm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137E4606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 19:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 137E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=YwkDhhwm
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so671787b3a.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 11:08:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797361688; cv=none;
        d=google.com; s=arc-20260327;
        b=ikJmI7ktMMJxNA1VB55mGxuw3aqh0V8+JQZfCobUeSSuRHQjNFTpZl1m1TSzHHxdtK
         RxHww1n81e05qw8Frh2z4MCn+wkQv8lJxXhy8X2CLOu1NTcdzFTQqriAw6sneD+ePbgq
         EWf7CW5tQXDbiiA1BPMCyuD2PTGJdTry1NYMkN12Puwld/t6IzoHVwFSWA68lIRe5W/t
         wNl9zh3OEhhi353Q8MDvrmuu+rBK5GtRAcVBjJPXtZevF47Zk+lDVrOgjjPsRZs7wM8/
         +MSiDl8zarCRM69WVy+SNqREf6GtN8o0CUbXI0zqUkTQPOv6YhKpQsA5ehuSpRUTnmy9
         2z5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C0/Nk73mgs5BHz/+oqVXyabuDk8GcW76bRRcu0EgGS8=;
        fh=XUUAWU0THG5Sj3vF6KrzbqXVmJ+ZkKLDBgbsbnA3SGk=;
        b=OSpIgrLqqoffqqjN232gWxQZJLL1cJUQ3OYAO6IKmNmlsf3jS/7AeERtgFX2Jn0KcP
         O8Wvzzh6Nlyn1jFB8HeQ5yY/d4Z+iRCnH0u5g5GW3add3sLNs8cEsJDtysQX52yJFubD
         3C97uqoK/RWCFE+ioklW0jsP2AvL4HkpT61fX+XTvTyvWytEw93G51KOTym5e2MOuZk4
         H/cuJHwgkAWerVunana3cQbL9ylumFg7iExlPEey86ppOY8Xtd5i+wfwwKYHZlV+deIS
         nGOYHYQ5NXkGqgWyVJV08++thscmqGYnwSi0WIHkkZxY8F2ZjCW+yVa+hPK3ZQgZSLH4
         Gp+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797361688; x=1797966488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C0/Nk73mgs5BHz/+oqVXyabuDk8GcW76bRRcu0EgGS8=;
        b=YwkDhhwm923UfxM0EglmvQEjx9FwXio608UhEbH2ggxLrxDqWvVusAQBqY6v0Ogvc5
         GzRqiXA2t9DY2PECH2a6V4iFjE/wRlvLSkff2BPWeijVPxcQrKcOIKWvuLMTEX8jFVDL
         nHnfIrOZZvsH1QrI6jR9ilQJXodHuVGdsr9JU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361688; x=1797966488;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C0/Nk73mgs5BHz/+oqVXyabuDk8GcW76bRRcu0EgGS8=;
        b=RBYc1UzYfL5YLVW14cLqchmv90ClOuq3MtAOwEDG/wfZFSsxrSV5A65a+Kq/pjyjF8
         5y4FeQPogrSNTrDyGkdYeqaNA+btkOTyCn2WvdAg9JL6ea2giP1/9uvTBLxPNrPPaWCf
         YEvn+Yph06/nKMtOBoATemoas8BHNVD8+3iIzUYTj8jls950Wr6bB0rapbP7vFUsAUN2
         jLljhJT2LMz1e3JZiUkoIx5CIvPSqOO/GmVbXYMFsY8ddxZ/84tHKswifDDChAxb3/qy
         mg2iFyMFP5ynotCZxGT4RxAl+/Xk+UKX79y2rJkFFbP7L7b5H+VbFPq1t4zK8a/UDFIU
         wO5Q==
X-Forwarded-Encrypted: i=1; AL+hErEOKuw3aQy5/MvNxmBsAJ9avwghnNES3o21TT7M+LCXGhU1b9SXtbViW3Jh6grL5mf0eVKppkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEa23EHn/8ORyxouTcI0pzZf/bXz4Qvo8TDJs84GPfOlIO0AiPf
	29Y6vjm6vwTBLxwDaZZCo0+PJEUWVzn5bjabv9CIk0kUG6JyrDCtfMG1dQob7OaKV1xo5GX9qvk
	wulp7TdDnZkPMsxlzyYht+/NCEcyLPGpizf0qRz4j
X-Gm-Gg: AZFdTZd42uPJ4OR11wXZIALAc+zNkzSNCXjq0vxUN1Yj8To0Fj5ExEdlOOIM8IQGx/A
	4ndr3XKcXc4ZRvWgLbjyHTEMd0OBy37gL9Ee20aTuepczkqiwcyp2wQKG80MnupK15qVTtudiq9
	DMbC8mUoTWqxzwccMSji7OzvkC+i+//uKi6zsDQ9b4ODG3SccMOCnNdER+ZBQvyo6QdYFWJqIH9
	a3OFanax0tJZ5umuDjKAItUEeMzhPMIkwHcz/R2MbTP2QOkN6K7VkeDi/yGUHqO23HWYEfaET2g
	a3uEyA/JMUT7MbysJFA74uFfFfGyJk5xSTiYAg7xxN6htoR1Ag8Qi6gnvSjAmFPmE+gPaXUSj/I
	SDFa9879ELZanMlQM2Mo4hMPuoX7S+otDgEOIzLHBKoee9+rWpdLfZZFTjQTwVThDDyps0G1CbI
	072xoYVfWxNhWZNb8tJfzaN824l//xwtnfjYQFdG13TCwBq4y3BvsqS0j9xPMYPbsfyxnE4EahN
	vaUREk=
X-Received: by 2002:a05:6a00:1886:b0:8e2:70c5:683 with SMTP id
 d2e1a72fcca58-8f08d3e6d29mr21473b3a.45.1797361688368; Tue, 15 Dec 2026
 11:08:08 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <QDISC-R0QC.v3.r0.20261214121019-1@mojatatu.com> <20261215180733.ntXzcWsr@linutronix.de>
In-Reply-To: <20261215180733.ntXzcWsr@linutronix.de>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Tue, 15 Dec 2026 14:07:55 -0500
X-Gm-Features: Aa3M54pze1O_epja5BtOmLDZtBtv7sJQiCBH8V8FV3LffgxHWVLGmflYwBqFDX8
Message-ID: <CAM0EoM=ftT_3kgc3ju7G3kDweckbncciG00UbXnVted31qaLow@mail.gmail.com>
Subject: Re: [PATCH net v3] net/sched: sch_frag: keep the fragment state off
 the per-CPU lock
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: netdev@vger.kernel.org, Jiri Pirko <jiri@resnulli.us>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-rt-devel@lists.linux.dev, stable@vger.kernel.org, 
	Victor Nogueira <victor@mojatatu.com>, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 1:07=E2=80=AFPM Sebastian Andrzej Siewior
<bigeasy@linutronix.de> wrote:
>
> On 2026-12-14 12:33:14 [-0500], Jamal Hadi Salim wrote:
> =E2=80=A6
> > across ip_do_fragment()/ip6_fragment(). Their sch_frag_xmit() callback
> > calls data->xmit(), which is dev_queue_xmit() for a cascaded act_mirred
> > redirect and can re-enter TC egress on the same CPU:
> =E2=80=A6
> > - on non-RT the nested call overwrites the shared state, so the outer
> >   fragment loop resumes with the inner call's dst, cb and L2 header.
>
> Is this also an issue for non-RT? It overwrites the shared state, so
> matters or no?

It is real on non-RT too, but the ordering decides whether it bites =E2=80=
=A6
v3 removes the shared slot, so both cases are gone; i.e it was never
an RT-only concern.

Thanks for reproducing it and for the review.

Moving st to the top is a good cleanup; I'll integrate it if a v4
happens for other review reasons (sashiko always has something to say)
- 32 bytes is not worth churning the posting on its  own given i only
get feedback ~6-7 days after posting (and some are still on queue 10
days later).
But i will respin if something more shows up..
On the field order I kept the reverse-christmas-tree order; the 8
bytes are not worth breaking it here unless you prefer packing.

cheers,
jamal

> > The Fix:
> > Keep the state with the skb: sch_fragment() puts a sch_frag_state on it=
s
> > own stack, installs its embedded dst as the fake dst the fragment loop
> > already uses, and sch_frag_xmit() recovers it from skb_dst() with
> > container_of().  Nothing is shared, so re-entry and another task on the
> > same CPU both work, and no lock is held across dev_queue_xmit().
>
> So you move everything on-stack. Given that the largest part are the rt*
> structs which are already on-stack, these few bytes aren't that much.
>
> =E2=80=A6
> > Fixes: 20d677d389e7 ("net/sched: Use nested-BH locking for sch_frag_dat=
a_storage")
> > Reported-by: Sashiko (gemini) <sashiko-bot@kernel.org>
> > Closes: https://sashiko.dev/#/patchset/20260827092345.2301937-1-fouriez=
hang@tencent.com
> > Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
> > Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-R0QC.=
v2.r0.20261210030600-1%40mojatatu.com
> > Link: https://lore.kernel.org/netdev/20260827092345.2301937-1-fouriezha=
ng@tencent.com/
> > Link: https://lore.kernel.org/netdev/179724002276.3136.1313627604135305=
2247@kernel.org/
> > Reviewed-by: Victor Nogueira <victor@mojatatu.com>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
>
> With the reproduction notes before I was able reproduce the splat on RT.
>
> Tested-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
> Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
> =E2=80=A6
> > --- a/net/sched/sch_frag.c
> > +++ b/net/sched/sch_frag.c
> > @@ -8,68 +8,77 @@
> >  #include <net/ip6_fib.h>
> >  #include <net/ip6_route.h>
>
> The following isn't much, it is mostly micro optimisation
>
> > -struct sch_frag_data {
> > -     unsigned long dst;
> > +/* The state is embedded with the fake dst installed on the skb, so
> > + * sch_frag_xmit() can recover it from skb_dst().  The dst sits in a f=
ull
> > + * rtable or rt6_info because the fragment code casts it to one; dst_e=
ntry is
> > + * first in both, and the union is the first member.
> > + */
> > +struct sch_frag_state {
> > +     union {
> > +             struct rt6_info rt6;
> > +             struct rtable rt;
> > +     } u;
> > +     int (*xmit)(struct sk_buff *skb);
> > +     u8 l2_data[VLAN_ETH_HLEN];
> >       struct qdisc_skb_cb cb;
> > +     unsigned long orig_dst;
> >       __be16 inner_protocol;
> > -     u16 vlan_tci;
> > -     __be16 vlan_proto;
> >       unsigned int l2_len;
> > -     u8 l2_data[VLAN_ETH_HLEN];
> > -     int (*xmit)(struct sk_buff *skb);
> > -     local_lock_t bh_lock;
> > +     __be16 vlan_proto;
> > +     u16 vlan_tci;
> >  };
>
> on a x86-64 allmodconfig, if you re-order it slightly,
>
> --- a/net/sched/sch_frag.c
> +++ b/net/sched/sch_frag.c
> @@ -20,12 +20,12 @@ struct sch_frag_state {
>         } u;
>         int (*xmit)(struct sk_buff *skb);
>         u8 l2_data[VLAN_ETH_HLEN];
> -       struct qdisc_skb_cb cb;
> -       unsigned long orig_dst;
>         __be16 inner_protocol;
>         unsigned int l2_len;
>         __be16 vlan_proto;
>         u16 vlan_tci;
> +       unsigned long orig_dst;
> +       struct qdisc_skb_cb cb;
>  };
>
> you fill gaps and save 8 bytes. As I said, it isn't much.
>
> =E2=80=A6
> > @@ -97,40 +106,33 @@ static int sch_fragment(struct net *net, struct sk=
_buff *skb,
> >       }
> >
> >       if (skb_protocol(skb, true) =3D=3D htons(ETH_P_IP)) {
> > -             struct rtable sch_frag_rt =3D { 0 };
> > -             unsigned long orig_dst;
> > +             struct sch_frag_state st =3D { };
> > +             struct dst_entry *dst =3D &st.u.rt.dst;
> =E2=80=A6
> >       } else if (skb_protocol(skb, true) =3D=3D htons(ETH_P_IPV6)) {
> > -             unsigned long orig_dst;
> > -             struct rt6_info sch_frag_rt;
> > +             struct sch_frag_state st =3D { };
> > +             struct dst_entry *dst =3D &st.u.rt6.dst;
> =E2=80=A6
>
> The original (before the patch) stack consumption for sch_fragment() is
> 304 bytes. With this patch it is 368. If you move st
>
> diff --git a/net/sched/sch_frag.c b/net/sched/sch_frag.c
> index d4ce1e4961e3a..f53190a57eac4 100644
> --- a/net/sched/sch_frag.c
> +++ b/net/sched/sch_frag.c
> @@ -98,6 +98,7 @@ static struct dst_ops sch_frag_dst_ops =3D {
>  static int sch_fragment(struct net *net, struct sk_buff *skb,
>                         u16 mru, int (*xmit)(struct sk_buff *skb))
>  {
> +       struct sch_frag_state st =3D { };
>         int ret =3D -1;
>
>         if (skb_network_offset(skb) > VLAN_ETH_HLEN) {
> @@ -106,7 +107,6 @@ static int sch_fragment(struct net *net, struct sk_bu=
ff *skb,
>         }
>
>         if (skb_protocol(skb, true) =3D=3D htons(ETH_P_IP)) {
> -               struct sch_frag_state st =3D { };
>                 struct dst_entry *dst =3D &st.u.rt.dst;
>
>                 sch_frag_prepare_frag(skb, &st, xmit);
> @@ -120,7 +120,6 @@ static int sch_fragment(struct net *net, struct sk_bu=
ff *skb,
>                 ret =3D ip_do_fragment(net, skb->sk, skb, sch_frag_xmit);
>                 refdst_drop(st.orig_dst);
>         } else if (skb_protocol(skb, true) =3D=3D htons(ETH_P_IPV6)) {
> -               struct sch_frag_state st =3D { };
>                 struct dst_entry *dst =3D &st.u.rt6.dst;
>
>                 sch_frag_prepare_frag(skb, &st, xmit);
>
>
> you get down to 336 bytes (don't ask me why) plus you have now one
> memset() at the top instead one in each inner-if (so two in total) which
> makes the code a tiny bit more compact.
> Together with re-order it is 328 bytes stack usage which is +24 compared
> to before the patch.
>
> Sebastian
