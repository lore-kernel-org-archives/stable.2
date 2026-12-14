Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797251331;
	b=fRCqDNJ0gc4hKTYJkMbUGsJ2o7wlGb2mXZcUY3Mh0znDcjsNqOU5TbT1uc9y0MZm0e8b
	 y+ysZqvIikwCsnEQtjWnySc1jf7gPXCAFtbdalrNCVKxKpAgWwObFOBn1VzESJiZV3O9t
	 RHVX7pjhhD0Y5fsRDqj9EJ25PUkBBi+lpGHuUr0rIvwXNaik2sNeXvjQFeP87cDtdXybs
	 nljdRCkWV6OQT7+GuwhM2+vhwVHlhubqfy+I4FBrd1ZhiWth1kiH2Ccl0PeGL4UhE87eW
	 mjdOPsE1WEgbdx4GChnEtZGR+iLDDF3Gtb5XlEOSbST7IvI7GPpvAVGk/82bYpa4Jug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AIZUItQvB89XUL2gIbZD7InsWZqiCl3TeZ/8bKVrdIU=;
	b=0Sl0tDngBLVj14Vz9tbbsS12iP3TuBw9zUrFyY3pBgOW0WeN07TUWXDPTL5BWzRKzqzB
	 n1jxyOpCAK36V0nu9NQSkEG0HNW6N+Kor23ul/8RqW/yCzPLsvst0HOzRAxUcwXVkYYAW
	 lypmqtqXWtfMWdLP3RZZmut5Hot4BTftiMjjLx9ZWBeTTaVRGNlTIBH8UYnj59uZS4qs/
	 nyC4D8HmhJTu3bYiS8zy31NSZf+Np+jbxMDsf1LvKCY61LJHWJ4PwUG0abx7pP4wRlQvQ
	 fIN9tEo/jo7wgDl9FOOVo7x8U6i/7ryCcvNM7X4+MG+09P14gl6qsAT1A9KAayQ6EBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=QWMyrSok;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5561E606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 12:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5561E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=QWMyrSok
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so2010881b3a.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 04:28:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797251330; cv=none;
        d=google.com; s=arc-20260327;
        b=b0CIfSfHMwrzydazNCd9iRDVs4+vDd1h5BnWkMqt+9gKoilV6Zphok9f8xAT5p8IRO
         tazzHXCBqazc3cTlPFGeloXkLzkdHTb3vgE2SafwNXAwwRvmGHDJ/h8vAY9IGWliYy1P
         ZvVIAdGQiastEWJMvCO4ebctEPmYj22dpDCA/AXUZH5qvu18PMzOunViZYNu5GCpcIc0
         TcCOUjw1oqBpXKJHTykEeE3WrXN5fmr2MmDtSw6nJwgGVkgqRzf/psdFQ880siVU9fPx
         HxbBYhWrsPhkeIlG4CXPToTBBPLDtCSfKpxpOa+YZ0ae9YyTctq4h2XziweZYE3riyTq
         fSyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AIZUItQvB89XUL2gIbZD7InsWZqiCl3TeZ/8bKVrdIU=;
        fh=0TN35tEjLWWIhc9ys5H2GOtYRRbBua23mj/FWc898Uc=;
        b=A9ZFSLLSCN08awweLXjmRrZV9HMX9ZXNQFXIgpKZxtj9kJ3OsVAPA8hMDCCPq6GHL0
         9cvCyBskIOvUufic3QMjIaVtSyh2Jo6j+Ez3D7NheIogkomQF+AK3cmgVAeKAo0WfMJ4
         r40PMKnTENSSJ4B3LmkA3oiEAldvnUMBe/LOcUHMyjTg3O85n4MSvrTq3TMdYW0Vmkv0
         6HqlC9KcZLMDaY0l2iWUUtk02ujuRH1zXuZzFo8BDrDxFvGbTgecF/shOjMKiwaIhQo4
         AyF7rSgirUsXYiHtxoyUJDFQlT9KsEam6n8sdwVsB0/LHiIH1zgw+O9xHu3FZc5IS+3G
         aAdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797251330; x=1797856130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AIZUItQvB89XUL2gIbZD7InsWZqiCl3TeZ/8bKVrdIU=;
        b=QWMyrSokOh7dnldTV+8MFgnVr8khUdORlSag1ow4ZnLjOik7XCmgqQ7AaLzHUhhzmM
         rf281W0mroLgFam5PHxBJysyjwGlue1CRi8Z7udBRAVZw0JmL+J1Jm5CvX1bRQwFuwyc
         7gU5N7/QtBqlkwJytpiV1UnNyS18zTpLCgTWg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251330; x=1797856130;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AIZUItQvB89XUL2gIbZD7InsWZqiCl3TeZ/8bKVrdIU=;
        b=BM/r0zZ/bLni3G+g/gnCXaPo3eMuDWgRCDKl9wTsNlUaUB+4U7tmBz4XGy4YeZD3qt
         BTlEL5l9HALtYwtkl7tGxplmlvmD0vXafB8a6AdIv2ZRsrVF3hCkjn8A2Vz8ShoxNVFr
         RrdYdUcq5q0OsUSFaiJDoWZQst+ZiuQnQsMr7ZcTI5M4LJI1JVwFpDFg6Y2oQsGHLuKv
         rfSvsl1GeiDG8Lkxx9CGLPuR1Ax7Tee3yeOJYNaXHL0Tq7XKmhgJQ+Ol8nbJfnIbSXOs
         qlXc+hPoF+PmeCoyWLZwLR/c4Dfx3Io0i4GD2gDXaBeOoQMi4dSdZPuzidLQ98QmSM1E
         ut5g==
X-Forwarded-Encrypted: i=1; AL+hErGPoBaWzmkj6rqQzZ1sRVgVn/Jxg7vVPDDkfgYerxIJmpGgw5/Xo9aoRsmHaR1pxL9tnKVeMog=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2q4OqWvwJUAQSDPmPFvW7//G2di5hbjOyTnv8eRUD7cIxB81u
	i5wa4wMMSnrma+9St6VBQbYigan8ERtUfNG5wfVoxB6+g+X+u4+4u3TbkRVSXSlS9EDVrfcTSZY
	09OAiEPGCScW3kItA89OZwV1CSLyxGv9LsS73v/FV
X-Gm-Gg: AZFdTZe4WiDc6YiWji24nRccF8IgYLQN6wAIcvrtf+cObcu+Jhxv/7SsQKVmphc+T3G
	nt8K0ByAjLeJo6n8P1x5+FVg8ohNZ4t0OI6GOFeQoAR2SzoHjRjvjIXeYWqhy408ixZ+FIuDR5P
	o/w3Peki5xd2KdxL72IIk3XMKnUy5YqfDKhrmv3alRkoCXOrrUkP8+tqU3+xvG1Ikivan40cg1g
	NrfKACcI0k8ydp56h7TVmHzFOClJsLEcCBwjggivGXwBJOYZ53LV20ycb4HUKYtrZgOZfT2QFQ6
	ilkQ/IT/IZB+NXKg4NOCzVW4qtBecN+ifNcEgz3wlUuewHlHyJ32IRDY8FD+YH5fVbtMC0YcfKA
	vEpQtUtGttICyG7GarsnVX6AJiBfGXxiUu8Av1un6/Bc3GdWtajeTWNB91OPhllwu2fz5R645jd
	9ZY1weJS/uUOZPmryB95PotvF57weThWmk6pq+O4Cl122yHYIuCFMLq/tNxJRfjnNDQYlBPYg5B
	1ddP1w=
X-Received: by 2002:a05:6a00:94f3:b0:8e4:6372:e239 with SMTP id
 d2e1a72fcca58-8e9e9fed0e8mr4539331b3a.9.1797251330604; Mon, 14 Dec 2026
 04:28:50 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <QDISC-R0QC.v2.r0.20261210030600-1@mojatatu.com> <179724002276.3136.13136276041353052247@kernel.org>
In-Reply-To: <179724002276.3136.13136276041353052247@kernel.org>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Mon, 14 Dec 2026 07:28:39 -0500
X-Gm-Features: Aa3M54qlUHA3a7QGl3EyeZNOhuaYPtRvYM8cWObwyJZBOMswXs_dNjk--2qRaC4
Message-ID: <CAM0EoMnC+rieaiED9quW8OoMk9FfSBFOJ=qOkytOKbzq79Fdcg@mail.gmail.com>
Subject: Re: [PATCH net v2] net/sched: sch_frag: guard against same-CPU re-entrancy
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	rostedt@goodmis.org, linux-rt-devel@lists.linux.dev, stable@vger.kernel.org, 
	victor@mojatatu.com, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 4:20=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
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
> - [High] On PREEMPT_RT, net/sched/sch_frag.c:sch_fragment() can still
>   deadlock.
>

good one.
pw-bot: cr

cheers,
jamal
> --
>
> net/sched: sch_frag: guard against same-CPU re-entrancy
>
> The patch records the task that owns the per-CPU sch_frag_data_storage in
> a new owner field. When the owner calls sch_fragment() again, the call
> skips the bh_lock and saves and restores the per-CPU state around its
> own fragmentation. Calls from other tasks still take bh_lock as before.
>
> Link: https://lore.kernel.org/netdev/20260827092345.2301937-1-fouriezhang=
@tencent.com/
> Closes: https://sashiko.dev/#/patchset/20260827092345.2301937-1-fouriezha=
ng@tencent.com
>
> > diff --git a/net/sched/sch_frag.c b/net/sched/sch_frag.c
> > index 75ee527509196..31590401ecb31 100644
> > --- a/net/sched/sch_frag.c
> > +++ b/net/sched/sch_frag.c
>
> [ ... ]
>
> > @@ -98,9 +112,20 @@ static int sch_fragment(struct net *net, struct sk_=
buff *skb,
> >
> >       if (skb_protocol(skb, true) =3D=3D htons(ETH_P_IP)) {
> >               struct rtable sch_frag_rt =3D { 0 };
> > +             struct sch_frag_data *data;
> > +             struct sch_frag_data saved;
> >               unsigned long orig_dst;
> > +             bool nested;
> > +
> > +             data =3D this_cpu_ptr(&sch_frag_data_storage);
> > +             nested =3D READ_ONCE(data->owner) =3D=3D current;
> > +             if (!nested) {
> > +                     __local_lock_nested_bh(&data->bh_lock);
> > +                     data =3D this_cpu_ptr(&sch_frag_data_storage);
> > +                     WRITE_ONCE(data->owner, current);
> > +             }
> >
> > -             local_lock_nested_bh(&sch_frag_data_storage.bh_lock);
> > +             sch_frag_copy_state(&saved, data);
> >               sch_frag_prepare_frag(skb, xmit);
> >               dst_init(&sch_frag_rt.dst, &sch_frag_dst_ops, NULL,
> >                        DST_OBSOLETE_NONE, DST_NOCOUNT);
> > @@ -111,13 +136,28 @@ static int sch_fragment(struct net *net, struct s=
k_buff *skb,
> >               IPCB(skb)->frag_max_size =3D mru;
> >
> >               ret =3D ip_do_fragment(net, skb->sk, skb, sch_frag_xmit);
>
> [Severity: High]
>
> The commit message says:
>
>   "A call from a different task is not the owner: it waits for the lock
>   and works on its own state"
>
> On PREEMPT_RT, can this wait between two tasks still deadlock against a
> qdisc root_lock on the same CPU? The question applies to both the IPv4
> branch and the IPv6 ip6_fragment() branch.
>
> The owner holds bh_lock across ip_do_fragment(), and the xmit callback
> takes the root_lock of the redirect target:
>
> sch_fragment()
>   __local_lock_nested_bh(&data->bh_lock)
>   ip_do_fragment()
>     sch_frag_xmit()
>       data->xmit() =3D=3D dev_queue_xmit()
>         __dev_xmit_skb()
>           spin_lock(root_lock);
>
> The reverse order happens when a classful qdisc such as HTB or prio runs
> its filters under root_lock, and one of those filters is action ct
> followed by action mirred egress redirect:
>
> __dev_xmit_skb()
>   spin_lock(root_lock);
>   dev_qdisc_enqueue()
>     ... tcf_mirred_forward()
>       tcf_dev_queue_xmit()
>         sch_frag_xmit_hook()
>           sch_fragment()
>             __local_lock_nested_bh(&data->bh_lock)
>
> On PREEMPT_RT without CONFIG_PREEMPT_RT_NEEDS_BH_LOCK,
> __local_bh_disable_ip() only calls migrate_disable(). That allows two
> tasks on CPU0 to interleave like this:
>
> Task A (CPU0)
>   sch_fragment(): takes bh_lock, owner =3D A
>   ip_do_fragment() -> dev_queue_xmit(dev2)
>   <preempted before spin_lock(root_lock)>
>
> Task B (CPU0)
>   __dev_xmit_skb(dev2): defer_list empty, takes root_lock
>   llist_del_all(&q->defer_list)
>   dev_qdisc_enqueue() -> act_ct -> mirred -> sch_fragment()
>   owner =3D=3D A !=3D current, so B blocks on bh_lock
>
> Task A resumes
>   try_cmpxchg() sees first_n =3D=3D NULL because B emptied defer_list
>   spin_lock(root_lock) blocks on B
>
> Would A and B then wait on each other with no way out? After that,
> every later sch_fragment() on CPU0 and every transmit through the dev2
> qdisc would hang as well.
>
> The owner check covers a task re-entering itself. The per-CPU lock is
> still held across a transmit path that can take other locks.
>
> On non-RT kernels with CONFIG_DEBUG_LOCK_ALLOC, wouldn't these two
> orders (bh_lock -> root_lock and root_lock -> bh_lock) also produce a
> lockdep circular dependency report?
>
> Could the per-CPU lock be kept out of the xmit callback entirely, instead
> of adding the owner check on top of it?
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/QDISC-R0QC.v2.r0.20261210030600-1%40mojatatu.com
