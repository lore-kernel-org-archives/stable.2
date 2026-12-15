Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797364680;
	b=m3HtCJA5CxX6xvU9vmTTClU7AJ1+voVSiDBdJG3K7DU88N8T3AEQLH3NcKV/klgaV/0J
	 oOni6lZaVW//izR4YHtETKlGaYx7bol0h59LYr1a0Gpm8ekc1CXC1gU/zYHzZDJsyRlLc
	 jADcPjh2BKH43ZvSWeeVHxUEta1bi0s3T1RT+det0DmTwXk2pYwYiTz9foYmoLCtPV2js
	 iYsHIHmF8Vk12hO7hpmjwgxrYvgcwZCQIj61TXL/h3KnRSIG0aGrZzsJ8c/H1tDz67oas
	 vHO0KbXC/9b7v5OOSSDNQKoL+1rHVRmXtWUsj5MnOdELBvEp5KK3uJkrVCxi6HOTHqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oysot4U2RoevpNhNwpFn69oFEieXgrgFnMiUIMDYOlc=;
	b=kCun1YNRCFtGqotKYH3wZdhNPPc0eaw2mbdf1OaUupS8VoTXg5EeSlLazOYpEbDt66AW
	 3UEGhKNfGYOs9xgUm+mEAD/JjI3iRHampy5ReT2Zi8By/NkfzRFjThoUEDJG9zBaTHM0U
	 QuXBuGAXTFnHPdBJmKPX8GtWqELd+J18bEvjiowrn5ZNFkp9bLKzaNJfrQ92PazvzwMtn
	 Y7Re3G6JI5bSxl1vMIYo8Ef2Occg9xYEciDH9AMCfIJ8HuY/ybw7wpSfTT3oCU7LuApG3
	 wvATiVt1PV/5lRJCVj9sYYf9dP5LpuQkD2xlHtJCqKRjbMm1Mp2xVGInV7XKieIOrQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=VeUf6DWZ;
	arc=fail smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A363606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 19:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A363606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=VeUf6DWZ
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso562374b3a.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 11:57:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797364679; cv=none;
        d=google.com; s=arc-20260327;
        b=AHYp5DQWjJoOed14uYKYOVyA4QKOr5cgvhab3Y2E+7xoTIvY4sDIs73ii6f4RZcEfX
         nPA25X3n9ej9gajQxU36rPVtE31U7UwHhOpyt/pEnMcC/gLxuohhfoBZhZN9yY3E05GU
         fvag/FKioZYFyAnfajcw9i9Qe/2uWuFIMEv9I2+nFg+wZ8dMJBB8ZnvKl4pvboH92Xuk
         mFbyMrO+W9LSoNVFlPEetn+7MMYsIRP9SKT7S/9wSjdYGRtTGiI15B7G4reWkaj68Ctc
         6o7fZPQU1W++apjNIaATf9dOc0E/fzDoNVo7tgLp74JU83zvpyD3CCs2rfxlq94D25Y7
         PbmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oysot4U2RoevpNhNwpFn69oFEieXgrgFnMiUIMDYOlc=;
        fh=tlrGtpg/NP9keoDzhB6TD26Zvw21KOtehFkfHrAcnFw=;
        b=rCRsHxqD0phr/ImyCIxGIaoDjvjm4fsZyBrUgxP7GQoQa5EqxK3A3Ygpp/2hV12tu1
         yNFnaOpaDHkKfzkfyHZT3D8+IB7373G/43hb1CjLUY4rwz2Z2mZ+5UYS+KOm92ev7uF8
         8kUdAhO0hCJFRclm1eilOjgVcOm22huxCZrF3GPRaNZGK8xHryaR5k2Y2G8CY4ojsXBs
         FYCYf4eJOXP3nER2WcpmPKFYGH8IGwhtJYHBMsYt2plvULhDJ2McDgJFttJ4bH3JeCTG
         WKHwk9VPd/GMAdxxl7EURWVnX0R9G2uAA5Wq7iTq9O5IvFJf0Yl/MSH421D8BNFBDRm9
         lg9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797364679; x=1797969479; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oysot4U2RoevpNhNwpFn69oFEieXgrgFnMiUIMDYOlc=;
        b=VeUf6DWZmVDRZC5OlWz8PCsUc6TfwvqhIDhPtDBIdIdl68Pg/l9DB32Df4pizF0Vmy
         pwCK6uwSQpJDVEKOVn5UHosz62aAo4+zsbSgLpY+tGDjYkIlVrKVI/7ZNinh82mK7k8U
         eKXCiAwWYVZpbMCsh6LC6XEO8Dck/R5dc9pnY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797364679; x=1797969479;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oysot4U2RoevpNhNwpFn69oFEieXgrgFnMiUIMDYOlc=;
        b=UjLOirfYuC1ieo9aODEO6B7zI9f5MvcpH9sCTbwQj7XLMHNWUhpw+v1uWuCgBd86+D
         eAOKMSZ+0Sy3k3Cynaivk2Q/iNo2yDiReKPfMq7iGMgBAZHH7EGbz5CjF7/xhvuCxukk
         +vb/oXI5Xl8OBCotxASmlebW7SaN/coW2iNrHksgq+//+Cc/OJ+Djb2F33F2vNoUtyt2
         Jgv2ijnjU99Os2+aFKgojRAWgtFAlf2MPCbS85ALQDHdPkt6OS1SWPfjrRAcoRA28bzJ
         hpcMG1umpDhu16LR+fv+3I1dm7j1GT5goa5VauQBIuw8iHJvtuM4oiqonmSyEPTrqebE
         b2Mw==
X-Forwarded-Encrypted: i=1; AL+hErEymcwlcETC/NP9yg3RK3rSyyqX1UTSClnKb5RD3PDP5pkBVXGLEuSkkY0fRfsISU/5O0KrxI0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFobRzetCfdgf0d6kO89VjPUxl9S2zddJ06F2w6fUKt+c7EBrTT
	IJ+XMHnucZSNogiegJrBTXocLQlEqcz/D1QlsYjlhWZLo0lGr2wO9ew/yH+ceU5t6fEUelp2fzA
	pG8fmS7NDbaA2h36y3mSp+bHSGyzYzR2jwL1yQUOz
X-Gm-Gg: AZFdTZddMI0DFUN1K4N3iWZy0kFsS0gy9GNJfIZCoWF6W0VjHjHXKPTqO4IgZgjlfOT
	HH81JxdfJ/ARIQyfDo+lHKxW1j3HvFypEX6/HyjNccBIUVSYrkQWq96TCALs4V68WA3qTPyAAvN
	Lw2JLd7fnSRPH+bY7frwurtQX9mKd6Zzfc95Z8DCmYJT2Y+EfhTss9gT1e2RMPpDKAGzc2EL5fQ
	ji0HVWU4SX6pzcEyRy0Lzg0McYWvL4YxiWu6ODE2BlBPApXPF1jxhrz+1tYra9cxBarhDgh/KgU
	aHWK8TwkxhyZRcsA2g7cDFAzMYUYam2Dx3kb4S0jplB2mCVR8zA1i6gxLjxwBqUlHZv4bAzRhyZ
	AmGdatfecA5lPko+GDb3BBuGU0FJcTCs7d8aZOD2sXZhBwk1rElcjDzJIGJ2OhfdwALkuBrEoES
	5HrhReWVKHKDBflSocnuolRAsMD0jvS+PymMDf1PYiaqFqEEhAOLOAzemW1vMakT6qpwdLC9/Da
	wWJwMk=
X-Received: by 2002:a05:6a00:9084:b0:881:8b53:f64 with SMTP id
 d2e1a72fcca58-8f08e0786cdmr84973b3a.59.1797364679395; Tue, 15 Dec 2026
 11:57:59 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <QDISC-R0QC.v3.r0.20261214121019-1@mojatatu.com>
 <20261215180733.ntXzcWsr@linutronix.de> <CAM0EoM=ftT_3kgc3ju7G3kDweckbncciG00UbXnVted31qaLow@mail.gmail.com>
 <20261215192719.FnJszyqC@linutronix.de>
In-Reply-To: <20261215192719.FnJszyqC@linutronix.de>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Tue, 15 Dec 2026 14:57:46 -0500
X-Gm-Features: Aa3M54oCbt__hgBCCskI_9q9YQQYiLVX_wJgKwtN-JyKB0YPnWnkpqTiTPoQCwY
Message-ID: <CAM0EoMkjgj6vii56BTSh8SOSKxr=NNXG4P9Uh6SA+Of3cA+q3A@mail.gmail.com>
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

On Tue, Dec 15, 2026 at 2:27=E2=80=AFPM Sebastian Andrzej Siewior
<bigeasy@linutronix.de> wrote:
>
> On 2026-12-15 14:07:55 [-0500], Jamal Hadi Salim wrote:
> > On Tue, Dec 15, 2026 at 1:07=E2=80=AFPM Sebastian Andrzej Siewior
> > <bigeasy@linutronix.de> wrote:
> > >
> > > On 2026-12-14 12:33:14 [-0500], Jamal Hadi Salim wrote:
> > > =E2=80=A6
> > > > across ip_do_fragment()/ip6_fragment(). Their sch_frag_xmit() callb=
ack
> > > > calls data->xmit(), which is dev_queue_xmit() for a cascaded act_mi=
rred
> > > > redirect and can re-enter TC egress on the same CPU:
> > > =E2=80=A6
> > > > - on non-RT the nested call overwrites the shared state, so the out=
er
> > > >   fragment loop resumes with the inner call's dst, cb and L2 header=
.
> > >
> > > Is this also an issue for non-RT? It overwrites the shared state, so
> > > matters or no?
> >
> > It is real on non-RT too, but the ordering decides whether it bites =E2=
=80=A6
> > v3 removes the shared slot, so both cases are gone; i.e it was never
> > an RT-only concern.
>
> Okay. I was double checking because Fixes said
> | Fixes: 20d677d389e7 ("net/sched: Use nested-BH locking for sch_frag_dat=
a_storage")
>
> Which is the commit where I introduced the RT-locking. If it is not
> RT-only then it existed before that commit so Fixes should point
> somewhere earlier.
>

True, c129412f74e9 introduced the feature, but re-entrancy into that
path was never safe; the shared scratch was clobbered from the start.
20d677d389e7 is where re-entry became fatal (RT deadlock, non-RT
recursive-lock splat) and where the bh_lock/root_lock inversion
enters, so that's the regression that earns "net" designation. The
Some context: paragraph tries to explain this.

cheers,
jamal
