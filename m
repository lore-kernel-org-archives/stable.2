Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239271;
	b=KGEu+0b/5KDIO2sRFXeqAUvZK5sFaY9RasnwkDkrrRRXu7ZaWZSMzfY+iW/UiJe5hZR6
	 /W1ucSgBC3KPbTq3GdTof6m5LNAoqh/QMvaFBih4s+Zq0UHk576jAS+9dKr6UNEih7RZo
	 sn1s7Z31WI49zDB+duQxs1FVgiLELlGkxwsHiIzQozzxtXk0w5Xwa+59DBFP8qV8S7dfN
	 zXL/h5anRMOQd0FR+Ca+P04Cgkcu+K53aUk27h6MZq6y+QBQk/jcgHz8aELXdk/aC0Feo
	 WpqeFYAkQWz+gaOE6NLWmXEm3cMoFMmWNtMFze+GBUgT+8cBw4P7qLvW53Ff+ol9q0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239271;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=77YW2hhuQ5AvdIprT6cqIX981BgtT9MVOqa+9OSNVBw=;
	b=zje5ZSoBreNrTJlMPMP36/EEjVIT7yjYT9FOuLRMVGd15uKjdMonyH//MC/sQepJNsIt
	 W56xoeZoMnZwaQKqu8v9Ymv1DW57GIraSMwJMX0y181o1hsesNlZvjmzedh17BwdXn1IV
	 n116btaFuu/Z3F8ZtTfepDMeKEjFDBmTum6zOmXlDbEGBJwP1dABUmkxLyPKeaSpvg5XL
	 +PmZYEm1h6lXDwIjRG/PAhGxow3UBMOl4Rx8BlVgjqEiQk5pgpEOJq8HB/cHVxb+yJoIh
	 LF/Xreha0B4/OcAMqZtHnSk8LfyneL/ETqKkCxeVhN8jlFt4IiZyrc+vX22Fk8NpP2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kX92JTIa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6B4606A329;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kX92JTIa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 688541F01566;
	Mon, 14 Dec 2026 09:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239271;
	bh=77YW2hhuQ5AvdIprT6cqIX981BgtT9MVOqa+9OSNVBw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kX92JTIapskMF9fgIKHeMgPpWLEy83VyNBwZUyDVAPx06kxvg2vXwUAkDZGKSOYl1
	 uHEoPa+JoCI/Q7iz48QWaLq3NMVBZFZaSXON5OzI1fgemZ9c/QViLCOVUKcQ//+ps0
	 h7jLc6kpBRi+x9DytADY1dW0Rl80noYddVIUcuqasi22drj1k6v7k1Q0F2aXgWf4/5
	 CCudDoZxDiIUmVdL0vyIyb5DnREPKvr8/P2Dxs9D7BUw3YAephESkbgwtsQi0BB0JA
	 F1mjcZvJDjRf7ihNIYTJDXe10Zv0mf/hBLl506UYdIyZ0X6FBT9A2ulNmkcFO41ayQ
	 xp2l6RluPRSxw==
Date: Mon, 14 Dec 2026 10:07:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>, 
	Linus Walleij <linusw@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] pinctrl: st: install the irq mux handler after the GPIO
 banks
Message-ID: <20261214-fictional-inquisitive-chowchow-fa6876@quoll>
References: <20261214082919.2497310-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261214082919.2497310-1-yuanfuxie@stu.pku.edu.cn>


On Mon, 14 Dec 2026 16:29:19 +0800, Yuanfu Xie wrote:
> st_pctl_probe_dt() installs st_gpio_irqmux_handler() for the shared
> GPIO interrupt before the loop that maps each bank and initializes its
> lock, and irq_set_chained_handler_and_data() activates the parent
> interrupt before returning.  A bank interrupt left pending by the
> firmware then runs __gpio_irq_handler() with a NULL bank base and a
> zeroed lock, and the fault in hard IRQ context panics the kernel.
> 
> Install the handler after all GPIO banks have been registered.
> 
> Fixes: 727b0f71a56d ("pinctrl: st: Add Interrupt support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Compile-tested (default and W=1) with the patch on v7.3
> (c03c1a14507d); the patched object builds without new warnings.  The
> patch applies to v7.4-rc6 (292ac9b693fa) and to the master snapshot
> b3b75d4f18c4.  No runtime test was possible: the driver is built-in
> only and needs an STiH407 device tree, which the x86 test kernels do
> not have.  checkpatch --strict is clean.
> 
>  drivers/pinctrl/pinctrl-st.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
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




