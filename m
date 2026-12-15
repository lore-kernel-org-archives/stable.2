Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797334973;
	b=QAEKuc6Y1rrOPgnCYCK7nvlIduarcMhbm3tT+oA8dWK6hMQn/t/7V9QTkN+IHI6+lejL
	 xdeLSfpid6kZwWKgvTSiSdy06FlJYMAqOPJigE1cbuoVJtHYDVsWDPZdqWmG3hTpZhF5b
	 m/mTul1Kcp4bM2uC4JS5EXgi7MH3fcsAcl14IqeQgw26VtKOWF/EJOHYEy6OjqbPAeNH9
	 iQ0iakJa7zWpAf4ULoVfPLoVasQoBdCdX0LJxF1cVN8xSJ6aaOUZk+7ucitKPmiJzVP5x
	 JgbMnov0VtmHkrE24I5IAowAAhV/uzbYU19jtVb3ANVdUC4uu+9rJvTN1PG1F9+6mGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HpS3LTUaoISiK6sjSlGJNf5Q719W0CK795s5VhxEDn0=;
	b=YLMQoLdmsjRbs0jTjTP1rcpvBFg01c5QFIRxmpnAPQeBOw/YmfKjYLCQGMOX/ikSqHk+
	 YqsKDn0DSUX9TOyGjrO7FRTZ3sxH2LYY7PDg75vWKdC1UhLZWA7VNwn4YBy+SCp/q3+2m
	 Y5rkowtnDR6iqQlmeYmfc7ytHkEdbo46tgJNcBaL3jeFe8hBV1EwVC+qv9Jb3DuLDcu+8
	 vyA2dGCiJJrsJgHJL5t+7mmpyP3saip+S+HXOOqKvwvK2p+iPka9V1AroyFnS+WCSoxNH
	 9ipcIlEgFCW6HhmmfqPVGl2+xSzTUHqKIQgvEqKXxonf9lPtrF1kYmrgqqZPBoIQHdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=ODpfkNL3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448ED606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 11:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 448ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=ODpfkNL3
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf7625cso840740eec.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 03:42:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797334972; cv=none;
        d=google.com; s=arc-20260327;
        b=Gos4zfpTVAHLSY5/t3AfqmMjz7bUjb41Ntavgd4VAv+3hOUNeSRf76D9Z3wulEcNLl
         8NHq72z41p+WcHBXIws1N5vGdKUxCtFEry+f8u/PqSZR+gQd8OHfemLr8H7PF70F5XGQ
         J1DMm0T4mqHqwHkTVQICEQ/UPLBsE5Cunjh+xhR41dEy+Iqo23xsCrr0Rc5XLGGrtXAo
         R8zi1bLTBc3N3ctCZ7X/VWwEt9QZwhzhtja74NEJred0Oq7J9OEJ5KMFT16tzN9433e6
         QMUsK01NT54YHR+3Y/RX+5kir+/bm12A2u+Qu+7JhLM2pZK7eMCbiii7otizqxX87a/7
         s93Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HpS3LTUaoISiK6sjSlGJNf5Q719W0CK795s5VhxEDn0=;
        fh=Zg+eWpFaVAxu8Qp0vtfKLLsAs+ocRee5u0Lo00H9Lc8=;
        b=Vd56yh8TAtIwnmZrJmxxH8w9ca6g5sP7bd0m8KAW8FxK/zru5p3+MWNyEPLe/ngSeN
         5gN3W69rZUI/rUoRBzX4QoPzvkMVKgLq8WDdWEoZg86Ua6U4Oqrm8gT+s48s1/zI4a16
         21ZwxKJpyvqbZyo+Ej5C2SI5lV0x2Ubn0kjhhDrLkUOL67RyyvBPJ4vsDPA7o1S4upZZ
         NGZzzjo0AhlGtnaay1zzZNdW8QcQpsYvEUEYQOR/V2Nrc2lYarrBT5qO3f/5gpK33WqH
         CfHho0YJmhClQnotUgF+2U5AawxHK/bX5Bshhov0zAYNAaqJyXaQLG4NnoYHZqXQ8mL7
         gEdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797334972; x=1797939772; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HpS3LTUaoISiK6sjSlGJNf5Q719W0CK795s5VhxEDn0=;
        b=ODpfkNL3J6rlN1mKSaLvQKh0XGOBmgyrYtOmEzQJ79oILuKybFL1yBl/jS/TGWhAH4
         EMmJ6OjHTaUZN6ct1o5jjPVdKyjQ7pKO7BNlSJZrMNlsklbSvNcy4j4apLFcWYhFEX+F
         tlUdatSDXP+EjpIe0sz3QtjvkKPokBhIVunW0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334972; x=1797939772;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HpS3LTUaoISiK6sjSlGJNf5Q719W0CK795s5VhxEDn0=;
        b=whvkGug+qcH9+0U6xSkD1isZsbltdYgdg2DaUMKPjKbwQTKo1+aEqtqBE+OgPsAVvi
         q4H2DwP+ZSP5JFkK7DTsHPJy9dW+raF+wYtgPhfo/4U4XcuIy4zBdPMadYSRQ8Niq1qs
         2IFG6LscPf1sp41YRObs39p8cNlKyUrkzXb8VWyVnooG/OScsEZBeCohQYIMjhQLEZCX
         C2+2EwgEhV4zEl5ZwoFLrvk5B4CmKKQBvU9KlJZmBOL+hHY6EX7Dj9Pa9vxxGs461Q5s
         3aSL2pMaWJvVfNA7TvVj7HqIC3t2OTi4DPey4mkufrsx7OVcOsBoWTyv3N7pRkJC8Fbi
         tU9A==
X-Forwarded-Encrypted: i=1; AL+hErHYQE5gtpeEf/6FcWEoGIBVpzi0prmYJbZjuOzXiIQytZYowFY6ELJWS83w/9EgdZfvVFZ5RVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGziYh1hH0aqAhCLntr1HcPvbfS+oEI4imKqalUWkHEZmXoa0yI
	VavU5LGUgIa4KnsrXpbl5tqPvYdRvCUKSfEGyjn41vXLpGYi8y1xeJ7s4+6bBF+MIkYjY0hiB+A
	e7JI1N6v9+Cm0Ago1PruRDL05cZdj2qlfdB3JUdAtdA==
X-Gm-Gg: AZFdTZc4JGkz7Vt+NpWoG9L1iqwFgkN87AEoQv2QY751dOxmOoW94Lr2DoyTKXfpI4N
	7/bHOBeBvgxF/WzWOwnWexkrGeMewV6i75DdC8OYbg3V9VFUuUL9MNYt7OBNB0ljJqUBVaYU9Fv
	hXHOPyZzG1bpDJ0MnEvyqgWHNmlloU4eJ+T0lwyUS38szFgGgVa+wqESejAu6BsWnv9AcyuU+eY
	4K/LqTIZWqw7Nh0Ba7NDm3KTjZbxytjgvJz5zZseLJIyGYNGzfLEKffnp1PzghtYwMv7cXn+M3O
	43idS/ZmPC8G7I5TK/ukd1clkQNZs6BB7URoQU1mp6TanPjas330ODt5s4Ta9WwHBOJ6LgpSq5x
	WsJdTMDlO3AQRaVbQfcuqe8eRIxSl/6P1pkDg9nFBM+olkBzjPwztAu8xzdsP
X-Received: by 2002:a05:7301:9c95:b0:387:13e7:d0bf with SMTP id
 5a478bee46e88-389fc9245eamr10255762eec.12.1797334972038; Tue, 15 Dec 2026
 03:42:52 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-kbug-l2821-v1-1-d860f6573661@gmail.com>
In-Reply-To: <20261215-kbug-l2821-v1-1-d860f6573661@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Tue, 15 Dec 2026 20:42:40 +0900
X-Gm-Features: Aa3M54qiR7FeTzae3oVYLBBgWtBWaRm1Jj5LJLyitpJcRhbT_6W-xfdc241PHeo
Message-ID: <CAFr9PXmJbtHC_q=-b8JGrJUh-8rZ9WW2fLT5TnVguWOQd5jU6Q@mail.gmail.com>
Subject: Re: [PATCH] m68k: Bound the frame format index in mangle_kernel_stack()
To: anhnh.4work@gmail.com
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, Al Viro <viro@zeniv.linux.org.uk>, 
	linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Anh,

On Tue, 15 Dec 2026 at 16:51, Anh Nguyen Hoang via B4 Relay
<devnull+anhnh.4work.gmail.com@kernel.org> wrote:
>
> From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
>
> rt_sigreturn passes the 32-bit uc_formatvec from the user's ucontext to
> mangle_kernel_stack(), which uses formatvec >> 12 unmasked as an index
> into the 16-entry frame_size_change[]. regs->format only keeps the low
> 4 bits, so a small positive value read from outside the table moves the
> kernel stack by an amount that does not match the frame format being
> returned through, corrupting the kernel stack, while a larger value
> triggers a usercopy buffer overflow warning.

I have a few patches like this in my pile of patches. There is a
really nice one where the LLM was able to work out how to write to
kernel memory from user space.
I'm working through the changes to make sure the fixes are correct and
don't cause regressions.
QEMU doesn't quite match the hardware in some parts so testing just on
QEMU isn't enough really.

Cheers,

Daniel
