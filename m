Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239284;
	b=ChgL54J+3eJIWq7ryycihxUr26xzIMt1xt1bQpwW6rv+4iDhTbexXd9ZPOhljknQ9ER2
	 wYKZyAhMhnbsUtvtfl1nQ50TO3KY3sy6p6iFaFklyr1NvCYVbYttMpaUUO8L5+A5j0J1j
	 FpNlu+1Xc7RhnfYytAgUgfVfdqvHdcyiRwEddXZCV1jrzz0pL/Dq66grbLerXAL9QYjfA
	 0X1jk/+HipGDSgR1i5WMt1RO8vBH53lNXE/JQjo+XiNNu2d8iI5siApjJb9McO3U15Nvo
	 O2vLmHxkMbF/NrwWHtCUAilgGxqccXsuB//iklAjYuJio6diNoZviiPCJRyi5ls4Msg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239284;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=toDvj/GY0GQr/crsnN+6p5fIx60LnscmkxoeISq2lJ0=;
	b=JYeKkhY9m3Sl6hHdmup9LOn2ySxaJ2KKfU2ko4B5wPasF+eu8t6FTIMzJhs8HBBK2NVB
	 C0UpWW+VlMu0NZHJkse1f4ZDAljWya0Wy3uOcsijKepCr8E9lSrufBrITnw76YwsPs3R9
	 92deFtCjmIy7XqD+1QDJq6eHCDy/T8UgjXvLO6UixzlxWXdJoLHYE9Di5zbqeoxWo1gdA
	 y744qH6eCdOWBT1uY3VAXOUzKQ2pxxK/bJYhikdgzQVDLj+6oIGH26cWWLIpsK0pOqrhz
	 bQIrcKpfef7rTr0MRkza0f6vebkthRP5uXajPhA46jzWx2DJq9jwS9wjgpe1KrAkRFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VUAbXbNq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC13D6074048;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VUAbXbNq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D8631F0156A;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239284;
	bh=toDvj/GY0GQr/crsnN+6p5fIx60LnscmkxoeISq2lJ0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VUAbXbNqCx6//mrF1Bj8G9B55JCP716+BawU33Nk8gtZD2yfFNJekSeHslnZY2jtr
	 /t6mAhHtcTic2RhriEjY8DCwPC7Dka7swo8aYxEuqKLUhJ/pRVeZNXcqkh7bPS2tW/
	 z2m0DN/GedSFeL4V+j5MlHKeQGI2OmNeTyNvSu2adz15zADUoXhWYtpqmf6r8zUEgR
	 1DPZ0FEK17n/FZJd4Djm1wHqNEH4y8WVHFcSYL7RwtllUJXZMwJUsfIKucaLGh0xnU
	 EQEM/zwzDHtUH8BsZ624xYdoqdM9omUzmPak/gm13Rv7lb6gldLVjL+rEzexTcoUi/
	 6UmRTCM70OtBg==
Date: Mon, 14 Dec 2026 10:08:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Takashi Iwai <tiwai@suse.com>, linux-stm32@st-md-mailman.stormreply.com, 
	linux-sound@vger.kernel.org, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Olivier Moysan <olivier.moysan@foss.st.com>, linux-kernel@vger.kernel.org, Jaroslav Kysela <perex@perex.cz>, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org, 
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH] ASoC: stm32: i2s: register mclk after the regmap
Message-ID: <20261214-enchanted-electric-robin-f41e36@quoll>
References: <20261212030004.2796758-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212030004.2796758-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 11:00:03 +0800, Yuanfu Xie wrote:
> stm32_i2s_parse_dt() registers the master clock provider as soon as the
> device tree node has a #clock-cells property:
> 
>   /* Register mclk provider if requested */
>   if (of_property_present(np, "#clock-cells")) {
>       ret = stm32_i2s_add_mclk_provider(i2s);
>       if (ret < 0)
>           return ret;
>   }
> 
> stm32_i2s_add_mclk_provider() calls devm_clk_hw_register() and then
> devm_of_clk_add_hw_provider(), which links the provider into the global
> of_clk_providers list under of_clk_mutex and returns with that lock
> released. From that point on any clock consumer can look the mclk up and
> enable it. i2s->regmap is only assigned later in stm32_i2s_probe() by
> devm_regmap_init_mmio_clk(), and stm32_i2s_data comes from a zeroing
> allocator, so regmap is NULL while the provider is already visible.
> 
> stm32_i2smclk_enable() and stm32_i2smclk_disable() use i2s->regmap
> directly:
> 
>   return regmap_update_bits(i2s->regmap, STM32_I2S_CGFR_REG,
>                             I2S_CGFR_MCKOE, I2S_CGFR_MCKOE);
> 
> A consumer that calls clk_prepare_enable() on the mclk before probe
> reaches the regmap assignment therefore dereferences a NULL regmap in
> regmap_update_bits_base(). The trace below is from a 7.4-rc6 KASAN test
> kernel with the unmodified driver module; a test module held probe at the
> provider registration for 1.5 s and a kernel thread called
> clk_prepare_enable() on the mclk in that window, as a device tree
> consumer would:
> 
>   BUG: KASAN: null-ptr-deref in regmap_update_bits_base+0x45/0xf0
>   Read of size 8 at addr 0000000000000090 by task repro/86
>   Call Trace:
>   <TASK>
>   regmap_update_bits_base+0x45/0xf0
>   stm32_i2smclk_enable+0x43/0x50 [snd_soc_stm32_i2s]
>   clk_core_enable+0x110/0x340
>   clk_enable+0x30/0x50
>   </TASK>
>   BUG: kernel NULL pointer dereference, address: 0000000000000090
> 
> 0x90 is the offset of lock in struct regmap. The consumer runs on another
> CPU, and probe holds only the per-device device_lock() while the clock
> core takes its own prepare_lock and enable_lock, so nothing serializes
> the two.
> 
> Move the provider registration out of stm32_i2s_parse_dt() to the point in
> stm32_i2s_probe() right after devm_regmap_init_mmio_clk() has succeeded,
> so the mclk never becomes visible to consumers before the regmap it needs
> exists. The registration is still devres managed: a failure there returns
> before probe registers anything else, and the resources taken so far are
> released by devres as before.
> 
> Fixes: 8a262e614ef8 ("ASoC: stm32: i2s: add master clock provider")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  sound/soc/stm/stm32_i2s.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
> 
> Tested in a QEMU guest on a 7.4-rc6 KASAN + lockdep kernel, with the
> stm32_i2s module built from unmodified v7.3 source: a test module
> registered a platform device whose node has #clock-cells, held probe at
> devm_of_clk_add_hw_provider() for 1.5 s with a kretprobe, and called
> clk_prepare_enable() on the mclk from a kernel thread on the other CPU in
> that window. The report above appeared in 4/4 runs; with the same change
> applied to the v7.3 source the test gave no report in 2/2 runs and
> clk_prepare_enable() returned 0.
> The patched module built with no new warnings and checkpatch --strict is
> clean. On master b3b75d4f18c4 only git am and checkpatch were run, not a
> build or a boot: the hunk context was adjusted there because 1b207c85551f
> moved the IRQ request out of stm32_i2s_parse_dt(). The 0x90 in the trace
> is the offset of lock in struct regmap in that kernel's layout; it moves
> with the config, for example with DEBUG_LOCK_ALLOC.
> A reproducer is available privately on request.
> 
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




