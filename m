Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592270;
	b=VjxrzbBAUZLa2fXhuanv7kXh4lHTPxogjYKgS0rywZbLbtM6o5FyHjVh2TubHGrdH47q
	 wa2M7XpWMeG4bcr6KFtETQx0jXbfMCyezkOGtQ4DvenD+sU38x4oGGswalNRibnKt2Vqm
	 T5xNWIjrQ3bQ+9FM0c0EMdbHO6CzhcT5sAetVkFsFqadY3Y/jHmEbgzS50EhMnF4VRULW
	 i+q/B86jh1zbUxsbmd++w1S1+c+gyMnPvRqqdFy4gKHEFqjaSYp1mmugQxuG9BWzL2g1v
	 JQAC4x5/rp8eBbOlgjkpEIcd14rYYxAGngCaxEvdpVGvF7VwT74aeGDlq7gQQQ0NyKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592270;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Pb9jzdcAvS2PpmrPg45aLzSgAHO5zXa1h/YkVj0GQYM=;
	b=C0IiG3lYTXKDxuSjDbsI7+EyihaA6LkiU38Y0zRWEVBqUwrF0OT3clVvwj2waKZU4zU5
	 sECranVxosK+G79WzDAss8wpWgOagwHwCGbq0RYAfRC4RMCgJx1X+xTTb0dZ2OE1zi1kG
	 RGTjPtevJqwiWXlP53is6z3eHWUpeaMODJeuqH4Mnrrv9Glqp47cACrU1BmyS+O5qa+Cb
	 Sg+WG6ygYNln1DOQkLaNYEY550/AGIEQ48aQbiQN03SC5aN2oRV9jIUj7PNEkzp6RCVPY
	 VKXKi4KgHnDkZ369XEIE6AHRc7jqPG7Ob4jjN8hjdl6PIeRHrnh2eqCIiS17uosfwrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0RPwHgJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74D1606A322;
	Sun,  6 Dec 2026 21:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0RPwHgJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC7DA1F00A13;
	Sun,  6 Dec 2026 21:24:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592270;
	bh=Pb9jzdcAvS2PpmrPg45aLzSgAHO5zXa1h/YkVj0GQYM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U0RPwHgJrCx7G5bnOoUFtNaG3WxMpv+qLo+w6euHiu7gaxanr+v2oAZBnfYKR4ccW
	 XkELJodiIveWpTo4Qf79HFwmCRjTNUZ4629ponZRBs2jIJE0QAmuKxJbaLO9RrfYoI
	 SioBmpRCDMfE7h3CY8wMS8NGEDqEnw0D9kMNLfbR7ClVjy+wAi6d1xZmf5Gv55ZgFx
	 uaNtlsGRCk4lrQupfogbHp1aDbV8pvJznkPlwOCqA6nmqHI+fc0rpuF5iY7t4yyU+f
	 kU0OY+TN+A2jAmVq8ZutlTdqx/CoMb3HNlQWZT3Mq1Uw5/RXnO+86K8AgfRisrmpLf
	 OpDgCJ65PyzLQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	linux-gpio@vger.kernel.org,
	linus.walleij@linaro.org,
	brgl@bgdev.pl,
	pragnesh <pg.radadia@gmail.com>
Subject: Re: [PATCH v2 6.6.y] pinctrl: core: include linux/gpio/driver.h
Date: Sun,  6 Dec 2026 16:24:07 -0500
Message-ID: <2026-12-06-1-daily-reply-0016@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205050634.87948-1-pg.radadia@gmail.com>
References: <20261205050634.87948-1-pg.radadia@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Include <linux/gpio/driver.h> unconditionally, matching mainline since
> commit ec963d04ca86 ("pinctrl: provide new GPIO-to-pinctrl glue helpers").

This is a stable-only patch and there's no ack from the pinctrl
maintainers on it. The line it adds is the linux/gpio/driver.h hunk of
ec963d04ca86 ("pinctrl: provide new GPIO-to-pinctrl glue helpers"),
so could you send it as a backport of that commit instead, with just
that hunk?

-- 
Thanks,
Sasha
