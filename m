Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090885;
	b=GPjFdpis5ZvV755AzyUlSITOnmIwBkRInAtBmCVCyeJoSh+dDmyvsPdwQBADLVyc8JdS
	 VeinG8j/uDBAi+lDG7BsGslVF/KC1kk2TghIo4Cote8NpI+0Riko818zQ2ZYZ7IN2lcdB
	 yI3j0DMqr8WU4VUo5bev8GC6hd0039nJJQPytGvXZvzJUnuv71d5snJlCkdbyEp0Vnb2v
	 q1XnR7f5Sj4GLK72driH5b/+qSwEOKbYW03h+CCrtdanPghcMl+5IlVri4TVlNp8QfJUI
	 5HUaLPmtWPHXZyHBUbd87mkfP9vMStYmkzy460VEB7JRmafPyDwCS0DHhM8OcxmNZJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qTjiV238kxEJKVkh1uEmQjnO+OMpQlEwsS5XxuOeUJY=;
	b=Sp7qhbzCJOg31VW0uhtXCWGsn9mlmF1ZDEQJ45sSAnIyUgJ+KZo2q6kZN/ccLk+ZyhB0
	 kwVSX+kX9y11VmIgE+zrhcA/U93aM2gWz8eKa5BNLdlOs4MmbHFE/HMz+ttYn0wyLNm8Z
	 q1NZ7TTRjEAwGGE2uM92XXbOA5rpD/cGtIZo0RsCnGwad+0t3mr711ROHkNQsAQNWotzG
	 Rb1vlzjV5AlY9Pb4PsTdzSQ51MyEDSLEwJnZVPHeOafhxXN2PmuOFtWouIL6EjwvWA+g+
	 9KdqaX5xhlIWK5D8B9umpiSa/OH+xpoz+Up3kqElgJ6ZSVPrCQqQoNJAh/+2lSXKFLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPsUXaJL;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB34606A327
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 02:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB34606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPsUXaJL
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so1838752b3a.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090884; x=1796695684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qTjiV238kxEJKVkh1uEmQjnO+OMpQlEwsS5XxuOeUJY=;
        b=EPsUXaJLTZiedNGa2vNwiHUMZaeqT9uQqFdWkfhBy5psVgX1buhm+lvFSFisFGgW8F
         tkmrlsZVlQOhuhnF7KU/eqDGccV+VnYJiQNWbcZIooFH8iDnbJxjdbEoyu6OI3rbxQY6
         R6pSSlSkgRAAtC132DLh+Ztbj6/LzYbD5kmHKcBIr+IVBM+Lzo4ad4o3IYnudLCRxk+6
         LQL0d1lMA92yYLZK8XD6L+MJuq/CljZscMlfAmN+nK6uJyLASyqS7jdsPEACKz56/qSz
         Sy6a+ThsfJiaN+XbZ8ktkoUJIzHYf/9RjZNgtWjtEyDvyqBuaoAAiz3Mnj7UzCGA60i/
         H0AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090884; x=1796695684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qTjiV238kxEJKVkh1uEmQjnO+OMpQlEwsS5XxuOeUJY=;
        b=KGbTvDKIwtswpoC6qg8a8LpwmzHHxpA401NXgbclZ+YQF60MZI+2jh1EYdJirGeAeU
         rAe1M6w3mJZuKYz81gkAfX0wg6b4XC749nKmK6+RsHBJ8GDrXT8aGlmgUXI6ggnEwoNE
         sE+xsOI0KzJ5MKRBKjr0IRfKH7s4mZe/ci2NM3hL4/rMmGlFDmTrSu373B5HBhHqFP02
         QCUkY1t4Jynnw6qDmEshNli+xvWrNUD2A8xDevoiEWIMlZuRjx3hCkb8f3u5S4BnByT/
         +4NxoaKnxOys3GE2Xkbn1xgV/2HoVIQKm86S4Caj71ztMG6MYvHvSH81o2GZJkxQlEWz
         lXjQ==
X-Forwarded-Encrypted: i=1; AL+hErGYQj3OAqCWNj9bXFDTHKHt99P6nUA9tVUjU77Ps11NQp96orvVgGIoxdM7/o5IPDl3qB179Fg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BI8ey7UE/34Wc9v9OnvWBCWB68ieDCmI69247GxJuX1d/UXW8
	y3DzT1w7egevn2h53MAiRwjleNOBmZdDuc4BEzAQGQt6cbhZOVkCbRw2
X-Gm-Gg: AZFdTZfn3/x7Kv87UMaSB1/f0VnikPomI6F47/wtR9OZgpo4W7uwy3C6WiP3vINLSAr
	hxzjUJ3qhdmEFOBNAbXGP1QI1Jn+1YuIQT+HV02Qd1g/LGHFQkXZv+6FXLrFWIJ9yYieuwRaVUJ
	mZIExnrMAk73USEo8OVney8buiwF8MW3CFB5bXRqt82XSFoJSnzRJopP/nP26w8CStuPTAGOQ2q
	KC1/T33ke9hE9Um3mUcplymrBak1d26cSvEBhxsYx8HmF4Tku85BTKV5o8CAqhdsmxQbx3U0xeE
	kGED/1lH+kazHHaHAGidAk9R7nVgo/4WXnwz80Ub9wX+ugx3OJA0JRdbDyl5H+v2hQ3zyDs0AVv
	LVhXLhUPwJXCcCFR2RKegmj1zpqv8+h4E6SRpdYxG8UO9hT084xyox+qGtnO3R1qm0ulNmYSK2y
	NqrafIfMtJALx/Lu2ifcLJLDkCB7aYLV7cvus+N9k33Qab/Rycj1cre0UfbCUkrB1QPZbiBdgB8
	E7kcXsh2TgbugBGh0GYAsihl6y/723VsEIRbWa9U9ATuO2ge0v+xbZgqlRMxBiFVgVIw5OHvvmb
	2FndEQsOdVUeKkIXJHq9e2DJTELraZw6QYYoBdq2gqdxkahOlHK931K1msfQXPV+S5bR8Nct0Ai
	mKKqw2Tze5bxmgyGkQW/fjuB8Qh2y4ndg9evgObEEGYwaWAI588DxNpRj5c8lhlo35jXk1WV5YM
	19+vf2csjAkE8=
X-Received: by 2002:a05:6a21:e58d:b0:3fb:35a3:8bb4 with SMTP id adf61e73a8af0-4014f04c62emr38345286637.74.1796090883820;
        Mon, 30 Nov 2026 18:08:03 -0800 (PST)
Received: from sanjays-pc.govzhome.govindz.co.nz ([139.180.95.49])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea7c38sm19147806a12.2.2026.11.30.18.08.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:08:03 -0800 (PST)
From: Sanjay Govind <sanjay.govind9@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Rosalie Wanders <rosalie@mailbox.org>,
	Sanjay Govind <sanjay.govind9@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] HID: sony: fix battery name clash between RB4 PS5 guitars
Date: Tue,  1 Dec 2026 15:07:05 +1300
Message-ID: <20261201020704.3545243-4-sanjay.govind9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201020704.3545243-2-sanjay.govind9@gmail.com>
References: <20261201020704.3545243-2-sanjay.govind9@gmail.com>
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

Rock Band 4 PS5 guitars register a power supply named after their MAC
address, but the driver never reads a MAC address for them, so every
such guitar registers "sony_controller_battery_00:00:00:00:00:00".

With two of these guitars connected, registering the battery of the
second one fails, and as a battery registration failure aborts
sony_input_configured(), the second guitar is not usable at all:

  sysfs: cannot create duplicate filename '/class/power_supply/sony_controller_battery_00:00:00:00:00:00'
  ...
  sony 0003:3958:5600.0222: Unable to register battery device
  sony 0003:3958:5600.0222: failed to claim input

Allocate a device ID for these guitars, and append it to the battery
name when the MAC address is unknown.

Fixes: e4bdeaef0351 ("HID: sony: add battery status support for Rock Band 4 PS5 guitars")
Cc: stable@vger.kernel.org
Signed-off-by: Sanjay Govind <sanjay.govind9@gmail.com>
---

Notes:
    Tested with a Gibson SG (3651:8600) and a Gibson Kramer (3958:5600),
    both in PS5 mode over USB and connected at the same time. Without this
    patch, the guitar connected second fails to register its battery, with
    the sysfs warning above, and has no input device. With it, both guitars
    are usable and their batteries are registered as
    sony_controller_battery_00:00:00:00:00:00_0 and _1.
    
    Built hid-sony.ko with W=1 against the 7.3.6 headers, no warnings;
    checkpatch clean.
    
    The patch and changelog were written with the help of an AI coding
    assistant (Claude Opus 5.5).

 drivers/hid/hid-sony.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-sony.c b/drivers/hid/hid-sony.c
index 7a25f5acce88..1f1152575ae4 100644
--- a/drivers/hid/hid-sony.c
+++ b/drivers/hid/hid-sony.c
@@ -31,6 +31,7 @@
 
 #include <linux/cleanup.h>
 #include <linux/device.h>
+#include <linux/etherdevice.h>
 #include <linux/hid.h>
 #include <linux/module.h>
 #include <linux/slab.h>
@@ -1906,13 +1907,21 @@ static int sony_battery_get_property(struct power_supply *psy,
 
 static int sony_battery_probe(struct sony_sc *sc, int append_dev_id)
 {
-	const char *battery_str_fmt = append_dev_id ?
-		"sony_controller_battery_%pMR_%i" :
-		"sony_controller_battery_%pMR";
 	struct power_supply_config psy_cfg = { .drv_data = sc, };
 	struct hid_device *hdev = sc->hdev;
+	const char *battery_str_fmt;
 	int ret;
 
+	/*
+	 * Devices without a MAC address, such as Rock Band 4 PS5 guitars,
+	 * would all get the same name, so use the device ID to tell them
+	 * apart.
+	 */
+	if (append_dev_id || is_zero_ether_addr(sc->mac_address))
+		battery_str_fmt = "sony_controller_battery_%pMR_%i";
+	else
+		battery_str_fmt = "sony_controller_battery_%pMR";
+
 	/*
 	 * Set the default battery level to 100% to avoid low battery warnings
 	 * if the battery is polled before the first device report is received.
@@ -2085,10 +2094,10 @@ static int sony_set_device_id(struct sony_sc *sc)
 	int ret;
 
 	/*
-	 * Only Sixaxis controllers get an id.
-	 * All others are set to -1.
+	 * Only Sixaxis controllers, and Rock Band 4 PS5 guitars which need it
+	 * to name their battery, get an id. All others are set to -1.
 	 */
-	if (sc->quirks & SIXAXIS_CONTROLLER) {
+	if (sc->quirks & (SIXAXIS_CONTROLLER | RB4_GUITAR_PS5)) {
 		ret = ida_alloc(&sony_device_id_allocator, GFP_KERNEL);
 		if (ret < 0) {
 			sc->device_id = -1;
-- 
2.56.1

