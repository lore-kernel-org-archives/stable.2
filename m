Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998821;
	b=HUOlM6gYy3Ns6dGn3R/Hf4k4tomV7ReNrxlngbPKfwVnQARfKqGBb5vBbNie42BK+/px
	 QT3Oe3rYQWwaTNG503HP9XjgpoxDZ1D5c4k4Vrm+d7n+jxADv3ulfe+2WteurIpaxHOpu
	 a0ZH177kQNbnOaU/H5kImOjvBTg2I41pi+x2mXYBc1eURtWSsB04H3YxNFV0KR0t73SeJ
	 sUhGUqt27h3wwaH5gYh5YWTsgZex1QeIiqfliyYz+rRbvnK8IsyE0PdT0PFjsc1+KrgtA
	 ab5DpjABOafdxifhDaP93pkDeNZUwjroaMYo7tC9T+CvWCHIXLqUnaUDOkX7eHnweAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998821;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b9o4vIaqgAckjbPVJd7uG194qd4/WynyJ1IzFj7VdlU=;
	b=UCyOqR3h9ihi6CInkA3fpgIjH1Wc8eVGmYD8cbqVm3kiKE7LIcKIdvYEkF0hQ14HFs66
	 OxhgJ3P9JdxkKAP/6FVTH9UEFQ1uLlh8LJmCNnzHLMRXQVGYaKDWYq67xcy2TvZUCwoaP
	 23U3I5d06PgvYFHNCMftPL1mQ/pDyYgm2CG1nh6+oKvXhwUoCSofFUJhGkiHBlHI7s8we
	 TbUoVB6XvosdtlpS+Sippm35DSYizUA2GKjrOT2Ki4SaWBqZ1U2rPgEObmRAUxgix4vlw
	 2ZjEm2mK7gD+GVut2lVMyvRx0xR/8lGLVODn/TINPt96ORWH2ZcXySMCr2cC1NY+G+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALxJZ1KS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC22606A331
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALxJZ1KS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A7F81F00A1A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:20:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998821;
	bh=b9o4vIaqgAckjbPVJd7uG194qd4/WynyJ1IzFj7VdlU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ALxJZ1KS4KEMf9T5eB6LjzfYuNsG7rp3IaFVufMTM3vAXjR+WpXSbyOS3ZdRtr1vl
	 ilZaZNGZ87bRUGV8fYrvWlrcW/BgT6YX7MfsS8CK7B8nBIwJUB9TiMBpqqCmRD+a7N
	 5Qg1jw83G7FmtC83HYBWTXdZBjUQkdfJJtTdFKiuBc9hI5hUCaMZ8NSt8uT+Ia6oem
	 ybG9PqmKvX7fOWzYO2CyaROY5a750s4sZLew1xbqgsOeG5iYcVlCaiLlpj7EJ9Xq2h
	 jzjS6djJ5JEbqvS9uwXuURLcoysuLiL+pqD34OedDlzJRkVh9/q7KsOqmGva9tjECg
	 8Wwu6HmvqI45g==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso751677e87.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:20:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHRCsaqxCkHmLrvDaOvgnqdxtYXJ44NqEoRn3oQJJAOwHejAvQmvBZtLiyuK6fnhZrkmcxLigM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFcEEta5r2w7HgfL9vMOXaku9GlYdj3tntWws31McGQm8vSjI6
	YLbFQdK1QVra17n22U14yu/DZ0G18MUZgZ/530N4IN/cWJlHjjPHEC6uVQo7UtDmERjtS0EwX6W
	LDqYrYyp5L7JK0z/iUCNl9VcdlElOm+0=
X-Received: by 2002:a05:6512:304a:b0:5c1:4e90:27d0 with SMTP id
 2adb3069b0e04-5c5055dd14fmr593266e87.66.1796998819989; Fri, 11 Dec 2026
 06:20:19 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211024602.514080-1-shanshanzhang711@gmail.com> <20261211081804.560878-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261211081804.560878-1-shanshanzhang711@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:20:07 +0100
X-Gmail-Original-Message-ID: <CAD++jLnD-U_M65GKTuB3w6zXzsWav6KU6go990GFh79h9H41Bg@mail.gmail.com>
X-Gm-Features: Aa3M54o5wLm-BGJDvO1mnU8cAsVxuX6YdsfOBFxCl5K0h8sisraykta4Sv5U-w4
Message-ID: <CAD++jLnD-U_M65GKTuB3w6zXzsWav6KU6go990GFh79h9H41Bg@mail.gmail.com>
Subject: Re: [PATCH v3] pinctrl: ingenic: Use raw spinlock for regmap
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Paul Cercueil <paul@crapouillou.net>, Bartosz Golaszewski <brgl@kernel.org>, linux-mips@vger.kernel.org, 
	linux-gpio@vger.kernel.org, bartosz.golaszewski@oss.qualcomm.com, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodms.org>, stable@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 9:18=E2=80=AFAM ShanShanZhang
<shanshanzhang711@gmail.com> wrote:

> The Ingenic GPIO irqchip callbacks run in atomic context: irq_mask(),
> irq_unmask(), irq_enable(), irq_disable(), irq_ack() and irq_set_type()
> are invoked by genirq with the raw interrupt descriptor lock held, and
> the chained parent handler enters the same raw context before calling
> the GPIO domain.
>
> These callbacks reach the MMIO regmap through ingenic_gpio_set_bit()
> and ingenic_gpio_read_reg().  On PREEMPT_RT, the default regmap
> spinlock_t is sleeping, so regmap_write(), regmap_update_bits() and
> regmap_read() can sleep in this raw atomic context.
>
> Because the MMIO bus uses fast I/O, setting .use_raw_spinlock makes
> regmap use a raw spinlock.  The protected sections only perform short
> MMIO accesses; behavior on non-RT builds is unchanged.
>
> Fixes: e72394e2ea19 ("pinctrl: ingenic: Merge GPIO functionality")
> Cc: <stable@vger.kernel.org> # v5.15+
> Reviewed-by: Paul Cercueil <paul@crapouillou.net>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Patch applied for fixes.

Yours,
Linus Walleij
