Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795939304;
	b=vi6CfaPsmdZVDRqHBsBJZtWU1uXH1JM/OTc+Odf0aUnPl1ERcsi3Ylfu2zuUbuSLPjwF
	 XKzn8acctUQJ48GZLt4ROQz2ALYVoXBrNnB5biMeE/Q1e49QxmuPpZ9sg6s56BTy76cA5
	 FYKFpYqIgPE8/l5YyETaA+lBD0GQQNIadnxn9r8rR+Ci/MW7FyE4FxrjCATRE7ZvpV22x
	 6TBKTFoEutqFJP5VcLKnBYdx4I0QOpiUXOX13OrC6BoFBSn7sUXHcvlW3Kt32eeh1KD8F
	 9aliEAGrwmz30rdrk8lixwMpgAnHjOFSGShMojwL7w56ExXLJDvR9QVpFpyjBbeMIGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795939304;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=OCL2T3vW37ERH1KgwXp70I0Mwn9X4RVZVmhjWiMwW2M=;
	b=PeUtcNMkU+rzGatVK5cJU7Kn7AcYOA9CsQaxtfno+8yuQvmsFD6W99mS2fs+swFpI8Co
	 bIT++eNCUtn/UvWtjLTgoF+HaRj/OoOBnHRqlsIvjbFWZH/BuBKijek3ITYZfD2kBAxnz
	 L4IQ8XkdqRBLujQWpGigfiDSlpcrMxD3qhE/0oj74SvjFET+NaOdM43exZtUxusNVRVv4
	 GzPtCJJUufZDf7bDU2dQKLeUFuap21RR+gHn5QTjOlcvjnV7rgxEvWbLtCHlBLwhkH/Py
	 0tIQLxLI5M4L03tLKsxXzzYqAZSlZF4F45Vu7w7E1LaY5HiI3T1pXlgqMM4vAc/mItA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6ah0Igo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC109606A31C;
	Sun, 29 Nov 2026 08:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6ah0Igo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 486FB1F00896;
	Sun, 29 Nov 2026 08:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795939303;
	bh=OCL2T3vW37ERH1KgwXp70I0Mwn9X4RVZVmhjWiMwW2M=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=D6ah0IgoqWSuR8VA+EM60a71P3E37MZAc+62FWvDvTfAzLFWepWA1/ZWGyU6kwzUo
	 0FV9GkE+DZL4j6De3z7hAPn1PbJ898N0KCrlRKOgvuVyDw2Cv9ljoWEPwP9+h3rFh9
	 oMeSmMwuuoY9of6Rww9ajAHOlGr3pQtSGL28q6Sg46uU3u/w+i+HzDdXS3DvF2eJbR
	 6HxJXD3HgJX9lQz3dTdDyLg4mcFL0kJk98xwP14MDkB2qyvCMSLiE81X6O7cb7Vcp+
	 BEmV/d09Q+uyM/U8vGwn46oEwojbIbtSi5gUoD6FUhPit5IFR0s6Yh5Gsc0juud5sW
	 kcAQNQjVodmuQ==
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH] pinctrl: samsung: keep bus clock enabled
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Linus Walleij <linusw@kernel.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
 stable@vger.kernel.org
In-Reply-To: <20261123-samsung-pinctrl-busclk-v1-1-6732c10a7f48@linaro.org>
References: <20261123-samsung-pinctrl-busclk-v1-1-6732c10a7f48@linaro.org>
Date: Sun, 29 Nov 2026 09:01:39 +0100
Message-Id: <179593929932.20644.11152172716314554034.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-23 15:59 +0000, André Draszik wrote:
> With CONFIG_PROVE_RAW_LOCK_NESTING=y, lockdep reports:
> 
>     [ BUG: Invalid wait context ]
>     irq/130-1-0025/196 is trying to lock:
>     (enable_lock){....}-{3:3}, at: clk_enable_lock+0x68/0x110
>     other info that might help us debug this:
>     context-{5:5}
>     locks held by irq/130-1-0025/196: 1, on CPU#0:
>      #0: (&irq_desc_lock_class){-.-.}-{2:2}, at: irq_finalize_oneshot
>     Call trace:
>      _raw_spin_lock_irqsave+0x60/0x98
>      clk_enable_lock+0x68/0x110
>      clk_disable+0x34/0x68
>      exynos_irq_unmask+0xd8/0x1c0
>      unmask_threaded_irq+0x58/0x80
>      irq_finalize_oneshot.part.0+0x98/0x108
>      irq_thread_fn+0x68/0xc0
>      irq_thread+0xd0/0x1e0
>      kthread+0x118/0x138
>      ret_from_fork+0x10/0x20
> 
> The driver enables the optional bus clock ("pclk") around each register
> access using clk_enable() and clk_disable(). Both acquire the clock
> framework's enable_lock, which is a spinlock_t. On PREEMPT_RT,
> spinlock_t turns into a sleeping lock and must not be acquired in hard
> interrupt context or while holding a raw_spinlock_t. Most register
> accesses happen in such contexts:

This does not apply on my pinctrl-next, probably because concurrent
work through treewide change for devm. Please rebase and resend.

> 
> * The IRQ core invokes the irq_chip callbacks .irq_mask(),
>   .irq_unmask(), .irq_ack() and .irq_set_type() with the raw_spinlock_t
>   irq_desc::lock held.
> * exynos_irq_demux_eint16_31() is a chained interrupt handler and runs
>   in hard interrupt context.
> * The gpio_chip callbacks don't sleep, so GPIO consumers may call them
>   in hard interrupt context or with a raw_spinlock_t held.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
