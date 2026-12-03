Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316306;
	b=j+fBwR0sVqGAOhUG9FCP6zCIlB3Lz5HCX6yosDSx2WQbR6rXWi4C9SzpgRpZyLYQJtMn
	 HnZFzV8T8JhFwlizZcKFacifni3o8rARE+ZIhr1emmbwx3OiT14OzSwmMjliby/yQ+6IC
	 YRSJ7Iiy3AcZZCePLLZ9XGxlGq3GH4AiQlk3wSE1cAlRUl67xas7FImJA/jYZGKmyhBMl
	 gvZ33fYdyAlhbvulUFF92w7tUrxegFVFCi+SPJJBVmmiKEKKMFJf4RpAnFQ/G5BHxjr1y
	 cWcti5IDhvNwheFHw7bsfbszv/lNjhT6W446VNNiS3GZbWFVwd1LtHxm6oZeOMNGoJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i0lASSWh+k4U18y98zNpSXMicgVvIxHaPdLXlyzocZc=;
	b=yB81aDcw/H+AZDVoQHP1dfA0gPBsAJ6FJui8lDWaLi3UQUqhYG4WXxsc5dj842Uxv+pa
	 vapoLrBT6Z+axoT9WKYKappG0HWFBPAgFPcEj+PmRJPzvByHgMy7uppxYQKlrUUO3NxpC
	 +72mssU9NMdsgLnuTv72Hub7j8q4B3SeeXcZlr88d1QqKM7j0r5xsWe4VqiysJYV98UWz
	 fgupG+TjF58eFXNYSvRyIzfhtsrnri3QTiUZr/4Qol9uXByTIYmYZX3c3BU5chE3xDMFR
	 rOgU5BuBAXcQmBlOcdBbd+4VGAy5kKcSuyNtdtZxcR2D5r7CcaK9vMysrdNVhy0Kiow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnxvhPfi;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07961606A32F
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 16:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07961606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnxvhPfi
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38692f62b22so512413eec.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 08:45:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316305; x=1796921105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i0lASSWh+k4U18y98zNpSXMicgVvIxHaPdLXlyzocZc=;
        b=tnxvhPfiGRhXuzkJaTTP69zhI7+Zv5H1xQ/sr4FVMjXfroX4ETDgW+Cb0QQBnCYcSN
         Px4wzzWumUb7qA8bX5TFtVpoqjxOl4ndd3qQqLr+fHxOq8n6NAe0V/f1/5A1DdG3Z2Mg
         BncWl3PKdd6WgNIJeoilJ2p+rkBFAg3rYNrDlBt0eLbhoFlWbtSM4R3wjpBvc7arw5vw
         u9SbnoaECFbScdxf8x2oMcxpePUXWOjoiRWZuyzMh6N4RzoWNprJU/UhpBIjn25+QcCC
         ETfdRwWm2CPw0tQMzMwv8Hd1TMLws9G/bjk7sxJ///vUuG8gEBY10nuaGyXpmYCDS4nV
         gR9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316305; x=1796921105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i0lASSWh+k4U18y98zNpSXMicgVvIxHaPdLXlyzocZc=;
        b=maXeNLzAjZqRKhDnN15e4qkjnc2zFtYWAIzdRtx7Rg1QnJUYzjKIDJ+rWlj/EBL8vy
         dhJdRfinQ6p4nJWvWw53hN4RlneNlB02Toe4yQd6cT4PJfKaO8w4mE+IwtNwnd71saXm
         Bf6gmZ/Y2knFz/NcW3oTZHAgR4cfuyl+XM9DvWdbV56TfC4wBAIaWpBFrq7Mb0B8VkaU
         LwvcmW6m/I3lw9An8fbQmFrOWUjgUcDdWWDM+aF+/S5I4MFfmfzDHpdTgath5j1uP7Mx
         3M5QToneeKhUK9MjDfuJcYz72Vgnzz4Ea1l3r9wmr5SkVm8/OpkONZ7h5aciYUmoa1Eh
         j0Ew==
X-Forwarded-Encrypted: i=1; AL+hErEqFcMj7Ni8qlPKHOXEprUimBkouwxqYqOt53fnD4bR1fbYAB8KFYrhH2/rDGhzuLeZb4/0GFs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XWpfmbqEipkmb0LowNhilDSveHoaU+AQNo94GM3xft5F7qlrU
	/JE+WWhlwbE6UtHWgQ/gYHv3NXqhs+3tnIDFX/7Sbwd/pM974b/Fy+FO
X-Gm-Gg: AZFdTZeWDXZlxfzsf5i8ZRtnSl2jhd8DulPe3mqKx+3aBjaA3zP+8H5U4HrUuMfvLAp
	ANxQ+Bc986ePuQg8qkacQ0zhtKr+dOYwv4uTmHom8U8dK+tGDfJKlObh9k9U2B676phflJNPFQU
	THGZAJoh/DZks0O9v/CDwiEKQcO6heIXNblYmle2fbpRCbZe2KPgy125nTmYx33WHL0C1ysG72Q
	Ju3uhHMQ1df+t9Fv4UxqEvqGygylnS1Y0Vm0fWZPVMP25a38dkv0cH3tHggnJlgSlBLyCmSX1ln
	N/ctSa6UWl/3bqE2kQ+76SVeNYKlZD+DHrunfW4hDvrEDOib0p/mM+9KvH/dl7Wdmx8k6Mfrj/1
	HEfMx8IMbgT413PofVZr7KO5K5eW/KyE2hN/BdDhIFLj+es/f7NQiIqACS2TOC9nqQ83/EKNn3n
	aIvtpBldbbYYwyMvQkxH3xnNGrrYt5MJdCViSbPAbBLhoCZI2mNrvdXaOw+lNCUnUs9TlIY5Cxj
	quK6AC/3+ffp6fEv6TiWrmdPy5Jxm7MRfSr3T/xAIcl49qK7o/x8xgMU0minrmx6dyr0POOEm4Y
	G5g9IzIjJjDEtbFU8lbh5+wm6Oly5Z01eGAKEX7JkuvxxIO58xLr/XsD+K0gB2nQ2WP/KdWur9G
	6Rc0A+UaGKVmTevufQWu9wlA1hHvYywLvYt3ofuPqakzxP5jF/R54SMkXNICI
X-Received: by 2002:a05:693c:8957:10b0:386:b089:3520 with SMTP id 5a478bee46e88-386b0893ad4mr35157786eec.19.1796316304958;
        Thu, 03 Dec 2026 08:45:04 -0800 (PST)
Received: from 0.0.4.7.1.0.4.2.ip6.arpa ([2401:7400:c804:b668:b272:9904:c32b:2ee5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm143482891eec.26.2026.12.03.08.45.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:45:04 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Maxim Levitsky <maximlevitsky@gmail.com>,
	Alex Dubov <oakad@yahoo.com>,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>,
	stable@vger.kernel.org,
	Thomas Fourier <fourier.thomas@gmail.com>,
	Maoyi Xie <maoyixie.tju@gmail.com>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: [PATCH v2 1/2] memstick: ms_block: keep the power off during a full msb_reset()
Date: Fri,  4 Dec 2026 00:42:27 +0800
Message-ID: <20261203164240.31581-2-hjf3108@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203164240.31581-1-hjf3108@gmail.com>
References: <20261203164240.31581-1-hjf3108@gmail.com>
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

Keep the power off for long enough so that the card properly
power cycles.

mspro_block already waits 10 ms when it power cycles the card to fall
back to serial mode. Move that delay to a define in memstick.h and use
it in both drivers.

Fixes: 0ab30494bc4f ("memstick: add support for legacy memorysticks")
Cc: stable@vger.kernel.org
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/memstick/core/ms_block.c    | 3 +++
 drivers/memstick/core/mspro_block.c | 2 +-
 include/linux/memstick.h            | 2 ++
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/memstick/core/ms_block.c b/drivers/memstick/core/ms_block.c
index 151dffb636c1e..d3cae3a40dca2 100644
--- a/drivers/memstick/core/ms_block.c
+++ b/drivers/memstick/core/ms_block.c
@@ -740,6 +740,9 @@ static int msb_reset(struct msb_data *msb, bool full)
 
 		msb_invalidate_reg_window(msb);
 
+		/* Allow enough time for the card to fully power off */
+		msleep(MEMSTICK_POWER_OFF_DELAY_MS);
+
 		error = host->set_param(host,
 					MEMSTICK_POWER, MEMSTICK_POWER_ON);
 		if (error)
diff --git a/drivers/memstick/core/mspro_block.c b/drivers/memstick/core/mspro_block.c
index 215f4c3759c41..7da1ca4c2268f 100644
--- a/drivers/memstick/core/mspro_block.c
+++ b/drivers/memstick/core/mspro_block.c
@@ -867,7 +867,7 @@ static int mspro_block_switch_interface(struct memstick_dev *card)
 		       dev_name(&card->dev));
 		msb->system = MEMSTICK_SYS_SERIAL;
 		host->set_param(host, MEMSTICK_POWER, MEMSTICK_POWER_OFF);
-		msleep(10);
+		msleep(MEMSTICK_POWER_OFF_DELAY_MS);
 		host->set_param(host, MEMSTICK_POWER, MEMSTICK_POWER_ON);
 		host->set_param(host, MEMSTICK_INTERFACE, MEMSTICK_SERIAL);
 
diff --git a/include/linux/memstick.h b/include/linux/memstick.h
index 107bdcbedf794..cec27e2372758 100644
--- a/include/linux/memstick.h
+++ b/include/linux/memstick.h
@@ -202,6 +202,8 @@ enum memstick_param { MEMSTICK_POWER = 1, MEMSTICK_INTERFACE };
 #define MEMSTICK_POWER_OFF 0
 #define MEMSTICK_POWER_ON  1
 
+#define MEMSTICK_POWER_OFF_DELAY_MS 10
+
 #define MEMSTICK_SERIAL   0
 #define MEMSTICK_PAR4     1
 #define MEMSTICK_PAR8     2
-- 
2.56.1

