Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180141;
	b=CsCOmX+S30ucxOOhmHle6Qw89Li2bRWYDzU0UVXPONSUB3sH77Ik8SZ+bOvbUXEaLMkp
	 NlQpc0dA633R5sJW0WOHKMornmiTgJ+httpXipHiFcCaZ6/oGKKvdE9GjNtz/J8QRRru+
	 +nsV3yfaB6n0Nu9WhnY79Hzq+yQvYEcXffxfWDOYweNriznHP7RE+d9buZqXWaJB2dVxF
	 BRUvu23qF2GtAX+C5vsyWEYkLWVXCSyA00confK3lbe+W7sEV4YMRCXQRH5rUP+qVW0BO
	 sNIBydM2/mstl+5iYFEQQF4xgqv3rEUAMz/IO26otUs+/X/UVTu4SPZuJTo3GkP+cnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180141;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GlMXzj8d9Jf04a/V/6chI/JrgLvNzH56vaMmP3lGjDU=;
	b=YbaMDUCByzNx9Cdkdy6n3QmU6lFHAiMAnOTTQtO0Zaly1sNDghMBZGeI+aQjZo8RysMf
	 s9mNwFu69okGyS+QTUVVjii5hGZ0O71No2PF68Rmkx3qJwTt7X+qWBifVcpHeUXE6h21X
	 xM4GbmUuTVZFBthQbsGIZZqSAekHmXzT76jwey39mecpUP7V8NgVY135MtFyqFa44KHhs
	 y1tlQYEXyT1tLrRNeVR+kIKWyn1W6qxP18LKzWtCurpaGC1VDmBQMJpA0eIwU8Ng0A1S3
	 MlIQhwUq6SAmLCfuHPoUmCEp4p8C8m8L4fY6U0kagykzLAQNd6AjtDg7P49ZfsTJk2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BwwlR8CH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CEB0606A329;
	Sun, 13 Dec 2026 16:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BwwlR8CH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A369E1F00936;
	Sun, 13 Dec 2026 16:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180141;
	bh=GlMXzj8d9Jf04a/V/6chI/JrgLvNzH56vaMmP3lGjDU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BwwlR8CHq6eNcfMxaibovV9SMUMJ0Dy7MeimKMLM2irQAfUwE2oV84hyBjgJW0t45
	 mk9y6SoO+5qrf/y9K4edRpof+PVqh6V00i3Nlh5MKrsi6meOY9Eipiyz+Up563i85G
	 7KzGNOQq1ZUAzDY/RbJYiiZD8QFprNACCcl5kQreVjQi/hD3j1k+/CmZjGq7HbRDbv
	 ZaQkqNAntjlIsn33z3pnIbqnnAXQbDO1tvcKqcxL2jv4hnvudx3KTqR5oEPfqmA98j
	 D309T3LwFvYVXw8wS8UXrzMFPlpyZ5HUEDfF84Rv+uO6uFAEwiDvPagMXDpUl/vX7L
	 SxcTgDZJrpPwA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jianqun Xu <jay.xu@rock-chips.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 4/9] gpio: rockchip: Unregister gpiochip on pin-range lookup errors
Date: Sun, 13 Dec 2026 16:40:31 +0000
Message-ID: <20261213164134.3360665-5-lee@kernel.org>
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

After gpiochip_add_data() succeeds in rockchip_gpiolib_register(), the
fallback path when gpio-ranges is absent returns -ENODATA or -ENODEV
directly when the parent pinctrl node or device cannot be found,
skipping the fail label that calls gpiochip_remove().

Jump to the fail label on both error paths so the GPIO chip is properly
unregistered on probe failure.

Fixes: 936ee2675eee ("gpio/rockchip: add driver for rockchip gpio")
Closes: https://sashiko.dev/#/bug/linux-d336bb33-7381-45ac-868f-1124190c27a1
Cc: stable@vger.kernel.org
Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Fold Reviewed-by from Linus Walleij
 - Rebase onto latest linux-next

 drivers/gpio/gpio-rockchip.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpio-rockchip.c b/drivers/gpio/gpio-rockchip.c
index 25e46f5af8bb..1502661ad162 100644
--- a/drivers/gpio/gpio-rockchip.c
+++ b/drivers/gpio/gpio-rockchip.c
@@ -613,13 +613,17 @@ static int rockchip_gpiolib_register(struct rockchip_pin_bank *bank)
 		struct device_node *pctlnp = of_get_parent(bank->of_node);
 		struct pinctrl_dev *pctldev = NULL;
 
-		if (!pctlnp)
-			return -ENODATA;
+		if (!pctlnp) {
+			ret = -ENODATA;
+			goto fail;
+		}
 
 		pctldev = of_pinctrl_get(pctlnp);
 		of_node_put(pctlnp);
-		if (!pctldev)
-			return -ENODEV;
+		if (!pctldev) {
+			ret = -ENODEV;
+			goto fail;
+		}
 
 		ret = gpiochip_add_pin_range(gc, dev_name(pctldev->dev), 0,
 					     bank->pin_base, bank->nr_pins);
-- 
2.56.1.987.g2ec0ab4260-goog

