Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350846;
	b=UlABRgbTZDsZ+XEaaWM/2zJEgvXSTkUQ914WPdQHjeHVtcN8ydhRaJJz1L4IUKZzVOTX
	 ozaGP3LoU55fLpyBwAtzOOwfEn9v6Jr12JjWoqvvXW0ohEwPFregyPeKbiOBF/zdO3Oks
	 8gL0bU5HJg2WS/ZqyEr5e61l+zcohTCNvsDtdy5ikEbmk6N5ujdKN2HhKAnorrg+Ex53H
	 2v/GI+fbPmwqC35T5+6jKuyXTQFWq2tades+cjPGTbXUAcv6B22VvXLDoPnUJQU0Ty83/
	 6Io4wRjivuaTVuMavmp87tNQ4DVzH6kCH1seCP2bi++PpGAWTjTlBTi12LS5I86yCLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350846;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r5HP5sxU9+k1mB+0+xXMy0CM1AIuiY1XnBhEA4/a/xM=;
	b=R6KtKXmE3jjcFGt5xSFvRb4OqJvAX0om+fuvecjFQb3QHndiP79xOZqwP/OeN5QoOLco
	 MS0TMURtlx8yrixGCKD5stSXMEAr/3+STtcPj+anIb2RYhExXDYj/O7TlhAfk6mMzWrtF
	 QjkSZRo2Vpj4Fgo5hdRCFJgVvSLI+0ulm8EYHr68MDwqlkdy/RQ4PzTpulLf8AXp6LkbP
	 +3mxHtJhNWVC6yiX3dYLkX6Dtjnqs0k4ZY5wi24IYSst4j+FZ5VDpe22KimxrXnWvk/J5
	 JJdXktOay5DYGImggA9rhcoy4CtYqaQtZiITH9fgZjNnHFORmk/aRqxiRB01SqgzagQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLUe+owV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332A2606A335
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 02:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLUe+owV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8E531F00A05
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 02:20:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796350845;
	bh=r5HP5sxU9+k1mB+0+xXMy0CM1AIuiY1XnBhEA4/a/xM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XLUe+owVjLg6VQ15x73FPmYOeVnc3cfqNv1xe3vzrbhiWnwqztFxz2RxcqEbaEooj
	 uEvT4YlsenwKexzyfv1ho5zfzO8C7eBDM2yHtvBTZbvd3LAI7d8bgrMWI5UPndLxLt
	 WRcZ/OjV4k7We2Q90ArPKwZOhJPBJT41KwsTsUEVlFGZgTMyIgdyEXZPGxtxalJehm
	 hAWcJVusw7OkwNsfij7zmpUkw+8T0xWmO7j1t0fTVS+qJoUaOcbSx6uJNTRZeFr50s
	 pJyj5rAxKUupObrOZ7bgSQnLMLBDYa3chQm8cL6l4zBfgmYTdvw6VSvDj3lt7kZXfr
	 6DatySFb2TY6A==
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so2571965e9.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 18:20:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHTtwHiHfH0MqSvUCBvghO9xZUEksA1T11SdI1z9hC2IQ9locDknNPFwiWTGQdulzDOiNFvimg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lo1sAIxqSXSSy0031dmENUyDectaMx/j9lB4C02f/pE0+rnLU
	/oj0+HKwaM7xhIlVrQRkSZ/ZZ5sie/d0SXxL7gikrFg9zXvnU4bpeHFpLu0TjuD7ZMJ6kZMcBOx
	GIgwub4gysPIayjqFChThnKJgg4Bq4rY=
X-Received: by 2002:a05:600c:4fc3:b0:4bb:52d8:73ef with SMTP id
 5b1f17b1804b1-4bbeb913aadmr8677065e9.34.1796350844382; Thu, 03 Dec 2026
 18:20:44 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260622134018.817508-1-guoren@kernel.org> <4c6c6ce1-d556-e52e-d180-e9551210f976@kernel.org>
In-Reply-To: <4c6c6ce1-d556-e52e-d180-e9551210f976@kernel.org>
From: Guo Ren <guoren@kernel.org>
Date: Fri, 4 Dec 2026 10:20:31 +0800
X-Gmail-Original-Message-ID: <CAJF2gTS2F8h6YdSZd2dyDUS4o-i+V43Qc5zy2fcmVhEucyoi5w@mail.gmail.com>
X-Gm-Features: Aa3M54r91tx5RPRG0LJ78hdTMfSSWm_0jdR9PhEBUK52muHjT8pjgtkwlX5iBOI
Message-ID: <CAJF2gTS2F8h6YdSZd2dyDUS4o-i+V43Qc5zy2fcmVhEucyoi5w@mail.gmail.com>
Subject: Re: [PATCH] riscv: Report dying CPU to RCU in IPI_CPU_STOP
To: Paul Walmsley <pjw@kernel.org>
Cc: palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	samuel.holland@sifive.com, tglx@kernel.org, bigeasy@linutronix.de, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Huacai Chen <chenhuacai@loongson.cn>, 
	Jonas Jelonek <jelonek.jonas@gmail.com>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Steven Rostedt <rostedt@goodmis.org>, Jiayuan Chen <jiayuan.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paul,

On Tue, Dec 1, 2026 at 9:42=E2=80=AFAM Paul Walmsley <pjw@kernel.org> wrote=
:
>
> On Mon, 22 Jun 2026, Guo Ren wrote:
>
> > From: "Guo Ren (Alibaba DAMO Academy)" <guoren@kernel.org>
> >
> > This is a port of MIPS commit 9f3f3bdc6d9dac1 ("MIPS: smp: report
> > dying CPU to RCU in stop_this_cpu()") inspired by the Loongarch
> > mailing thread.
> >
> > The smp_send_stop() parks all secondary CPUs in IPI_CPU_STOP, which
> > marks the CPU offline for the scheduler via set_cpu_online(false),
> > but never informs RCU, so RCU keeps expecting a quiescent state
> > from CPUs that are now spinning forever with interrupts disabled.
> >
> > Please read the MIPS commit mentioned before for details.
>
> The MIPS commit message implies that this is a concern when
> arch_irq_work_has_interrupt() returns false.  This only happens on RISC-V
> when !CONFIG_SMP.  So I'm curious - were you able to observe the
> failure on RISC-V that was observed on MIPS?

Thanks for pointing this out. The patch was motivated by the MIPS and
LoongArch fixes, rather than an observed failure on RISC-V.

My concern was the consistency between the CPU's online state and
RCU's CPU-tracking state when a CPU is permanently stopped.

--
Best Regards
 GUO Ren
