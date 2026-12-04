Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360641;
	b=FVsoujutlJkIygJa0Up2RwD+YAPKTsAeMGi098yzkVk3UW8xRoqhimhLIZ+eyGVM+U0s
	 3oYE8OENP0bJ8nk5OUXxwbGJ4cb2LMNllisKWuFVmL1UKD3QKSYGqYibObmMw2hbZQIFn
	 dArl9yBVwwunAIiDwy45DU4973eBnnv45F+L8nK2Dz4/uhaAgRu/m0qBTY+u8LEq8DwsC
	 8erpoSBwlTHkXqU0wd7PUtkCtQ47vXGxhPnADxrmP5vX53MOqtBCixDSC2KzWeAI9kIqQ
	 g5W7ltr2NRH4Ed8WY6EUE/J+1sLTpMsosn5Znli/YmoT/0K1RCqMU6mY/4SKAUrw65w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360641;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nWv1D7Bik3J9rLpFkgOTM7KvDGCDE/husJQTm6wqbVg=;
	b=p2+kgcpg46SJMLnFwj57kIQCU7N7TOOvjOJOs/AEcjOmI3MA9vPbSBhbVGuHtD3bdQDg
	 dLapurigK66Dhp5zSDDGu8TBREoIo+wdATFoLDFe9G1YsqssZrblYwE6AX6UylLbErE6r
	 2Y1V6JB5YnlwEMif86+z2WUacdS7ctCpMgTrjwIpBLBkwXe1dydOt+JyNPeIrislO/Z+Q
	 gPmurzwgk0On3drynESUz4nPu55CAyKHTLgfq6llvznBB5UJTlGAM0QwbrEg2z1mD2Gv6
	 wozB7UULAEux+s4cUXBENm7J2q06qdV7JdNWkdrSbE0QI7VxZREkWmcY9bvx6VrD5Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XW1rJkp+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57655606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 05:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XW1rJkp+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 352391F000CE
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 05:04:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796360641;
	bh=nWv1D7Bik3J9rLpFkgOTM7KvDGCDE/husJQTm6wqbVg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XW1rJkp+O8ddgxGZiwPzW0lCZHDZ1vxUA7HBKIE7fsc/0rgVwXK1K8HSgosVEJWfT
	 c5Cp6uy39Bxce+ebrPlz6OExX7Bbr/Hk+RaJOuFZ3D/P9NzcBll13qvC5orEBtTjd2
	 kKcVag1GS/fIRJRgCOjSWJxsr8T0N+KIuB06bpnfLSz1VP+W9gEKHjsAyJAezrUbrT
	 ecl5ZJ3fzDqUREoyQv8KUH8ALipfclCv+yXMOgtJl2p/3lsTD/VLLLexgvnxtuvwNy
	 HLRjoaoAPzbLsn0nyqomFt208YUOsNk9vSYJ/ClChkZjCstyJ/Dv0YC79UfF89ohG3
	 GCvxnIkZDDA2g==
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so486115a12.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 21:04:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHbPlBTpBabi8P5TtFv8HNoIYI8KvERA8627bgIQ/kLRnjdZMdI9B4koA9qecT0QjNG5GNVM5s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/c5hw+K1g1BXABR1rBfm1/WACHgcPKUo7gmk0v3pPUpeLvYQv/
	4MqfpJ04whzoyxIjZM2P8hf85aoprZYNGaN+Qa+v8R+GFRVaEAL3EIXSIB28/cU/RUZM9S5Y+ec
	KA3b5GcAS3oag7FNHXolNCtqkoq8Jnxc=
X-Received: by 2002:a05:6402:13cc:b0:6b6:ef7f:600d with SMTP id
 4fb4d7f45d1cf-6bcc1641cb5mr463661a12.21.1796360639927; Thu, 03 Dec 2026
 21:03:59 -0800 (PST)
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
 <ee333f31-f0c4-40a1-9a85-f58db3263818@efficios.com>
In-Reply-To: <ee333f31-f0c4-40a1-9a85-f58db3263818@efficios.com>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Fri, 4 Dec 2026 13:03:46 +0800
X-Gmail-Original-Message-ID: <CAAhV-H4ybY_k2Erf1AQgOLXn0-MGSW5kosF+K3K2S7vuixtB0Q@mail.gmail.com>
X-Gm-Features: Aa3M54olcjQRFgguTYtLGucZzXsEjNDi9zajhBooSeUgN6AF5lRgotVOFyyvZvs
Message-ID: <CAAhV-H4ybY_k2Erf1AQgOLXn0-MGSW5kosF+K3K2S7vuixtB0Q@mail.gmail.com>
Subject: Re: [PATCH v2 08/16] LoongArch: membarrier: Add full memory barrier
 in switch_mm()
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	WANG Xuerui <kernel@xen0n.name>, "Paul E. McKenney" <paulmck@kernel.org>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 12:41=E2=80=AFAM Mathieu Desnoyers
<mathieu.desnoyers@efficios.com> wrote:
>
> Hi Huacai,
>
> On 2026-11-28 23:00, Huacai Chen wrote:
> > First of all, thank you for your patch. But after consulting with the
> > chip designer, I found this patch is unnecessary.
> >
> > LoongArch doesn't ensure every CSR write imply a full memory barrier,
> > but it protects all hazards by hardware. This means part of CSR write
> > imply a "dbar 0", and CRMD, EUEN, EBASE, ASID, PGDH, PGDL are all
> > included.
>
> Thank you for asking the chip designer.
>
> If the write to PGDL or ASID implies a "dbar 0", this patch is not
> needed. switch_mm_irqs_off() writes both with atomic_update_pgd_asid()
> on every switch to a user task. This happens after the store to
> rq->curr and before the return to user-space.
>
> I could not find this barrier in the manual. Section 7.3 of Volume 1
> says that the hardware handles CSR conflicts. I read this as: later
> instructions see the new CSR value. It says nothing about memory
> ordering.
>
> membarrier needs the store to rq->curr to be visible to other CPUs
> before the next user-space load on this CPU. A few questions:
>
> 1. Is it written down anywhere that a write to PGDL or ASID implies
>    "dbar 0"? If not, could it be added to the manual?
>
> 2. Is it part of the architecture, so that it holds for all future
>    LoongArch processors, not only for the current Loongson cores?
>    A future core without it would break membarrier with no warning.
>
> 3. Is it a full "dbar 0"? Protection against hazards may only stall
>    the pipeline. Does the write also order an earlier store before a
>    later load, as seen by other CPUs?
>
> 4. Does it also hold in a KVM guest, when the guest writes PGDL and
>    ASID?
>
> If all four answers are yes, the planned next version drops this patch.
> It adds a comment in atomic_update_pgd_asid() instead. The comment says
> that membarrier relies on these CSR writes as a full barrier. Then a
> later change will not remove or skip them by accident. Patch 10
> ("Documentation/membarrier: Update the per-architecture barrier list")
> would name these CSR writes as the LoongArch barrier. Would you ack
> such a comment?
I should say sorry because my previous reply has some mistakes.

Writing to PGDL/PGDH/ASID doesn't imply a "dbar 0", instead, it
implies a "ibar 0".

But "ibar 0" is also enough for the current purpose. It doesn't block
previous read, but blocks previous write, and for hazard protection it
flush (not just stall) the pipeline, so blocks succeeding read and
write.

So the effect is similar to "dbar 0b11000", and it will still be true
in future (yes, I think our manuals should be updated).


Huacai

>
> Otherwise, I would rather keep the smp_mb(). It runs only when the
> next mm is registered for an expedited membarrier command, so other
> processes do not pay for it.
>
> > Another question:
> > You said smp_store_release() is not enough, but smp_store_release() is
> > the same as smp_mb(), and this patch uses smp_mb(). Why?
>
> On older cores they are the same. Those cores run every dbar hint as
> "dbar 0". Loongson-3A6000 and newer cores implement the hints (commit
> e031a5f3f1ed). arch/loongarch/include/asm/barrier.h gives the two
> different hints:
>
>   smp_mb()             -> o_sync()   -> dbar 0b10000
>   smp_store_release()  -> strel_mb() -> dbar 0b10010
>
> The comment at the top of that file says: "Bit1: barrier for
> succeeding read (0: true, 1: false)". Bit 1 is set for
> smp_store_release(). So smp_store_release() does not order a store
> before a later load. membarrier needs that order. Does Loongson-3A6000
> run 0b10010 as a full barrier anyway?
>
> My commit message and the comment in asm/membarrier.h called
> smp_store_release() an "ordering barrier". This was confusing:
> smp_mb() is an ordering barrier too (bit 4 is set in both). The
> difference is bit 1. If the patch stays, the planned next version says
> that smp_store_release() does not order a store before a later load.
>
> Thanks,
>
> Mathieu
>
> --
> Mathieu Desnoyers
> EfficiOS Inc.
> https://www.efficios.com
