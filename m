Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816214;
	b=ZWScEsYwPgXXQ+H1ziQzQ1YFUY0rfCEAkZT4EFk2W8/bxyLc9KCga0qdhEl7DxOCgqIa
	 4L9IEB6U9GAFwlQvMrhaxoabTa36AZMwT9zo1QghX5FzEKoUkzrTSvIkPQ9m5HnTXQZo8
	 wErLd8YkpK1qwx/d0EtCoWvTng14fipKjYnr9BU11m3pxK6wXN5BjouRhC+DAk1tZ03Js
	 jfDb1s1hCwpx/uTuS13xJ6XJp4aKjrc6aE2LlMHoaSZVn4Hw6UTehIoRjHSwkZFmWArXd
	 yU+cfayPYNqQ/KhwzoA0PCSnsC8E0YJz61DAVMe8omHsZ3rfTyy4bkHj/mnLX8eGAWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RJeg8RcRq216oObka+j0NLi7HGnu4R1r+JwUayLkaXw=;
	b=tQ59K05SJ/ItWdNaWgVuX/KXR2p51UWwff9/WmSo2kqrnL8ZlyRT+vK3jlIEYLJrHpd/
	 gUARk69EbJ+cfO+niL+bpk9//euc/acnCl0KphSNLP6sW12j+c5eCA+bnB2d5mN2dEpsb
	 csjteyFdkdnJatexEzx+6WOcN006uF34rO1hM3cNHgi3JhAaHajPRYjL1+C7JZhqAfRo7
	 j8rU7LB4cy09LMIx6ny9yM2qrCNS94cJ/OK/51LK2zVNeFCgxhI5DAzW+ZdMuKc/i+HgL
	 6JATdpNB4qMQl5MZ0vfVQ5o7SdXTn2hQ5TC9O/4wXZ0ZvVF6B3oX1dIOXyV9w5HWqDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tIZo4+KB;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BDE606A685
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 15:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66BDE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tIZo4+KB
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so7406665e9.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 07:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798816213; x=1799421013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJeg8RcRq216oObka+j0NLi7HGnu4R1r+JwUayLkaXw=;
        b=tIZo4+KBL0JMr16gI31GqOarN5nmMLm2priH3O7DdunOrRj2Cx85W/ObHUUizzkzDe
         rJCuOnM9ceGsSLYwZDPAZ0yFpaEbGZsh8Lyn4Ai0Q7ZwgL6MZqs8D94ouSIzLhddVXAw
         ADr8U3w3bIQP/3YkdJkcJyJo3rPYFRZ2H3yvSUI0eC+rAInmEzCX16vEvQQjarDY4KT0
         PosaxZBKzCuq61DxQJXXm8i72Gvv/zx7VAcERYV/Se/804Z9CIzwN2L3kT0KC8lr7vXO
         P0efy3jja/gAgX0PAyb7HK2INFkScJTGLW6qG8Izc/Jx3UlPaP02PI8/qYe6d+4AkKmM
         /atQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816213; x=1799421013;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJeg8RcRq216oObka+j0NLi7HGnu4R1r+JwUayLkaXw=;
        b=SV/N+tQhPdP+N56tGm33JSk79HPIQFQuLAm0lOKh3IqFUy5PsTW74zuhVhfmfXg1tg
         a+ZSnt0GLRaqO9tzEdGWbQkdkGEVinc+7A/C0ZZTncfzddBvc/7ZnZOlQ0M8ODhXYdd+
         Qk5aBcq9PHR5/ZaJpD2/u3UrEqzhaQbZBNGPR8VWz+D+eaencuP/u1gjHYnDpuGFilc5
         58hXzMfvQsscvw+3VALtPiwcZ+2Xy5xa3Kg55eEL4K/KNMxYQmCBw+mbQJ3lUN3U67Fr
         WbqpmlqYHa/2EB65MgN/Ni4zqFPpMCuWWec8ayMBpnZFHV3Qe+6y0y7BtfUWx75TioAT
         wAyw==
X-Forwarded-Encrypted: i=1; AL+hErEzxIrX3EK3Lu8e5hvMtdHdCLDUvBJ6CFwvZGLy7RtBDA3stTLunEVnrSHGjz9AHzlpkPMh3Fw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEar4Hfe7uDK7BPThkQZHP54qVayIvg7XUOlk2TNSMz4GZRNH1g
	WJR7qAQ7R8YupTE0rKGyPptr609diHaOzXb/o3ztE3pvcZPeLbX+YRCI
X-Gm-Gg: AZFdTZdRgBa2rVOZysgiY/Io0pS3+I0ZvOsIbh0O86T5ZMzAxCMIpOA5JqigKHgmkmN
	idMAIxgPbJqeJz0/OblNp0z2J0pz0aeOvSsOwuRcG6jWH++oIhCuT0owj5zL/Jbq9ZPbGpOYQmA
	8qGPdBx+NK3I+ka/KJPPmA1dpwtP5ioaMcB0cFB8xi//hqAzM5DJJCpImH6UttdYi8T5nW0Kacl
	1GVtKC//xpVI+Wa6TOyR2i/I+11mw2anNDV8ftC1O4GUDl3wNI64XmUFFw28zKcjORk4fRPmb/F
	bvhe0ySbRQXeziqg69t4V4OlUR32tAhcRBPB8jqY0Xr9/objmIDEQx68bZiRM3eLWVLe+EbELX/
	l3Y2eiM0RerO2YeiADTmrGGNfL0YBs01cIDm6aZfqIKiZwNm8k/ke0K+Vfg4ttVOhBieMJplJRi
	OyX8LiunnBbFsKX5ENEZs8eNxSPaBFRa017xEolPE5Cc7N7OWEI4MK2ZwyGG5N+QrDH1WcJnQNz
	pqWnRcIjWfc5TBX22z2oW3K3LHcM+989YrCSpXXI0bTNtBP9nt+/dVrL77gY8b0fQa1NpH5SI3w
	HtLK52ZtJ/RMyZb5/vmV5ZpAd5toASxk7VxQGNKQmyO7KLejCavq05cEDFRbQ2kaNpdpJkY=
X-Received: by 2002:a05:600c:698e:b0:4bd:c0ee:2045 with SMTP id 5b1f17b1804b1-4bdcf8c7015mr572601245e9.34.1798816212691;
        Fri, 01 Jan 2027 07:10:12 -0800 (PST)
Received: from user-MacBookAir.. ([79.117.177.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm684243945e9.3.2027.01.01.07.10.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:10:12 -0800 (PST)
From: Constantino Saviani <brainlessvibecoding@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	Orson Zhai <orsonzhai@gmail.com>,
	Baolin Wang <baolin.wang7@gmail.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>
Cc: Chen Yongzhi <yongzhi.chen@unisoc.com>,
	linux-pm@vger.kernel.org,
	Constantino Saviani <brainlessvibecoding@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] power: supply: sc27xx: Fix the sign of CURRENT_NOW
Date: Fri,  1 Jan 2027 16:10:10 +0100
Message-ID: <20270101151010.1029631-1-brainlessvibecoding@gmail.com>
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

sc27xx_fgu_get_cur_now() reads the current into a u32. For a discharging
battery the value is below SC27XX_FGU_CUR_BASIC_ADC and the subtraction
wraps around. Since sc27xx_fgu_adc_to_current() takes an s64, that is no
longer truncated to a negative value, and CURRENT_NOW is garbage: 2076 A
for a battery discharging with 170 mA, for example.

Read the current into an int, as sc27xx_fgu_get_current() does.

Fixes: ac31585fca31 ("power: supply: sc27xx: prevent adc * 1000 from overflow")
Cc: stable@vger.kernel.org
Signed-off-by: Constantino Saviani <brainlessvibecoding@gmail.com>
---
Tested in QEMU (2076389360 before, -170000 after) and on a Nokia C01
Plus (SC2721, 7.2.9, out-of-tree 32-bit port). Not tested on an SC2731.

Found, fixed and described with an AI coding assistant.

v2: Use my full name, no code changes.
v1: https://lore.kernel.org/linux-pm/20270101143945.975770-1-brainlessvibecoding@gmail.com/

 drivers/power/supply/sc27xx_fuel_gauge.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/power/supply/sc27xx_fuel_gauge.c b/drivers/power/supply/sc27xx_fuel_gauge.c
index 0999fc5bc662..213b7fbb0bcf 100644
--- a/drivers/power/supply/sc27xx_fuel_gauge.c
+++ b/drivers/power/supply/sc27xx_fuel_gauge.c
@@ -403,8 +403,7 @@ static int sc27xx_fgu_get_vol_now(struct sc27xx_fgu_data *data, int *val)
 
 static int sc27xx_fgu_get_cur_now(struct sc27xx_fgu_data *data, int *val)
 {
-	int ret;
-	u32 cur;
+	int ret, cur;
 
 	ret = regmap_read(data->regmap, data->base + SC27XX_FGU_CURRENT_BUF,
 			  &cur);

base-commit: 0573359ca7a313cfe272982d817e128af914aac5
