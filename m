Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057950;
	b=Bid8AR/Tmfg/Pa0yynBHUgh0HU3jh6vVChoVlt+v2uBPFwqHWnxCD7kwNdo5JZKt6/e/
	 jL1rJBUxHQnngI6li2vOb0aXtxeP1VjiHwkcziLvSjZZSv0RWLXb2hcYyv1LraJHIil/v
	 ogSnBuQGXUNoXGRr/GZZalWf9tMRGGPgpQMkZH2Kx7zmHtADZF/udNwS9Bxtv1/HmrIDa
	 27G19+H0uXSMh44tVbAERY4YHpeIvUhF7v71Um6eedT6z5RXLIepJ+Xit5CEx88wBwYGq
	 w3KKTrxeVVjncy5oDICt5Cqzlh23AsqXXcFFUn982mABZwVXdgmjXJ1M5Py1h3pzhGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057950;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ecQBl9/b2CnuNmWi03z1vQD1YzRHlem8puz/FG9x3D4=;
	b=KfPSy/71OneTvv6g8l6aRUTLXmSs7iZlF877YUbZQLBx0Gz0H+J2aaRm5VNlBSEoDtbA
	 cfm99401E+AGwwARjNzth5Ip6lZ1+HluhlmTaTM1T5plKDpHAlaB7HUMjtXyrfTUwcNyy
	 yN8DzvFQa+7cr9tQSFR1Fzv5K526ccMUPNsAyuoG/uzv3U29ENmgs32TkQd46/zzgp4Gn
	 +R8OhQOyvUmbrWR7xX2Ci8oPLMgSGK/3/KehQtnnlXGXy+qXEYoVYK+Juo84dK/pKFlvK
	 XAJwyXYR0GwG+h2TWRP76g+5q2QypZs4fnNOXRebFcpcGhtatWIG0xDd1J5wDiC5GKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=XXHsNAen;
	arc=none smtp.remote-ip=203.205.221.190
Received: from out203-205-221-190.mail.qq.com (out203-205-221-190.mail.qq.com [203.205.221.190])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEB6606A31C;
	Mon, 30 Nov 2026 16:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEEB6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=XXHsNAen
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796057941; bh=ecQBl9/b2CnuNmWi03z1vQD1YzRHlem8puz/FG9x3D4=;
	h=From:To:Cc:Subject:Date;
	b=XXHsNAenflrCDyDbgdBR5/6PDYCKScBg584SOAI2Q4Sz6eGUR0JcwunsU2bn9ml1o
	 jel3Sc+T72RxbZXJ4Zgiy8nv0AdQ9MBxC7b9TlwSgVHXIRqoVF0/i6WFo0LT+7ado+
	 pHGvMolIaK3snZQ7sYuGZQVAj30x8/IZxKD79ZwM=
Received: from AllGood.lan ([125.70.184.188])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id EBAB00E7; Tue, 01 Dec 2026 00:58:58 +0800
X-QQ-mid: xmsmtpt1796057938tsxufjq0m
Message-ID: <tencent_D503EB3A48A6D7621A04B8C6CC398DBC7407@qq.com>
X-QQ-XMAILINFO: NbgegmlEc3JundaQJ1x0oZ19WsPR55xTFDlICFq70SmYynv2pYebFIpu3k8mXj
	 Fbuw7XCySMX41GjxCJ3gi7gQqhs3V/Xnb+OTSJ+Tq36vuUDESW4lziE60tpptm9YNtur4Rj+glFO
	 xxAd+8HHR9q9j3R3+VM6urt+/JbWWGil/UDTXZsnJZ8xnmZmfnpWs7NNGPBKrAsWYhTytn9c5rtZ
	 g2NcWyLO6vcjCYtyfdCaB0YLUmHZ5zNZQjO887Q8fzgkSGFjIF/ONLh9s8d6PMKJcnFWYKi7clmc
	 eq7SDUodGycu4kjxckCimnYAXk0lEBoOBX8CP89Gc9OwS2Fm+qWtNYZhSVkzkkXNFgsM1L/Ei+Rj
	 pUKh8me2D8oRXWsFMJjoLdB804B0xK2Y90XcUfDCpGT/s72+A+EDs1Umo9X07sNVFF/ISPYbo78z
	 +wjgInvwU98bhof7F22MqBTDaqiOJIEHi6p56qP4OJ1Gu0q6ifUZTkk4F6pTL6y/KlT8AflZYub4
	 EXDDwDxupYNj31qAdjxWR6T1rMrg5Os6owBUxYQt2buhB2JK3w+MCvz8IeTbdD2KeZRM6bGLmUSv
	 NWJQwstI0LENQxagL5MTA4DgS3p62iAhkf6J0/f8k0O9/LE4Xx2UZFo4jgivCMk0k7lyt7lUI9an
	 DrD6aWnhQ2qrre3ksp35PEOhSvxZJwKRP1JUJCvCxxUe5Rxlr+arNCa1ha9BA111ZX7ClhD6NXpU
	 2cWx6KdKC5OX0wQsHDjQ9STdZk/W5t69/vm5wqf59vkBrJnV2DMrg1e2YkP2o06U/ETTC0y9EwDO
	 NNn2WU8dwRsqQcWzVdd+zyKFUrQFyETWV6rBpRQ4Im0xNCXpMCHq/5zlnyjXQZq/mBgbPjHpzsk7
	 eayFvLPrHlBZlaBanJ9UEyfkkF6Bh3fjfmS5kMkcSBRhdMemfITPjjUrD4Ngy3g543lblQ2r25Cn
	 D7WbEXzzWvZmU80T3JVkow2z0f6YSps1dyZXAD/fUyNl6PgolfgDUBLP0UB/5N+2kwsAGeavmjsx
	 uqdTLAYuaj6i0ldPVKHHB/P6LFUFNBOduODC0ZJpxrZHo1RjG3ojNztkBBhDb8MQfavc403oSPQM
	 jIjiAm
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Lin Huiyi <xinghui79@qq.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: linux-pwm@vger.kernel.org,
	Lin Huiyi <xinghui79@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] pwm: crc: Avoid division by zero for a disabled PWM
Date: Tue,  1 Dec 2026 00:58:55 +0800
X-OQ-MSGID: <20261130165855.729060-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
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

Return early for disabled PWMs once the backlight has been switched off.
The duty cycle and clock divider are irrelevant while the output is off
and are programmed again when the PWM gets enabled.

Fixes: a3f37a104bc4 ("pwm: crc: Add Crystalcove (CRC) PWM driver")
Cc: stable@vger.kernel.org
Signed-off-by: Lin Huiyi <xinghui79@qq.com>
---
 drivers/pwm/pwm-crc.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pwm/pwm-crc.c b/drivers/pwm/pwm-crc.c
index 98ee5cdbd0..05f6517443 100644
--- a/drivers/pwm/pwm-crc.c
+++ b/drivers/pwm/pwm-crc.c
@@ -72,6 +72,9 @@ static int crc_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 		}
 	}
 
+	if (!state->enabled)
+		return 0;
+
 	if (pwm_get_duty_cycle(pwm) != state->duty_cycle ||
 	    pwm_get_period(pwm) != state->period) {
 		u64 level = state->duty_cycle * PWM_MAX_LEVEL;
-- 
2.56.1

