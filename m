Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416009;
	b=ewDWevOX3R8iT3qiOpQakNUaxOfyyCZbs6yrbRLoeZQo/nM3OA1TG1N384xombTCBS0Y
	 kNvUdSzvzhwqEjNg4ihl9FIWykJIqboKivCb7RrcRKArJFsFp4lt03afMpOG2yVo6ssh0
	 PuVkbcZiSOtnM7MWIg62OzyO0bxZEmIz6Hkj8CU02au5VccYGfN46hZcEshWSbzDKFgQd
	 4iCi5P2KHy3Gv0jdbqO57rc/8y0MiS6smBGZpS6wbT6ZDTEZFxH0PyTeN/65dUyBROm6F
	 5bjKCMKs/JylBUG0ooUHOeDOHpRmvePviMjPvqzfU7jdogBIf/2MpBjZYWQdaF4lsTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Message-ID:In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Developer-Signature:X-Developer-Key;
	bh=w3U/cH5H3ggI695z5Vwrq2e/HkBg7M5GIpLOOTQzlyw=;
	b=3qGyPpyNfzzH1XEbKp2kzmDVB8yXuXesDXQZirYmKgi2nGhaqTWRaizOGdhjUODClTff
	 GTTo77xPyHQRojfPQYtGX4eUURB+Kd4rW9738/hty9zn5Thvn/34us4y99eokWdAvbfS6
	 G5My6tbkvJ+NMHzWsS+o8ICahj5inGc5PRl7pLk2VBQ7e6o3afuOI6Hf3H2nWHZepUe7A
	 k4cE83Ut0miVSqPGyS+JuDe9J3NDqr44N8BdcIx/ZAttgSJf8mg7B6zhb6/7mf7CY3yi8
	 LGgpK3iZjGrN/uUjf4n5nQT1ky3Gd0H47ZHVqxUYiVgQ7E95ZFqytihBPAJeDBTXnEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aavAlrky;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654EC606A6B0
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 654EC606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aavAlrky
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a0d969c4so1385942e87.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416008; x=1798020808; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w3U/cH5H3ggI695z5Vwrq2e/HkBg7M5GIpLOOTQzlyw=;
        b=aavAlrkyA9CqAehYlT6fuHv28ts7/b7HsY4vwFBjBNjs/VS0mz3bv2ve+eNptU43P3
         oNLM0PLNalYhmx+9ASM7geN/0qqEJYQy3QHfMQPEk3YG0GLPVXVWlqDloDyUcUxpyuj0
         tWcusFQebzu4UJHXcZJDBsSrU4Qu8GQIS6BKpTjRrFnTIy4DG/D4Hn5MchYqjQG+HYTo
         gAiaIIJ779mt821OdM6eZG4PHmO1Ue64z4BLdqQCEbhGU2E67YbW1L7NTejG7kymfOka
         XU+g0wxxKAmBzM4YqoPzhSu2U6AL9z/0hTDZyjwxWqF0QwFfUngiFsXYvdociUmLflo1
         wwLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416008; x=1798020808;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w3U/cH5H3ggI695z5Vwrq2e/HkBg7M5GIpLOOTQzlyw=;
        b=pvr4A+EZltjWshb+lYNFFHV863Zrjqxml2C3+Bj93e7eKRqW/1Jee0UX4IhezmJm1U
         2wSBg4v3BzYMgmvSIWn/ND/iBC6gTF5VBCwRLJeayD3ygEdMGZCthIQukG/n1CcyEX5b
         spxNJ9dZf3KA3jDzaXAw/LDPIGhtz1pjks+mD8MZJL2P7JMfG09Z525hlic5ipIe5TDJ
         Q67QeJkFjEI/TL3H4WZhtmsqESGMAGUpuxF2GDpRwgywa8az3vCHGptZHnJvqkgrqN52
         4oTLuZQs0pLfh3Hb2sFqwgj5pSmiuo67VN8tapkTiFUDi2jhDkRo4W6VGf3cS8a+35fX
         VMvg==
X-Gm-Message-State: AB4q+uG3+EC8pyvwpUm9P75gyRLwaYVLt/ZviVAVpDLHZ7qgy8arcvIc
	qPsgRi1TTCs3dc92mJXIc9Z69BcZ8l3D5W2pXlNVKzmEbQ7oP54faOulJIz4+Um2Kdk=
X-Gm-Gg: AZFdTZdTaKm1i5cm5tX1jatmipv3Or/SL2oKvILhhZPi1Zvr1hB1uHwOu86nhqahGTx
	pXrUyD57UEG4QBx6TNBTI/hT5EpdwIIqxViKlkL49htXZbOZy29vOOi5+IBTwa1KoxwpwTSmUi4
	5FfLNLEv0U5A/b1o8Ddon2/uaQ4ikjU75g/ZeN59VHuNO8hE8IzAUWO5lfk8WaFWlgb8tEubOPO
	SoDK11PrSDIvRU/SZ5L2ecizI62FykD0CgUh+G6Vuh9XqjhT4p0Z+LEsRGvgIyMZ/izmQhpIKIv
	B25b/KNPBzHmAnMzMuy6tXh555cbZgg7n6vgBCX8x/ZvXguamZzaUnID9oLWBLmz1zwOM53CKY7
	VGfyXjW82xELwFczw/tiarujKvDpV1QDYu7o4lFKG2vjdVQYLz+lowBjtcW+tpc3eBl6qVg5qog
	IaKRu2k7ARXbT/SeROk62cmxCxG2N/iK9AoUo6fvC7e6yTYu55wIZHirba5lQHAY4ZuKPt+z6kB
	h/kkmhfI4riqMW7rBAvTqVC7eOuGTrv8C1fEIJ6uRRtCL4EnsAsLRvili9xb/Jj4K9acBOldbf9
	Yxt3m6iYVYIS2IEFoQtZcKLY7qVxSFLUW0SdTc0Gm6H9t9i7kBHqiBES2BcDx4/bYLQWseUaBdg
	J
X-Received: by 2002:a05:6512:3e04:b0:5c1:4bbc:45d2 with SMTP id 2adb3069b0e04-5c54dd1ae8emr578376e87.17.1797416007231;
        Wed, 16 Dec 2026 02:13:27 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043563csm1150346e87.68.2026.12.16.02.13.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:13:27 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org
Date: Wed, 16 Dec 2026 13:03:23 +0300
Message-ID: <179741540355.39.6636697501546838127.sx8650-6-18-stable@gmail.com>
In-Reply-To: <2026121635-okay-cartel-8052@gregkh>
References: <2026121635-okay-cartel-8052@gregkh>
Subject: [PATCH 6.18.y] Input: sx8654 - check SX8650 status read errors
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
 bh=52+GtSF6t08NUh+qGooz9HvvtR9boeaxzBq2Zh92obU=;
 b=3vv967gJHKEtjuvhlRyPF3bLZrFAztzHrolFtG4iAUIhTO15wyWnniizgDyUxLe2xfGLX13LR
 2H40kwwehVuCnZbJ6+CDlZikonN9hHEdvp7pBYtxdGQEFhB5kW44fuT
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
index 5fa47a1a6fdc..d119463a9ddd 100644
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

