Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798800993;
	b=zPUv5CQLkuH66EoCz+PDp1gwDzugY0x8D0u2zJgEWBpILHm3tExpHRyKUyxUuvDjmzXP
	 QeQ50F+GT2nskF9cK+5/QdVda3re2b3dFuTCOV2SbxcHevvO7FDufzHH2K1jHG2pSVBMy
	 r/lUYW1WJkUjUOG6y9hDeNx/VS/adUVM+qdekMQewW6qE1bT3wkjuBq+S+NTVwebu3qjr
	 qR3878mnwdxuQuiJ6fBIvCUSW4o8QNuX+1r9U9veH00PcUs8rP7/vS5iXBobd7+mqUAn6
	 Kx8B6JWdLwfkHq6+vFd1Wx4HiPyRQBlL2dprU9ciWSclUTo/cF5q5ebMONgavzKDzDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798800993;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XYc3I38tiOJdTSZbaeaiZjXCJ8tmYPoeeUIBSBqjcOY=;
	b=CrH61OaEZb4TkeORIlpshE1qCSzNCLBYchDXB1IAzla3nyf2YYFeNpo/2Y7pl+/fXZZR
	 uVl8BODalCZ5e0VKoSyVKzfv+kHmZm+TPHGyHUcjmL5TUP88SorHHIB64/tlpSI4JTl6m
	 Km2Hn6nPSdMXp6jm3C+9Nwd2K7kWin/jdUjY8RTh5n77uUryNZR0vkCO3aZhmmn+1Mn5H
	 VrnwNy06siSRsaT9vX6mR3Kdr60KkNQ91XUnOlVT1KbYmyeovf64bJ+F2SUKHkVWSev87
	 H/kGvNoEvxsQP5iZe2QsWeKPgDWLf+pzwjwYLUisFRtLnpo80vrgHq9uyP0EhECFelw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McNNoUQZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DE6606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 10:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McNNoUQZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 929761F000CA
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 10:56:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798800992;
	bh=XYc3I38tiOJdTSZbaeaiZjXCJ8tmYPoeeUIBSBqjcOY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=McNNoUQZ3iMLz2gPcFiRiQg0lPXihsh95MNthMH5SViwb666sErZsRzkdy9i5PYAk
	 0p8VT5hIdHvyRn+ekeWlhB6aOpzZkvfFUYka8YdYiND7F8KXG7AqMxCUcssGZVUL86
	 94hER90HA7dFk3X5QcnjVw46CCXCEMKDQ0X1y2BljfsQcDo4eKlgPHrpEC57yVVYcw
	 n8j15zA/SusC5YX8BDmZWmFCqg5ynId5Ly+QZi+LmwG8eZx5do9FEZ0bXKt6TXR4ZZ
	 BWW3tS8NaNe9gVBYibNJujjPEoKhCMQFIW4kKXyXdUGUlTLK71Rkm7lUQ42dv/2OCc
	 S6HK6fcX6QyIQ==
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6e37784cd88so862183a12.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 02:56:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG9clBjLdXAxeA5awUyYcHAUnq2lTq3Jwo+tVoBqp3saot94Z2SmDeZW+O4ngI9hsPeDtQDw68=@vger.kernel.org
X-Gm-Message-State: AB4q+uGz11b5W5yJfgmXtmyIK7nXIklZ7xZozSMJKXJdENnd4iUm2y+N
	IVsZSpujYW+2u7iLxBUL5EQwkKRUKUM9vfrqW8xXdOKMhqfQUIvuFBa4ReG07puM81+aiLk62KJ
	MpnFO07ClieWcZ4szlvleLi1EZJQAerw=
X-Received: by 2002:a05:6402:2709:b0:6d6:6770:99a2 with SMTP id
 4fb4d7f45d1cf-6d667709cacmr12534429a12.27.1798800991311; Fri, 01 Jan 2027
 02:56:31 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127185822.158216-1-mathieu.desnoyers@efficios.com>
 <20261127185822.158216-9-mathieu.desnoyers@efficios.com> <CAAhV-H7b5trXwZX6tUMz3DbMAS+vz9xKr0M5Hz0PQc1VsN9vLw@mail.gmail.com>
 <ee333f31-f0c4-40a1-9a85-f58db3263818@efficios.com> <CAAhV-H4ybY_k2Erf1AQgOLXn0-MGSW5kosF+K3K2S7vuixtB0Q@mail.gmail.com>
 <054ad46a-46bd-4e04-8479-4bc3b19637fb@efficios.com> <CAAhV-H4fKNpx2UXiPXM=rLrgVkcx0zNWLPqArWoKQcRFa06hZg@mail.gmail.com>
 <f8422cad-3d83-4416-b391-292f996da156@efficios.com> <CAAhV-H4+R8gp2StKjwo5oyP5unpDBPJT04A4w3V6w+izOQOW_g@mail.gmail.com>
 <14808950-1d8a-4d47-835f-fbdee1280d15@efficios.com>
In-Reply-To: <14808950-1d8a-4d47-835f-fbdee1280d15@efficios.com>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Fri, 1 Jan 2027 18:56:19 +0800
X-Gmail-Original-Message-ID: <CAAhV-H5wrB=8hv=isg1aNuc+uCe7sj0p_V6uoFyWdfe8XEOykA@mail.gmail.com>
X-Gm-Features: Aa3M54r3nzWZsgeQqxF0IitUc1SJtI3_CL0wE37lloJc-2x93orGj0Mh3fKFxnE
Message-ID: <CAAhV-H5wrB=8hv=isg1aNuc+uCe7sj0p_V6uoFyWdfe8XEOykA@mail.gmail.com>
Subject: Re: [PATCH v2 08/16] LoongArch: membarrier: Add full memory barrier
 in switch_mm()
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	WANG Xuerui <kernel@xen0n.name>, "Paul E. McKenney" <paulmck@kernel.org>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 25, 2026 at 12:53=E2=80=AFAM Mathieu Desnoyers
<mathieu.desnoyers@efficios.com> wrote:
>
> Hi Huacai,
>
> On 2026-12-24, Huacai Chen wrote:
> > I said that writing to PGDL/ASID has a weaker ibar, but I didn't say
> > it doesn't have any barrieres. As I now understand, it implies "dbar
> > 0b11100", while finish_task() implies "dbar 0b10010". So I think the
> > "Writing PGDL/ASID + finish_task()" combination means "dbar 0b11100 +
> > dbar 0b10010 =3D dbar 0b10000". And "dbar 0b10000" means smp_mb().
>
> Thank you for explaining this. I agree that we are not in a hurry.
>
> I don't think that two dbar hints can be combined like this. Here is
> an example with two barriers from asm/barrier.h:
>
>   smp_rmb()   dbar 0b10101   earlier loads before later loads
>   smp_wmb()   dbar 0b11010   earlier stores before later stores
>
> Combining the bits in the same way also gives 0b10000. But smp_rmb()
> followed by smp_wmb() is not an smp_mb(). Neither of them orders an
> earlier store before a later load.

Do you means

write sth
dbar 0b11100
dbar 0b10010
read sth

can be reordered as

dbar 0b11100
read sth
write sth
dbar 0b10010

So smp_rmb() followed by smp_wmb() is not enough for this case? (In
other words, these two dbars are full in the high level but have a
hole inside).

I think read sth won't be before dbar 0b11100 and write sth won't be
after dbar 0b10010.

Huacai

>
> membarrier needs exactly this order: the store to rq->curr before the
> user-space loads. As I read the comment in asm/barrier.h, neither hint
> gives it:
>
> - "dbar 0b11100" (CSR writes) does not order earlier stores.
> - "dbar 0b10010" (finish_task()) does not order later loads.
>
> The CSR writes may do more than this hint says. Could you ask the chip
> designers about the test below? It has the same CPUs as the example in
> my previous mail. curr stands for rq->curr. curr and x are initially 0,
> and on_cpu is initially 1:
>
>   CPU 0 (membarrier)         CPU 1 (context switch)
>   ------------------         ----------------------
>   x =3D 1                      curr =3D 1
>   dbar 0b10000               write PGDL
>   r0 =3D curr                  write ASID
>                              dbar 0b10010
>                              on_cpu =3D 0
>                              r1 =3D x
>
> Does the architecture guarantee that r0 and r1 are never both 0, on
> current and future processors?
>
> - If yes, the context switch already has the order which membarrier
>   needs. I will then drop this patch, and add the comment in
>   atomic_update_pgd_asid() which we discussed.
> - If no, membarrier needs the smp_mb(), and I will keep this patch.
>
> I will wait for the answer before I send the next version of this
> patch.
>
> Thanks,
>
> Mathieu
>
> --
> Mathieu Desnoyers
> EfficiOS Inc.
> https://www.efficios.com
