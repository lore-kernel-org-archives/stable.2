Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513443;
	b=vkEX66evn+duvuTxqHGH/1fNvvtj1sF7YwXJphEVE6d5SGRbHiUipDacdYZjuvBqUpty
	 YZSguj3TlEs4tpBiQ/JXLHX1u6PbrlbvXoxsNqMHiljLpdkrADGwRkmgR+kcQyT2BmyZN
	 cjZ5P+ZzPzaeZtFMdZmPJg1VXCeHaIs9L1e8M6CG8ARscCAE/dUtvafgSRoStoz5F1+lz
	 KPkNYetPdw2OIcrG6Ga0M2872FiZVPukpUh9h/YXfxL112HApYsNM+tM690HptwSkKc1B
	 Q9T4QRXXVXphiAtgXK3tX0Pd9s6+ApUTgyI0D9PIu29awQf6fqv163GTo9tB+VEagEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513443;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6/kd3yjrBBNssCjdUMfI1/d/jbYb495kMG4Kz0ys2hA=;
	b=KlFFvcBUfb/wdfSre8LLuTEHqqoHjQ7sZA5bnLMYh/gLPbL5MGK3mkluenGgN3XObuEI
	 LwZhWJTmXVMywtTtdKl44kvN9KI656/iRmcdVZD2C287ztvsLsK1SGV22a1T1TaAqjUcP
	 VE6N7+ctLixJj4Ju0IPfZytk4pL0wdpIH9uURlqAPc2/+IOv9fyQBq6djM8key0PCfH4Z
	 GhqBs7NRWVZpIVALV5UVpytIP4EtiB4raOqM6OIztYnxHOLH+kSdyizKawApLcqkizX/f
	 nfCNhRK4bEACfMUbCQqOWkEMJws0oS9OvIPuq2Lv+uKW146lUjoKZ/auwk1s1mU97cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Il71vkx7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3EE606A323;
	Thu, 17 Dec 2026 13:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Il71vkx7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A89AC1F00936;
	Thu, 17 Dec 2026 13:17:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513443;
	bh=6/kd3yjrBBNssCjdUMfI1/d/jbYb495kMG4Kz0ys2hA=;
	h=From:To:Cc:Subject:Date;
	b=Il71vkx7xFi6cy1PfzZG9C5JBvAxbFSANYjoi20qhJ6S4fPV0nW2tLsQjsqD+S8d5
	 aWObiVb4sQtjwkj6RndOTlx79caVeVjdIJ4YPDHZEq6XeczfXBT8X/4y6uCQmQhxnZ
	 Iu/4GXHoV/47DR7zPk2iWLqwyeF+al2RAIlMw4jjAlxEgBAFXMfa2wjLQdlejlIYoj
	 DcGaDD/C0kTc9Pi8M7ZMx7yY7dV06dCAax7S3+6ou2V1VLmKwBboZB0Io0qVJYGTRg
	 jHiYjpbamLTIuCOB3c46bfDaEjpipckgeUP6YOQCbJAAtpxhkYXd9iYGQH77MAc7bm
	 S8a1BRhv908bw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Sai Masarapu <Sai.Masarapu@imgtec.com>,
	Andrew Bresticker <abrestic@chromium.org>,
	Vladimir Zapolskiy <vladimir_zapolskiy@mentor.com>,
	Naidu Tellapati <naidu.tellapati@gmail.com>,
	Thierry Reding <thierry.reding@gmail.com>,
	linux-pwm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] pwm: img: Unregister PWM chip before disabling runtime PM and clocks
Date: Thu, 17 Dec 2026 13:17:08 +0000
Message-ID: <20261217131719.2704773-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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

img_pwm_remove() disables runtime PM and gates the PWM clocks via
img_pwm_runtime_suspend() before calling pwmchip_remove().  While the
PWM chip is still registered, a concurrent consumer calling
img_pwm_apply() can access the controller registers with clocks gated
and runtime PM disabled.

Call pwmchip_remove() first so all active consumers finish before
disabling runtime PM and suspending the clocks.  Because the PWM chip
and its driver data are allocated with devm_pwmchip_alloc(), they
remain valid across pm_runtime_disable() and img_pwm_runtime_suspend()
until devres cleanup runs after img_pwm_remove() returns.

Fixes: 277bb6a29e00 ("pwm: Imagination Technologies PWM DAC driver")
Closes: https://sashiko.dev/#/bug/linux-b06bab8d-dbf2-4ba2-9f5d-c5e141076abd
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Resubmit standalone after patches 1-4 of the five-patch v2 PWM series
   were applied
 - Remove the redundant pm_runtime_dont_use_autosuspend() call (driver
   never enables autosuspend) and rebase onto latest linux-next

v1 => v2:
 - Clear autosuspend in img_pwm_remove() and document why driver data
   remains valid for runtime PM callbacks after pwmchip_remove() (Uwe)

 drivers/pwm/pwm-img.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/pwm/pwm-img.c b/drivers/pwm/pwm-img.c
index 34e6d68b1d0d..d7c51551abaa 100644
--- a/drivers/pwm/pwm-img.c
+++ b/drivers/pwm/pwm-img.c
@@ -337,11 +337,11 @@ static void img_pwm_remove(struct platform_device *pdev)
 {
 	struct pwm_chip *chip = platform_get_drvdata(pdev);
 
-	pm_runtime_disable(&pdev->dev);
-	if (!pm_runtime_status_suspended(&pdev->dev))
-		img_pwm_runtime_suspend(&pdev->dev);
-
 	pwmchip_remove(chip);
+
+	pm_runtime_disable(&pdev->dev);
+	if (!pm_runtime_status_suspended(&pdev->dev))
+		img_pwm_runtime_suspend(&pdev->dev);
 }
 
 #ifdef CONFIG_PM_SLEEP
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

