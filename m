Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203898;
	b=w+w5T6WeFry0zIL/9spSphyQ1uvJAwln3auUU0ycbzsmnGYTRInhilGVARe8vAar467L
	 s2vN7VEqxp2ILlTl2+LTY7TGLiaSCMLfyP5C7K6AQmm0Vx3ZoVbFD76HWBQD+dmbyonyp
	 6NX2RZO/oVmhyOJjPuQyZazfn/+QOKJ6yh/7fRGFllfen72OFsG5QeTETFI4TWLCpP+da
	 ayAVvl69jZ+te2PHaqLx4wjda4dNV1PAaxxB9mJVDtGlY/mRHciXoXh2CqpC7gghP/9hD
	 3zQZwtMkd6ouJQlM1aOVvv2cT62Fj5WTDPwvpiVL8tiBCBPnTPL9pknCDsgYt2VDZxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203898;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yPSfbEVTfzaKtc8OfCRa9kPYab7kZWgp6WQu+V0eVS0=;
	b=poiFPvMG0LxuCeQZX31fUODgnUN8wy1nXEFSskzlFLlpcPLeIP8qY2WiZh6nINAfCCMe
	 Iqcnv7jurqY90oO5Z4xPitsKNf8cpWrAWvB6gf2E8xVGms1W1Kh/qQM59GogliGkRTJI3
	 DWiHRat+Q2c+CT/MuVm2I4zAODbjSYMlhyRqCXIl2IkzblwDWUvDkAF+T2enNtBlX9gNQ
	 m2aTP/vntODbxHhavo7OCDjXE+EOJD/kJoZYpJRGOuLRIJ7qcNWnJoAA+M1F3yr+4APy2
	 c+S/ak1H5uEq1/KOUUwJAEswMkx3ZoOVcMJO9eBhYQkN23LkPW5g5Ats1ymMjOZdw+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgtE082R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A8F7606A31A;
	Wed,  2 Dec 2026 09:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgtE082R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D6EB1F0089F;
	Wed,  2 Dec 2026 09:31:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203897;
	bh=yPSfbEVTfzaKtc8OfCRa9kPYab7kZWgp6WQu+V0eVS0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HgtE082RhakNriJioF+Hi0bkf0wOILlU58sMdc5sydb6GyjlLNlUMClf4bVEa3gGQ
	 uy1OO5fv0yWNLvWr1TQL85KPOBVH0g0v070ixXYAiwqrXDJm/vvRb7L6HQeSIjk/iP
	 CmDk+SPxowkop9xAKbJbO3M1OnKCJRpP2+PWhXl8l9eZqjYlayMax8r9s595G5SDU4
	 eap+6yBbcukTSsL1IcqxhX8E66S67n0W5PIg6DJufYM0/LMJmFjmXWotfLfQYs7uqX
	 MjFd47QBtUdlpBNbOgMRwo0+ArBbk9FBUH4NPTGem89t0vz8egNJirhgajPgRZH5dp
	 rlclna03HVQTA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Antonio Borneo <antonio.borneo@foss.st.com>,
	Linus Walleij <linusw@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Ju Nan <junan76@163.com>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	linux-gpio@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 01/12] pinctrl: stm32: Validate npins against STM32_GPIO_PINS_PER_BANK
Date: Wed,  2 Dec 2026 09:29:55 +0000
Message-ID: <f9d705abea198f76ecff99e40577e7de5a984f1f.1796203691.git.lee@kernel.org>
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

stm32_gpiolib_register_bank() computes npins from the device tree
"gpio-ranges" property as args.args[0] + args.args[2] without checking
that the resulting value fits within STM32_GPIO_PINS_PER_BANK (16).
Because bank->pin_backup[] is a fixed-size array of
STM32_GPIO_PINS_PER_BANK elements and the hardware registers only have
16 lines per bank, a larger npins value leads to out-of-bounds array
accesses and shift overflows.

Validate that npins is within 1..STM32_GPIO_PINS_PER_BANK.

Fixes: b67210cc217f ("pinctrl: stm32: consider the GPIO offset to expose all the GPIO lines")
Closes: https://sashiko.dev/#/bug/linux-efdf6da1-70b0-4c56-add9-2bc97a4c140d
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/pinctrl/stm32/pinctrl-stm32.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/pinctrl/stm32/pinctrl-stm32.c b/drivers/pinctrl/stm32/pinctrl-stm32.c
index bf16e5814bf8..01c8a646d9a0 100644
--- a/drivers/pinctrl/stm32/pinctrl-stm32.c
+++ b/drivers/pinctrl/stm32/pinctrl-stm32.c
@@ -1657,13 +1657,26 @@ static int stm32_gpiolib_register_bank(struct stm32_pinctrl *pctl, struct fwnode
 		bank->gpio_chip.base = args.args[1];
 
 		/* get the last defined gpio line (offset + nb of pins) */
+		if (args.args[0] >= STM32_GPIO_PINS_PER_BANK ||
+		    args.args[2] > STM32_GPIO_PINS_PER_BANK - args.args[0]) {
+			fwnode_handle_put(args.fwnode);
+			return -EINVAL;
+		}
 		npins = args.args[0] + args.args[2];
 		fwnode_handle_put(args.fwnode);
 
 		while (!fwnode_property_get_reference_args(fwnode, "gpio-ranges", NULL, 3, ++i, &args)) {
+			if (args.args[0] >= STM32_GPIO_PINS_PER_BANK ||
+			    args.args[2] > STM32_GPIO_PINS_PER_BANK - args.args[0]) {
+				fwnode_handle_put(args.fwnode);
+				return -EINVAL;
+			}
 			npins = max(npins, (int)(args.args[0] + args.args[2]));
 			fwnode_handle_put(args.fwnode);
 		}
+
+		if (!npins)
+			return -EINVAL;
 	} else {
 		bank_nr = pctl->nbanks;
 		bank->gpio_chip.base = bank_nr * STM32_GPIO_PINS_PER_BANK;
-- 
2.56.1.911.g883d8bcb20-goog

