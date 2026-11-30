Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057291;
	b=LPLUzrJv66UdSHsweg/uPdlTLrOdeHjl+op5spJB06wCzIxbSKxMVGBnj1TJE/aaqxvF
	 w4P+js5hIv/fimW7OF8hfCrxMP9pBZXBPTeCtvBhpngdMY01jQY/At5NieuJD4UFeGP/4
	 sWLgtmD6bFk9VLIfy1rZtQT/qnoA9zog2ax5CSa700P2ERxvD4nGi9xGGlFWCsGAfacSe
	 MXU6DlGYqIIDGu0YvuX9ZLDUjH90KezNZl7m75769oQvPPc0hGkkgTtVU+ma6Ss27wIOe
	 iGvPjPhD1WktKZk8xt7JfTbUEuxJhjQG6KGPUs74WECofduG96AIkDF0KlC32BrwZRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057291;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VT/yqZgQa+xqyP2Za/X+PSosvR0EKi0aDfPOyQqD/zQ=;
	b=M7wWIT/O+nGj6SKK2YiYLdiAza+mnrt/zaEoKsa6zV/VV2pfyhSy9wHbtUzVK88sMDYB
	 HTLUjiPbRuj1rRs0YQ4598W8kg2fmaa8Qje4IbluTU0WTTtnIl2bI3uJt7Ws/b3ItuLNo
	 APFM59GGhGj/NFX6V/Nd9rdPIUf89X6RIapwXWW+qf684Sa8Ga13deGhUsCGQeUvXrY0H
	 JcXpwRtuUPYByQuKHdYk4rPLhpEDj/1j/LKxMKrVXNME6b+dG0k/hBJutxYaAeExrZqBW
	 HoyBcF74zH1sFRLUCTVtBRUW3vM5CZf05T3Vm41qK8pc3MccNwWlo4yDHoAseiss0kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=tWo5jrxl;
	arc=none smtp.remote-ip=203.205.221.242
Received: from out203-205-221-242.mail.qq.com (out203-205-221-242.mail.qq.com [203.205.221.242])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47299606A31C;
	Mon, 30 Nov 2026 16:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47299606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=tWo5jrxl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796057281; bh=VT/yqZgQa+xqyP2Za/X+PSosvR0EKi0aDfPOyQqD/zQ=;
	h=From:To:Cc:Subject:Date;
	b=tWo5jrxlaZ8zOdHBHYQSJwszOTf3yHVWkB3M9at2tEE46OW/39T9mVP5ZlHgAKEFE
	 sPJqoAgj8ZqxqqboorQus7p3oOqWG+fZUcG/bHAFswXpx2aW7Xm9kDzHqF3Eiisqed
	 ttcLyqrB278nFU6yDeIUuPxbXIPms0F3JTg8aTyo=
Received: from AllGood.lan ([125.70.184.188])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id BFA0E07A; Tue, 01 Dec 2026 00:47:58 +0800
X-QQ-mid: xmsmtpt1796057278ta5e98g26
Message-ID: <tencent_7048A33B7DDBFA09F2FCD59C861F8E211305@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNznmJf3/Bo/b6xZVEx+PVadAxFRgZel11xVX2Dbqn3nVa79hudDXC
	 8aVj+vqBiw5u8Iyq6YI4nYnCS91yHDnNm+cFXcAxUGAVTQFFzYmgQtZt04WGDhU77aBiBI2qP6GC
	 CYwWTt1AfDXZKZS7TMGcGgt9VPLwWjIUMbXAZ8BwK8vKdjkgibGwF/6AOp23ibbumWQwhcXC9XkQ
	 amzmATplGcHC6UCD+lmZc+VxrYy1cVPuZmb++u2CTETxUFzCCm6teGBIcuBKhI+GXVNbgHJn0ult
	 S9h9bITN/vrlJT5eArjTd3Tj/gC3t/muJBmby/xjUXHdz5WgSJdLJlGcvPDWBtNQsXYfB7YUIw0m
	 Bei0gt7ubUwdKJHh+XXjINpMxsz0GfHRQdoHvOWs9U/Etb3CDedJUJLQnWxJx1aQH7EvniND6FEG
	 4YC7Gs3HBT+OavYXbT1QVbbR6n2L7qP49CY4iD4JpYYQr602XKL0H7iNnf2c0+pTjL8dWGeZ3K9i
	 +jepm2+cadC1KY2Z7pIXGNBZMGpEA/XC5eqXPOX8MDaku6H4hV0i29FuV/FfGiPp51VqJvfzR75L
	 MoT2/RfuUHwhi7+a5c2RIG76qNwpaAX7sp/2LJ2w6STFPgdeHLltMuUAgCoNshqRbyTJCDgi2bVb
	 J0N4/wLkk7/zXHVUQPDgF+RELpYQMm0MQJv/hVNBAm22Td2XI2baEX/z8Wy2K9iwKlVKg3hZYVNL
	 vbRSed+WKzWeOKT/6ByYaXNPUfua2MFVKWaG5auJkxXmvRK/jIu0p8KAebgzYgNMge7Hggtessc0
	 nXVp0VN+6FaU7KqPvIuQ40U+vkgq5cleem7u+Vnpo0ejyGxr/1rcusthEq/8V+5jUrsjxoYJ1OVn
	 YjlKoXJYzIWW938ncl3suKWX7NDtWiYi6GnYoLmvQksBbwSvUbD9gItqyeifwGjAy6fYHjFfIPbj
	 tvM88YtpbILTZ/LTimOF8pvlGSY4oH1WaC4tEBXvdXbyVr4GmdtOf/5P2+OvIALoM3wld8JIPDgi
	 FflOk1DBA2oeSRiS7vrLaz6wtB8CQWeGZ74n/fTCeVIrUbIRGsfccimf3PlUM=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Lin Huiyi <xinghui79@qq.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: linux-pwm@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	Clark Wang <xiaoning.wang@nxp.com>,
	Lin Huiyi <xinghui79@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] pwm: adp5585: Fix uninitialized variable in .get_state()
Date: Tue,  1 Dec 2026 00:47:54 +0800
X-OQ-MSGID: <20261130164754.703055-1-xinghui79@qq.com>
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

pwm_adp5585_get_state() reads the PWM configuration register to find out
whether the output is enabled:

	regmap_read(regmap, info->pwm_cfg, &val);
	state->enabled = !!(val & ADP5585_PWM_EN);

The return value of regmap_read() is ignored.  When the register access
fails, regmap_read() returns early without writing to *val, so the
uninitialized stack variable is used to derive .enabled.  As the function
still returns 0, pwm_request() caches the bogus state in pwm->state, so a
failed read is silently reported as a valid state instead of an error.
The two preceding regmap_bulk_read() calls do propagate their errors,
which makes this one an oversight.

Return the error from regmap_read() instead.  pwm_apply_state() and
pwm_get_state_hw() both handle a failing .get_state(), so propagating the
error is what the PWM core expects.

Fixes: e9b503879fd2 ("pwm: adp5585: Add Analog Devices ADP5585 support")
Cc: stable@vger.kernel.org
Signed-off-by: Lin Huiyi <xinghui79@qq.com>
---
 drivers/pwm/pwm-adp5585.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/pwm/pwm-adp5585.c b/drivers/pwm/pwm-adp5585.c
index 9a1dbba75b..5d6187255d 100644
--- a/drivers/pwm/pwm-adp5585.c
+++ b/drivers/pwm/pwm-adp5585.c
@@ -143,7 +143,9 @@ static int pwm_adp5585_get_state(struct pwm_chip *chip,
 
 	state->polarity = PWM_POLARITY_NORMAL;
 
-	regmap_read(regmap, info->pwm_cfg, &val);
+	ret = regmap_read(regmap, info->pwm_cfg, &val);
+	if (ret)
+		return ret;
 	state->enabled = !!(val & ADP5585_PWM_EN);
 
 	return 0;
-- 
2.56.1

