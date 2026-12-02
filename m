Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226313;
	b=Jk15sDyeuz3lYNIx1ITjbIpmX7wwr1RcO7Io1NJTgRi2ujDyRmvf5MOp8LrghbCfQMQC
	 3vtE8zUI/hcWKH5+fXAp5HZKQWxv+9hNipEjekAfJydxHqNMb7w8ucRww/aqB/1PeQKua
	 1TtWIHp0DSnM0g5ITywXU0wkkdMzDoUOloN+pR/TOuvhl5NZMiaPtHBrxdgPvxRL0ejgh
	 2F6UGnETCIEyUjqBxBI3WCaaMqG3rWvUf/rHZTr2IvQWAEG7lB+J1DoM2kxPHbdPUwFvn
	 UOCbIxRdPacPT4A7JC48jguqMKAmdoovh3RvAU1WcevKo0UsrL/BHwfk2BbxmY6Ge/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CuSCp603ILAz2EnAZr0MF0iImhyiTaC0VHGsEcQbl9A=;
	b=Fp1gSVIeVUVLHZyFPuskCfEsR5XlQcy0gXYq0TZ0gRhVxykaBPTcAXdxnaFoDrTbSHVZ
	 PZiQOcUEUyuMH2Lrplin/k2yNbT0kdkNzUB3YFWbw2+fPhd3LVi5rCSeM6pW9f7TPZP7L
	 hWWPYauCWFIFQCaWZ4OjK4iijlLn6bLzJIw+AjxJGxjTeAncw6zyG5T3rmLS9Pr244/6q
	 cyCUv2Zxq86u5rwqEJF9nGg5vsPWG2Ibdl4KDGU+8Vu/JLx5bDPl+6TXb71C229LHHhZn
	 CdEub1BL7Xz5/zBm7MePJHqkfD/94jgg8hPKyawn4GhK65rv/5dUncZmpHMhS68slQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wH4QMuBg;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA04606A323
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA04606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wH4QMuBg
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3869f03af6aso12538360eec.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 07:45:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796226312; x=1796831112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CuSCp603ILAz2EnAZr0MF0iImhyiTaC0VHGsEcQbl9A=;
        b=wH4QMuBg/Y8QlSfcNysR8Ms+i0tZyv1tAzMmD1PHnLC+QDqKiWzcca/LmBjjdXpUB1
         K4mEkrX23Tg0PJoVPu9h5UvcMHc1UDuYXN3r/HOqVt1uDwzm9zwc11zu155Rg00o9vZY
         JaIKTLwA0eDRA+6iZ/1mfEOvDyr95DdzzWlKw76VaPzVg/inro08GYwEbS4d4Ztr3tsu
         BfBgKOTOyBkIWJavjZXAC4bqTV77i3jHl+Su3GfoACBRoSSxx+uLPnZgjbXTQK+QS6iD
         6EO8dUtPnU7mPqg8CMjTTS4i6mk8ZiWgk7037GRhwodHQ7WLg5SUMmEqRWplYx9oBTw4
         xyXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226312; x=1796831112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CuSCp603ILAz2EnAZr0MF0iImhyiTaC0VHGsEcQbl9A=;
        b=c5zUw7qQ6D0GL7pCOs6adHPj3KDiegbjFYTUIx1hehj9qa63zRqeFzMACyMTcT+sjx
         4uU7JPSWQ6JbtSsGlNcZ75sNgz+TSiDHujHrlZbkSNz4eZ9zUSqEJ1kJ21XEUz5aurHq
         0NTBuUnoB+lZyUgPRDvSUpOLz/aXcCR2+/XaQaBead/RcPwvRmIti03NWp8B99Lqvd4e
         4IPpVqN82njriL6LaTrCj2hrgLXYbRtm/OeDznyFfNIUUQh+y98jAP0QriHY+qbMG4ga
         5NoNwOmVmqrkrjwV1AvtQqlrQL32F/k64a+3DLEcyQtfUvJU5hDnLJNeJ72Ayyh1hP8W
         U5Cg==
X-Gm-Message-State: APuU4Z+MTq7v9JsZ0LrNcYM3pQMzLhQC8gc1Ii0R9HU3qTAigDl2a+eQ
	lCTjktGiYW0qEL7vdcNbY2AxIdHjaloi3JzFUqiwd2mP8cWN6N7IxXDiQYLY4TnN
X-Gm-Gg: AZFdTZcKvHpiLCMrrzHfWiu6abiYsB1jTOhYztXgoTzpvUpQ886nKJT/D4FEbQQv/no
	Xhu6ox88lqFZ2I3heylt9P3CDyvlXFDfVS/19UJkcWuZzkwxlBNOaZ3+Jeu9dCIyhxFf0EJUkKV
	JZB3/ZdiC5sSdLXe9Hn3Aj1y+hjEzOKWWqcwCQJbgfka7h1oBy+MoVlls8EuYWkpRFXse4KimJF
	EhLUT7arKU0JKSvnDqwJLCET5GP4yt2Hsm/ctJjiSZYrApm9zHYM1hCr2Z9Y6PHoV4tSYqTsx4t
	kxrk6wYER0Bl7SxPbxl9HNA9fGBnIs3fuJRM4E4RE/Xch7oc1tUB8jkp03mlaTgsCmNCVkNZJ0S
	lwNNxL74fFZqClYGdCAeWkgaO7KDqTAL1xl3FV0RbWaF4zFvDmyL2fhN3iVfGxPyTvfhkcVJPku
	W/rcjbiEB36MMxeQj2r37A8Nwy/zoo7dd7cjQghNxroWLJoHumRbXo0iPujZwPXW16AvkujQ+KQ
	TgUU83nXmc8B+q3UNpkjxxkw0F+jxHGWhzHoDri/n8L7iQqYnGYdi2cr3ZjkOr3PnhCk73uN9y+
	99t2hVjp9pTA/sajzLUuqf/XNi49voRsA7uY
X-Received: by 2002:a05:7301:3c0b:b0:386:d466:51f1 with SMTP id 5a478bee46e88-386db4e2b51mr31532652eec.4.1796226311481;
        Wed, 02 Dec 2026 07:45:11 -0800 (PST)
Received: from rigel.home.arpa ([203.206.255.89])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm42946113eec.12.2026.12.02.07.45.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:45:11 -0800 (PST)
From: Kent Gibson <warthog618@gmail.com>
To: stable@vger.kernel.org
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Kent Gibson <warthog618@gmail.com>
Subject: [PATCH 7.3.y] gpiolib: don't overwrite the entire flags field in gpiod_free_commit()
Date: Wed,  2 Dec 2026 23:45:02 +0800
Message-ID: <20261202154502.212029-1-warthog618@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026120233-apron-masculine-33d6@gregkh>
References: <2026120233-apron-masculine-33d6@gregkh>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Use set_mask_bits() to clear all request-related flags in one go
instead of risking racing with concurrent users and overwriting any
changes they could have done between READ_ONCE() and WRITE_ONCE().

Cc: stable@vger.kernel.org
Fixes: 35b545332b80 ("gpio: remove gpio_lock")
Reviewed-by: Kent Gibson <warthog618@gmail.com>
Link: https://patch.msgid.link/20261110-gpio-desc-flags-atomic-v3-4-2f463bce8086@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
(cherry picked from commit 63d7aedf6add8a24415af4c010588f63fa7296ab)
Signed-off-by: Kent Gibson <warthog618@gmail.com>
---
 drivers/gpio/gpiolib.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index a16a787c58cb..7587c4a8844b 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -2687,23 +2687,23 @@ void gpiod_free_commit(struct gpio_desc *desc)
 		if (guard.gc->free)
 			guard.gc->free(guard.gc, gpiod_hwgpio(desc));
 
-		clear_bit(GPIOD_FLAG_ACTIVE_LOW, &flags);
-		clear_bit(GPIOD_FLAG_REQUESTED, &flags);
-		clear_bit(GPIOD_FLAG_OPEN_DRAIN, &flags);
-		clear_bit(GPIOD_FLAG_OPEN_SOURCE, &flags);
-		clear_bit(GPIOD_FLAG_PULL_UP, &flags);
-		clear_bit(GPIOD_FLAG_PULL_DOWN, &flags);
-		clear_bit(GPIOD_FLAG_BIAS_DISABLE, &flags);
-		clear_bit(GPIOD_FLAG_EDGE_RISING, &flags);
-		clear_bit(GPIOD_FLAG_EDGE_FALLING, &flags);
-		clear_bit(GPIOD_FLAG_EVENT_CLOCK_REALTIME, &flags);
-		clear_bit(GPIOD_FLAG_EVENT_CLOCK_HTE, &flags);
-		clear_bit(GPIOD_FLAG_IS_HOGGED, &flags);
 #ifdef CONFIG_OF_DYNAMIC
 		WRITE_ONCE(desc->hog, NULL);
 #endif
 		desc_set_label(desc, NULL);
-		WRITE_ONCE(desc->flags, flags);
+		set_mask_bits(&desc->flags,
+			      BIT(GPIOD_FLAG_ACTIVE_LOW) |
+			      BIT(GPIOD_FLAG_REQUESTED) |
+			      BIT(GPIOD_FLAG_OPEN_DRAIN) |
+			      BIT(GPIOD_FLAG_OPEN_SOURCE) |
+			      BIT(GPIOD_FLAG_PULL_UP) |
+			      BIT(GPIOD_FLAG_PULL_DOWN) |
+			      BIT(GPIOD_FLAG_BIAS_DISABLE) |
+			      BIT(GPIOD_FLAG_EDGE_RISING) |
+			      BIT(GPIOD_FLAG_EDGE_FALLING) |
+			      BIT(GPIOD_FLAG_EVENT_CLOCK_REALTIME) |
+			      BIT(GPIOD_FLAG_EVENT_CLOCK_HTE) |
+			      BIT(GPIOD_FLAG_IS_HOGGED), 0);
 #ifdef CONFIG_GPIO_CDEV
 		WRITE_ONCE(desc->debounce_period_us, 0);
 #endif
-- 
2.56.1

