Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416007;
	b=NWtrolKGpkU6vLKGW6XNIBQqFPvme3/sNQKKrS0Pt7Cp/c1knkgp7GO9AqjOBhQ87s1r
	 klOPuBzT0zt0Bv3XEyTtcvHM3COWg1E4STnQMV/bcTX5G6CsyCgkLEF6Qas7fRAa/HXEc
	 Ln/I2C/Jm4luJLsHmwqaXV0LUc9MH0hxZT19heBREJhas2/iSESdEAedzemRZpCwuSfOF
	 Gg0zSJhHcVnVj5oQoJ5HSmoAVFNh3cFsru4Bk7boY7xgghu/lF6VEp1UFdiMRuGPwHtPU
	 wFY8u355UKlUb3zw2jD9mc3WG/3A/nYuHm34axZFkq+9J8dy48Q2qTx9FoTFe1s9d6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Message-ID:In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Developer-Signature:X-Developer-Key;
	bh=4t+87j3N35Xhs2zBvQgUWi8Ey0WCAh2GKO09o95gAEc=;
	b=2fSaZ4z9OAQ+AsK09WU5iX7R8pC+8Q6ftGEZIQVxQbJyhWx1+M/o0344+ouLez9ClKfO
	 NPSljFmGQdtCY3K50VBgzuBgPoFBoCKeFRU3slH+CadFQICLrpGqIFo8qAchqhVq3aqV5
	 dCIkWVaraUr0kvhGZz4SDTBzX8TZ76HmQg95I/KQqcSC5LPR7jo4i4Dgbzrz4kO8celY5
	 m50frrsdzOdVnCaqGTnSmWJwTyNuUN3CaVrNXiTdeajFPuCgwoxXDzHa0VHcqU4gG9FSD
	 ZjFdyK/5FyzW0nn6EoshPxUvj4fLF92TXU6fuzv6SErnf0SVUe+6Ln25SUYgFiy7GaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Egte/sPc";
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14FF606D693
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C14FF606D693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Egte/sPc
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so1307540e87.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416005; x=1798020805; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4t+87j3N35Xhs2zBvQgUWi8Ey0WCAh2GKO09o95gAEc=;
        b=Egte/sPc/4mBhNB26ffuVGgcjHbCrUfbq/ejAcSIM3zO4ntQs4RqYDLIHcyGTC0m/B
         2MA8Cwlnrz2cwk9SebOyrIk3h/CPjsHm3jxoLwrKuZGSbtRrMAVgEiMMbZIvPxY0og/Q
         JlcX5YSKOzWKTD7DoBVEEEFh3LEWSkQAcArYOKWdvdIjHGROcb788yVarKwS2XVlNVXj
         9Rgrb3dyWe8hpyDqumhERgTC3Ko7gzbYeoOsYbgBL7inONarNi55Fjv1sBQZN7RIj5Ta
         g0VubnE/S/Rc3ck0rwNCpr1SdIGeulfjpHB5bsvi4DVrySurLWab0+4Fwxaxik9k65pq
         RyVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416005; x=1798020805;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4t+87j3N35Xhs2zBvQgUWi8Ey0WCAh2GKO09o95gAEc=;
        b=oD5FJ/7xPzE/RBPnmABYaHx+pBW0NgURpqEZzHc2sl8yjFI85jpVhoxa3CWJYdPY00
         4QYzB8Lft9R01Fh9FFBWucAtzrBnSUfDfNjnpOTZYzmkR+1TKVgV5BOHkiBR5Dlc91Ft
         CjjeS1RTSAtHUr5OyqG1b6jBQE0n75VnjO7JjniIaxUyJIzx4IYgBnO1zZ3x/b0LInf0
         hyBn7IugvUNsfhoeGTykhE+4AOonqIti0bJMdr45MTmpw/Vx9y3BIlNxNnOya9M4pMpR
         Z8R/gmOm+beOU54p8xPT7I4pCdwQ64aP1pVlHa1VcaJHJCxQtW4FQgJbbjp/zcF6Yj0K
         ceig==
X-Gm-Message-State: AB4q+uFuqQ+xze+JHIF4vX3miNvs/bErGMhk2ZcHu0H0vOzI1WIz9YF1
	+8e2jIWT6xRlc5uTLBAOK2NvgTzhHF1qu671S1DwR5cyfxVPdjmJcruW1VMetY8g4ro=
X-Gm-Gg: AZFdTZd2rFTU94715Tg3eA8UJbM6qH78I2i6yHFG0c91M8f+8wVcraX+HdZ8GXrXwhR
	lz2lk9xuELguZyVjkp1hYsAqh1kXAwe1wmK6y8R2PhzsptNasy6s5zhfkIoHmAKwZrKsQjJj+1t
	tZfbkX2iJ+ycDm5vceqobZ3y2/uZAbrIPylV6AmjiqMwKB7GWKAtVvhqGx/7gDCrMUjM6iQNrP4
	1IKZ1amjYRn6il5jcKWV/cwdIOR3plCrD0yxrklmpojn24cqh4XRZKHjKwc6S+WpLGEmisFXLfn
	aB+mQn7Sxw7VBvhdpdYxzndLlSBaFzBVOUl5UgI3OwqxoYLC2jNhzi3VY+TsnKZuTUGmRfqHBC9
	NG6zAjnmoD11DeKoly+e3eJC/xaicRuPuEYEa12O1GExBrP7jgSfuvXqCpM8/Ha666NWD47xMIZ
	2kLcaiC/ii08BndIFpOFovLAi4byN7UfPA4U/dSphhG6XMSWNhC8PsZS2RCPbLkny2Y55a2bPa+
	Lur8UD+DicbWGaJa/dw00P+8jiuzFL2z34UDFy7T2OmdIWKrXySxor1ru6wsq7ffluGy5iR6jXP
	Qvl9b1wjBVGf70YAnoYe4GV56JpUUa6mGVHiJbMoZOE+h4eJA08E4kZNC/VjhWqUTkO/+vfSfZX
	YCOE25OdgKkjCIOLwjZ3JIQ==
X-Received: by 2002:a05:6512:3c9f:b0:5bf:d6b6:888d with SMTP id 2adb3069b0e04-5c54bde0a29mr706846e87.18.1797416004752;
        Wed, 16 Dec 2026 02:13:24 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dddbda81sm5395941fa.8.2026.12.16.02.13.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:13:24 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org
Date: Wed, 16 Dec 2026 13:03:23 +0300
Message-ID: <179741540342.39.8376614965293082292.sx8650-6-6-stable@gmail.com>
In-Reply-To: <2026121636-yippee-void-b1ee@gregkh>
References: <2026121636-yippee-void-b1ee@gregkh>
Subject: [PATCH 6.6.y] Input: sx8654 - check SX8650 status read errors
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
Content-Transfer-Encoding: 7bit
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797415403; l=1671;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=2B10eWYI2asE/VHO267J4pJmy0lfbNHd+/68itqBomk=;
 b=AweCLOpTAZM2G+P73yZ2yI/TPLGYfVKcm92YRFcRMEp3r0ifRT1UqnhqMINq2wV9Im7vhZ1PS
 FluPCtZ4rHnDnfr76scA7HIpXqm6hyUHlw+wKtcQwyT80xzMxSzMATN
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=

commit 55909e337adf86980e616ee1f284751f50959663 upstream.

Keep the signed return value of i2c_smbus_read_byte_data and reject
errors before testing CONVIRQ. Truncating an errno to u8 can set the
conversion-pending bit; for example, -EIO becomes 0xfb and causes a
channel read and potentially a touch report after the failed status
read.

Keep the explicit IRQ lock flags used by this stable branch.
The upstream driver uses a scoped lock instead.

Fixes: 43df039c6d92 ("Input: sx8654 - add sx8650 support")
Cc: stable@vger.kernel.org
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
Link: https://patch.msgid.link/20261123-b4-sx8650-fixes-v1-2-b82a881b971d@gmail.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/touchscreen/sx8654.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/input/touchscreen/sx8654.c b/drivers/input/touchscreen/sx8654.c
index f5c5881cef6b..81243e615661 100644
--- a/drivers/input/touchscreen/sx8654.c
+++ b/drivers/input/touchscreen/sx8654.c
@@ -129,9 +129,8 @@ static irqreturn_t sx8650_irq(int irq, void *handle)
 {
 	struct sx8654 *ts = handle;
 	struct device *dev = &ts->client->dev;
-	int len, i;
+	int len, i, stat;
 	unsigned long flags;
-	u8 stat;
 	u16 x, y;
 	u16 ch;
 	u16 chdata;
@@ -142,6 +141,9 @@ static irqreturn_t sx8650_irq(int irq, void *handle)
 	stat = i2c_smbus_read_byte_data(ts->client, CMD_READ_REGISTER
 						    | I2C_REG_SX8650_STAT);
 
+	if (stat < 0)
+		return IRQ_HANDLED;
+
 	if (!(stat & SX8650_STAT_CONVIRQ)) {
 		dev_dbg(dev, "%s ignore stat [0x%02x]", __func__, stat);
 		return IRQ_HANDLED;

