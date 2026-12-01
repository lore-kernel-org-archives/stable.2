Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100793;
	b=V6xcCtrQGbyEMDEoA0W6wRt4MM5xBfO7UGEaPToFZgoQIlBVAXdHJ61dJrP8pZxU8WOt
	 xgwUqm5rA89RfO/7Kj2oPYG5QmoHNf251xSAymiyrzs3JO2NzaOImZYGRAXKO67+O/9U3
	 iovPEn16zP/mjILvO1G0Edbcl/lyKS7xO4IAiuKQGvkxZ3Qqqw/BlMbI7mG1gJDB+FJgo
	 UZq6wNeNeroGISQEDHtT+y2UIiG0iOhMzcLs6bk5Tq639fh7KcwC+MYRP7TS9DeR7bHPD
	 A2uedbWV32YVbfVvcSJ2deFdUDAa0E1mSTU0BeAC6u7+F8SHL6E8IG03LhaTFRIE2gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100793;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G41Yz1C3EyR0+ZFLLbvm6DZOvJWurQ3uil9Zk0XwAWE=;
	b=CPW70kl/8To4We/Qz6UnZx4ctTgk1Lv0n2LqMW489u/77zhAMYIlYikyI0H4SPw017Oq
	 Eo3/C+/vfRwFn27pmZHY8QLD/wtMmyHHRDwTZ7jBVnG5cPbsC6s3Egot2jwLaXoqP0pua
	 ESRi/G4BzQE8SXLm/IjVVFHad7DbpPSfbegzYcgZRXUMkX3vGNRUV0b2jDyIeSuL0p0br
	 EKesSfDX7gCnPoHU1sFeO3EY+EFFevspEQAiKTvxbwDqKrPBp9Oy2nzq53rgwqDtx3zRK
	 ESX9IJmHnnv+TXxueIiKhQ2OY3KXhFxp6oFNYPfV62IHb1Ptw97yvPnjRa1JG1K8OwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=o+9BYdKu;
	arc=none smtp.remote-ip=203.205.221.236
Received: from out203-205-221-236.mail.qq.com (out203-205-221-236.mail.qq.com [203.205.221.236])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9999F606A31A;
	Tue,  1 Dec 2026 04:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9999F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=o+9BYdKu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796100788; bh=G41Yz1C3EyR0+ZFLLbvm6DZOvJWurQ3uil9Zk0XwAWE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o+9BYdKu4SNT7+aEnQnZuu9Svf0+uVoLyU7FnN5LLIErhktBqTBqzdguAARpaijiK
	 AZS9oazjxd0Gry9wePXM95Vnw671PwakNCD5qELLr924KHAgA0WRGrRwxyjWkld9wx
	 xmSnsCVlnuvYX0YnL3agHHUjYEdLaEvvYvqFmJmk=
Received: from AllGood.lan ([125.70.184.188])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id D45904D3; Tue, 01 Dec 2026 12:53:05 +0800
X-QQ-mid: xmsmtpt1796100785tacd8r84a
Message-ID: <tencent_4C161A16389FCC2E8D987442EB32C898D707@qq.com>
X-QQ-XMAILINFO: OATpkVjS499u3lEkWH7iqf3GAWBmhyVRYFTFyRHmkG9ehAG+zT/vR5N0qLbFbW
	 PtokRsdgtwUEs5N04BKfN0cNt5jUL1LpUCvZC6cka/uyh2V92b9Hi5hvX5aywqQcv6Sd3Yg1VkxI
	 a+zFY+7D6vyKnFMZ0QEkUhPPXYnVN2H5NApHtry8wRawYmpM/eg0KFXuAdRC5XFmZFjyDA3RZXmG
	 6LO0S+ctTk4mrwuZXkYluVJCcgsjc0FWpmgyeA6thTGtlv7WHtUp+Bcj/k0PUscZxMM4B5DwJg1I
	 dVju/A7VLU/qugg/YjGsAMUe3DKYsIelRBuFbvnNT0wsGnE03rmQUTi1/vgMjAiVtgX/1+hr3H9b
	 EZt81U2Etf8NnSD6Fq3u5Diu457l0EjsSsjp5+itnxtS1GwILnmH2pNDDw5krrKmBK4Y0wBTWfU8
	 xdQiy7QOcVNO8HvluoEYRS8KRG7nsxyOEZ5nfv9Y7omm2nMEjX1enjWTDB9kL3gSgc5o4alDDb6A
	 xle+3DpDDIo0KDppIDsAaGb5oACScJk9DXRl1TYJoRxXQz9tKmeby6lJoNTRxyi+0gECAD/AGoCo
	 133vpysvWWj22vkcNA+1rilRpm+R0s9GJmWXviU89nowJVS7dYJ1l1aS4rqlh14Vt0VF70SqgDtf
	 SRQ+jws2bpUfQr2BIa2jQfQ/XT6GBRGwiRBSk7D7JVs4OwwR1elyINGWfa5NdEVEhKKlVEBVFnGc
	 VG10YtfRgyNOTKZKKWXm9PGc7Gy/9HfVbAuCs2TasrcuHqdpyJyum28OYRfGmfYQmFS8BeMDsk0H
	 iRJzIUy+ML08nhZk0dMmsJ/8f4Kb+3C2BLyKC3i3OIQL8UcYP6N9lHBc+Kv5ww5hGKtmfvtAuZ+H
	 BWHy21zvOmo0ov0q+xNwc73AfL/4HWHQUffHZouJl1HHU5+Jpet4GM8LeSEH2Tx+ngJDRbGxpTen
	 lEXKSyt3gNSD8eq3ruJCD3VVXTB4ffJ5rcUWvBUstEKy0FD84HfEQqjP1GoomnY8NLj55h92j9Bk
	 orYEWPJuxYn8koyQNwpJ5zhsgM+CuMDlIT8Jl0E+fLEvTmT5egUnquMSAvCWMJwrjR1P0oC6hXOw
	 VJDVwfoOoW0dlmKgg=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Lin Huiyi <xinghui79@qq.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: linux-pwm@vger.kernel.org,
	Lin Huiyi <xinghui79@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] pwm: crc: Avoid division by zero for a disabled PWM
Date: Tue,  1 Dec 2026 12:53:02 +0800
X-OQ-MSGID: <20261201045302.34362-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130165855.729060-1-xinghui79@qq.com>
References: <20261130165855.729060-1-xinghui79@qq.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crc_pwm_apply() computes the duty cycle register value by dividing by the
requested period:

	u64 level = state->duty_cycle * PWM_MAX_LEVEL;

	do_div(level, state->period);

The PWM core accepts a period of zero for a disabled PWM:
pwm_state_valid() returns true early in that case, and period_store()
writes the user supplied value to state.period without further
validation.  Writing 0 to the period attribute of a disabled PWM
therefore reaches this code with a zero divisor and crashes the kernel:

	$ echo 0 > /sys/class/pwm/pwmchip0/pwm0/period
	divide error: 0000 [#1] SMP

Handle the disabled case up front and return after switching the
backlight off.  The duty cycle and clock divider are irrelevant while the
output is off.

Changes since v1:
- Move the disabled path to an early return, as suggested by Uwe
  Kleine-König.  With state->enabled known to be true below that point,
  the explicit .enabled tests can be dropped.
- Program the duty cycle when enabling a previously disabled PWM.  With
  the early return, a duty cycle set while the PWM was off is no longer
  written to the hardware, and the cached state makes the comparison
  below skip it on enable.

Fixes: a3f37a104bc4 ("pwm: crc: Add Crystalcove (CRC) PWM driver")
Cc: stable@vger.kernel.org
Signed-off-by: Lin Huiyi <xinghui79@qq.com>
---
 drivers/pwm/pwm-crc.c | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/drivers/pwm/pwm-crc.c b/drivers/pwm/pwm-crc.c
index 98ee5cdbd0..1389817f78 100644
--- a/drivers/pwm/pwm-crc.c
+++ b/drivers/pwm/pwm-crc.c
@@ -64,16 +64,21 @@ static int crc_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 	if (state->polarity != PWM_POLARITY_NORMAL)
 		return -EINVAL;
 
-	if (pwm_is_enabled(pwm) && !state->enabled) {
-		err = regmap_write(crc_pwm->regmap, BACKLIGHT_EN, 0);
-		if (err) {
-			dev_err(dev, "Error writing BACKLIGHT_EN %d\n", err);
-			return err;
+	if (!state->enabled) {
+		if (pwm_is_enabled(pwm)) {
+			err = regmap_write(crc_pwm->regmap, BACKLIGHT_EN, 0);
+			if (err) {
+				dev_err(dev, "Error writing BACKLIGHT_EN %d\n", err);
+				return err;
+			}
 		}
+
+		return 0;
 	}
 
 	if (pwm_get_duty_cycle(pwm) != state->duty_cycle ||
-	    pwm_get_period(pwm) != state->period) {
+	    pwm_get_period(pwm) != state->period ||
+	    !pwm_is_enabled(pwm)) {
 		u64 level = state->duty_cycle * PWM_MAX_LEVEL;
 
 		do_div(level, state->period);
@@ -85,8 +90,7 @@ static int crc_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 		}
 	}
 
-	if (pwm_is_enabled(pwm) && state->enabled &&
-	    pwm_get_period(pwm) != state->period) {
+	if (pwm_is_enabled(pwm) && pwm_get_period(pwm) != state->period) {
 		/* changing the clk divisor, clear PWM_OUTPUT_ENABLE first */
 		err = regmap_write(crc_pwm->regmap, PWM0_CLK_DIV, 0);
 		if (err) {
@@ -95,20 +99,18 @@ static int crc_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 		}
 	}
 
-	if (pwm_get_period(pwm) != state->period ||
-	    pwm_is_enabled(pwm) != state->enabled) {
+	if (pwm_get_period(pwm) != state->period || !pwm_is_enabled(pwm)) {
 		int clk_div = crc_pwm_calc_clk_div(state->period);
-		int pwm_output_enable = state->enabled ? PWM_OUTPUT_ENABLE : 0;
 
 		err = regmap_write(crc_pwm->regmap, PWM0_CLK_DIV,
-				   clk_div | pwm_output_enable);
+				   clk_div | PWM_OUTPUT_ENABLE);
 		if (err) {
 			dev_err(dev, "Error writing PWM0_CLK_DIV %d\n", err);
 			return err;
 		}
 	}
 
-	if (!pwm_is_enabled(pwm) && state->enabled) {
+	if (!pwm_is_enabled(pwm)) {
 		err = regmap_write(crc_pwm->regmap, BACKLIGHT_EN, 1);
 		if (err) {
 			dev_err(dev, "Error writing BACKLIGHT_EN %d\n", err);
-- 
2.56.1

