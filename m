Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050678;
	b=CNfM10VNgMfHe/IfMva+1WQWKxR7+d7WC9O80epYrJedYphk/KgGtbakc7R99sdE33Hk
	 eJHe18w2AhDu4psd6gZj9yLflXvaa3VQkV+t51vLkL6n69zTUn/CmEqBNX1spR9/3sfTF
	 2hG2APM1DRGhZqHZW8FY7w3LzX6zjQKQQRxaznOFDDzVSQDtSn/wE/PZk7nplvw4dihQt
	 kK7br4Kw7GUhPg8Tncf6YItKFTRxzg51d5qDaa6B17NouCm72sbyovF8K/r1+7u1TvnMG
	 BUXM/rjBOj3CBYl+VPsWus1mk5qpU0HxfyTla/h6thhbE6JvKbLU01H1vStfgKnuvTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050678;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XSEPULP6xD0OOqvIAVM3EIsFfXjgYLVzLSrQ/YfSkO0=;
	b=3eJNtSHxnmMW/JQzNmAwYDudWHFLGP0zx/Esqa+0v/fnyhXtXcQz8gQ1xNT12il7m+P4
	 Zpj0DEmqvOu5MEsbi3Ngyo0ImvW5VGvAkDaf3koD21qp5bKDbVt9vHRyhUIX8TaVR5SuS
	 Wxo//EZpdaC3iDv9LiFZYNyToY9nKcVVWaZEw2jm8hivz5ZN6coRhpZxXegfA+wodogwH
	 /aDU3XECdK8wDci4nUO94CTiq4PRZchlUE7arUsZni6tRg5zvHnRHumpf9VJ1HcnBrj3X
	 QFvR9b+iMcoGbVTv1WqitWBTf8WBhDQK9Kkztse9cVcoj0P+80b5l8wlGjfnElpFrQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIKDPfEh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DBEC606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 04:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIKDPfEh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C14F1F01565
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 04:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797050677;
	bh=XSEPULP6xD0OOqvIAVM3EIsFfXjgYLVzLSrQ/YfSkO0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nIKDPfEhwSRyw/1Bo/fhL4awynuT49zARIXhx+sz/Orsti1zvNwLO7JZO3X4gHzGq
	 nBkPuVst+qN04gS0XPZI86Ws4Wpx+gqlfirlmoI2Q5Kujx5nEGyw4HQ8/lBNY/hSx4
	 8VNChNPVwx0wYd1CpAv50+9vWzKey6y+iMmuj70NSWx0RdEPa4qBop/pEOtl7DIQ/H
	 QL3Ma1FCHBmGK3BYvClyIKXo+KPxQ6D3xH2oU7D1KiBYqC4Fp8YVkYk17z51IFO/q5
	 mhdAHpo5+LBEkLzZ3n+NPDGoCDuqJrx/zXjjYlUl8zGUvvC7u/aHsxaN+aZ/27Pwbp
	 t1vp9YrSu4vzQ==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c530a7692bcso231170166b.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 20:44:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEhGEvNb4RL96sAPNxka5ebmDVCM08zIMWnEV+PXk7X/9pjVPUWpSe0Y7puRM4EFI3SDxy1GzA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/n+JGEhIZYXC33PJDqsFRodqpVHJMCeJ1Y70/yixegnv+Vc/08
	wQfdSCAggq3JULhkwJ/YP12kIbUIHA8AJDtAd0xjIbzlpaQaMUvQFGE7Sw4fOzPYiiDAzaOOdu9
	x8iuEtx7yFvUzgrTbh071I13Kwf0ezEY=
X-Received: by 2002:a17:906:7310:b0:c52:750d:881c with SMTP id
 a640c23a62f3a-c55f3bf1f61mr557466b.42.1797050676558; Fri, 11 Dec 2026
 20:44:36 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210083855.482119-1-hui.zhu@linux.dev> <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
 <5DB37449-98A0-4755-A3E9-0BA487BED23C@linux.dev> <20261210192531.eab18d91d2400ef411dde389@linux-foundation.org>
 <CAO9r8zMkr5YFCXzJcK78uY+gakEsX4DSSOpaZOH=aefO9_sLqA@mail.gmail.com> <axykLT7fJrLzXBG4@thinkstation>
In-Reply-To: <axykLT7fJrLzXBG4@thinkstation>
From: Yosry Ahmed <yosry@kernel.org>
Date: Fri, 11 Dec 2026 20:44:24 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOgdV3QqVncehihF7Y7eXU8rD+5O-oBrhaBrD7noyr+nw@mail.gmail.com>
X-Gm-Features: Aa3M54q7C_o6S78AbOlYLfC60vs1zUum3p4qrmTt-ATUIjB0oyL-GYVEELTsbug
Message-ID: <CAO9r8zOgdV3QqVncehihF7Y7eXU8rD+5O-oBrhaBrD7noyr+nw@mail.gmail.com>
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
To: Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Muchun Song <muchun.song@linux.dev>, 
	Hui Zhu <hui.zhu@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 5:43=E2=80=AFPM Harry Yoo <harry@kernel.org> wrote:
>
> On Fri, Dec 11, 2026 at 05:15:17PM -0800, Yosry Ahmed wrote:
> > > @@ -915,17 +915,6 @@ static long memcg_state_val_in_pages(int
> > >  static inline struct mem_cgroup *
> > >  get_non_dying_memcg_start(struct mem_cgroup *memcg, bool *rcu_locked=
)
> > >  {
> > > -       /*
> > > -        * Fast path: the caller holds a reference to @memcg, so read=
ing
> > > -        * its CSS_DYING flag without the RCU lock is safe.  The RCU =
lock
> > > -        * is only needed to walk up to a non-dying ancestor, which
> > > -        * happens only while a memcg is actually being offlined.
> > > -        */
> > > -       if (!memcg_is_dying(memcg)) {
> > > -               *rcu_locked =3D false;
> > > -               return memcg;
> > > -       }
> > > -
> > >         rcu_read_lock();
> > >         *rcu_locked =3D true;
> > >
> >
> > Do we still need to keep rcu_locked around?
>
> No, we don't need that anymore.
>
> 7ee68fff2ba67 ("mm: memcg: redirect stats updates of dying memcgs for
> all hierarchies") made it unnecessary.

It was still needed until this revert, right?

> Sounds like a good follow up?

I would honestly just fold it here.
