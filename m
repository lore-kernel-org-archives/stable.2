Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749291;
	b=GuM0IDmkJsrlY/6Bc1J/agEUtpuj/OfO8xZnFWpVLFHYrgXVyM9TOnc7H/AOiMn4TkUe
	 RYqqnNeidqQ/wNDHFksbm+ijJNo8jbPqw0mp7jIumidgrUzle1GeTmDEWH/OVDK7l6lkU
	 rmR+vrjNspaE+ZIzSX1KQYHM48at6oJVpQi6n5IoA3FysVWJCPuus5TqIdpF5MFU9WZZU
	 g2zLNoZpoLWcCqB3hc8EtR4w6raJDzoBEGewNFTkih0NtosN9L49DzJzfUhUb7uheY2Vl
	 QOg4DbVV8IrIDe1Api0oRkdDyCioH8my2NCzt0hZ3s177xKGOYoLmXp9qqDBIAuTNRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749291;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0KyJmsrt0UXwmZPGFTsA1enROeUKo5sLxPpW3IlE0X0=;
	b=4ZTGuQy/ciA+bYifs4UrmhUfddv3NpEQNsfIC2yJqv3AS32fIDdl/95LxQlNtekCWgLV
	 hmGLRWfQEInWlCbXVO3raa8Pr1/PncuFihpjCg9XYwnXU8ZljpXTshHsFdqhaG7tw1kmt
	 p5tgYmg0sjrZhP8SWTGwGCG3h8W/yPJyVnjzECli+GcAF95nOLUeaqajSaCIFGAOadh3E
	 b4w9La/rNj8DQjjH/4U7+UZ90JZn8Cpr/LM7OksjgWIgDnCq3+154Ap+Q0JtQ55gemSux
	 vSTWDaN0FfSgOlTC0dyHcR1T+Su323b9fo/4iroA5cQKkUSm1aoAnjrWw794FWXvT+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1PW9mcC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D250606A32D;
	Tue,  8 Dec 2026 17:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1PW9mcC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10E561F00A04;
	Tue,  8 Dec 2026 17:01:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749291;
	bh=0KyJmsrt0UXwmZPGFTsA1enROeUKo5sLxPpW3IlE0X0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O1PW9mcC1F2HubnCvP2cMRmF3vFePpHz2WzNRudnY60lCXxBr4nCJO1tbArwNEKHG
	 QP1S/jP7a3zlOf6uETKK7ny6u6/Yq/ApbcJjk8YVj5dwJ7TGiGWXOMIYmGsEWbL6O2
	 mKaR0bOUmkgs7L8wQnoe4gEfn2YCdICVpE/RGpQ/UoHmzCabfxTbT2H1IPDwjwFJAY
	 7fUteZ7x2awjYaMuGSH5VjL+27NMid+xHKnFW62ngEdwJezm5xJ1iCw14DPViyP8lZ
	 63EKOPuYK0LjTQxsbnjqbxSz7/g6qdViJ8bLQVKY8+Y5Jt+oj2CmOVqxBEofV2nLl5
	 zmQCmJy3Cs7ww==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Greg KH <greg@kroah.com>,
	Linus Walleij <linus.walleij@linaro.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
	pragnesh <pg.radadia@gmail.com>
Subject: Re: [PATCH v4 6.6.y] pinctrl: provide new GPIO-to-pinctrl glue helpers
Date: Tue,  8 Dec 2026 12:01:04 -0500
Message-ID: <2026-12-08-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207131456.18658-1-pg.radadia@gmail.com>
References: <20261207131456.18658-1-pg.radadia@gmail.com>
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

> [pragnesh: Backport only the <linux/gpio/driver.h> include hunk.

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
