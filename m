Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331427;
	b=L3lzDX0QHQtrKtIhjnWNKDNJHoUuN28QFcQQEXma1GPXJ9lYZNQsD1dCN9uYjNN/aYJ8
	 c9szC8xfHgyJXCk8zCA0U99UZmyA2FzzMlsEKUlDWiwP1k4GmfsuSJJ48OBv24ovbL1ir
	 GO4LxcjYpMUIZDMQLwHng+TRq18ONQyLstgNLhdTM3liWTZvFDtDgiKxfhMB2OdXr0CeI
	 4BvZ99TvIZKe8MsYt93U1q4fN65H1EgDEkzqPZyoDOyg8BN7AeQci7jyTC+jcoMsSbJI3
	 xzCz/nCxcUpocnFwl8mLaVKzLepk77k6J6znSZKCA72bhYAgTxy3sxvR6kAjl9HEJWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331427;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=m3wDSkDZWqMyxFaizrUcjiIgJsYlDnyNkq6KR/pM5vg=;
	b=gSRQ88yutvOPHLQt9W6vi92FFhFKM+pukgMybfPBuK6tjpD7cFRMmYgqyQs4UcPAK+jr
	 1kCP8Ud/5OQJ2QdFtPeKMtglWNnKbnLC19YvqOYz2O9So/pFX/NCa19PFwhMiRJAd2M0w
	 dg4anuo6OnCkswbZwP9gVjAv8BiNXIXGPNS+8EvocRhH/0Y1Ya2AFR1vo6hJgWdAMzaAA
	 f4z63/wIjy1uBTGBNjekXAHXlmkWY+GIt/t1A8S0iITC5YeB6Kw9DLwXhPrSPTp0s6/Az
	 Ga/ctzXaRc1U4TQCCMllVzLV3+AcZU7NErK3I9MO1lx0n0fn/RR1PofX47lL1wRV5Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Rd5/7r3S";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E069F606A322;
	Thu,  3 Dec 2026 20:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rd5/7r3S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 419101F0092B;
	Thu,  3 Dec 2026 20:57:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331426;
	bh=m3wDSkDZWqMyxFaizrUcjiIgJsYlDnyNkq6KR/pM5vg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rd5/7r3S5aMDKAlfXhCIEwtr1SzUHSUQrQdVpjpZi4SERdwsm0TtqKLf+FW7qzlh9
	 TSqef6q6V/wVDSB6Fqi7bbdfy0H9p33TSysnjvfVg/kxcZVltMRrOjc4HiLjZ3wqYx
	 EhW7sm03Zf9/vGMiFsfRbiZKfwF2fRE38iQ1/D5QONBURx0EYoHihu97Dq9Mui43LH
	 D/0snn58ouNh1V8WaXww7ODJo1wUUtXM/6NV9rJfTStSm/plNFlImLLbcPI6MkB83k
	 LWJeByxXVYRbIeaZorREz0fIJJMzYEMCrPz2W3hQ6weWMawHgF0GmXH6pLZhsuoio5
	 qGvQzqBwqIwGQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Asmaa Mnebhi <asmaa@nvidia.com>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 06/10] gpio: mlxbf2: Embed context save registers to prevent suspend NULL dereference
Date: Thu,  3 Dec 2026 20:55:04 +0000
Message-ID: <20261203205606.3905705-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203205606.3905705-1-lee@kernel.org>
References: <20261203205606.3905705-1-lee@kernel.org>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/gpio/gpio-mlxbf2.c | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/drivers/gpio/gpio-mlxbf2.c b/drivers/gpio/gpio-mlxbf2.c
index ed724d544c03..534ad29be19e 100644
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
2.56.1.911.g883d8bcb20-goog

