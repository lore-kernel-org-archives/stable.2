Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203988;
	b=h5ihNdeII44unjvbBjHCcF13iNCq4sqPCA40P7pJzrQTmf7jFGBq9x1chofp523LRHMD
	 gcd9CM6cZTJk+pxnyF6UxS5o+9Tf9iJEZTPJHNOWjPJGcd1Jr/ss8Z8OUZhXZ9usWkmcs
	 Yp2SdwAZjtIIbJj0kyUVYM8CEF1knfmwDRX83sKzCVP2wtLj/pKZPad4S1H6e75ReFUdX
	 YZKuAXDKkJU2UGKtIUeYHANdgASCPpbfUhgLhlZup5J/7DrysFazzHrbgJjMvtxRlM6Pa
	 CGqahq4hlXXUjTJF3w0tjhc+XdVDNUd79eB8lL6DPVm2ltRtdYZcEloM6RmoV06B94Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203988;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hAaEqwjNeBK+l10RixX5xRdSnQOJVDUn6SoAquzynLQ=;
	b=3HlLVLGGN/ldVVCX+qOKD/zl2C1HutWg2EeBi/6H+MLKPLM+RC6HjHHK6HjYYWfWkFuY
	 qomlRWG2bbgTkYQAqm3TnpJNe1+HyKdlTZDyzSFJ55P7DJ7phx83AhaVgvfiL694r/5Ps
	 b2CL2+sk7dTQl5tJOneEWrDSkjQ/TCeztSKtUppZHuHOtAv0liXAhsbp2ExcAQKReAZsN
	 NvOcQQ3PpsZDakvzbb2lNw8R3H9lGRVIseQlaEqwADtKBaFi9tZSaBloVaBB2uW5xusB/
	 wXJ9wkrhsrXrMIS7XZzKYaTXe5DIX2ahEviBuSXeLVulbDojcjbKpl5WcUr++nZmkOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwxHjGsX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF995606A322;
	Wed,  2 Dec 2026 09:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwxHjGsX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 407F71F00927;
	Wed,  2 Dec 2026 09:33:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203988;
	bh=hAaEqwjNeBK+l10RixX5xRdSnQOJVDUn6SoAquzynLQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jwxHjGsX/Ck/7YTfRpVzzMMOxBj+DFg0Y3//bOc8c6WBsV96aB11kZ2A9pNF0Zd43
	 jssAAUzDGgpSCX6IdtrSXuKORnc0W0hAsuwgN7ARsc5K2XD5Mx+FWmVlOTgJTMbEIo
	 6nVT8r2fTptS7e8ANVOV4cLzTAvYV1Y2Wj06lCPHjo01vie7jry1GQSK9nrW8Xj+6v
	 3Azag9u5XokPurb9Ays2RZ3SpZExHJ3dvVnhEfgoQ7klSZ4IK2ZmdqbS2Z5Z7zYs6S
	 0URpK1uHJXlzf3gaT2MgAfPmUMm4lrlEE6AAzNk6gOwZG+9YtAFWqnd5o88r49pOQv
	 sf1Bmls2vukwQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Antonio Borneo <antonio.borneo@foss.st.com>,
	Linus Walleij <linusw@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Ju Nan <junan76@163.com>,
	linux-gpio@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 11/12] pinctrl: stm32: Protect irqmux restore with hwspinlock during resume
Date: Wed,  2 Dec 2026 09:30:05 +0000
Message-ID: <f5e091f326df21947e11a6c41b4f7544a461a16f.1796203691.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796203691.git.lee@kernel.org>
References: <cover.1796203691.git.lee@kernel.org>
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

Four IRQ lines share each 32-bit EXTI mux register in SYSCFG, and on
heterogeneous multi-core SoCs (such as STM32MP1) those registers are
shared with a remote coprocessor.  While stm32_gpio_domain_alloc()
serialises regmap_field_write(pctl->irqmux[...]) with both
pctl->irqmux_lock and pctl->hwlock, stm32_pinctrl_restore_gpio_regs()
updates pctl->irqmux[offset] during resume without acquiring either
lock, risking a read-modify-write race with the coprocessor.

Acquire pctl->irqmux_lock and pctl->hwlock around the irqmux register
restore in stm32_pinctrl_restore_gpio_regs().

Fixes: e2f3cf18c3e2 ("pinctrl: stm32: add suspend/resume management")
Closes: https://sashiko.dev/#/bug/linux-f428a25e-342d-4e81-bdba-0948cff6c22d
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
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
2.56.1.911.g883d8bcb20-goog

