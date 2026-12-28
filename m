Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798484821;
	b=1UcnKa1TLYnUR1MoS4a5ke9cPAIFy9s3qKmlWWghSeTQvSS/bcIDHTf1PxAfgroAfmYj
	 +zDu/RiSlk1g/GnfKpCH5cFClslLeT55DS4Qs8xLVrbLg8MCAVurxTaEa2CZSq0qEdSwc
	 1mAKcJ4xhUxk1z1yHNl8iiil6KC5crzUBPvDGShRIaUh6Y12dZYCZ32LHE65GqN/+Ey6h
	 SCsMTLdoT/DwerlJBuGJCtam4HiC1FrQsM8AfltnhSMnqkjkEVipYPUjI5LGIbazJko01
	 gL2VI7iCHzDVlmygQGw5gDZWMuMkm2xhIvZ2CzVvabZ0Qi6jTdFCvJCwyogszn8c0JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484821;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d6aJvz1gmZtSfukUiMTxm3fIyRq8lPY6JHuAhyWQIoM=;
	b=pGhAetsE2GQ69o7cr3yFwexX4H/lKHEzuKgshZ8BbridUBH1d0X1uemV3faq6ro2s7TL
	 Yb/XGNxpbWpYe+3zNOU7GkPx+c5Ln9QnrUohIFmw9caqYOkbA0Dw2lQKO2JYLUe9dFTZS
	 w18zz/7hSrmVcDA6a82IBuBiXyex20EaYx/pDxkpB9mOX7uHZ8uFMeV4bNB4Bbtc9oC8C
	 U5NTZkeoCl88JxY3y1oDWXbaAL1YkK3AkpnyJ2IcbAyqSVYHmwlw7l0YlfahY0pBJHpPU
	 aY/b07huTADPVI/faWMUUWLN/wdOMDcW/lnZZipl4mPgtCrvV0iX6alUKYQskF/zk+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eS60D3Re;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C040606A31F;
	Mon, 28 Dec 2026 19:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eS60D3Re
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C1D41F000DA;
	Mon, 28 Dec 2026 19:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798484821;
	bh=d6aJvz1gmZtSfukUiMTxm3fIyRq8lPY6JHuAhyWQIoM=;
	h=From:To:Cc:Subject:Date;
	b=eS60D3ReEyLWCvFZqJwHjLBFJZ+dSmAVwmMQeZ2PY1ASZEznlTBCKsMqp9WcpFdYD
	 60hOlxvLetSdwRGluAYiwCifEG1DHiaDRWZLNsUxEis/7iupbiCRZmwD3f/9rZyn9D
	 r7or8YT+oKWTY0UmxVGJYPkgGb5X8JQeTARomrjGUGpVWuhgL0Y2LVd6GErViICt0x
	 mssWTs/FK08SujZj4Wck7Ky4lBo1HnRkW9BhyOqC7U6FqpglokS/3pKDjI7+3+VzY4
	 cJ8pudqfuT9QsGn7XQrMgqdzC69qofXeUGKqS8YoRKkMx0Lv2Az4OsgonhATBaPaMS
	 b89WEST0EiODQ==
From: Sasha Levin <sashal@kernel.org>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: linux-pwm@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] pwm: Factor out pwmchip_unregister() from pwmchip_remove()
Date: Mon, 28 Dec 2026 14:06:58 -0500
Message-ID: <20261228190659.818652-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

Move the part of pwmchip_remove() that runs with pwm_lock held into a
function of its own and put it in front of __pwmchip_add(), which is
going to need it to undo a registration.

No functional change.

Cc: stable@vger.kernel.org # 6.18.x
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pwm/core.c | 47 +++++++++++++++++++++++++---------------------
 1 file changed, 26 insertions(+), 21 deletions(-)

diff --git a/drivers/pwm/core.c b/drivers/pwm/core.c
index 6d3d1a2d88cbf..91647cbe80e79 100644
--- a/drivers/pwm/core.c
+++ b/drivers/pwm/core.c
@@ -2450,6 +2450,31 @@ static int pwm_gpio_set(struct gpio_chip *gc, unsigned int offset, int value)
 	return pwm_set_waveform_might_sleep(pwm, &wf, true);
 }
 
+static void pwmchip_unregister(struct pwm_chip *chip)
+{
+	unsigned int i;
+
+	guard(mutex)(&pwm_lock);
+
+	scoped_guard(pwmchip, chip)
+		chip->operational = false;
+
+	for (i = 0; i < chip->npwm; ++i) {
+		struct pwm_device *pwm = &chip->pwms[i];
+
+		if (test_and_clear_bit(PWMF_REQUESTED, &pwm->flags)) {
+			dev_warn(&chip->dev, "Freeing requested PWM #%u\n", i);
+			if (pwm->chip->ops->free)
+				pwm->chip->ops->free(pwm->chip, pwm);
+		}
+	}
+
+	if (IS_ENABLED(CONFIG_OF))
+		of_pwmchip_remove(chip);
+
+	idr_remove(&pwm_chips, chip->id);
+}
+
 /**
  * __pwmchip_add() - register a new PWM chip
  * @chip: the PWM chip to add
@@ -2568,27 +2593,7 @@ void pwmchip_remove(struct pwm_chip *chip)
 
 	pwmchip_sysfs_unexport(chip);
 
-	scoped_guard(mutex, &pwm_lock) {
-		unsigned int i;
-
-		scoped_guard(pwmchip, chip)
-			chip->operational = false;
-
-		for (i = 0; i < chip->npwm; ++i) {
-			struct pwm_device *pwm = &chip->pwms[i];
-
-			if (test_and_clear_bit(PWMF_REQUESTED, &pwm->flags)) {
-				dev_warn(&chip->dev, "Freeing requested PWM #%u\n", i);
-				if (pwm->chip->ops->free)
-					pwm->chip->ops->free(pwm->chip, pwm);
-			}
-		}
-
-		if (IS_ENABLED(CONFIG_OF))
-			of_pwmchip_remove(chip);
-
-		idr_remove(&pwm_chips, chip->id);
-	}
+	pwmchip_unregister(chip);
 
 	cdev_device_del(&chip->cdev, &chip->dev);
 }

base-commit: b25e4944ccb8445706bfbf5163f8166a51a3fb95
-- 
2.53.0

