Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336683;
	b=Xwsk4WoRr8/BdflPX9pxkUrnXCrTCFTVrWnciz1ostj77/Fkc5+9dilS0yYLpSDRy2iI
	 VZaZ5mSxnH4bf8IM27B3fRG5NLLWfgJX/NQWC+sS7ovePLY+oxieLg31CNx0YTsVCk+i0
	 Bz3lcxSMoDwc9CgKsRXjnz3MPtkU4X7Ip1EQv0JNOWMNChUeekLaXsBrhTOXTi0XvOYjo
	 u+zkrLLm26TaxaErScCqplItQzfyyZZDpMEMk/xh5Mf4ciU0TL7MPoSuIlTa/oJJJXxK1
	 mE/SnqnIZOEDst1DyG947pwJUP89OqYqaXtmTkRuV4Mm7Z3h4gYe0vlw8VdwyJ0sM4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336683;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=O2ja/OVmLJ0OqQmZTpwk9+qcj8vvNg/p8EmJfRqOoyE=;
	b=L/rOAQXc+fvPu+LEFPqH8kv007yVdD/Ej/FrPxWTZZ5ZZM8J4wDDiEdqqMpYZRlEcimB
	 tzwlGCK4TSVb6+bgqT1QWFzUoamZrSW5TxenULpVTOl7Z5uQPqhGsbMddinmXrd0r/O1O
	 /be/yodab/kR7kNlds6MIxC1m+oMjJV9lNQHOH0QBkSKbRdXLAf3+1g3xyDvOU/dpbPgu
	 WmTdwLqU/b/MZtw5uc9Sy4gktRI/UJkioJZrJSQVNmi/4KjNZw4Bp6BLLg6D5hlyfS4Gx
	 qI8aXT3YYJSmY0KcJc+borQBbHXNuqDc4tQR4jNVgADM1ZYIQOGXQlJS/xD2K/BPDHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igqRPdTG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15FC606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 22:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igqRPdTG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EE1B1F000C2;
	Thu,  3 Dec 2026 22:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796336682;
	bh=O2ja/OVmLJ0OqQmZTpwk9+qcj8vvNg/p8EmJfRqOoyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=igqRPdTGqbGgAp6kSqmfW8ghmN3E076oGKMI1G7u9A+hqpfJEe4PqkXsfYhywp7Jw
	 0Lz4utnQhA2USKzLkKA9eYK1l+2BhT8jeKSIVxY5SI7O3qz68E9RGmA6NeTy18P1sS
	 t/DmHCxg3G819G13LmUysaLbzhAbQYbEtKYeQez7PBl1Y//INEDgPCpIYAt5sdsUEq
	 nVK3p9mfsO3sJeSCdfqVmRQeM3wYBgURIa4GsMTi0jOZ9794DtnAyNn/kIftTYfQVq
	 7duAN2NuCHqZq7Htw14t//klGcE1hl/fpjszTTaVj36zoeHVxvJynqey7z0hI3meWh
	 LlzJmzs3cFqQw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: David Thompson <davthompson@nvidia.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] gpio: mlxbf2: Disable interrupts around the chip lock in direction ops
Date: Thu,  3 Dec 2026 17:24:40 -0500
Message-ID: <20261203222402.827405-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120226-emblaze-unhearing-33bb@gregkh>
References: <2026120226-emblaze-unhearing-33bb@gregkh>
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

From: David Thompson <davthompson@nvidia.com>

[ Upstream commit f95bdff1d53471159e3c7112c5de4f6240772521 ]

mlxbf2_gpio_lock_acquire() takes the generic GPIO chip lock with
gpio_generic_chip_lock(), a plain raw_spin_lock() that leaves
interrupts enabled. The same lock is also taken with the irqsave
variant by the IRQ callbacks (irq_set_type, irq_enable, irq_disable),
which run with the IRQ descriptor lock held.

This creates a possible deadlock that lockdep reports as an IRQ lock
inversion:

  CPU0                              CPU1
  ----                              ----
  lock(&chip->lock)                 lock(irq_desc->lock)
  <GPIO interrupt>                  lock(&chip->lock)
    lock(irq_desc->lock)

If a GPIO interrupt arrives on CPU0 while it holds the chip lock during
a direction change, the interrupt handler spins on the descriptor lock
that CPU1 holds, while CPU1 spins on the chip lock held by CPU0.

This was seen during probe of pwr-mlxbf. acpi_dev_gpio_irq_get() sets
the pin to input through mlxbf2_gpio_direction_input(), and then
irq_set_irq_type() runs with the descriptor lock held.

Use the irqsave variant for the chip lock in mlxbf2_gpio_lock_acquire()
and its release counterpart, and pass the saved flags from
mlxbf2_gpio_direction_input() and mlxbf2_gpio_direction_output(). This
matches the IRQ callbacks, so interrupts stay disabled for the whole
ModeX update.

Fixes: 2b725265cb08 ("gpio: mlxbf2: Introduce IRQ support")
Cc: stable@vger.kernel.org
Signed-off-by: David Thompson <davthompson@nvidia.com>
Link: https://patch.msgid.link/20261113184444.3431-1-davthompson@nvidia.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
[ sashal: Backport uses the older raw_spin_lock_irqsave()/raw_spin_unlock_irqrestore() calls on gs->gc.bgpio_lock instead of the generic chip lock helpers on gs->chip. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-mlxbf2.c | 29 ++++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/drivers/gpio/gpio-mlxbf2.c b/drivers/gpio/gpio-mlxbf2.c
index b306722ee8b28..5d3a912bbde67 100644
--- a/drivers/gpio/gpio-mlxbf2.c
+++ b/drivers/gpio/gpio-mlxbf2.c
@@ -126,12 +126,20 @@ static int mlxbf2_gpio_get_lock_res(struct platform_device *pdev)
  * Acquire the YU arm_gpio_lock to be able to change the direction
  * mode. If the lock_active bit is already set, return an error.
  */
-static int mlxbf2_gpio_lock_acquire(struct mlxbf2_gpio_context *gs)
+static int mlxbf2_gpio_lock_acquire(struct mlxbf2_gpio_context *gs,
+				    unsigned long *flags)
 {
 	u32 arm_gpio_lock_val;
 
 	mutex_lock(yu_arm_gpio_lock_param.lock);
-	raw_spin_lock(&gs->gc.bgpio_lock);
+	/*
+	 * Disable interrupts before taking the chip lock. The GPIO irq
+	 * callbacks take this lock while holding the irq descriptor lock,
+	 * and the irq handler takes the descriptor lock in hardirq context.
+	 * A plain spin_lock() here lets lockdep report an inversion, and
+	 * can deadlock if a GPIO interrupt arrives on this CPU.
+	 */
+	raw_spin_lock_irqsave(&gs->gc.bgpio_lock, *flags);
 
 	arm_gpio_lock_val = readl(yu_arm_gpio_lock_param.io);
 
@@ -139,7 +147,7 @@ static int mlxbf2_gpio_lock_acquire(struct mlxbf2_gpio_context *gs)
 	 * When lock active bit[31] is set, ModeX is write enabled
 	 */
 	if (YU_LOCK_ACTIVE_BIT(arm_gpio_lock_val)) {
-		raw_spin_unlock(&gs->gc.bgpio_lock);
+		raw_spin_unlock_irqrestore(&gs->gc.bgpio_lock, *flags);
 		mutex_unlock(yu_arm_gpio_lock_param.lock);
 		return -EINVAL;
 	}
@@ -152,12 +160,13 @@ static int mlxbf2_gpio_lock_acquire(struct mlxbf2_gpio_context *gs)
 /*
  * Release the YU arm_gpio_lock after changing the direction mode.
  */
-static void mlxbf2_gpio_lock_release(struct mlxbf2_gpio_context *gs)
+static void mlxbf2_gpio_lock_release(struct mlxbf2_gpio_context *gs,
+				     unsigned long flags)
 	__releases(&gs->gc.bgpio_lock)
 	__releases(yu_arm_gpio_lock_param.lock)
 {
 	writel(YU_ARM_GPIO_LOCK_RELEASE, yu_arm_gpio_lock_param.io);
-	raw_spin_unlock(&gs->gc.bgpio_lock);
+	raw_spin_unlock_irqrestore(&gs->gc.bgpio_lock, flags);
 	mutex_unlock(yu_arm_gpio_lock_param.lock);
 }
 
@@ -183,20 +192,21 @@ static int mlxbf2_gpio_direction_input(struct gpio_chip *chip,
 				       unsigned int offset)
 {
 	struct mlxbf2_gpio_context *gs = gpiochip_get_data(chip);
+	unsigned long flags;
 	int ret;
 
 	/*
 	 * Although the arm_gpio_lock was set in the probe function, check again
 	 * if it is still enabled to be able to write to the ModeX registers.
 	 */
-	ret = mlxbf2_gpio_lock_acquire(gs);
+	ret = mlxbf2_gpio_lock_acquire(gs, &flags);
 	if (ret < 0)
 		return ret;
 
 	writel(BIT(offset), gs->gpio_io + YU_GPIO_MODE0_CLEAR);
 	writel(BIT(offset), gs->gpio_io + YU_GPIO_MODE1_CLEAR);
 
-	mlxbf2_gpio_lock_release(gs);
+	mlxbf2_gpio_lock_release(gs, flags);
 
 	return ret;
 }
@@ -210,6 +220,7 @@ static int mlxbf2_gpio_direction_output(struct gpio_chip *chip,
 					int value)
 {
 	struct mlxbf2_gpio_context *gs = gpiochip_get_data(chip);
+	unsigned long flags;
 	int ret = 0;
 
 	/*
@@ -217,14 +228,14 @@ static int mlxbf2_gpio_direction_output(struct gpio_chip *chip,
 	 * check again it is still enabled to be able to write to the
 	 * ModeX registers.
 	 */
-	ret = mlxbf2_gpio_lock_acquire(gs);
+	ret = mlxbf2_gpio_lock_acquire(gs, &flags);
 	if (ret < 0)
 		return ret;
 
 	writel(BIT(offset), gs->gpio_io + YU_GPIO_MODE1_CLEAR);
 	writel(BIT(offset), gs->gpio_io + YU_GPIO_MODE0_SET);
 
-	mlxbf2_gpio_lock_release(gs);
+	mlxbf2_gpio_lock_release(gs, flags);
 
 	return ret;
 }
-- 
2.53.0

