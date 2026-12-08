Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740697;
	b=EQWdRueqMenNoEd8TIxxUMjSfde+3dduMnBB2T3I+IFMk2f7cHK7WpZXTtdTyI2tQwYV
	 kWhRleIOfpSvv1uc6MsnRRu8mHdQhGsvVYwv8UeXFIFE4vBxkKNwZ1Mbh+bN8xSTl/7CD
	 uX9807JDsdj74qMWO8QpyLlgxw2wqIaf2xvF2uRgPCB0aYnhIVsG6kGgFGm9Om+QwdaQV
	 q2T82e2jbRxqp7e5ymVtH5kTIBBMI/0jq0iCZm8JmeS+dDtbPE70C8djhZfkHvDiJ5pGB
	 Q1OA8HdkEPHU/Uf3OZE2YFGqfBcoRbJzcWQxtkMx9QxfhukLOkHEmWnfbl5Oy9iApGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740697;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KqM7NaMk1k04yagOwZaS/wx7vSLkXgNUPox3aqdG65M=;
	b=0K3Cy9JA8ktILFMu89RETu5td5jIe7KSEoLy9didkfrdGlhaHJvxr9FO2EkCX8j9csTq
	 IiABfnXmeVLy0qHQKAB9ajdSftUSPsIyjIYoFunroFxczzdoeI2Bgcv3vzBMlTIs6S3Ov
	 omKOkFzQ1kH77C6O1tZelDMOWIJnKvinAnW0wLqJ0l3awSbAuxzVOrBXvq9f05rP3vstW
	 rYFhePKMfbqnoMAova4+i2bMkSAgshTPRgyE445ezrFLYeRUgu6S0hBD3rwgRp0D+Thsl
	 dL5bjBTvl1LhOaKVj1owJwsF0m68xmirDFusuaORtiOiZVOQ7/LNOX51uQ0VD14hOrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8FZ0kpB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 608AD606A335;
	Tue,  8 Dec 2026 14:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8FZ0kpB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 435E71F0092B;
	Tue,  8 Dec 2026 14:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740696;
	bh=KqM7NaMk1k04yagOwZaS/wx7vSLkXgNUPox3aqdG65M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N8FZ0kpByPhSoLRoWlSQSJzoDETCSac4b994gc5C/Nuf70kuKJ3yHiFeeMdoLLt+H
	 kL6NKQE/getwDHpwPyiv1ChRjTg3Cd1ljUMr54oZrSFrhBMjME3478ESJTN8eyW+zW
	 soOeiF6fhO+LDVmML2+5X6dU8maJCKGJU8+G2L7QSUsLBJ6sDaWEbg5Lt4CrsDXwyK
	 S1a8UXPVS95A3f1EBvodBi6Bfz4Kv0cokgzgH/F6MaY5Fs8HMdLvodrYI94kkx0PZt
	 NZILifQvut1BFc3XfMXMsi0E2d4HQini1wDZkKIQp4ZRMxyPSTWgccsdbJrESkidB7
	 bFaFfuTWs08Uw==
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
Subject: [PATCH v2 4/9] gpio: rockchip: Unregister gpiochip on pin-range lookup errors
Date: Tue,  8 Dec 2026 14:36:24 +0000
Message-ID: <20261208143729.732005-5-lee@kernel.org>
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

v1 => v2:
 - Rebase onto next-20261207 (no functional change)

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

