Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797462496;
	b=yk+jcnLXbfLAoHUuZRsZ7TfmCnoKxwn9UMMjgJPH/tPgFXOzTd/K5hJBp0CeYVa6V6nT
	 hy65mzQLOtSAe8NB2ytS3n69fepaiF5WzVtbje1UyV0tHP+kCBT+9q1MvMoZd+War+CZF
	 v2NHsdiNY7Hl8K/zVCJt8Rd+BBM8LOWuoLP7SOwwM9aPheJyHnVVQgvFGVHaYCCiHKIfU
	 P5yOODizYyq0WzTKVmMXjW/8iFHYn3DAUkSNh0uEgeXt9eXKp06fZ/mNKR5OLzTMA7iqm
	 /9aeN5qi7OKfZ8/35P4QSD3sz9VrcSEmk7ihbeoPEFt9RMD0T4IPPbr7xan9RREaV4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8JbgJF8B48BvzteuXi8KkwfIyaY6ynzIdLgQStI9pU8=;
	b=Lr6dOSNFejD0Cjij9Uyy4EvGI1k3mud79JIYN+P71AJRZX0+o5CZcxtEo1CR7/uZdKsC
	 t2hNvNbLFSSD3pn29E50HoWhuDT+v3+BkORmv2uYPis7SEuPiLoqaZWplCVu9XbwAumdk
	 79Wh7j1jKE+PHCGMxmaeivgfd29wwD5+8HIgdyA6z/UcBhyK5JetCxOKrCUx9Tt9SAURs
	 dEiU6W1R2EkhJydQIK2X60aE9qxLVmDA4aLRdbGm5yJ//hBpHCw1efidsnIc3mtRKoW3I
	 CEn+R9BRLUxbtko/5XzVFzYk7zxnpbAgp96VSM5Kur01EGlR+2uk2R66t1G5X8ESL9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Tm2U4yGa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F835606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F835606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Tm2U4yGa
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so53141b3a.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:08:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797462495; cv=none;
        d=google.com; s=arc-20260327;
        b=SfVo8RdeqyqzWIld1iM4fUA/XXwazEwUgTahFNzAUcWzn5D2sMHQJClmNIEfbrqCQR
         pvSjpbPEXjqs2H6PhpM3bucQpSJ5iQTGoy5fWO/RynR98K2m9TMFgxv7xbPizwk690Yo
         V9AZPNotb/jhdwKU436UQB6Qk9cUo66rxlWajv9Rr6akMeoLARmyMEUwhxG7a2dhgwy+
         tah6uRcbpNbiR9THwmI5qyMPMZIuv9qHO/dsTAY/09Q/uaD0HrIOvSt2cXt1F3Era0Tj
         uzthY/E/bGDB0y09Aq2tQ6mmrK01vrYwSujGBIvNTNUnmOVz4EEXsgdYIsZs0G2fz05P
         AjpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8JbgJF8B48BvzteuXi8KkwfIyaY6ynzIdLgQStI9pU8=;
        fh=s9+agBPsIJvht/wGnJV5asJd/xuYJtGMhIYUSh4mScI=;
        b=aZyQYlkIuiZfwrX8AXk21CwrcI4mIAq8RrD8VgDjTsD+8jBo899rfIzntSdRGfPoHY
         uUUWnghyyhdwYomBdCwRLpiXRGnkPbFs1V3IAhLaVfM3o9gfTIk0cLFbE+rRpjF4zx1T
         YkV1qUGi+mADmO5dp+A57LbfBdf+xIWYn6/5FIS3T5/H3cBNdUDIlqosOgrvcGL/3jhb
         GhEwPAosmkZzfx2mJ5vl6qcX1FVpWwwDQnlOlBO/3h/geN1K+g9LESGLKLgvLclgYpZ5
         6c3dBObS9LkGft5Z2+4yWh8oMoMzJIsdonxSjoYIV8nCw7T0/SysiyGjRViSgE7M1pYm
         qDxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797462495; x=1798067295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8JbgJF8B48BvzteuXi8KkwfIyaY6ynzIdLgQStI9pU8=;
        b=Tm2U4yGaSXul6SvoNsiE6hKaL0Xh0B0nz1LqIWUjR9dh2ReiTBJGLCE6pVt/upEA7m
         gSD2eb1vFn5h6QnC68UHBtNqIDu51bAEiWK/r/gSiybYxT46T/64ezMFD6MpFcJY+lkw
         mTBNtiXiZBC6c3NiJ0ewm5rN/SdEJuXqBAkRU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462495; x=1798067295;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8JbgJF8B48BvzteuXi8KkwfIyaY6ynzIdLgQStI9pU8=;
        b=N7SWP8adbmOOOB+npbSrcTFpSqzpmyQ/ytH5LBg5DQqnAwtsOiKWXwXAaMYpfna30W
         sQQ/JRSnMsAHwRmTL/FCi1h5E3o4EIxGgeTAG1h++q5Ruz3sqB9S1JS0fk6D+qZYgHpJ
         jvjsDLSNyOQUoquicpqg/3oKI6Km3penLzsNfrVLOFMY7VK+KfnWnX8s8AlJ0NeNl8YS
         goEMRdlh8V7V798kF7fJmlzDHCAojoOH5e4cHTnXgzN2MWJYllrqi6gezi9g0f+9CK5B
         Lxqsd6lir1fTW1cpFpxINkrhWH86N8VHkp+NBy2R8dkfUPuDh4gCxJMbFmtEbh39NIoS
         Y74w==
X-Forwarded-Encrypted: i=1; AL+hErFVs7wNthyJ5Mc8ZOXj0mtpfdVtz2Ioh7kSCEv64sismaUJr68WouEI7idrlDtQUmzDFCzaC6I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjiqPIjZBo3ei8ead7IVMB4iOEGk/TtK8NV+Z9UZjb0A2PpksF
	7eTi4+UFMATD1gnfMUfv2CEQijR2BA/N9eJVz8W77uNLbVDvBMUqFJVN1ppW+DBgznKK8A8FxP0
	0bes3d4INDMUgajev0F3IxkUuXmjMLqRUmlUH5bnC
X-Gm-Gg: AZFdTZd2qjdMXoU6PyO9gBCKL/0L6Uz2gQwe/+iDDkmm7NK6zBgMzjKguodtvcGVkej
	tuL9J3j0689jUn2fV8l816WXNN19QngkbEPEda5gx3dloyvguylazIWuXWHRc81Yv4mkYsOhxJl
	fTIvFAmTBVDEAFWJyIh53hMHeDPrw5iaEAxCuaNA7TFHTCuMtjGlxraGiothAU9zaQ6ERFG7Ft9
	RLOd7iCn2ncxhaowW7EW2HGweP689r5+L5LSyv+whkGe4iDovNt6ppqLycNLsGoMOAiJ8ASOPJo
	V6WJY7r7wMphqoLingyeJxlEcPlmBEnRzAY32Bx3JCLuRTYRAx1RBg49MzS82advu+M2vb9evtr
	TjmCKn9wL7IXP6B5romfKnivYXakBTSuG+TKyMag69lpcdh6tTpdsfr+tJSXq8MU3JqJj0/CgXi
	mHjlKAiFB+tVEs+0EnsrqqRI41FdUuz3qZ//B2HOoOEPUJ/uQGivkv0fpiBw7yww7Nn5jcNI+I1
	E6uczGFQfde2XAwSYpN2RM2oZjDTfSrysXh1pXnj+JWj8WZew==
X-Received: by 2002:a05:6a00:6ca5:b0:8e0:d02a:bba6 with SMTP id
 d2e1a72fcca58-8f08cb1bf2amr3230729b3a.41.1797462495504; Wed, 16 Dec 2026
 15:08:15 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <QDISC-R0QC.v3.r0.20261214121019-1@mojatatu.com> <179746008358.3136.6539067553102843364@kernel.org>
In-Reply-To: <179746008358.3136.6539067553102843364@kernel.org>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Wed, 16 Dec 2026 18:08:01 -0500
X-Gm-Features: Aa3M54p17jdcQJaXBNAOHMvRh6z_tksjWkLT0JqT1uGq0xQqFiLZQFjH-_d5r3A
Message-ID: <CAM0EoM=990_6jf=C7_w-TUxoz1LU4gb1nMtAgjL9Cu3BXyrRdQ@mail.gmail.com>
Subject: Re: [PATCH net v3] net/sched: sch_frag: keep the fragment state off
 the per-CPU lock
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	rostedt@goodmis.org, linux-rt-devel@lists.linux.dev, stable@vger.kernel.org, 
	victor@mojatatu.com, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:28=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The patch's Fixes: tag is too narrow for one of the three bugs
>   its own commit message lists.

I disagree. The older tree (pre-20d677d389e7) carry per-CPU slot, but
not the lock regression (RT deadlock, recursive-lockdep  lock splat,
bh_lock/root_lock inversion do not exist there).
So i dont see how two Fixes tag help backporting at all.. to backport
to the older tree would require a much different patch.


cheers,
jamal


> --
>
> net/sched: sch_frag: keep the fragment state off the per-CPU lock
>
> This patch drops the per-CPU sch_frag_data scratch and its nested-BH
> local_lock. The fragment state now lives in an on-stack sch_frag_state
> that embeds the fake dst, and sch_frag_xmit() gets it back from
> skb_dst() with container_of(). Re-entry through dev_queue_xmit() then no
> longer recurses on the lock or overwrites shared state.
>
> Link: https://lore.kernel.org/netdev/20260827092345.2301937-1-fouriezhang=
@tencent.com/
> Link: https://lore.kernel.org/netdev/179724002276.3136.131362760413530522=
47@kernel.org/
>
> > - on non-RT the nested call overwrites the shared state, so the outer
> >   fragment loop resumes with the inner call's dst, cb and L2 header.
>
> [ ... ]
>
> > The fake dst has always been per call; only the bookkeeping attached to=
 it
> > was per CPU.  The scratch and the re-entry path came with the fragment
> > support, so they predate the anchor; the nested-BH locking change turns=
 the
> > re-entry into the recursive-lock report and the RT deadlock, and is whe=
re
> > the root_lock inversion enters.
>
> [ ... ]
>
> > Fixes: 20d677d389e7 ("net/sched: Use nested-BH locking for sch_frag_dat=
a_storage")
>
> [ ... ]
>
> > Cc: stable@vger.kernel.org
>
> [Severity: Medium]
> Should there be a second Fixes: tag for the non-RT overwrite listed as
> the third issue above?
>
> The per-CPU struct sch_frag_data and the this_cpu_ptr(&sch_frag_data_stor=
age)
> scratch in sch_frag_prepare_frag() and sch_frag_xmit() come from
> c129412f74e9 ("net/sched: sch_frag: add generic packet fragment
> support."). So does the data->xmit() re-entry path.
>
> 20d677d389e7 only added the local_lock_t bh_lock, the
> local_lock_nested_bh() calls in sch_fragment() and the
> lockdep_assert_held() in sch_frag_xmit(). Its message also says it does
> not change behaviour for !PREEMPT_RT.
>
> The commit message here already says the scratch and the re-entry path
> predate the anchor. Because stable selection works from Fixes:, trees
> that have sch_frag but not 20d677d389e7 (for example 5.15, 6.1, 6.6 and
> 6.12) may not be flagged.
>
> Those trees would keep the case where a nested call through
> tcf_mirred_forward()->sch_frag_xmit_hook()->sch_fragment() overwrites the
> outer loop's saved dst, cb, l2_data and xmit.
>
> Could this add:
>
> Fixes: c129412f74e9 ("net/sched: sch_frag: add generic packet fragment su=
pport.")
>
> or else explain why the older trees do not need the non-RT part of the
> fix?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/QDISC-R0QC.v3.r0.20261214121019-1%40mojatatu.com
