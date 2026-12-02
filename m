Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225886;
	b=PtTl62ZBicpeL9zJmGwtaIoG1W3/HWXclVACS5XeZnCbnZ/bdXUlqDlLNuq0BfTTnzFS
	 bHgo6STLWVdU4x6BT2tc6IGTRnVAn3NiWUMe68Vit6J6fDNk+njC8YnzA97cUMQ1BjVfS
	 b/8pW9K6OjbnagntvKUMDRzOokCO9mg2IP1exPFAPjjhnvTrsHC16YNPWuxAIEFqg3qQf
	 F2dGNzOFrF0b/KBThaiWSoQ5fhMsXQR3E8x/ZMi3Jl+cV5N+kXRqGeDW+BXasVCkaAQBH
	 KxcdIawaS8StCA0BGOWmfoqkg1G0PlJeHbmncHOJ8LTmus3RC91hZ6RmUmtbObXwB9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2w9a1JTg7jR5PgmV6mHKqRwy09Toqe7iBcislkO32UA=;
	b=JGt268+ZyTgbTfnsuptJTlEIX51EY+SiBPN5ma/4QxKDTlqGlBHXgByqK2BzMWyWW47M
	 jU1lJ8quvDmGpy9KIXG7RTplKA/mt8p7TkfcNqorC29Zh1932/HM3dHKzGxIK3pTDOdcN
	 fL47maAuttjaxu6DONX9YEU+o+dInJcqfVNLfZWrVdPG/eTHhMG/+oDcp/zNwWmUvAJzp
	 0YXyk0b0L3Wj5DdIJ6zGgjTkcYO1XKEShXjrzjpssVGx99iqm5vTM/MufPX61Rkx/EHVn
	 uAozmdkbjCVs4xvlaB08Cs5vHwVAkf6e4hjdu8NEjyuZbU9InPRJ40NlJjnJ47WeKow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slEgHkTa;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3138606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3138606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slEgHkTa
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386ab9ab619so20004426eec.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 07:38:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796225885; x=1796830685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2w9a1JTg7jR5PgmV6mHKqRwy09Toqe7iBcislkO32UA=;
        b=slEgHkTaPSf+gqEbyVeRK2DoOe26yV2cXZLrGHKX+1N+3fTovcyI7vlPIfs9lbYp9K
         CqAH2lx+tpYstm6+OriPLPUwwSiyJnwKntINighWbyRE57K64WbPK4bhLg6OJCrupJIB
         kX0j1F1dVxvawutrQS8rxQ5UYeuS/ulmtYWm/AXod8U8T7/oMj+/ZVh8LANlvkArl5nC
         jquWhhFQdymUGbUP/nsWWYzDG93G6+mMF8eDZ2fLVbxJy+pyws3uaOrgmX6WVgFlD+Zm
         n9NVraLKNcGgapPy/xvAnW5Ts4nZ6vMbZo2SsfW2Y1F+6izc5pWq7Q4vzfm6Ozy1WNIl
         Dopg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225885; x=1796830685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2w9a1JTg7jR5PgmV6mHKqRwy09Toqe7iBcislkO32UA=;
        b=qK8OAZxlWRjxEKYEmjaPBBecJvUrk4LUiE85rnGD3HyUl7OQGL1z/paLzHc70vnwpg
         E9qki45YNuLR0EPDovfgRCGL9Agd01Ms3dwe8DF088nJvOF398hanO55EsWMgOvizL1h
         VmTQO7AJUrYqpbe/w/O9rbd7AqB1AAyh+TtBROYulwtSlupJEQrOlF+7vCDS2+ME3L9w
         BSk++mUUq4Yqg2bn9YRCPDDGkqJNQgj/zBf4GH05ppXoLopDLN2xfiv+dSnCsEfo4PQF
         7y+tO1I81UmkG8ZJ6K5gyjqzh150tNvRSu1CEyktoRkCZvo0CiIvKfenVQqdi5Fm4Hch
         FMJA==
X-Gm-Message-State: APuU4Z/jYX9bW2Jx8z1KRB52ZDUdWoDF5BAtB3x+DiX+ySwu6aZIzc+q
	spp9HeEuWbKSwu47b7d60ibAVA+TYOVO2m2GznivJNjCKvzQMiEzpFi3az7Umz8v
X-Gm-Gg: AZFdTZeo4WcfarTG9SSPSSVVOM3gRxI/PSMETa058F3m7oW0/eoMl3k9y/tJPpudy8T
	QTEtaMHWPluPhCyOYtBBiG6T4CITHZ4kOJEiGcGKVxL7zM0iKO13ARi2NELH/1t7bpw6ywZD9my
	q8F072fPXWqw1FGAJxpD0HRozxG56GlUyYnciAT3PqJSb+dSyVm+k4LFJp7nrhcy9yMj9H/mNQu
	gEr6PPgevY7RWuNp4A6nFLIEvnCwA8HtoPE1+Cko0UDNVMWRu72WSBcFvDjYEeVJd9bzEArmDBy
	EHJcwWY07UpF5Q3pKK2BuCbRBZ3j9k72wLDNvIQOL6ixVhB0PXu9kq/oUTgd1FVUqnNyKjww1fH
	2NgQWXoqCYV9MIZK7BhfEI/B+KjvNN7A5pAWGJqyZ7L0CeGZQq1UX6XL0J3gh3wfGYbbEypGh9a
	CCOZkGVwUdgVfkywq4iUiOPxcAFImhz+uXD7fTR6L//KcKxVaroNFWNwqd30Niv8P9Eahccilgk
	M7PNdibAXxB7NBgNvpJ2eXKdePrte1PgoAMWfSXGtEujzua1YCgI8M9nCMAW8HeG4u0Xi4tmS1o
	9r+QYaWnZASr1zcu61uRndw0DbyOth8lDLwmFxV7yi9ezc5W/ur9fH02Bg==
X-Received: by 2002:a05:7301:6e9a:b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-3857025f802mr41156387eec.24.1796225884675;
        Wed, 02 Dec 2026 07:38:04 -0800 (PST)
Received: from rigel.home.arpa ([203.206.255.89])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm148051154eec.10.2026.12.02.07.38.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:38:04 -0800 (PST)
From: Kent Gibson <warthog618@gmail.com>
To: stable@vger.kernel.org
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Kent Gibson <warthog618@gmail.com>
Subject: [PATCH 6.18.y] gpiolib: don't overwrite the entire flags field in gpiod_free_commit()
Date: Wed,  2 Dec 2026 23:37:53 +0800
Message-ID: <20261202153753.173435-1-warthog618@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026120234-vividness-simplify-5093@gregkh>
References: <2026120234-vividness-simplify-5093@gregkh>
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
index a41219961778..2cfa161159d7 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -2510,23 +2510,23 @@ static void gpiod_free_commit(struct gpio_desc *desc)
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

