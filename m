Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125810;
	b=LF5NGh7drJ0/+EAYhNtWBW0uvG+sP69JbY6xq8IViPC3URTsD6FkSqW3PiiByOOZKVAN
	 huQILNZQ7dhRaeJtE40jP8a4q2+V1Vv0u7VlirLzIUiWX7OGDi2JvYPJED0ERNHvzAfFw
	 30Cbm+PxUPOA8TrdgHhcpRevwqns3dCois65eibO7/kxT57Dlb4uEp70XHrSPVGDlM2xa
	 /2bw0RoKBQOI5b5aL/7Fc3+Fpr6tW1E5dsjp75N52U8/MEkXhUqhO1bWaBbLlSbBhktT+
	 MJMhUwb8y6Rq6WDHD7Z4i2avssGv1BUl/K2oObImAkwYpbdM+YMqIZ5McnCEywMuWXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125810;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3AFqu0TSiwL3IwVAb2tvL6P6HCa38ytD74nU1nAfLuM=;
	b=Ex1rsEMnEPT5GDXSu/MB5g3/+CEFpIHUxmRRNs+7ItnTdiVWqVTsu8yfdubpQ7tIDr5U
	 od1tokuUhMthdWKOBmZh+WZ5hLH4KWXU05OWvFHuT6oqm/foNLUfaMkeB1W3RcE/WNRb3
	 p7BCdidln02kpuEqOv5EVK/wi3EnRaQ/xYk0ZvilpW+l3+4DMoW4NlXBjcEaw9vf1eNhk
	 vZRx4WHolV54jVigLxb2K/t2jUT0wkFQ1H4FZA+6e52rOkuChsM24/0cesqy78zNDUZTO
	 ZMFAeicMkx6XaTBtYz7X3IKJvLR6WEkE3SJ/hJ9G9kbAI9YQiHJ5KKy5hyUR6yzVEtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsrsiXOp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C48E606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 15:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsrsiXOp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 056EB1F000E7
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 15:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798125810;
	bh=3AFqu0TSiwL3IwVAb2tvL6P6HCa38ytD74nU1nAfLuM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SsrsiXOpKdFlpPs7poYTIY00wz7Vn+lnCabXDRIpiAE5PjKILwGxN9/EtIUcTuFHf
	 uajYG46RQl4yXlNJ6Tj+nsXlz+1wV00pQJF5xgIzdIf5ZpVK2F6/hQNSHIevgQ16+3
	 5RQ/jPAvKse5kv3qaILk5taIRcmUDEdYHnr86ddQi/tfbCp2F8EL1KLQgwCTtMZ0r5
	 bqHIyO8tlKRdsuLiqNPsdUDlpXJmtRMREtMzI6TwGivHieDASCMTsjC4BO7p4z73/Q
	 IrVy/SKpK6tJYR1HWjrxTWcDnIvlJ3LK4Q5cFuIAQxbYmAAym3zrZzSV7EZ3ojHH2y
	 tTpQjG492fgPw==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55e785b41fso463770866b.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 07:23:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEC4/IJZ0zmKBf/LKcQWIFQoWO2wBTUkJbm/XZS44Ae/dh7V0fCmZxdwU3ieG7Ra/hiGvkPQB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUwRUkAEE65yl2fG7F3FrpRypvQUFHaKy2ajDKrsErFV+PXhNP
	WMiQAR8+K/ZYpdDaVZb4NCNsbnYG2DxFXpMp6XhOe5/HtQsB36BGvAdSRwS0Ui5d1z+eyOFJHU+
	bPIQ09YpOy6Zi4Zr4wzyyUfYNLPEhXvk=
X-Received: by 2002:a17:906:c10b:b0:c34:e9fe:82ed with SMTP id
 a640c23a62f3a-c59ea80ccafmr589738466b.28.1798125808621; Thu, 24 Dec 2026
 07:23:28 -0800 (PST)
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
 <f8422cad-3d83-4416-b391-292f996da156@efficios.com>
In-Reply-To: <f8422cad-3d83-4416-b391-292f996da156@efficios.com>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 24 Dec 2026 23:23:17 +0800
X-Gmail-Original-Message-ID: <CAAhV-H4+R8gp2StKjwo5oyP5unpDBPJT04A4w3V6w+izOQOW_g@mail.gmail.com>
X-Gm-Features: Aa3M54qwKbLMG1TYXQq7hs_UzFy1ATrRWFj2UIS0_ghWjzyAc1TLCw0kX8PdvQQ
Message-ID: <CAAhV-H4+R8gp2StKjwo5oyP5unpDBPJT04A4w3V6w+izOQOW_g@mail.gmail.com>
Subject: Re: [PATCH v2 08/16] LoongArch: membarrier: Add full memory barrier
 in switch_mm()
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	WANG Xuerui <kernel@xen0n.name>, "Paul E. McKenney" <paulmck@kernel.org>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 12:52=E2=80=AFAM Mathieu Desnoyers
<mathieu.desnoyers@efficios.com> wrote:
>
> Hi Huacai,
>
> On 2026-12-23, Huacai Chen wrote:
> > From deeper discussion with chip designers, I was told that a real
> > "ibar 0" makes previous stores visible to other CPUs, but the "ibar
> > effect" of CSR write is a little weaker (order locally but not visible
> > to other CPUs). But I still think it is enough, because we have a
> > finish_task() after switch_mm_irqs_off().
>
> Thank you for asking the chip designers. This is the answer I needed.
>
> I think finish_task() is not enough on Loongson-3A6000 or newer.
> membarrier needs the store to rq->curr to be visible to the other CPUs
> before a later user-space load executes. finish_task() is an
> smp_store_release(), which is "dbar 0b10010" and then a store. This
> barrier does not order earlier stores with later loads.
>
> Here is an example. x and y are user-space variables, initially 0.
> Threads S and T belong to the same process. S calls an expedited
> membarrier command on CPU 0. CPU 1 runs a thread of another process,
> then switches to T:
>
>   CPU 0 (thread S)               CPU 1
>   ----------------               -----
>                                  rq->curr =3D T
>                                    (not yet visible to CPU 0)
>                                  CSR writes
>                                  finish_task()
>                                    dbar 0b10010
>                                    prev->on_cpu =3D 0
>                                  return to user-space, T runs:
>                                    y =3D 1  (not yet visible to CPU 0)
>                                    load x -> 0
>   x =3D 1
>   membarrier()
>     smp_mb()
>     load rq->curr -> previous thread
>       other process: no IPI to CPU 1
>     smp_mb()
>   load y -> 0
>                                  the stores become visible to CPU 0
>
> Both loads return 0. membarrier() must prevent this result.
>
> The Linux kernel memory model also allows this result. Patch 13 has
> the test: sched-in-release.litmus. I also added the release store of
> the runqueue unlock which follows finish_task(). The result is the
> same. These tests leave out the CSR writes, because the model has no
> barrier which orders only locally.
>
> > Manual modifications need a long time, but it can be written down in
> > the kernel code.
>
> Thank you, but this is no longer needed. With the smp_mb(), membarrier
> does not rely on the CSR writes. So I will not add the comment in
> atomic_update_pgd_asid().
>
> > KVM guest writes its own PGDL/ASID, the behavior is the same in the gue=
st.
>
> Thank you, this answers my question about KVM guests.
>
> Planned for the next version:
>
> - Keep the smp_mb() in this patch.
> - Say in the commit message that the CSR writes order locally only, and
>   cite your mail.
>
> Did I miss something which makes the store to rq->curr visible before
> the return to user-space? If not, would you ack this patch with the
> smp_mb()?
Hmm, I think you miss something (or I haven't made it clear).

I said that writing to PGDL/ASID has a weaker ibar, but I didn't say
it doesn't have any barrieres. As I now understand, it implies "dbar
0b11100", while finish_task() implies "dbar 0b10010". So I think the
"Writing PGDL/ASID + finish_task()" combination means "dbar 0b11100 +
dbar 0b10010 =3D dbar 0b10000". And "dbar 0b10000" means smp_mb().

Frankly, my understanding about PGDL/ASID, memory barriers, and this
problem is step by step. So if I am wrong, or there is still something
I haven't understood enough, we can discuss again ---- I think we are
not in a hurry. :)


Huacai

>
> Thanks,
>
> Mathieu
>
>
> --
> Mathieu Desnoyers
> EfficiOS Inc.
> https://www.efficios.com
>
