Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744012;
	b=wYhQ8FEQLqP3DyNkj1UFE8Gn841JarAPdBPZUHWm57fe0hlHs3cpBMOrXwWpojS7OTyD
	 mzu3J4aR1L53GuWEqZEbWSFHaZkdsBpN3SDhaCN5+8Pw1DikmQKcr+XmSoyB6kyS5s89Y
	 MiZW+QbUAdZXBK5dAw1q2JVbjIxRLMnYgOMeiCtsmC8ld5qLSShPJCle0hG5neK+4saVs
	 MQWzfewH5B4OKV3rSDKS1Ea6Sj+IPWALBYBlnghEmNxWCj+8ajyi4VQnEIoOs9zfCr9GL
	 TbEH8rkN3WTSj/hlDLWE1FjGfDjGDzPPAl+a2VRrmYUkyBil4Bi1Q0QwdzL6aN+HDCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744012;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=q7yxy1g8e7MahWf5vIRpO9QYc+Y7z+b5R5M+/hXgT5M=;
	b=KdWObynq66Yn71ixWq8uPGS4j2aAwsXvh5iCe/jalKXWWBr4dIi5roDhgRKjn3N5Lz+R
	 KtEmC2KF2r3qrET2qY2QAZ59dOQgTJz053oQgnS3LhVK2R9ZVwBcvMJmCybObFvaup4mk
	 d5ZVMrid3bg8Y/pnAusEBx/96SXJVi72vcfWUqC39TqK0DCckI0aCPrbarniN07Oa9cFr
	 7SP/HSfKO+8vYi/p/s8tvTeS6Ro1jCJucn9SaTt6dG1Fsg6tCY2cAzOBLrO7UG1gos9NI
	 xyXfZwr5AJ+QAAAY4nAAJQ8sr9eJjTRzLLUoXunPO8V+qwqs6pexloC4XPRhJcrGRog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UzoEcbHI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A6A606A32D;
	Tue,  8 Dec 2026 15:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UzoEcbHI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBF751F00A06;
	Tue,  8 Dec 2026 15:33:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744011;
	bh=q7yxy1g8e7MahWf5vIRpO9QYc+Y7z+b5R5M+/hXgT5M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UzoEcbHITKOo1VaxfSCGyjhcQZRuSYWo/QWDdT0qUxia0C0bbhtcxcmnVmtR4IvK/
	 qiHikpbhZLJgoxbaeLxKTQJ9OeyPBz0vd1uGRy3XFtcXcwWEZLnQfw3vcDMWM5RiIF
	 /WCUMLrQaZgbgBPU20pNEusyDOeVFmeiSZwbDZyXUt5kreatHzSg+VVHK/2XFLGJI7
	 sdBX4WwBhEV0/oQAtYy6M8uL4f7tcqvVF5f7jQ+y5l+BlGDm0JEoDvSLLcDmDL+Ogv
	 jgnxXVzvySSZ6YWZpamgIm798RkhasxI+z2/RWBX3Lw+LO422+DJi17bVnOP090h0w
	 U6P/lspxVH4TA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Antonio Borneo <antonio.borneo@foss.st.com>,
	Linus Walleij <linusw@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-gpio@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Ju Nan <junan76@163.com>
Subject: [PATCH v2 10/11] pinctrl: stm32: Protect irqmux restore with irqmux_lock and hwspinlock during resume
Date: Tue,  8 Dec 2026 15:30:24 +0000
Message-ID: <20261208153145.1241156-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208153145.1241156-1-lee@kernel.org>
References: <20261208153145.1241156-1-lee@kernel.org>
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

stm32_pinctrl_restore_gpio_regs() writes the shared EXTI irqmux
register via regmap_field_write(pctl->irqmux[offset], ...) without
holding pctl->irqmux_lock or pctl->hwlock.  Because the SYSCFG/EXTI
irqmux register is shared with a remote coprocessor and updated by
stm32_gpio_domain_alloc() under pctl->irqmux_lock and
hwspin_lock_timeout_in_atomic(), an unlocked read-modify-write during
resume can race with the coprocessor (or a concurrent IRQ domain
allocation) and corrupt unrelated mux entries.

Take pctl->irqmux_lock and pctl->hwlock with
hwspin_lock_timeout_in_atomic() around the irqmux regmap_field_write(),
matching stm32_gpio_domain_alloc().  Taking pctl->irqmux_lock together
with hwspin_lock_timeout_in_atomic() is necessary because
stm32_gpio_domain_alloc() bypasses hwlock->lock while sharing the same
STM32_MUTEX_COREID across Linux CPUs, and avoids premature jiffies
timeouts with a 1 ms deadline.

Fixes: e2f3cf18c3e2 ("pinctrl: stm32: add suspend/resume management")
Closes: https://sashiko.dev/#/bug/linux-c12c09d6-52b8-43f1-a6e1-2d235bf42d4c
Cc: stable@vger.kernel.org
Reviewed-by: Antonio Borneo <antonio.borneo@foss.st.com>
Reviewed-by: Ju Nan <junan76@163.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Retain pctl->irqmux_lock with hwspin_lock_timeout_in_atomic() and document why it is required (stm32_gpio_domain_alloc() uses _in_atomic() with shared STM32_MUTEX_COREID and avoids 1 ms jiffies-deadline timeouts)
 - Collect Reviewed-by tags from Antonio Borneo and Ju Nan

 drivers/pinctrl/stm32/pinctrl-stm32.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/stm32/pinctrl-stm32.c b/drivers/pinctrl/stm32/pinctrl-stm32.c
index 01c8a646d9a0..897da5fafaf4 100644
--- a/drivers/pinctrl/stm32/pinctrl-stm32.c
+++ b/drivers/pinctrl/stm32/pinctrl-stm32.c
@@ -2094,9 +2094,27 @@ static int __maybe_unused stm32_pinctrl_restore_gpio_regs(
 			return ret;
 	}
 
-	if (pin_is_irq)
+	if (pin_is_irq) {
+		unsigned long flags;
+
+		spin_lock_irqsave(&pctl->irqmux_lock, flags);
+		if (pctl->hwlock) {
+			ret = hwspin_lock_timeout_in_atomic(pctl->hwlock,
+							    HWSPNLCK_TIMEOUT_MS);
+			if (ret) {
+				dev_err(pctl->dev, "Can't get hwspinlock\n");
+				spin_unlock_irqrestore(&pctl->irqmux_lock, flags);
+				return ret;
+			}
+		}
+
 		regmap_field_write(pctl->irqmux[offset], bank->bank_ioport_nr);
 
+		if (pctl->hwlock)
+			hwspin_unlock_in_atomic(pctl->hwlock);
+		spin_unlock_irqrestore(&pctl->irqmux_lock, flags);
+	}
+
 	return 0;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

