Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798833456;
	b=5cF5NvSOuMTAaHODYvKYDX2Wav4kSzP8BTrIOjEHUcOrhSTuZCIgK9CBh1xEiv8gG+/N
	 SCaRuDMpZ3PhLnY0TdRsy+cALyxlnCFXj4/I+YBrM4gA5U0FYOO5rYAMQh6B8EzD+dCPV
	 0+DGSrr52Uad2fCTdwZIMs2koR1aTpdKAXA1fudKRCzf8nY1+uKT1Azx7N2S+VzbCCJPz
	 i2I0b9Q06FdSdt0UTvQx81vjPkXEeZ3LIng63GFV41hXZMQB2zQZgICSB3bQatN9xA2ox
	 e+92a93SRFLMotDPCec2Uh66LEBE+i1GTXDiJV2vCqOQ2mrRWJ0jkG87p06ZzgaIbJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SYk9FwOAUvkx3smZt9Kb7EIj9Gj9UCbcjxJcs/C31Xo=;
	b=3P46XYdP34YlFdgi3f3McmEdGaLykj+kJy3NWeIm85BHsOpLdbzF3W08Jgp7nDed2l4S
	 Eeb0YP/lpXkGw4FuatbEJ8wBdqzKT05l/wRrNFDFZ2XOGHWXHo9EQM+ikKU9ysZF+5Dq5
	 Ap7eruhdWUtOBgbZ/9Z/BfJZW6dTfKnV8s9KrcyeysY7nQm+lFsvymgYtIe+5Us+Pa+gS
	 c9ABtZwSIil+NFl0XRKmUt4W17l/j4DSuj6Kwgb4YTlZ7Ty62l2XnyWmTLHQTkeMhtW09
	 c91MJwIqfQ3eiTeRRULciG0wSnI8ia70EffyWF5OBgHNRQziRkoceNBoEdjsPfHI3vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=anyfinetworks.com;
	spf=pass smtp.mailfrom=anyfinetworks.com;
	dkim=pass header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=ENi8NKbZ;
	arc=fail smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63BD606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 19:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D63BD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=ENi8NKbZ
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-9a39eaa5751so3974073241.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 11:57:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798833455; cv=none;
        d=google.com; s=arc-20260327;
        b=k1H8dvKZaQ39WIQFVLNgJSWFnvINtbi20PpxRmg2XqPRZPkrw88xcsboic8t+ot2O2
         e7tba6nQSI9V5PyDLzR5xQHb7v7Njm37a/arERNkNYybci0fNJ1v0DQxdfvBEGMpMJk3
         iMz/Y23q8FMalXT4TCX8lDopr8J43I7Dn1JxL6MWsw04Yy2FUMH2OmvMZCrnrvUEbNC8
         nl1egFKyb0Ullephp3sTt1gLMS/M7uyWdRJ+eY0xY3kI3xvyAGrAUhA0fy75tM8gPMt/
         O7xm1W4Y4nxmzu0dO319vmaCrUMgJXCyueQHEf+WLF8HI54d2sqNfULqobYYvQyLbT/g
         mAuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SYk9FwOAUvkx3smZt9Kb7EIj9Gj9UCbcjxJcs/C31Xo=;
        fh=0y/qSpKHmTTUJ/gH9sL6oP5j6jLmWAt9sO1aVPPHSB8=;
        b=LcAqT4LuZTQOXhgrIRTQ1yzQACkVF2Oxe3dZvVAsZ0H52z7/BfgGdzmf+C4WNCmY4V
         UDsomyf8LMtViTLDtpqxSvYz4R/MDTc9u0TbvRA0ATreJ3jo0b4HBPJKuzqtdAV98SjT
         NLtmW1nQ7vDexTJThDSygXBu+bxtd4WQzZ9k+9Z3z+3j4OfJ5vCMAlgFRsFIHt0mphxR
         AMWxc5C4wZibLAjFJ5aeQeFBmmAJF7n3hEtkRk1qW7vbcPiwxstkMevJZXVHO3U4cDFB
         Z1B7ozpWOZ5U5NN2/qEgUX/wfmdfAZwdwPDn+GvlGxJXW3nJJnink2F/eM33tRiEWiqg
         nwDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=anyfinetworks.com; s=google; t=1798833455; x=1799438255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SYk9FwOAUvkx3smZt9Kb7EIj9Gj9UCbcjxJcs/C31Xo=;
        b=ENi8NKbZEEVYXNRx1Dq9bHZLr8SL/WRqpStMsPYvlNsUhf/OfvQHo2lLrqfnkmi+mv
         obhjzjhUXQi1S8Terl1NDr47PisKBW6k97fblej+zXJP9VjOUDxjXv17LyU5aZr5SEO6
         kbQ+U7k4X9dbhfAn4MQYKL6fSpN1QS88g5ADgJYtKqFTK30TH8/3c0VvR/M5uYMfRQun
         vnVBkqW2xEcBxoqqADI0+52wBi0d7mm9H1kLvDq/YkPb8u0pTsZvkrt6GkTjGOzagoPO
         EwYGaZjlE8ppIShhhHdZ/RJXMj2jVODa6jUIqy8Lehqn4m/ZVHaRW2ixsWFx6YkP9FMv
         h/Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833455; x=1799438255;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SYk9FwOAUvkx3smZt9Kb7EIj9Gj9UCbcjxJcs/C31Xo=;
        b=1EWF0J+27G3FztdGqJXbfXz3O9LMszl+DgFvWhDoOb2FB1a/L4PiAluPD+lPjVzLzP
         JYR+GYZrB0ZcurLf1kMxMlGXkOJVKEuUVlhybDYkKVhM5R/nT0sXr8FQ7jDymmJI6Shq
         3mq//vUQmUuZaM4Yg7yDrrb96JpOkk3GPtb8Nf5rEuP8kp0cgntNHqdGPYgFu1kAO3sL
         75ZccVDpRZJaET34t58qC+w6WOmntRe8VuKWJ57iCmQYAmLtGTPgrUMjV+5VYTZbM9Cx
         XLMpT/hUD+a2pdOt9ZMJh0b+mXaQqi5jsIn33niEqVWba8ZzuDImu/T8I9vA729OJnY4
         0rQg==
X-Forwarded-Encrypted: i=1; AL+hErFAfK7vtFuddFm7WVF1mYA1X3unvtx5hbbP48022ICQoja99t2UFyM5Y+YIMjOK8/xMmxozU4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCwN7ntfoOVIWtCMJ+N5vABd6uRUrWk5t/sdg3k7hjphRdhiwD
	9+BX+wl2RaO3nDOis3EOgi77MYXeeIMuy6e5vBR2v1ZwENshXTZRjq7VaLl1TJklDxy5b9c9/dx
	SHsnevEAS910nGMhIMeyz6nLG0iQyFsVZGSSQ2Eu2cQ==
X-Gm-Gg: AZFdTZfCaw15dbebQNAJY5n6/3OKZE3CMnYE2Bd439Edtr6dG+U5bwNcssjfOmNkCK5
	Cq/ryGJ8rG+iJdgcPOKVd331kJf42N+54YtzQdVflwIWzLjbRjtchdR9U3oemvidFPaukY4EnSx
	SPMuiF9dZvGqO9tc1NMqsTmYPTJk52k5q7SQZ+8xnMZirQMTXu7gjF9d2IoIuPU1fLyvGwmM5Km
	3H9Pip98szIMBccaipnByh8y1x/31gsBjHf2GIGKyTDzujC/hywZkmmnhVZwevYgB3pFKy1LCZ0
	YsrIg44QWmtrg2VmASHkz6Zc1USIaX0gUQ3uvev+DKzW7LqcYkiqtsbHhekrgmVigL1V2RxTgax
	rT2emwJBjI0UiG+DsznZlNRwkjwmqR3muYM4VKjvsk6G6107Khov6Zii4wA==
X-Received: by 2002:a05:6102:3f55:b0:7dd:b2b7:3c2 with SMTP id
 ada2fe7eead31-7ddbfca2793mr10737876137.0.1798833454727; Fri, 01 Jan 2027
 11:57:34 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228120155.58498-1-pepe.schlehofer@gmail.com> <20261228120155.58498-3-pepe.schlehofer@gmail.com>
In-Reply-To: <20261228120155.58498-3-pepe.schlehofer@gmail.com>
From: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Date: Fri, 1 Jan 2027 20:57:23 +0100
X-Gm-Features: Aa3M54rayDlG6MEY9SFeB4j4oCIUHyfw068OZqQYv_mTwqeJ1HXP6ujJhQbcWF8
Message-ID: <CAM1=_QQQVohQ_25mzMKXQGBRt6eK1kXtjRhor-LG-FMhqzkViw@mail.gmail.com>
Subject: Re: [PATCH bpf 2/3] bpf, mips: Do not use gp as a temporary register
 in the 32-bit JIT
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Paul Burton <paulburton@kernel.org>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	"Maciej W . Rozycki" <macro@orcam.me.uk>, Nicholas Dudar <main.kalliope@gmail.com>, bpf@vger.kernel.org, 
	linux-mips@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:02=E2=80=AFPM Josef Schlehofer
<pepe.schlehofer@gmail.com> wrote:
>
> The 32-bit JIT uses the gp register for one half of BPF_REG_AX and
> restores it only in the epilogue. But the kernel keeps the pointer to the
> current thread_info in gp. Kernel functions that the program calls use it=
,
> and interrupt handlers too, because the exception entry code does not set
> gp again when it comes from kernel mode. With a wrong pointer the kernel
> crashes or hangs.

Thanks for catching this. The JIT does not use $k0 and $k1 for this
exact reason, but I was not aware that the kernel uses $gp to hold the
thread_info pointer.

> BPF_REG_AX is used for constant blinding, but also in normal programs. Th=
e
> verifier uses it for signed divisions by a register, and also when a tc
> program reads skb->tstamp. In QEMU, both hang Linux 6.12.122, 6.18.68,
> 7.3.10 and 7.4 when the program runs many times. With
> net.core.bpf_jit_harden=3D2, Linux 7.3.10 hangs in one of the first tests=
 of
> its test_bpf module.
>
> Use the ra register instead. The JIT already saves and restores ra when a
> program changes it, and nothing needs BPF_REG_AX after a call.

The value of AX may still be needed by the BPF program after its own
function calls. The 32-bit JIT implements some complex 64-bit BPF
instructions using helper calls, for example 64-bit atomics.

Since $ra is overwritten by jalr and holds the return address after
the call, isn't the AX value lost in these cases? $ra is marked as
callee-saved, but nothing saves and restores it around helper calls.

I haven't verified this, but I think adding $ra to JIT_CALLER_REGS
should be sufficient to preserve AX across such calls.

Thanks,
Johan
