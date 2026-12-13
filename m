Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180155;
	b=kHODHbpmXTT7VGXa/Ja6d+B1cpr5OgMM6XRsWkda9xoBU+YjDMuppFGoN1GnX5T/FCRA
	 /bFakdV4rO0i9er0azVnVGtdXi806lN420JDKXbWNWr0HI/grD0xjkWGJ40SbOSw+ZpG3
	 NE866XuP2FAj8pA11tfgqfIiip/mrW7SIbh6eL7+Ee3OkDidePoJgQ0M4pooxCVha6pSb
	 QstUU7BdTV5sVdJg0WcwbpjjWq9ZlomDrz5oKCZapbhF7KlDNPkhUX/Tlmoo3OHourDD8
	 WbSFtCDodrjZ4dcUVwmBMIbXUpE8kXq6UOGYUTVrykJ10cBwT5+bt0mBHAETfBodGuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180155;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VJ5QpzfxBrulWEnVlo/ivSoGs6fpZw2oA5AdR8a7h5k=;
	b=bDB9/FdF8dFUt5hluneM/ZJxVBN2Z2MJOHXkI8NQOw7RIpwhFBbg/SU5JK70wXqSNq4v
	 NTF2JD9uaL9wqz3dCBAZIntoRQc7s2bxMp4MnBawV/0NEoH5fRWjwjF3Q/GeVc4q877zu
	 sOQe/SlRBKtcbxnWSmlo5/i5OMZZQ8zZ6+j3vQUkmohnV69n0kYH6wTJjGaiu8jCaUAIb
	 Xow2/1pLd/q/PCJ+LgSoNZT5DluKHd26zS4v4OMCV6RTOFq4SqMD2F+PmXp9wvP7S99rQ
	 eguPKmzjBM+wCcrKrf83Ml6h+hENj6dN+Ok2AqvgHC7pUWl0QK4dwvgOZIlnNi1BrlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7oKAq9x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C43606A684;
	Sun, 13 Dec 2026 16:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7oKAq9x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43CBC1F00936;
	Sun, 13 Dec 2026 16:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180155;
	bh=VJ5QpzfxBrulWEnVlo/ivSoGs6fpZw2oA5AdR8a7h5k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M7oKAq9xuPelxtCIRFmgfA6PBHsT9P87FgCckgtHfp+qSQRGUrM1L1DPMJ2u/L2fA
	 +IrJnfVdIh3cObu93SyHv94WkVCaDyz/cYdIzeVgqdMKoJn4hWuUNhMVTgUwdeOJC6
	 wGDnrPY4fcT3OhE4JWejU/zjXKEqPFjuq3l1mgi8hYggu7DRisbrU7iBhBUs0GaTOR
	 HeZuJh2G80UFA9GeVhUQH9E4uVd5QXAU9zjIHjjwSBXAPGalBG6q2UNG1IIp/aLAaY
	 t3jNqwjU/ysMX75VNtJncgWQoc2FSmFa9suzuOXNxQPxYMSoL1U2/eegXlL1vzxLYz
	 BQNwWKjJ14oVg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Asmaa Mnebhi <asmaa@nvidia.com>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 6/9] gpio: mlxbf2: Embed context save registers to prevent suspend NULL dereference
Date: Sun, 13 Dec 2026 16:40:33 +0000
Message-ID: <20261213164134.3360665-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213164134.3360665-1-lee@kernel.org>
References: <20261213164134.3360665-1-lee@kernel.org>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Fold Reviewed-by from Linus Walleij
 - Rebase onto latest linux-next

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
2.56.1.987.g2ec0ab4260-goog

