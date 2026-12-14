Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239271;
	b=GCOOeqQwbrS6++dX/sjRbiMjMqrGhpp2j7tbvRrnnWcZAiem5mB6hTNj8Q+t26xozaFC
	 qEhuBxeMYEgExn59CohacDc30wE6YIHrTZxwMN8Fg8+mfxIl480FGZ+U2QTuW+zFaHYw1
	 /7xQ0cYnqZSSjJwcHDlhJ5gugT657zUbuK8VPPSbZGFFhHiEzQZiMr0Qakc8ja05al8RR
	 AMRdOxM/ym82YMGk+NU93cs4lTvriB5tf4sDBjhwLJFi+QZszeIc5I/jWP05Ftm8Tel1o
	 VIbLM1Kwd2HTVDG48evCUP6WDHoQ4Jreq6AZR8e0nQFdKqbAoieDk4HS/71uwTc0Xrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239271;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1x5R13adlIFWUJDyICapeMqdbmTQOUv/rQk1oz5/xf0=;
	b=qRtRx/EOHJRZkrkSKjIkjiO5iV6H7PQJOQ/ZMgZoTAXToWrIbOKcJPmdqQdJ204Yhrx3
	 qui+4/+T3YobRjJCWpLagbbnFoDpAkt26gS1sPAk8KVeuo47etWtPkMbgJ8aNObbdLdTq
	 Nc5HAyIYYMAzrFKevU+Uh/ZdcwvdTdUu8UF0/nXgTS44nZUFEev25JWHRxfJ2uVXVSrCY
	 QNLIROTHokNg9MrnypsIlHYrIw1uLArnetrxpGbHvMUFFkXBnswssqCstBN/v7R73cZHS
	 ZhKWQFziPuST6kj41lOR2o+Psj3jLuiKVjsLGfdqUYhIJZF8Cp7HMidtx5mBf8nhzDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4gdckyB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDDA606A33F;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4gdckyB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC7AC1F01567;
	Mon, 14 Dec 2026 09:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239271;
	bh=1x5R13adlIFWUJDyICapeMqdbmTQOUv/rQk1oz5/xf0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a4gdckyBdvhOl4ROrmGNuBfnGpCiyVsW409C4Mx+v5TYg1P8IKPjizVWL4UXAQWTF
	 HJJDmXIok0gB/hRE5Q7eTmVLVuq1sHt6oc1oWHAdog6F5VjJwuLFVo5ResqEpfjjWQ
	 1d53Z4TnWsxMXX4YZN4IcyjZ1DGoea+jKywKG3pBN3JkSBg9GYWkjdR3jafSCFhv0f
	 tcCLZ+QXZ9jhbG/JvYay0Gt339t6+NDwd3XzJNZGZ7tTDlbXXQ/jArAmj49yX0n8TM
	 qQUro4jbWImRWKG6FyuTBQ9357peQQitzjNkqsubcdRxL0SzzV6JFzvfDBczlfiSCX
	 +6Aln0lyPIAtg==
Date: Mon, 14 Dec 2026 10:07:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org
Subject: Re: [PATCH] pwm: sti: mask the capture interrupt before requesting
 the IRQ
Message-ID: <20261214-glaring-worthy-dove-ba88bd@quoll>
References: <20261214082912.2497222-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261214082912.2497222-1-yuanfuxie@stu.pku.edu.cn>


On Mon, 14 Dec 2026 16:29:12 +0800, Yuanfu Xie wrote:
> sti_pwm_probe() requests the capture interrupt before it initializes
> pc->dev, probe_regmap and pc->ddata, and it never masks pending capture
> status.  An interrupt that is already asserted when the line starts runs
> sti_pwm_interrupt() against a NULL pwm_cpt_int_stat or ddata, in hard
> IRQ context.  Mask STI_INT_EN, acknowledge PWM_INT_ACK and complete the
> initialization before requesting the IRQ.
> 
> Fixes: 25eb53809674 ("pwm: sti: Add support for PWM capture interrupts")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Compile-tested on v7.3 (c03c1a14507d) with the default flags and with
> W=1, before and after the change: no new warnings.  The patch applies
> cleanly to v7.4-rc6 (292ac9b693fa); checkpatch.pl --strict is clean.
> No runtime test was possible.
> 
>  drivers/pwm/pwm-sti.c | 21 ++++++++++++---------
>  1 file changed, 12 insertions(+), 9 deletions(-)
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




