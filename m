Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933510;
	b=b1snTjAr7QTg5+9CDTZvcUmjCmbeHLNEVEPJhsPXzJX1DckoNhKlajh2oz+guMAjGGfv
	 K5TzwR61ip99nYX0TICihTpMD9yAXYKXO5X/s8CvNB/8QkaOpIbpNhyAKenYhcuOCE9j7
	 t4xTdSgO/q10kf5SQyfbDM1ACJxUjp8RipyNcTofXanabuHL5Tdm0X5zCMoyPH1fK3DQu
	 fDWww8NoLnLZN0zbrsBd4M7KLUFL31SOi1cHrMvR3nbL0G4mZEeGAkF3l9Sus2Ef41ZHl
	 epxJ0CwR8gBKDa6TqjxtHKqT9qdsn1EsuERhKLoThyR5SmRaJoVyiQ83++JbTosV70Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933510;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QQOS4EW2IeMZ3HzkrIACh1sB61y6XltnB+h9tySIxCk=;
	b=Floapp2c6niKEnvMNxHC+UMfFxBEqzOz0xjQ7Y0PWuv+9QJxOhIxly5mGTR1TAWORnSa
	 hsBToernkGZWCtd3xEaMODRyyhCU2RgCNC4G0WuCC3ziX7WW2VuvXNiVxeoFZ15hmX4JI
	 SjvrxwcCNB02Ttt2PWlntN8mIGr6yunuyF0rBFd0hESmwUwAVbvcz01jVXSYWqXXTHWcO
	 sFtBF/y3vT+cH5uRBTN4gl5r44sPsUJ1geTq74CTs8tnUU9k41JQvxZiSEyJjmOXoMsPb
	 cturKl9Gryq56XlQwyLzfkrAQTcvUqEypHIr6dHH3G8/rldXhvsUNwmwMsv64CYUMxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mk6dac4s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E471606A6A4;
	Thu, 10 Dec 2026 20:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mk6dac4s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3DDD1F00A17;
	Thu, 10 Dec 2026 20:11:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933510;
	bh=QQOS4EW2IeMZ3HzkrIACh1sB61y6XltnB+h9tySIxCk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mk6dac4sqq1R6Tmn2T/uaSEIY06+wJ4kWTGFEvOpDulb6AaGNsGtoBxCZF9m2D1SG
	 /64X5l4Fyry8WgdgXnWNXGIjLYvY3tiOMzs+ob/OTpEHaYVsaVJr0b2ogsbQQ80WUX
	 RJ8nfqaytFigfEyXKtVJVdXu19UtVGJcc2bPnd5N9PyxH/NGhOd0EZyU3+ago9oD+P
	 CNWD2jsUcpfWWUY5CrIH973MyvE6ZtjX9Iw8CN4KqnsoMoB7GVKc/mvVvIn0hA0cNY
	 3KkpE+oVSSK6ifCMb61qttOfPQu5a0zK+EqEZ+/qsKo5DnYA4Db34fu3Vpu5MNxb5t
	 wUzLwGkrAPJvg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Thierry Reding <thierry.reding@avionic-design.de>,
	"Philip, Avinash" <avinashphilip@ti.com>,
	Vaibhav Bedia <vaibhav.bedia@ti.com>,
	linux-pwm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Andrew Davis <afd@ti.com>
Subject: [RESEND v2 4/5] pwm: tiehrpwm: Enable runtime PM before registering PWM chip
Date: Thu, 10 Dec 2026 20:10:46 +0000
Message-ID: <20261210201114.3564859-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210201114.3564859-1-lee@kernel.org>
References: <20261210201114.3564859-1-lee@kernel.org>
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

ehrpwm_pwm_probe() calls pwmchip_add() before setting driver data and
enabling runtime PM.  Because pwmchip_add() immediately exposes the PWM
channels to consumers while runtime PM is still disabled on the
initially RPM_SUSPENDED device, a consumer invoking ehrpwm_pwm_apply()
before pm_runtime_enable() runs causes guard(pm_runtime_active) to fail
with -EACCES without resuming the device and accesses unclocked MMIO
registers.

Set driver data and enable runtime PM before calling pwmchip_add(),
disable runtime PM on the error path, and disable runtime PM before
unpreparing tbclk in ehrpwm_pwm_remove() to match.

Fixes: 19891b20e7c2 ("pwm: pwm-tiehrpwm: PWM driver support for EHRPWM")
Closes: https://sashiko.dev/#/bug/linux-28b36a80-e4a9-4bb6-97bc-7ca02895570a
Cc: stable@vger.kernel.org
Reviewed-by: Andrew Davis <afd@ti.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

RESEND:
 - Collect Reviewed-by tag from Andrew Davis
 drivers/pwm/pwm-tiehrpwm.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/pwm/pwm-tiehrpwm.c b/drivers/pwm/pwm-tiehrpwm.c
index e3407d0a1f7f..73fe2f91243d 100644
--- a/drivers/pwm/pwm-tiehrpwm.c
+++ b/drivers/pwm/pwm-tiehrpwm.c
@@ -461,18 +461,19 @@ static int ehrpwm_pwm_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	ret = pwmchip_add(chip);
-	if (ret < 0) {
-		dev_err(&pdev->dev, "pwmchip_add() failed: %d\n", ret);
-		goto err_clk_unprepare;
-	}
-
 	platform_set_drvdata(pdev, chip);
 	pm_runtime_enable(&pdev->dev);
 
+	ret = pwmchip_add(chip);
+	if (ret < 0) {
+		dev_err(&pdev->dev, "pwmchip_add() failed: %d\n", ret);
+		goto err_pm_disable;
+	}
+
 	return 0;
 
-err_clk_unprepare:
+err_pm_disable:
+	pm_runtime_disable(&pdev->dev);
 	clk_unprepare(pc->tbclk);
 
 	return ret;
@@ -485,9 +486,9 @@ static void ehrpwm_pwm_remove(struct platform_device *pdev)
 
 	pwmchip_remove(chip);
 
-	clk_unprepare(pc->tbclk);
-
 	pm_runtime_disable(&pdev->dev);
+
+	clk_unprepare(pc->tbclk);
 }
 
 static void ehrpwm_pwm_save_context(struct pwm_chip *chip)
-- 
2.56.1.987.g2ec0ab4260-goog

