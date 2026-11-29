Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795967235;
	b=SHWElOXctWqn/V213ELSXs1YZPTB7dpIwEW2TOINxOTHV3gZFoIxXAEP7pz+r23EnaqA
	 +nN6AVPI9ZKoBgXNTPbYgTP+UV5hIm1mtLNA0ZACq5ZM6kU9MFvL/sz/jgLnrw+CepqWV
	 lUo6diMPounqIfWi0AwdrD7vXZvesmAqxyQUBFZuCycO8eJxHvG5V+mBn5GehdGOb9XJk
	 jPoWL+UaNm1aJ9e+Dz4Pi1IOfLH8MtuonjCe+OWBH6m5vd8qQfJhhmoJT7MTul6IGY+QE
	 Gd9N7llsFqilNtp9gwfJtDavx6mS5a7iJLQmbXJ415okadOMIAAOysjXQBog9aN14SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795967235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fo9FtqqzAb2Q/QTBEWSm5l4q7q4sw+cKtu4EHx17WXM=;
	b=rL5JUlfO8UMKbXUtIe5hP3A8wAhcHiyFyQ4kQkSmWDWLGGh95ENrYjzuuL17fVQJoPub
	 ZdydGLIELQ8jdFhYpr6fEvnFD2LKI12ShRo/zZh/kj4g7QCw7E3IblKi8BNhaOVTkdeRl
	 PwQZGRTQnFg/ATLdKd9i2R2bAgkeneQ8MLnVoioa7BjbHDCJcxPv/1E76ljv5UXh30zfj
	 a+A2U+KpCc9YhA+5nYJSY+Efb85ALx/a7SNHqX+ZbpYW5d5S90OyupDCZiExW+2eJdwHx
	 peD3+BzTSAfbNa4lb+tz89x8+o785zRbQp7YrRIOp+MtsU7cOtaKhrVHqfHuW3yK/XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6iHRiNg;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7092B606A334
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 15:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7092B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6iHRiNg
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so98021505e9.3
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 07:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795967234; x=1796572034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fo9FtqqzAb2Q/QTBEWSm5l4q7q4sw+cKtu4EHx17WXM=;
        b=q6iHRiNgCcPb/PQU6Q4gkHb5bIegOvmITTmGPslAuTWFJDXBBaTUEq87kIGjKJd8PP
         zRgeG/rII83fkoVTieXB35B/qlizbBb7diD9iH9jigLhz6aG5hU27lN9aO7no9j4Fiku
         xfAifxMnkOtIQIOKE/sNvVgDjRsCc397a6hdROWHIF6r75aLsJfJDZrxCBMEOjVicfiv
         CHihO4dDy+h+Zfwt4MnnjdpgARPlOivLKcD5uMq5dTW9bSmKZ8tEQ1EtueYUupYewSmz
         fI5bColFLgzmBLdmrSkRiOSzS36QztTiLQipPwwEB+dRQ8i1RV1IRlcmF0d2b3u7WMj6
         qqaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795967234; x=1796572034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fo9FtqqzAb2Q/QTBEWSm5l4q7q4sw+cKtu4EHx17WXM=;
        b=qSprRzrtp+KMkUoPnDQ8o+GiOfTzFiWyCLYZ9LDicxQIDjCDxvdbrW+JLqbshIYkLB
         2K0bNsBuCwMNM2pHjF1qs66H3vRCp7LgzL1dVGV5JM7IkVXtlHTBIPYH4T+w7kogmyAg
         viLCM6jBK50kr4ladIEzWOQ8vFgoYKMDD9o5XKib7reQsid5yEO2BgZLj8nzhQQrvbKQ
         iwpvaXJm8hC8mk/2JaLNIKOe2P9KQgM6Aw0BekPleusAs9Zvul94KTmMY0ob++4BwWTE
         0GS4/DeRj/p3iB6MCPjF4swH3ljeNTrgtlCxuyV+qTt+OtnSgXKn0x7NDAorApGuaUqu
         Y/nA==
X-Forwarded-Encrypted: i=1; AL+hErHKHgnmIAali5x5asrjP7dY3NXPvY53fwBaLjlO2ps9O/2L0QaJlGw8ByclXRzdAc4Zcm3lm0U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OrBjqxPmdwwU6zK8ixW9A6tnrk5vFAyQAKyYO2/crFlYZUgYW
	nt+O+nZ9WgUN4KhkqjdGx3DZ/7FVdtPrzDxGNQhxpzD1Iq21W3SKvY0NLLJlMoHC
X-Gm-Gg: AZFdTZdsU6EMemB4zxSrgxW0QA+cpi85QEo+ezGYz52MUpao3rNSVok8LDDdkiLvuGN
	9+gNXFc9lPlTJOqpKQrIx3lgKLpQa9iv6XJkK2ZCu6lOEXQm6URq3NpBHNuZuoTF3Yhzxc6DBK5
	Z64gM0SG7+F1NswIwbh5st9A7g71kg5+pynEowrc8dIGEobcUwYManoL4PmOghfMMwP/Hkpicms
	b0uKxIOJha0XTNDuqEPOh+Ku/GIdeZql8JwFt3cklzD7lQSuiBUxspn0oy/V99rQTCrqHUCjih1
	Gc8Abur6pjgRI8qbHS8jqqDo/yTllsMQnuKXhX9zexNeWuf0Z39k/zHPqXgXgDjKE27uzSWlX+t
	KGZ7h+2YNyxc06TOoPtByTNJPuTWN84b3tdc9Kk9Of9Sh97QssOMMIAm+gRn6uT70MDzgWFtQ6C
	pnPLmFpRTjdQgdUjrd7z126Q7icYDT1YbrhecZd/KItGAt+qvsTmczO87A0QnDZHtb+p0sr9BP/
	hDu4yQOtU4luLpy01pN17D5JB08SvOLFyPUWqJwUV2iVKz9SmJ2QuB5b+VBJ4qm8vfx1ESjSo1x
	aovO3NbZH5P0a8LpeoSMalnyP4MIRb6l+HCYG1Hi+JAZy8rbylDLtGv97efn3BEppigxxVQ6Fvj
	jCcsPnBkt/3gAsHf0++UQ0fXr+lgZovfwWAKEzp0ifbkz4rYz5X7sfIFIon1ife5zTODio0b2VJ
	QJS4rngQG3LCnTGIqTmfd3Qg4/zC8MYPA6Y+btQB7NB/sHEYj1k3A+
X-Received: by 2002:a05:600c:34d3:b0:4bb:c483:ecb2 with SMTP id 5b1f17b1804b1-4bbc483ee3emr16247335e9.2.1795967233690;
        Sun, 29 Nov 2026 07:47:13 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8526cbd0sm1161558905e9.0.2026.11.29.07.47.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 07:47:13 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH ath-next 2/3] wifi: ath6kl: use kvfree() for firmware
Date: Sun, 29 Nov 2026 16:47:09 +0100
Message-ID: <20261129154710.86640-3-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129154710.86640-1-pepe.schlehofer@gmail.com>
References: <20261129154710.86640-1-pepe.schlehofer@gmail.com>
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

ar->fw is allocated with vmalloc() for API 2 and later firmware, but
with kmemdup() for API 1 firmware and for testmode firmware. vfree()
only handles the former, so unloading the driver in the kmemdup() case
warns "Trying to vfree() nonexistent vm area" and leaks the buffer.
Use kvfree() to handle both.

Observed when unloading an AR6006 hw1.1 with fw.ram.bin. With this
patch the warning is gone (tested on a big-endian QCA9563 with
backports 6.18.55).

Fixes: 8437754c8335 ("ath6kl: Use vmalloc instead of kmalloc for fw")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/ath/ath6kl/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath6kl/core.c b/drivers/net/wireless/ath/ath6kl/core.c
index 648110cd3..1ed773eca 100644
--- a/drivers/net/wireless/ath/ath6kl/core.c
+++ b/drivers/net/wireless/ath/ath6kl/core.c
@@ -348,7 +348,7 @@ void ath6kl_core_cleanup(struct ath6kl *ar)
 
 	kfree(ar->fw_board);
 	kfree(ar->fw_otp);
-	vfree(ar->fw);
+	kvfree(ar->fw);
 	kfree(ar->fw_patch);
 	kfree(ar->fw_testscript);
 
-- 
2.54.0 (Apple Git-157)

