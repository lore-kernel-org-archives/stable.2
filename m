Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331412;
	b=xDXElJaLKUqE6LY5uj+d6ca9DOzDZ+gUGsj/AUJF48mCUFv5ogOMuj1ibiRBZsy76bva
	 Dnhjj4wdGuLqxn820tDv2zhNUpvpA04uMfWOok5RtEkS+wqJJVRZltIEz63LOrezW/cZv
	 gTTb62EswBXNp7kk7gBBMAce4zRmksj/hrn8FFGKH2ywYH+thRg62yOXJwyH/UnOJKDST
	 tB316ZMSZxC/LlIYrU1a8mxSVZXz7fur5h/bJenFbfW3rORuS7Y8oWSntxlcnOJEYZEpx
	 w8+GvhXdOyWPCYQz3bnaqY3PNNTSvicjGCYNoL5hmWjEz45wBbNQD75LXO+Ko88drKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331412;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=o8sl/3IvuiBdECTjdvtjkGarZGiaZuuNsHHX8RRWGR8=;
	b=MaN8RJk3HB0qqa8WQMsFhCvErxcNkFWXrEos8dfGcffbjtDphIOY7seBAm3+ZDfr9Wao
	 4p+CIfXIX93rkQGU45aCdUxjiZ6kFQ7qW/nDdmyyYcSL3n8SMd5Fof0zV82qLKqYI+cw+
	 mi78k/T8Qitl2fnJyDCS5zGZnhmSjXSk8uP5I0BTlihn2chDeV59/VtH0+G7aD7BxArhp
	 BA41WCFXMZqHhvNo4NFLSFR21MPfKbdwzZwDLSTUelehVqAhdcKvuhGpDuV0rg0z4ZfRu
	 fDacJIEA9Mmp0bdpV790gOogXOUINcT/c+XD6LLG71KJS7Zhf1gr+Y1Ey/aym3NCmxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hy1yIvh5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE99606A33C;
	Thu,  3 Dec 2026 20:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hy1yIvh5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 982251F000C2;
	Thu,  3 Dec 2026 20:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331412;
	bh=o8sl/3IvuiBdECTjdvtjkGarZGiaZuuNsHHX8RRWGR8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hy1yIvh5KWvRY6rT1LkmqCa/6oFsX6WBToN4vyYmJjQ4e10TyX+0ezODxs4eDJxi6
	 OcLN0C2IljVk71qcmNfWT5Nk6HSbBud06x/TC74Z+aj/KdkFAFe1EsAZgHnbHrWMbA
	 F2ZwFakXpUb+5ZEIvMnOyrcroMJQiXWPS+QfemsD3YCpOCwx6rUGWp0KwtxO18ewp1
	 btxxf6h6zvUbyR02ajJWdy8hq6obVpSM47iewy3jym4wUSXUH02yAzztc0QN7NyUeT
	 QzYM6cCeXmhTnH9QVRXWZoCMTFrdgbwflSXEfy/Sl8wBZk21MiZR9vptiJblXiHnRZ
	 bVv4jXpkp9yiA==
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
Subject: [PATCH 04/10] gpio: rockchip: Unregister gpiochip on pin-range lookup errors
Date: Thu,  3 Dec 2026 20:55:02 +0000
Message-ID: <20261203205606.3905705-5-lee@kernel.org>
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

After gpiochip_add_data() succeeds in rockchip_gpiolib_register(), the
fallback path when gpio-ranges is absent returns -ENODATA or -ENODEV
directly when the parent pinctrl node or device cannot be found,
skipping the fail label that calls gpiochip_remove().

Jump to the fail label on both error paths so the GPIO chip is properly
unregistered on probe failure.

Fixes: 936ee2675eee ("gpio/rockchip: add driver for rockchip gpio")
Closes: https://sashiko.dev/#/bug/linux-d336bb33-7381-45ac-868f-1124190c27a1
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/gpio/gpio-rockchip.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpio-rockchip.c b/drivers/gpio/gpio-rockchip.c
index 714604c11d78..a620c98718de 100644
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
2.56.1.911.g883d8bcb20-goog

