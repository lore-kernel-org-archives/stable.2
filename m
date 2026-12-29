Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798576363;
	b=FEHjuN6eueVUbRDvPdgq2hXeGDUQgNRWvzboQuUM2ysCWVfTPwenFjprqNYSObxU6C2P
	 WSHx7K0kJsN8UbVQmtoCf4ARjIeCXqg/mY6DubDAfS3fIS3u6f3FbDZ9ZRCmjDK9SI75Q
	 E/vZNrKTuzAm+CTMLanpBb5uTeQHPMCzD6usAtDN8xdOOUi57iKvKaf2tkMiTjui/8mnZ
	 0zHI+zWyeaHuMcqRsLUedXY8mKDXDI3dpNtiUIp0t/hB3KqmGg2IzlwNbM3GvfgUQSSyV
	 XIbugXp0Lf5VeYNP1lONQu3wNi1vL5+4JsTGvztDWkGBND78SIyt51DkV8ehKZpkc6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Otmb6NzkMULd8nvAwfynGCc8U/ILudlC94C0LYwg2rs=;
	b=OZOgJCZ1L+elqK62u/23Ptb5VNYpyfyEjYcIy3Tug6heVDhSRhnnocCpzCOfyxFip0Ge
	 o0SaUujmpyR7kYEkeLUvyRiMXxTviRRoB2uEB1jvCDq6LkTi1OVExThfd5xWBdiuRLJQp
	 4yDte9DK87OjrUaa9dQqkKvQTxO9fLexmya6O4kaenjYhVf/vZLPMOKqTQxlB/YSqkDh8
	 LiPK5klKKZUU2K/cuS2fFenHuvs89M7syk3Bu5fklwJMClRoc3M9rt2u23NgzGQETRIs0
	 qLHk4WTiOxCcKFDHcZANqBDak7d2E/Qgx5+67kg15aQ1nSgoMrP9wLeuFZGE9lpsVcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8aKFebo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05853606A682
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 20:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05853606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8aKFebo
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso3836387eaf.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 12:32:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798576361; cv=none;
        d=google.com; s=arc-20260327;
        b=c9PLEV6KRbBmHGqu99eKWP4YqPw2+7B6CyhEzahlIYJZ0OUNoaH6F3WhzW3tmZDwSP
         bHpN+AYyMLyjxhXBncrlA5MXC6tdpZAA9bfi9KANNC38C3JXaYwkYZ69R/Mp5CiZV5h/
         Oxkl1aW1MhyZgFSoAjXX7Y9JC+NxyZg9NMHQ1iv9XImrkmUN/JmJChiaRqJVz3B5m+fo
         j3Ukx5T+REC7jR9zzPQ0RbPtCTND/ZSfL59Q4sRMJGbhJ2Kzsgk7H7Zfd/tHjkdSMHwS
         NyFNpAQet61AMqVWDPpd2/KxxzOQNqdz4Yq38Xs+AVlH3ts5HPti4qNt0WjyTObo4FQQ
         hYbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Otmb6NzkMULd8nvAwfynGCc8U/ILudlC94C0LYwg2rs=;
        fh=WiZfrcD3qrfBI7qJX4KW2yTcz6YAiqC8jMArDMhQBw8=;
        b=fvMrYnI4+x9YvN4l/FEE1Dbxk8lx1kQCQW0MhWBzvTxdI8Vb1ByIBjcs5iCWAa2nGD
         seUWT3YZiLWquypK0ye1Q4Yz18CUZOrzySKG9NMu7e9aqmTZY9FK8ttwOaT6ST7Lz/v9
         H2BNa+951gVqDq8XFjnQyLTMvbwSPL+JFpTKjme9wWx1XGWhk/bfqc191wpUDkxsJosd
         KE0mMwRgm4TXp/+Q1WDpkQ1cFneVaCEXRoyufxDn9tba2l5/JfAh5nhCsANhV909/tOI
         +pochEd6XhgwybVm8MH8UZW29ZyCJy69w6LL8DrBAtXBnbxx2yUTEwbRL+TrTRJuUKQa
         Fdxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798576361; x=1799181161; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Otmb6NzkMULd8nvAwfynGCc8U/ILudlC94C0LYwg2rs=;
        b=A8aKFeboLUV1bZ61Gfyt1SQIEuAmRvgKWF/gIw9x9HqVpwg94y2z89W3IE7sB+jeY+
         0jBi37StzhvsxH+y1qohN4gbVNvE7ZLwCASHoCaV2PfWkmCaNqzyOVsy+S+McWHcIS6x
         giQ1EOwHO1bZox3Q7YjiSCslI1Jt3eGK4/KPo9U0Jn9eOJHGmChWPwBijKQlEkSDsoPh
         myG0Vu+tVE8Cr5txnVyyQfwzAxW5utIW6Bcr10nqbNLMhVldDNEfrurf0poczyZNYXXj
         QRYWf+CAf1fQjya2quiR3Mcu3PnDGO9Q7gKFtzEyvfUFRpZW+QrzqjAr+DYUdMqUbsOQ
         BOnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798576361; x=1799181161;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Otmb6NzkMULd8nvAwfynGCc8U/ILudlC94C0LYwg2rs=;
        b=j2lwjRcGj2cPkMeopgKVLApBPkQr+iqzI7JJGWgBW7SuhY4O6MhOo40bdUpAaSK8hp
         iilRXwTkpVicbwWuVNhjdbn39xj0pleBGqJO719RfT5z4RWqcz7VgDCSsPTiirs178d8
         1sFlYIAJ0alcFSRhEzEophJuxvIxST7IW24rT3nucvjD9R6QYKgVLpCNoUO7WdCEImin
         wx4F051+PdVGw0TDg3cis/dIUL9a/EUqCj+m7YCmAYP9EcDUPoNXEcbmPKomzRtZsCon
         tB8vc7PcjasExS5RK3IbuWw/W7qhppOnuj9Tdt3Z6W5FhsOAvIREyndUoOBCuEEZojXR
         agrQ==
X-Forwarded-Encrypted: i=1; AL+hErEPNedHi+ULvek7hov2yKELR/M6whkoOKC4VpcLktcZIVN2KknkTjfuC8Vo4emM/zXolhgBjtE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPTAmcW/Zj3nI+yHIpJxGvgC0wcsiAQ1eVLBZNqFE4esek9ebV
	FbxUsNCIdPrJMEZcrv2FilI1MNSfcx01nKfmDZV2goCwahsRllWIcnZqw6/yD8YgmluElFgJ75d
	C+ou8SCBWQ0Gwdtq/YABGd8FHAkFa/Zg=
X-Gm-Gg: AZFdTZcuNy5MjBJqb/dOlp34nYzRIRyoOHkJ4LOVNnlvFs9UrWo0Mcl0qVSyc2ZrAwH
	a9xy5pVn5bWnnSyEkVccSJFLdMcW+b8RFBRn4qpql3INStoRoZCancVpcwMlUWzHzHoI+CjEePD
	szrgLQqq+T8RxnAMxMAeoivBq8EsEd/hpabmlauG931tv+7tiPcdccEcNlmR5XQ04mXP0rnp/ba
	iX79LIpz0uvTcQao18B+K5+os+7G46XBTrJatuOMKCV3Ka4c+hOOUE7pDMaRJYkrljQXGEDeMj0
	vdz8WkJTVclMbOoFs++HF6VlettjGmzBDrr2/zSMv+eMz2xv4t8kGzhuprcL4GrgY1MnuNDmuhY
	uWRTQG+BdvYS1l6jvDtuQ2cBfeB951946DzvjLdBAynaFWziEZapsg5aXLaseEIKdzYOtjaM0oj
	A/3DP/30XFe6VY
X-Received: by 2002:a05:6820:1891:b0:735:5e86:a959 with SMTP id
 006d021491bc7-73ac5248e57mr20400789eaf.38.1798576360713; Tue, 29 Dec 2026
 12:32:40 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218072605.64955-1-devnexen@gmail.com> <179770319285.3147.13571522478618520266@kernel.org>
 <willemb.26ccdb186d41b@google.com>
In-Reply-To: <willemb.26ccdb186d41b@google.com>
From: David CARLIER <devnexen@gmail.com>
Date: Tue, 29 Dec 2026 20:32:29 +0000
X-Gm-Features: Aa3M54riFj40IdqGZiyM7L_nQx5ZLLV4NCvtqZEfkP9UHSo4OrG6mRqJd_pXRH0
Message-ID: <CA+XhMqzp-XkyNiWBbD3TbvbC7j=4J5KJ5ZmCRMLuc2FG2+c8vg@mail.gmail.com>
Subject: Re: [PATCH net] net: dst: release the child of an xfrm queueing bundle
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, steffen.klassert@secunet.com, 
	netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	herbert@gondor.apana.org.au, ipsec@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 29 Dec 2026 at 19:38, Willem de Bruijn <willemb@google.com> wrote:
>
> netdev-bot+sashiko@ wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue(s) to consider.
> >
> > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >
> > - [High] net: dst: percpu_counter UAF in dst_count_dec() during IPv6
> >   netns exit
> >
> > --
> >
> > > diff --git a/net/core/dst.c b/net/core/dst.c
> > > --- a/net/core/dst.c
> > > +++ b/net/core/dst.c
> > > @@ -99,17 +99,10 @@ EXPORT_SYMBOL(dst_alloc);
> > >
> > >  static void dst_destroy(struct dst_entry *dst)
> > >  {
> > > -   struct dst_entry *child =3D NULL;
> > > +   struct dst_entry *child =3D xfrm_dst_child(dst);
> > >
> > >     smp_rmb();
> > >
> > > -#ifdef CONFIG_XFRM
> > > -   if (dst->xfrm) {
> > > -           struct xfrm_dst *xdst =3D (struct xfrm_dst *) dst;
> > > -
> > > -           child =3D xdst->child;
> > > -   }
> > > -#endif
> > >     if (dst->ops->destroy)
> > >             dst->ops->destroy(dst);
> > >     netdev_put(dst->dev, &dst->dev_tracker);
> >
> > [Severity: High]
> > This fixes the leak, but it also means the IPv6 child route of a
> > queueing bundle is now released from inside dst_destroy_rcu(), and I
> > think that can run after the per-netns IPv6 dst counter is gone.
> >
> > During netns teardown, xfrm_net_pre_exit() -> xfrm_policy_flush() ->
> > xfrm_policy_kill() purges polq.hold_queue. Freeing those skbs drops
> > the DST_XFRM_QUEUE bundles through dst_release(), which queues
> > dst_destroy_rcu() with call_rcu_hurry(). ops_undo_list() then only
> > does synchronize_rcu_expedited(), which does not wait for queued
> > callbacks. It then goes on to ip6_route_net_exit(), where
> > dst_entries_destroy(&net->ipv6.ip6_dst_ops) frees the percpu counter
> > and clears fbc->counters. The rcu_barrier() in cleanup_net() only
> > comes after ops_undo_list() returns.
> >
> > When dst_destroy_rcu() finally runs, xfrm6_dst_destroy() drops
> > xdst->route, and the new dst_release_immediate(child) drops the last
> > reference on a counted IPv6 route (for example one from
> > ip6_rt_cache_alloc() without DST_NOCOUNT). dst_count_dec(child) then
> > calls dst_entries_add() on net->ipv6.ip6_dst_ops, and
> > percpu_counter_add_batch() dereferences freed or NULL per-cpu memory.
> >
> > Before this patch the child was simply leaked, so this path was never
> > reached for queueing bundles. Commit ac888d58869b already pointed out
> > the same gap for bundles with dst->xfrm set. This change extends it
> > to DST_XFRM_QUEUE bundles, which only need xfrm_larval_drop=3D0 and an
> > IPv6 policy without states. With user namespaces that looks reachable
> > by an unprivileged user tearing down its own netns, and it would
> > oops the host.
>
> This sounds plausible, that the bug is real, but the fix increases
> severity from mem leak to oops. PTAL.
>
> pw-bot: cr
>
> > Switching to dst_release() for the child would not help, since the
> > count is still dropped from an RCU callback after
> > ip6_route_net_exit(). How do you want to close this? Something like
> > an rcu_barrier() before the IPv6 route counters are destroyed, or
> > releasing the child outside the RCU callback? Either way I think this
> > needs to be handled together with the leak fix rather than after it,
> > given the stable tag.
> >
> > --
> > Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/pat=
chset/20261218072605.64955-1-devnexen%40gmail.com
>
>

Hi Willem,

Thanks for looking. I had a closer look and I think the bot is wrong
here: it missed that unregistering loopback already does an
rcu_barrier() in netdev_run_todo(), after the hold queue is purged and
before ip6_route_net_exit(). So the bundles are long gone when the
counter is freed.

I also tried it in a KASAN VM, tearing down 40 netns with IPv6 packets
still queued. No splat, and every bundle was destroyed before the
counter. Without the patch, all those routes leak.

Happy to send a v2 with this in the commit message if you prefer.

Cheers
