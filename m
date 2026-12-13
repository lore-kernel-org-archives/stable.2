Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135097;
	b=dHfapN+SZDb/1HBDkZVMzm4rNxL1mJghWiUmSqQ4KGFufPzmg1Y3Oa4RGbC/dlg65Tmz
	 Ad0aoIIUDO54ZjSCy1ut/8srOTxOo1ZvsIj9pn/F+SSPL3jDDandGAlnJCJlJWgmSbNo/
	 x8DODe4vLSZeyMHy+3Zn6krCYoFAu50u0wHj5UelCg0+ruHBhMY60KL5+w9MyEgfLTftI
	 mDSTUqYsKpNcwmaCRV9q7zk5uC+NaOOlnxOPPcIWhkmhAYnEvF9m6LovkuhaBijHR+Zy0
	 P48snctaMw7ToL7in7c1HJXmWkBYpRKODmgUrC/6tDq70JzzD8jV622bI7SnpgZA8BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135097;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MLz2T4Yt8n1DfpmOhPC4rmdAUEfwzi8favQQDHAi3PY=;
	b=IKq6MTwLHHOmzXfr0jdcr1nQUF4EBp8+6g+hOXyFhqw8fHWzMkWfcjGlTg79+EHzFnRH
	 vnE+vrMyRfdRKWKlkaY+/xPbQt4zErM1+s9MaaO7pjimyGGHX/W/Ckubt+kHMHfKl4e9P
	 60Kg9ndG2iqaSTmGe+vXVg90QjmExHrk4j4H5HmVkhO5QFjYFQYu9Cp7bH0umryKhxJ86
	 cwQzXQyXiTPIfDzYGv1Dg9CsR1ijoqnZNLmjFDRSUTVCdX9EMYzoFxOij6vUPN89rPUDr
	 iE6FVvdLymsW99NmQasmzHbx6jr0HResUEsYGye+bXfR8a8BVzD67hF6oUjhyisNTOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=x+QW5lHr;
	arc=none smtp.remote-ip=203.205.221.245
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3731A606A327;
	Sun, 13 Dec 2026 04:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3731A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=x+QW5lHr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797135094; bh=MLz2T4Yt8n1DfpmOhPC4rmdAUEfwzi8favQQDHAi3PY=;
	h=From:To:Cc:Subject:Date;
	b=x+QW5lHrUujXEkRy7sDwAtlgE+45A2k4yOeizrWX8vIJRpRsOHsL3t0favccOJl2V
	 Mda44CxdBL5hLgH8Ty5YlYe2ImS+OPwzJRZKSJZvAnqHOw1n54lLylxpl2mo9c2qXG
	 h7TP9+/tfTFVfPjdAWiN3KsiX5m9uSlhbDgJaTSs=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 2DA956E0; Sun, 13 Dec 2026 12:11:26 +0800
X-QQ-mid: xmsmtpt1797135086t4j6h4uis
Message-ID: <tencent_A72D97A733EE3ABA0715EB4214F007681B08@qq.com>
X-QQ-XMAILINFO: OATpkVjS499uJtKCJaI577hsiUSXNgTtFa0OcXLYpArC93qMB6yMNVCU3/FLDt
	 jH6/EtQo6ptldGw+t7EzljpjuGJH0U1C46AcYLoE/7GMiIccbSdr/Yw5XGAerGk+TvmgnXn61MEK
	 jGfBvrPopYCe8vRaNWamT62KbPwR4MZxwlKBIg+fSe7KMUUhhlfc94CgpMsPtSti/SLGSCQCF6cs
	 KfuMfs6C0887ktryD668iPgE9CdQhfjtTdpTkU7J20FQ5Gti2Ivk8xbRSkst2dFFM+NCwe33rUSD
	 6mB24FCEBxExKyE3SemMFgFc6RaXr3u2qjUMXI8ejNv8/HLvexd0CbTlmchUJJU3x9faIdmaskTO
	 xzofHl8H0zibrEGpPYCR7pIB26sxWwZVITP9NmKqjIA6NYISOIZzZwUmiJT2la860fx120F1hJDu
	 bg4W9IdNrz0yUmAtG2/tgVa259ENAiYsm7DOJdUEtwpi2/yz3DKCwVpxdEIJiIIFWm/LQZ9ve//1
	 Z5wOvjGBnqcZJfddxkywqkNrMkgNFk1AB8bDXwFPk2XuqHLWf0tmA87esYteD2lcTK2SS3jCgMwn
	 e9fJ/wCpMXOnIJZoHOJY0FCZ3A4l066cTEQ5SbD+MUIjcPjkzA4hWQwU2R131txK47Txo7MgzNTT
	 ZLA/1YzFUVIiUbahw1Dgb+MqnHNk1R465WtyNUOs7awk6l4aHqirrHnTZtsObD5VK4ukKQZv5zRI
	 mcpfQc1uXDMPXuGOrwsR2VXalPY7qfT8IgbNgQsEjR+F8c+3NA3sdrvlFmCdzh7jJnqsBCq5SXKy
	 QZ2ORuCCEqFpEbQmpETdFMiUUtiM2M4eKE8+W103P5X0hhwjSV4EHM5giHtzOyIg82w+lwJB1+GC
	 CrbA4k6bm3ZLIIkDlX5lfU8QJmhkje1yXTG513R/h+jBOyhg+9//hsSMY2N4E3tiIf9P7cbYqx2M
	 EmWL3Xu51I9knL55tnhn6qV5/IAm3SlJ4yuAgHtYCVPGaynutnj+PmJmH4kba6xbgs7oXss1bkMs
	 6D7lEtzfLcFD2nficsKPEDU4tohf0lDrV4LiGOLSSOCqNTAUlxeVXjldRjvCA4uTYQZb9YiaHODL
	 OaK0i7MVAQVzL17tduu24wwS6e5vY4rPAi29w4
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Jingyi Sun <1045704958@qq.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>
Cc: bcm-kernel-feedback-list@broadcom.com,
	linux-pwm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] pwm: bcm-iproc: avoid 32-bit overflow when computing prescale factor
Date: Sun, 13 Dec 2026 12:11:23 +0800
X-OQ-MSGID: <20261213041123.29782-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

In iproc_pwmc_get_state() and iproc_pwmc_apply(), prescale is an
unsigned long bounded by IPROC_PWM_PRESCALE_MAX (0x3f = 63), and
NSEC_PER_SEC is 1000000000L.  On 32-bit ARM SoCs, multiplying
NSEC_PER_SEC by (prescale + 1) is evaluated in 32-bit arithmetic before
being stored in the u64 variables multi and div.

For any prescale >= 4 (60 out of 64 valid hardware prescaler settings),
the product exceeds UINT_MAX and wraps modulo 2^32 (e.g. prescale = 5
computes 1,705,032,704 instead of 6,000,000,000), producing wrong period
and duty cycle values in both get_state() and apply().

Cast NSEC_PER_SEC to u64 before multiplying by (prescale + 1).

Fixes: daa5abc41c80 ("pwm: Add support for Broadcom iProc PWM controller")
Cc: stable@vger.kernel.org

Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 drivers/pwm/pwm-bcm-iproc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pwm/pwm-bcm-iproc.c b/drivers/pwm/pwm-bcm-iproc.c
index dc1e792b1e08..873e577afa84 100644
--- a/drivers/pwm/pwm-bcm-iproc.c
+++ b/drivers/pwm/pwm-bcm-iproc.c
@@ -97,7 +97,7 @@ static int iproc_pwmc_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
 	prescale = value >> IPROC_PWM_PRESCALE_SHIFT(pwm->hwpwm);
 	prescale &= IPROC_PWM_PRESCALE_MAX;
 
-	multi = NSEC_PER_SEC * (prescale + 1);
+	multi = (u64)NSEC_PER_SEC * (prescale + 1);
 
 	value = readl(ip->base + IPROC_PWM_PERIOD_OFFSET(pwm->hwpwm));
 	tmp = (value & IPROC_PWM_PERIOD_MAX) * multi;
@@ -133,7 +133,7 @@ static int iproc_pwmc_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 	while (1) {
 		u64 value, div;
 
-		div = NSEC_PER_SEC * (prescale + 1);
+		div = (u64)NSEC_PER_SEC * (prescale + 1);
 		value = rate * state->period;
 		period = div64_u64(value, div);
 		value = rate * state->duty_cycle;
-- 
2.43.0

