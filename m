Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451842;
	b=zRa6sniEuWtBWSEDqTowAiOWDKqdV/Ekm3vNIAix+sUIARdRVp6iH1uZK/nP4j6moQU5
	 v0ai3Av+gyAlSlAiJXPK6CntHVqUBgEkczY7X2TE2wT9nvmrWceWHWm8dpnc19ewsa8GP
	 S+99crfqsjRmBm6W5OvLdThtU50AV6DrwRLHo9jHnDrgfVo+aFPKtjTRzzZTNMBA5pscw
	 w4paDHp+bR9oPs+A5n3smRrDgxrHX+nkPOTkIxSjZjYPbcRl9+IyCedjS0e+yU7OTJ4ZH
	 FTzdG/XvvNYS0BpT0LNrvgVXD2YMQLyDQWhkh57vStfULcPRQ3E6gYeKQSQ5j3qwz0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451842;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uS6rDWln8WtyXF3R/QFtgf//qrskwmh9hzFureS/Fw8=;
	b=FQOlgXKRf2EvIg80wRrI72f+b/qFPM/+Uohu4bMOERNLycBsZudFA4w8JPlSiFokooy1
	 VjuazTGcZQSCsUz862XydaCrJQRsiU0migb8ohHucbhknvKLmmmOx5i7FMTBGF9XjJQ8H
	 5XmdZ/F53Kw6KSHZusuL/LE0IgS28lJTeC3fsO2FnqI6XOWQ8Dy14XCQUpw4q4IIUPaGe
	 vVnbEJR973xlv0V1BRpcM/pDWvqNTzIh6X/N3loxjWxFub+tBYMtvv7OvSJZSWtPoAxRl
	 9PRje7CwDzyVkccZ2GwnqPOa+gxBAlmKh76wOEaRXS1afKaH65YxbDC4b7iXe5EIYsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGsGIMyw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BA5606A32D;
	Wed, 16 Dec 2026 20:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGsGIMyw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D0B21F00936;
	Wed, 16 Dec 2026 20:10:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451842;
	bh=uS6rDWln8WtyXF3R/QFtgf//qrskwmh9hzFureS/Fw8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gGsGIMywQssA1mKGlB8BIjhe7n5wiLSZV59u2zh07o+7Os8ZXfBmjKZYekQhEpbXf
	 FoBRhAw8lmYH0sayeNEmhn5WvxlQSohdF1Ek4KQxKsjx65kndqwIKYf8DJfEZggrpI
	 GA9J/T9IV1iLQXN3leczmTDiM/WzfQLPRWENSsNhepTu3abPBWOuu3h37XCjnkhKaD
	 sCP2t6d5hssmSI49JcDGTmj/+gyJFtU45HgjjMIRBI5AToEozPvYzAqn3GQ6XQVKwt
	 PNcVyQbyiYp8tq4oecINq8t+OIJbxK2lAGChUPup5Vxklnk/l6uUanDbekl9MiNc7W
	 iQVudjoPiK9Cw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Asmaa Mnebhi <asmaa@nvidia.com>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 1/2] gpio: mlxbf2: Embed context save registers to prevent suspend NULL dereference
Date: Wed, 16 Dec 2026 20:10:19 +0000
Message-ID: <20261216201030.3124056-2-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216201030.3124056-1-lee@kernel.org>
References: <20261216201030.3124056-1-lee@kernel.org>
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

struct mlxbf2_gpio_context declares csave_regs as a pointer that is
never allocated during probe.  Both mlxbf2_gpio_suspend() and
mlxbf2_gpio_resume() unconditionally dereference gs->csave_regs,
causing a NULL pointer dereference on system suspend.

Embed struct mlxbf2_gpio_context_save_regs directly inside struct
mlxbf2_gpio_context.

Fixes: bc0ae0e737f5 ("gpio: add driver for Mellanox BlueField 2 GPIO controller")
Closes: https://sashiko.dev/#/bug/linux-a27fa304-ac63-43b1-94b8-0b30e7a2e1bc
Cc: stable@vger.kernel.org
Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Asmaa Mnebhi <asmaa@nvidia.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Fold Reviewed-by from Asmaa Mnebhi alongside Linus Walleij
 - Unchanged functionally (Sashiko's YU_ARM_GPIO_LOCK note is a
   pre-existing issue from bc0ae0e737f5 separate from this NULL
   dereference fix)

v2 => v3:
 - Fold Reviewed-by from Linus Walleij
 - Rebase onto latest linux-next

v1 => v2:
 - Rebase onto next-20261207 (no functional change)

 drivers/gpio/gpio-mlxbf2.c | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/drivers/gpio/gpio-mlxbf2.c b/drivers/gpio/gpio-mlxbf2.c
index c9e08a7c5eba..9c772ebf0514 100644
--- a/drivers/gpio/gpio-mlxbf2.c
+++ b/drivers/gpio/gpio-mlxbf2.c
@@ -72,7 +72,7 @@ struct mlxbf2_gpio_context {
 	void __iomem *gpio_io;
 	struct device *dev;
 
-	struct mlxbf2_gpio_context_save_regs *csave_regs;
+	struct mlxbf2_gpio_context_save_regs csave_regs;
 };
 
 /* BlueField-2 gpio shared structure. */
@@ -440,10 +440,8 @@ static int mlxbf2_gpio_suspend(struct device *dev)
 {
 	struct mlxbf2_gpio_context *gs = dev_get_drvdata(dev);
 
-	gs->csave_regs->gpio_mode0 = readl(gs->gpio_io +
-		YU_GPIO_MODE0);
-	gs->csave_regs->gpio_mode1 = readl(gs->gpio_io +
-		YU_GPIO_MODE1);
+	gs->csave_regs.gpio_mode0 = readl(gs->gpio_io + YU_GPIO_MODE0);
+	gs->csave_regs.gpio_mode1 = readl(gs->gpio_io + YU_GPIO_MODE1);
 
 	return 0;
 }
@@ -452,10 +450,8 @@ static int mlxbf2_gpio_resume(struct device *dev)
 {
 	struct mlxbf2_gpio_context *gs = dev_get_drvdata(dev);
 
-	writel(gs->csave_regs->gpio_mode0, gs->gpio_io +
-		YU_GPIO_MODE0);
-	writel(gs->csave_regs->gpio_mode1, gs->gpio_io +
-		YU_GPIO_MODE1);
+	writel(gs->csave_regs.gpio_mode0, gs->gpio_io + YU_GPIO_MODE0);
+	writel(gs->csave_regs.gpio_mode1, gs->gpio_io + YU_GPIO_MODE1);
 
 	return 0;
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

