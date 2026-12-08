Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743922;
	b=YkGVcgTvlU0VD71cLAj+16lXbT5V30LK/nF0RIMj7eZ/akPVGhIPqNpCihJllL7REJbC
	 HMngYJ8+oIN+PIkC74LJFYx4LofMErnvrG6AEEuh5Q3nY6okDzcmPjDHxCP7BBc4OZ5Hd
	 WYypOoeBIAwuNjWrs/VO9pxKgRVnrOjNRCoka4+8Kx/M/4YCDwGcoTchRDtI7USCmmf3o
	 XWb5gBY8mWm2rng7oGuLuL06cCj+YTFEvW8DgnGc9r5EmeL+I1NqMqEDUDEESdsmUdzvw
	 ACC3vj0RY4+TWOkoJ83ZIOsJp69BX+L2ZeWWlQoOLFjkdsbpVxWNWgLIznZWch1NQUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743922;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rPehtEGEcXfjSgEpSQ0De0xmXq+tpy9df0Jx/m7+hDA=;
	b=FDsxlFGy9WT43QH4eMiWvSIfsuCHyoTdSaDVyR9BSTYTve5smyGE4bm3ckyNkJOew/SR
	 i8C8tmTUnUUeqMrdLWXq36LAdnILgZ857kHELem1tTIQZqeX5jfeXulufK4bcFCHGVyr4
	 Bvfk3k2xcUhAhv2vj/RTuvYvWe8rbIpcNa5g6GS5CWlmHnU66ZnrQNgFfCsbxEHdky/3t
	 Puiq2WbNGdLTlO54R4vNxuxIsKVSn3BeTq3BBQM/2WFB1Q0Dt3S3FihkKRx84+dm4lu4d
	 bnPnYK4Y2eWhsnNpYKwKpmVvCSJBFqVoet9LgEkzIulYtbqywpzneCB7YK+KTIo1EKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Zc/OqIRw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED3E606A32D;
	Tue,  8 Dec 2026 15:32:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zc/OqIRw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82C231F00A07;
	Tue,  8 Dec 2026 15:32:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743922;
	bh=rPehtEGEcXfjSgEpSQ0De0xmXq+tpy9df0Jx/m7+hDA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zc/OqIRwo7Zp9JIuoi2Pkv5Yjb3rKeWcIU+PAv/lpBd+/2T3FbiYxRRjCLvZEbS0K
	 KHiNEPqkBI+cLthTvnYKNeMrtpI/15Uk7mE2KxbIgjRkBFvQNVnZFpT0yPioHxj9Vj
	 u9iSqLPS2rFIloq818xP3iG4vrv+zZxK+dNmAoFVF5o+I0R9Ax9BO/aaNkKkJ0k7rh
	 8Go2NeqACKu8gk0tVAezwx86EWA9Xwc2r85FtoIf6mbHtjaCIfl7wXRNwFwUzW0xOF
	 dieNyVyKJSyyt7FtEDWnejocZ1BCuQzRVqWpK0i06TCbZ0qHNnFjpYAUtQKe5ryhes
	 0BCLggNg78A1g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Antonio Borneo <antonio.borneo@foss.st.com>,
	Linus Walleij <linusw@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	linux-gpio@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 01/11] pinctrl: stm32: Validate npins against STM32_GPIO_PINS_PER_BANK
Date: Tue,  8 Dec 2026 15:30:15 +0000
Message-ID: <20261208153145.1241156-2-lee@kernel.org>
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
Reviewed-by: Antonio Borneo <antonio.borneo@foss.st.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Antonio Borneo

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
2.56.1.987.g2ec0ab4260-goog

