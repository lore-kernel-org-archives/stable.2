Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814390;
	b=uUbCcLpMinxXQMVJNW12tmu0f+/leOUMPtsyz8xGvRaJ9d5TCvh8AByGTxPNjniCu1dx
	 bt1uY0aarAhf4fKNx1tqAFdN+aivEeU7SsHy08VqQJrg7DbHMYOKoDHrf9prY5mvWcXKl
	 WUim3lc3xd64CvQjdewmZK79FAkvNJTSCvHs9vY1SHMIJIjAkVx4B3vyXcCGF7kYD68Bx
	 LqxFuhDelszVKGmdbzi5OSIL4lh+0S0epA6JHUMRjPrUSUfHweRnLI4ftZSkEOegVZdwr
	 oIUiPBerQniewQFaG5NAAZwmYEmSzpvK0JqA+m0rECNNRl2+sHGx3mwmSswiWVAqCLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gf5kya0zENOzX42zNKjIzhP1SXC8zcx9LqhfFT2HXBk=;
	b=N/kMYQ5F5OOshuCQSirK0sw0AogY/X5G0gC/GacXR+jiuC5qdTR9NejqYKOLAWHSNIor
	 F9Rg/zb8xgx/zRog6mWKxupHZQXiajjCF2YNM+mNM/YsYL9ioz51bD6DOJBJYVCgiy2XK
	 bRmwCj8YC6/qn9Om3HgS/ZupF1BWyanznOL0owY++d48aV8qCm2p39PHcGNx0uRmmSNXV
	 Kgh8d4KbWlpHEtK9gG6LkVTUwKON9Q9z3/CTUEc4Tzy2x4Olo8H7jTaZthLQ2aqSndWZj
	 keDVv44HsmuMWGQ7fBfv9dWHBgkuP2ZsLAEldFlBXGDlqyDdiANFPXY7EwWCcQDEQ5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uulrUkbG;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36FB606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 14:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B36FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uulrUkbG
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so3087588f8f.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 06:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798814388; x=1799419188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gf5kya0zENOzX42zNKjIzhP1SXC8zcx9LqhfFT2HXBk=;
        b=uulrUkbGBgRGF2+PrqShrszGRKbuNB1vhVHtDZUOy+Js4ODd1D/j5cAZje+wJvGeq4
         q+NrAMc4igK8wlwpm01kJD/3yviSaqGInEsDb2QuaDTc/Nt5t6Sj1ReKbc2UON9ATAMY
         MqFLB62Vjh+tkWNd6vIczFLy+H6cCBJ7eFYzRMAM0iw0N3CoO9oUMuhztnCFgRtH7dWN
         Qt1YhpW8yEQPW9r3T6h7FsZr/AF2POwvtYG3xv7PGQO+1mIH6YP0JWhWuNYViEwvQPbJ
         naENJoJS5zBl0oIoWgERC7nFMxwFNpnhG11AY/6YR72wce/OdcyA36N5mI1BawO31sY0
         g6OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798814388; x=1799419188;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gf5kya0zENOzX42zNKjIzhP1SXC8zcx9LqhfFT2HXBk=;
        b=gi1CGy80Igs+c0kUQ05AzuzybgswoB2xu8RY6N5kLg0cQRGAbeSw7i43Fdh8qK2YjY
         SxbedZV8flaqHaYYyGhMpVTr1hp7LTPE/EN/C6e15ctVaO80vAFNMc6zsKfG/jVLIbuB
         B3v/4SZcBqQzMdUi+usy1sedTQUb+BvXk7GDBvJt2dNdBlNBfW5tUY2V8FydcjhQoyYU
         iKM3t5A7s7OM5a36BPcfbYXlQwfo/Hkn8lvBmvGyhfBMy+M8jiPknUWD1WH3E9BNnVUV
         nBzf8xAEU7QYlP2ekWcpWe4p0aUugbGJ9L8CojIv8XlB537Mx838Xg7YhYktyRCf1VIC
         fObg==
X-Forwarded-Encrypted: i=1; AL+hErELtd4bG1ZAB7ibVJ380xbZCtSOiziHLmnKbWKprN5ZELdmQf1dH5ylTc32jTu2CHRk0h+NrZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/vunO+zJE0iWdIEgqUk/H+WaCT9m2MBvdW5T9UOG0QdLP/rF1
	SdOGpBHntcS2mxw33EIj02iPtOJI7j3XIOQbdwC1ePYrnhzyRHxpjmGS
X-Gm-Gg: AZFdTZdaj47IkUejF4JZ1XJWqrufIotfJUSlXhWPqBk+50mKKcYomFNJrf1W9ijthkZ
	ebD8tW24nX95i+TCUfWqIHXTkJWtGhVg+rAF5Y5T6GyAUnxUG3Tns8MvMM/FsFq4yxLv/dd7Krt
	r/UZoYdnMWdAIGTjVE0snSAh/L6547SdaypTIJKb0Pw0y8E3XNrZ7d7vy0OGW+hzGdB7CW+/OGC
	7M+IH7oZ68GmEhwba9o4PMxVY+RDSyZefod47OriSQ0/h1OERMt8AubghyZd9iJVmO7qKv5URc1
	75RzojfUOV09dn2XyQTM13GQZMAAq3Y5DnFd64HZ6LTU9oV/ujDpv1wboe8WXOMTxmvYmfX2Lvo
	56p2DfyyvgfvJ4CZqx8/UCdKj4zG4gQQJaNW4ZXBji/BsVbuKTpto3stIJdtFZA3BfOPucvKpU4
	oBYMGOo1dcfT4lAa6xMst7WX0C2nA0zkkiMA+Msyx/ZIgo4BSMmoZ8gN3rxCfnR/EV0R10km7Hx
	t1b7UEZpvNSl7YXcUFBPbqgYP5O8lFe3hEAUMATWwvjEJFDfdwnqCWZygq5E5jV6h8KVkUfXXhi
	tEB1/5UTIYH8RdvZtFFzcH8GbfFRtlMF1Tjaa8Y1Ou0xYjWsNbZlA89a6fPOU16N0/qIgE0x
X-Received: by 2002:a05:600c:8b6c:b0:4bc:2f60:29e4 with SMTP id 5b1f17b1804b1-4bdcf8e8545mr496611265e9.34.1798814387913;
        Fri, 01 Jan 2027 06:39:47 -0800 (PST)
Received: from user-MacBookAir.. ([79.117.177.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm779299555e9.10.2027.01.01.06.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:39:47 -0800 (PST)
From: Constantino <brainlessvibecoding@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	Orson Zhai <orsonzhai@gmail.com>,
	Baolin Wang <baolin.wang7@gmail.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>
Cc: Chen Yongzhi <yongzhi.chen@unisoc.com>,
	linux-pm@vger.kernel.org,
	Constantino <brainlessvibecoding@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] power: supply: sc27xx: Fix the sign of CURRENT_NOW
Date: Fri,  1 Jan 2027 15:39:45 +0100
Message-ID: <20270101143945.975770-1-brainlessvibecoding@gmail.com>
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
Signed-off-by: Constantino <brainlessvibecoding@gmail.com>
---
Tested in QEMU (2076389360 before, -170000 after) and on a Nokia C01
Plus (SC2721, 7.2.9, out-of-tree 32-bit port). Not tested on an SC2731.

Found, fixed and described with an AI coding assistant.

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
