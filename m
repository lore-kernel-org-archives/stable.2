Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573137;
	b=TjWH1Ocy0q5ndGjAhwWBlNYowWp5y3D4mXKTo4Rme5fkxM8A3nPsG5tnQ2jPVQhChF5+
	 yFkowBPCR5q2eWvKQx99FdVKEpBIaOV7oTFPyLu7d7+EYm/T2zyIE44gnJQWevtvkihjW
	 AZIC8SzErNAAmQYewYIAAO0WmGIgF/yQJYIkd0kb0BBbRJ1kB02I8wZ/85ExZ7wKvI9Zq
	 7636Jw64+PYXST3PyMG651IWyT+j3KVXgSnYOdawdFwq7EgxTn2BOD7lkiJ6VMRT1BSgw
	 3ZdjgOh6o5L+0DCGgXmPG5TSUkVVpsT7tenZtEzL3HuXkN9ggooyAc3qJPNEuMIwouQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=0PPoM+CJGZoXx5C/Sho8kizpZJN00P/d8nB3wtiaHk8=;
	b=smhUUSxf9zxhOiKa/fSjc1ASuuKTS2bv83g9FaY9jWFnn+OKhphxtoKZj2bgR//tM2H7
	 9UiT6e4xg7zWEy7chlYmH+YbUe55gQ/ur/YfDF+nATP5zfzw3H9AifAclsVlM1081q9Mv
	 ykCFncGNTrnWa5JpY7A1oSZMqj4OfyFMo/kckEv/WwUu504EbqjdHly+f2oC+s2PNGGav
	 dLWOzK82GdC+/uB7H7L5A5G4LNwczgZni2UUEf4lepT3aH/eluPRhfkcVxAJpjBCrWSIA
	 SoSPOnWXKlaBaDnCQ4qkg5Q5kt6NbHus4MY+eowS6Fmz9YTpcWx8hfllmtayEwOq4Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=faz4qRBG;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CEF606A683
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 19:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5CEF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=faz4qRBG
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9210ad74fdeso100046296d6.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 11:38:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798573135; x=1799177935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0PPoM+CJGZoXx5C/Sho8kizpZJN00P/d8nB3wtiaHk8=;
        b=faz4qRBGA6CQk4QiKRyEUD16u4pieO1vga1gyjXO9ca1xWIz92s4M9hXGpKKOvjpKR
         4EVuo8leFJCRE08FGE/vYUxLEyMl2XZxybNqAnuBLlVJ9L3Hz75Lx6TS7P95biLptRMQ
         XWpna/VWThVbV0y9R44EzOoUddLq1Mr1HRZ0NVAOeqTs4ZeztqNFuVIlECyCBA4w9s4p
         CRiREYOAAyY8UZzAub5NaqWw401qvdA9sLF2fHkBBrbhO8o0IGrnAi4pgm6a76gjzLSG
         j9EQZlaWXaBy9xOdIScr/RZf3jtDje5Z8nIyLNJHDzccc/lKK8DKU6kHVYF71etAFaCV
         cNkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573135; x=1799177935;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0PPoM+CJGZoXx5C/Sho8kizpZJN00P/d8nB3wtiaHk8=;
        b=cFFnnIeUPk8tiY1icEHGrTkR6DFUZJ/GnwYWzGguB24TGl8MF0F4hRK0BgEIp1ZtHs
         NNTqB3Gdk5x5uz8XOJK0iflllKkZR+ijrU2jkUdSc301jYAGhkRHnRfY/sL+LFm4e5X+
         hMxiKlpylJsib6Pm7c2eTJDzAdjI7PlmstvB1v+CTaOu33lrL9vf8sj+tp065BlN65fb
         WDcBdQL3ku4xbYknMb4R0ovqc35doD8devJvy4uPEMSxg64qwb3+6pIasI7utdJe//Av
         3nuHpt1ws3ttQtTmnAsO6LMppm3GPLRSdmQ0Uqrb0bRtD2Po5we6m+J7LCXxDsdcAfZi
         fE9g==
X-Forwarded-Encrypted: i=1; AL+hErFUCuXBkYJnMuWed3SWaj8gcXOAgt9m38hq2QT51SBWa8xGfeDwQ3FtXrER0zrKz4XWErFjhGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHA3Nt98rAOT3udKSGnY0MBBCOLI1yKnCYyn9oQ4N25/xcymAgF
	A1uUmXPE2xv8fMF2pLueB5hxUDFDu+NhpF7nMj5lGuEo8xu7cl6gRwHEr7c7dtjC35qv99Bzoai
	7Igza97ul9A==
X-Received: from qtbnb9.prod.google.com ([2002:ac8:6549:0:b0:55d:45b5:2613])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5d16:0:b0:560:2320:8ab3
 with SMTP id d75a77b69052e-5608f42f170mr396301341cf.3.1798573135289; Tue, 29
 Dec 2026 11:38:55 -0800 (PST)
Date: Tue, 29 Dec 2026 14:38:54 -0500
In-Reply-To: <179770319285.3147.13571522478618520266@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218072605.64955-1-devnexen@gmail.com> <179770319285.3147.13571522478618520266@kernel.org>
Message-ID: <willemb.26ccdb186d41b@google.com>
Subject: Re: [PATCH net] net: dst: release the child of an xfrm queueing bundle
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, devnexen@gmail.com, 
	steffen.klassert@secunet.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	herbert@gondor.apana.org.au, ipsec@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] net: dst: percpu_counter UAF in dst_count_dec() during IPv6
>   netns exit
>=20
> --
>=20
> > diff --git a/net/core/dst.c b/net/core/dst.c
> > --- a/net/core/dst.c
> > +++ b/net/core/dst.c
> > @@ -99,17 +99,10 @@ EXPORT_SYMBOL(dst_alloc);
> > =20
> >  static void dst_destroy(struct dst_entry *dst)
> >  {
> > -	struct dst_entry *child =3D NULL;
> > +	struct dst_entry *child =3D xfrm_dst_child(dst);
> > =20
> >  	smp_rmb();
> > =20
> > -#ifdef CONFIG_XFRM
> > -	if (dst->xfrm) {
> > -		struct xfrm_dst *xdst =3D (struct xfrm_dst *) dst;
> > -
> > -		child =3D xdst->child;
> > -	}
> > -#endif
> >  	if (dst->ops->destroy)
> >  		dst->ops->destroy(dst);
> >  	netdev_put(dst->dev, &dst->dev_tracker);
>=20
> [Severity: High]
> This fixes the leak, but it also means the IPv6 child route of a
> queueing bundle is now released from inside dst_destroy_rcu(), and I
> think that can run after the per-netns IPv6 dst counter is gone.
>=20
> During netns teardown, xfrm_net_pre_exit() -> xfrm_policy_flush() ->
> xfrm_policy_kill() purges polq.hold_queue. Freeing those skbs drops
> the DST_XFRM_QUEUE bundles through dst_release(), which queues
> dst_destroy_rcu() with call_rcu_hurry(). ops_undo_list() then only
> does synchronize_rcu_expedited(), which does not wait for queued
> callbacks. It then goes on to ip6_route_net_exit(), where
> dst_entries_destroy(&net->ipv6.ip6_dst_ops) frees the percpu counter
> and clears fbc->counters. The rcu_barrier() in cleanup_net() only
> comes after ops_undo_list() returns.
>=20
> When dst_destroy_rcu() finally runs, xfrm6_dst_destroy() drops
> xdst->route, and the new dst_release_immediate(child) drops the last
> reference on a counted IPv6 route (for example one from
> ip6_rt_cache_alloc() without DST_NOCOUNT). dst_count_dec(child) then
> calls dst_entries_add() on net->ipv6.ip6_dst_ops, and
> percpu_counter_add_batch() dereferences freed or NULL per-cpu memory.
>=20
> Before this patch the child was simply leaked, so this path was never
> reached for queueing bundles. Commit ac888d58869b already pointed out
> the same gap for bundles with dst->xfrm set. This change extends it
> to DST_XFRM_QUEUE bundles, which only need xfrm_larval_drop=3D0 and an
> IPv6 policy without states. With user namespaces that looks reachable
> by an unprivileged user tearing down its own netns, and it would
> oops the host.

This sounds plausible, that the bug is real, but the fix increases
severity from mem leak to oops. PTAL.

pw-bot: cr

> Switching to dst_release() for the child would not help, since the
> count is still dropped from an RCU callback after
> ip6_route_net_exit(). How do you want to close this? Something like
> an rcu_barrier() before the IPv6 route counters are destroyed, or
> releasing the child outside the RCU callback? Either way I think this
> needs to be handled together with the leak fix rather than after it,
> given the stable tag.
>=20
> --=20
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261218072605.64955-1-devnexen%40gmail.com


