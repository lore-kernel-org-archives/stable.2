Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740711;
	b=YtP9CldSMBLW5poSYIB/xKei4eZ9cXJsYftUW1R7n6L9IjvvwpycpbAFvavC1YgZTDwg
	 iVftwirU4a1EihVxrhB8nRgyabIMlNqM5HNbKSDGLS6aHm6GCD1uHM4MuUbcpwiqp8sv6
	 r+peXJCNod5uHg/tkSwecsnXnuvlCL1ZJ7C4V7203+m5lJuVSqBBR6IMY7Qmf34dwMcUD
	 H1Va379FlQJFKmyS71RsLZoL9X2UsAen1VDP6+4MmZLEnMc+IyR47f6y8ugNvGr/RhEy6
	 +EyqqH9jRsgR/d4U29rTyBf+/57Myne+FHnh09H71cZDud5lof7nolhT36heTmLSrMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740711;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sb8P93Wx5UxuShWaBNpIvQlJ+mCLVQQezrh/zx+eiiM=;
	b=IFi17X6XWTpGzO0yVs+BqUPYQRM0pl/xBMfmcmb7Q9leR1UE0LdWB4I/0khDaABInV/R
	 x/Wj6WmP4hD2wrFg2fT8f5RXFLEKRysNwf+Jfe7t4+3ENN6UhIw+3QCkXxmMCcjaRywjh
	 3yFTEHhlbK9XdqW5X2LxqlLBC2vYJS7IRy0pls0IKqfkmsvDzfQSeSSa0ZTcH3qheu28Z
	 ocBowk/GDNyd0cwaY4iG6bXVnDgETcrvyNEB013NhZSR5zdSVo0vF6TrG6eFn0FLsVRIZ
	 sPyP2b6ZtoQp+Nf2QTIVQK2NEOQw4pkAOqre00koU/DjXfs7/q39ac/1shs20fQJeQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjIaMGF4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB39606A32F;
	Tue,  8 Dec 2026 14:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjIaMGF4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1EFC1F0092B;
	Tue,  8 Dec 2026 14:38:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740711;
	bh=sb8P93Wx5UxuShWaBNpIvQlJ+mCLVQQezrh/zx+eiiM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HjIaMGF4JAnz5UTNAxqsJzMl8XRtQvrAOEmbBeDgVP5W3eFvpOq6ejb+C3IFSnyLk
	 mBm9Jn4e1YX140MnRy1nqzQUxyLydNZ8f3ItBNOMWf2eShD4LNxcO3O67V3YzIAvKj
	 u83cDU9jxDdG5PRmY6oe2btjzamM86FPnjHPJQDwoz7ufua37houPKw4zRkTQApZrE
	 luoYjhhJOTIQJHLbUyaJKGEY+y3jDlnfCRRS1cjAPjK6rkJMSWM/dawQvtMebkLkvy
	 smPpir65vSZp1UJiEDTT1i2E2lF9e6nL4y4y0ZWZd8wX+bs7MPY+y4KMTGnMsF4hlM
	 sTzY3W97mq7Rg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Asmaa Mnebhi <asmaa@nvidia.com>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 6/9] gpio: mlxbf2: Embed context save registers to prevent suspend NULL dereference
Date: Tue,  8 Dec 2026 14:36:26 +0000
Message-ID: <20261208143729.732005-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208143729.732005-1-lee@kernel.org>
References: <20261208143729.732005-1-lee@kernel.org>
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
2.56.1.987.g2ec0ab4260-goog

