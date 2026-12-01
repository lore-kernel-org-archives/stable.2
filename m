Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092918;
	b=EIZt9NAk130JoT+9ThOd2Uvux1RZYB4lv2q1U9ARP0fUmCtKSYN6oAc8v1uL+qMIAySd
	 t6+ZonucXUW1SsnFrsnZJP/kcA3WHIe5jm0kmAQpzGZxqAhhIqbu8sA0SBgF17D/0smb+
	 PLHIaHp84D07tAY+iDaLylzqs+VGFFA0c8P7T1GADwS6PW9h85UQ3gCHwh0YpQFSZgkHX
	 XmoXrAzUoDVbzP9VtbZQ3JJlVB/QU26bxZTqothu/zWVcuigga++eYJ/sfyfK2pgMPadH
	 sSTiCiXMD+mjnzM6QVh7vvfR8Op6keZ6bmHRrohKWgavunCMWWI3Fcmo9y8jFS9uw8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hxwYN8bpxIx6MVNJh/HlVJZxTwVsHRagj8MAt4RDS1g=;
	b=GWxNiiGuCs40m72Z5PDs6roL66DomOxoUw4vbFV6GIyvoKBEvUuvIR8GztN+cE4scGef
	 /UazpiXMoTlHyrfOfhu35kEi3bimWCLYZnD4d3+/ZnW6CHp8+PXObIdhaW523G6vfosy4
	 Dny2NjlPy7wNbgleFAxuAAd3I2F/dZByh7MtqqOiiHxdZcr8xVu4Hem8iSeWohDpMF92R
	 nO6+DNSVom/1jOHBQ4LaFyfG+u6jJslF0jRUomFCItDDTf98VJlmQCYpUB0Dbc10yiI6K
	 yHZLj1lsCxXCnr9X8whsz/NmDcxNrYP+s1l3eL07E8ZX7Vp9bRvS7ryZu91Hxm3XFyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tq+loVJq;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C1A606A32F
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 02:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9C1A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tq+loVJq
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so2639555a91.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796092917; x=1796697717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hxwYN8bpxIx6MVNJh/HlVJZxTwVsHRagj8MAt4RDS1g=;
        b=Tq+loVJqq0caP83/tJ3bS7Y44ISJieha/yHbBtoeILLJcTjFAmTWOhlbdELLj8d/Wb
         y36zdsAIOnTQuC/zsM7eShaUt3tlpdXZ5b6WZpWfrXd+AMGeUwzK9fPp1oI118I/KDxO
         JRPWn6LfvF61UXqdLy2+gYUFZajgQ64Jwzb1+SGRr3ZIzf6tVAhTId2BemQ5oQCYHZSb
         eq9q4WTge28ce5Z+V/lMPjpLDQ60zU/V6PY0kzsDJLAsy5XOQ439KSBhZkfrnshRXjM6
         FkdIq5HoqEGHuJwmXXcXiZC4fyYxEV2cD1iHJnbgSePArfZH9ZdAusR1YKhLknWIgtfL
         5wqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092917; x=1796697717;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hxwYN8bpxIx6MVNJh/HlVJZxTwVsHRagj8MAt4RDS1g=;
        b=W1dnEmoM74HoMXFRteW1cpFPICsB4JfSdBH0QtfmjHMwtr3J8d706z+jeLAdqRQnMb
         YChqoHYHsQVVnBkfT6w3VK2PgLu+x+f7Jo84J9h04IhZPhPKgp5FMT3dccHQTvHd7T4d
         eP0ScvviAjZHu2cnLA68CR9bvqXOlEUlxCjUgdCFiSNsH68czQPogiOY6b5HcLKjUigU
         a7WhLvTP5b9ZuhE3nzvTb/ouXjeBm3W185mB0f7XyxUvCRM9QVJojq98sVLbEJSggIwd
         DgZYEhRHY6XP4foqc7pc+2ABDayYwkPr0Nty2gPag6z5MULaVZqMx8sp51R0LJUlHfvt
         PXcQ==
X-Forwarded-Encrypted: i=1; AL+hErGZ4J+4iY3urGsRtmrZng+ZoFf/v1lTp04UB6Q2KxiccMjxaF29+0fxAAf39ItKzlYTTU6Yu8o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RCYo9ADrrZcJ8Mux4a+oCfV+g70RXpbPecDiiYWro1LViEhF3
	+RqW0ANTdxeEDiej+zFDxLdZ2hRk+xe7OEgwqMUQMDUHk0CT8et73EetLQGEq8ua
X-Gm-Gg: AZFdTZfmIIOCStvtC7Y9Vk1wRglimCMzN0xds9egfRH0g0FgWi0zpcqec+cVlFtgHB/
	zRZTFS/Wy3usRT1bXk9xXtOGb14BIhNVuxFGQLhUqNjiGanwYRiYOZqpAw7eSpynGA8yRUQqnme
	q+UqQ4BNjcnYSZiWozTbIuTvd72h9BOXn156deRmIZhzScHcA87H9mL0KjnXcEhmmIaRW3EXFSE
	6pq6oOvYFCMm5xu/k9BXq51vDvalW54iVz462OQy2ADdZBX7f7dokX/gqZgSOLcDQhMaisvLktw
	g2ILJ3FL/AUPeqd4m1L54VH9V05Xw+BgUOPp1PgVS6oWkZkDQDi5OZAOrLxTKkjYTVqiJfDqA2Q
	RTQx4uwl2UcqIUQI+VB9lo1hYZbHO3ciHExkN6g70Xro6w7MydpSU3DVBxiqxgPUkkloWP1kK8W
	rbepKXr8Io4fUATsrgvcSRDAWFc83NnS8wuVYAmFL0nYOPmoESB2jDCvG+flaMMRdVc2zUwH5T9
	UnOpU0QMGxh16IgdpUUHuW0xMeC4KYDsXGnQu7UIOWtRDGQ7UqguyEoJUnobU+vM8Bk0G/8JtPJ
	ZTpznALai66HVcZyVmsVweZ/ODHzt73Luz4rcQx2eiaQeK3FrLYJPymLsKJSO1Gd1Zfw+QhOOKy
	x7o3KkIOrdwbrF8tvA6jnihuD0oGz
X-Received: by 2002:a17:90b:3e81:b0:3b3:ff66:4097 with SMTP id 98e67ed59e1d1-3b41c92a1cdmr32636251a91.26.1796092916895;
        Mon, 30 Nov 2026 18:41:56 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde7f91c6f5sm16106124a12.27.2026.11.30.18.41.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:41:56 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] gpio: virtuser: fix one-byte overflow in lookup entry key show
Date: Tue,  1 Dec 2026 10:41:51 +0800
Message-ID: <20261201024151.872725-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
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

The key attribute of a lookup entry is a configfs simple attribute, so
its store callback accepts up to 4095 bytes and keeps them in
entry->key. The show callback then prints it with

	sprintf(page, "%s\n", entry->key ?: "");

With a 4095-byte key this writes 4095 characters, the newline and the
terminating NUL, 4097 bytes in total, into the 4096-byte page buffer.
KASAN reports it as a slab-out-of-bounds write in vsnprintf() when the
attribute is read back.

Use sysfs_emit(), which is bounded by PAGE_SIZE. A key of that length
is truncated in the output instead of overflowing the buffer.

Tested in an arm64 QEMU/KVM guest with KASAN: before this change,
writing a 4095-byte key and reading it back triggers the KASAN report;
with it, the read returns 4095 bytes and there is no report. Normal
keys and the other entry attributes read back unchanged.

Fixes: 91581c4b3f29 ("gpio: virtuser: new virtual testing driver for the GPIO API")
Cc: stable@vger.kernel.org
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
---
The bug was found with a small configfs fuzzing script and the fix
was written with AI assistance (Claude); I reviewed and tested it.

 drivers/gpio/gpio-virtuser.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-virtuser.c b/drivers/gpio/gpio-virtuser.c
index 5bf5d891c4..6e244982a6 100644
--- a/drivers/gpio/gpio-virtuser.c
+++ b/drivers/gpio/gpio-virtuser.c
@@ -1082,7 +1082,7 @@ gpio_virtuser_lookup_entry_config_key_show(struct config_item *item, char *page)
 
 	guard(mutex)(&dev->lock);
 
-	return sprintf(page, "%s\n", entry->key ?: "");
+	return sysfs_emit(page, "%s\n", entry->key ?: "");
 }
 
 static ssize_t
-- 
2.47.3

