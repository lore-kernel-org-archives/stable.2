Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237567;
	b=TySbvhFmvP0WCWTb3sN4fURaP6DVDQh2Fr7MB0VUmDJ9hugrvBgSxFhop9aXUebXZUR0
	 Hw50panpWCtoO3QREm+gpUmlB6DL1clfxB7OJhFrSoQuobv3dqiXhy/oLdWCtMHdmvNRr
	 AYWl/v1gEHRSZMKnebW8XyOfdP9bZzW+UiCeCxOUrhVc5ZjIfG8xUSylYDjcK1uGdDRyJ
	 sdMOEAxxe0x1XDG0jv4UlFHKMWitiwvcSGfFgY0+y7pb0etHHANr+xSQQFA3DHbdmm7Vl
	 G3K4M9DREDrCHbMWmkrddjQD+5zYrUI/UrJb7I8onZh6Zm6bBQ2gbLqViRyKnY6QXSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237567;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yfe5zc5/xYHetzE3bDnD1Huk5XpuJXx9h1I2v3H1eh8=;
	b=x4ZJy4jJq8X+VnTIweUtuMgM6B5z3xBH5JF+KU3vlribp3cybvbXqgaSlkmRd1uQHaDB
	 lRdfdoNwYKMnFHFFusNG079Hp04NUIKpEfnXfpIUmZCeuc6VMn7dLoFaqeUpKRQV1p7RW
	 LpLGAl1APZC6mtMaG/0qLTBZyEPgmCnn9jJ7OOONIgjKbq165UmA6x6hkmYjFiuaNMzkR
	 Nsh8hX0mkCiueznnFj7P1LfHHmTV92I9kCbQyBuVCFzXq4U5Xe1c3TegRNlIDiSIUyns2
	 EFlzC7ZMoc3C5kFBomOQDYNaFoRbCGsQ+v76Ag+XycOp1EDPSlVn4JRt3W+YYQ0CyLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6jkreBf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1F8606A31A;
	Fri, 25 Dec 2026 22:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6jkreBf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26AC81F000DD;
	Fri, 25 Dec 2026 22:26:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798237567;
	bh=yfe5zc5/xYHetzE3bDnD1Huk5XpuJXx9h1I2v3H1eh8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h6jkreBf00HlTyuK2YGZPe/+F/eIC82EokXeBO3JDqdaLT7luYpOwDuI+6+6bA/y8
	 2dsTKK6Ql1GFQiGfkZT5BK4LVuaNYCDAP8DKHcj0sJGMlc04PjG0xKdZSvW0zTv2yI
	 e4rke1ogxTufjxqLjsvJKqNpjA6loRSEbia2FZ2+sByrm0qsuKJIBkMxkjFeLK0LMu
	 ykksKBch4hMTtzMk33o5P/CB+Fjqw8+ETebLxSOwSnwdVXJP3qBd2v67vRscm6xSW9
	 0U6hze/ltMdOMZnIyN3Ti4pqugVY2gjmUL2fx9hcFdgZAMaEHd2QLtXE+Zmfiarbif
	 TZ5YJbRpZiKKA==
From: Sasha Levin <sashal@kernel.org>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>
Cc: Sasha Levin <sashal@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	Eric Anholt <eric@anholt.net>,
	Stefan Wahren <wahrenst@gmx.net>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compatible
Date: Fri, 25 Dec 2026 17:25:53 -0500
Message-ID: <2026-12-25-1-daily-reply-r2-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ay5oircIf0RCLGqV@monoceros>
References: <ay5oircIf0RCLGqV@monoceros>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Dec 25, 2026 at 02:06:12PM +0100, Uwe Kleine-König wrote:
> This patch became v7.4-rc1~162^2~19^2~7 = ef76568f5191 ("arm64: dts:
> broadcom: bcm2712-d-rpi-5-b: add compatible"). It was also backported to
> 7.3.x (as v7.3.6~2456 = e5038c8f5007 ("arm64: dts: broadcom:
> bcm2712-d-rpi-5-b: add compatible"))

6.18.y carries it as well, since v6.18.65, as bc94d4d5a346 ("arm64: dts:
broadcom: bcm2712-d-rpi-5-b: add compatible"), so the stock firmware
rejects the D0 dtb there too.

> Patching the dtb to use brcm,bcm2712 again makes the machine boot again.

We won't revert it in 7.3.y and 6.18.y alone, that would leave 7.4.y as
the only tree with the bootloop. We'll take what mainline settles on (a
revert, or a "brcm,bcm2712" fallback in the compatible) for 7.4, 7.3 and
6.18 together.

-- 
Thanks,
Sasha
