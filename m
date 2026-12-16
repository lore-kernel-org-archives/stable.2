Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442555;
	b=eKOYsVDBaF2146iD9Nwca3UxP6HPNKHO2hzpdUhbMtA039DS2a6a+gSfJligv6m9xYM+
	 EoiMImZO4PSUh5p8RIdmoPKd+kZdGjJnjAnmsKSo+HM0ysOqeKzeiRa6FczPUj+Z7jgfh
	 FMzt4K89Mna8WApb9aEBBgAAjsvKDYFWIjxj+iJNWlF2TTsl7yn6mMwIrY7L25mTEXuYI
	 McWBiLMUYUl5Pkd/qjLAXKZyJaOWKMVWrANgWKocyZyRexO0MZRAsUVegRUaKEsNKpVJf
	 Sgtc7C0nXex3wLcPpJk+zTP9ztpA001beSt6fuADhc1UVw2sk5RYbeZGXmIapFsOxxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ULLoLX4qPh/1U5mfWpf1w2pmVePI/kn2ce6vNrJZ5XI=;
	b=fndZlr6ESEPUADAHiLq5H4JWmB8/MUlc08NSZnxMPbc1kaLH9FodYjzZAWqxt6Xt7mR+
	 PllEr/qxzDbOOeT0oT4ow89JTvaMd449jTSH7CsogHCfAbWc/kzwW3iC+yUORUgMDYoId
	 pRP6D82JEOfatjWy/3/OLDnFtVvIvnIgFwUP2VYpct4Ln7cigaXkst+D/xk9ihe958tA3
	 /wpMK6s8sAYGy/1qAaSoVA8Bs5tm3lEpe9EpRyvIcvO4c46w7O3N1w860JFRDjTXi0w9v
	 1C2+PA64VXJqoKadzO359jjjQqLNz0DeIXiX72S/xxT9OQ+H6y8mduY1304ZgswNvXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwHimi2P;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640A9606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 640A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwHimi2P
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c567956a12fso155691066b.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442554; x=1798047354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ULLoLX4qPh/1U5mfWpf1w2pmVePI/kn2ce6vNrJZ5XI=;
        b=rwHimi2PZRf1hmfZD2bGlqHSQtUFkN+SLe82zdVeAfedn1DAYIqYypvbJvI1HLGxbm
         ZYtAgAahU0QoEKMVx2EnIIHrTPs9T5wt4C+XT21EWz+JNwlPTEXb5U6euRH5tt47QExG
         3rozYR1WjTYvSV/LX+9Je17wdAAGZLYd4avGzoRbISuwQuCCc+cp3q12DArxWZL+Tw0v
         LIrBiUlNhDSq79+XLOq9K0QHvDJ9OiBQ8X4RsgjSYVCRRpaBDXpmeiiCHXQT3xqekJfT
         uvFw8NBUbQhVBtaKNSz/zHprOQfyt/Ld0zjaoS2f9dj4nJxG8OT4qYxHQvWDOl+HSN0Q
         yFzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442554; x=1798047354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ULLoLX4qPh/1U5mfWpf1w2pmVePI/kn2ce6vNrJZ5XI=;
        b=bhQi6z3SliFEPQUhbzWNE5S3kwvUQ6T/eh5axjXPA5WY5vGYg2Tmd8HCHKesStzpUS
         6kQfpgfPiDZxpPrYSw3pxerQB4hTV3BUxNzMP22S0h96+DOFxpv1v7ksIaSWBaiHtjWQ
         PeCyFZZ1sQTBSQRhAfdmkp6d/sRo/EP3MsNXv9JP1k8JUAirOMMjF25iSrqfHg384JnK
         Y/ull3NaQhaWjBMgh1DaDp5F6QrfLjebpGigKzs53uJ1sG1AgCcaGtwL0uF0wSIJHUet
         nbXBWSmAenHQH2qipBKGgzLCcz2yLqZmFe5q+rstyaTG3F1j4W7cEy8vvRb83Xs8hmey
         S/qw==
X-Gm-Message-State: AB4q+uG9FID0ctFDcXH9oTpMeOKIHoY6hqzNiKr52ccOcIAgxyOGc7xn
	maHM6Xn1mdNbeAuqpVH47H1OZHtsJzu0qZqleoRZ25fVjvRHfUHpXAh06Lw1yIcEWpc=
X-Gm-Gg: AZFdTZd0K4uL4cMWtYX2TuvCV0HL/JyfwuU376f8LGkf4t9JRk1MlSF5c34QhCI3Tcw
	LK5dT0jWvoCai03FIDqluxFo0aQTC45mUYAtFDMq+3x/GrVKJ51bQ5YyWMD9KSRDsU5QUn0C1nu
	a81IyXag3dSViEiwZoJugBIbT+FOG4fZxqn6ocyk7aVKiKF52Z3bt8rnPpkFMbv4TObRX5BfvJJ
	43BRPSfCkQv9V3TJfM90b10j7CmQkSLsXqwLUb/2W4x+w69kYWWJlv7kU1CKIv15VJ+HbVUhAVg
	7qY6jEAxSizEop6zzlLv586uEAjAc1QDnd2yn75LnG4/BvMq0V7fNSZb1YT+cH0BSihnb1WEvSW
	08OzTX1VqS8R3rL6yg5lb6LWm93yEMqlOYOtX/6ms6qbRgayYZd43PtMXln8GWwbCC4vIbVNICJ
	xNtBy11beSQgnOGHl7yJSuGUr9Oupo8hOBTFGq9BDaTuKMYeCta+dHD3uS/n6ETYlTDBoxeKr0+
	fooACsYsloTUlKrEmyIfMGSCEnfGK9gX3cQ3SSFDcrAjHXfFh+cbM03y0MbFY8lL11gwx6IZ2W/
	PRM1U1A7IvO51Z7gGAqUIg9ubteKITUPzboOKkMBDShoHbx/4TTXtIlDpsRf+i2iI9MhvOD1bM2
	TUWzNLJSR/FcpifknLKkRfFvCCFQ8TqFuhon8wQXLdE8TOs+RBu2eIomAFTSGajcaQQ==
X-Received: by 2002:a17:907:3e1f:b0:c56:6a18:1f40 with SMTP id a640c23a62f3a-c5675000d44mr237605966b.17.1797442553344;
        Wed, 16 Dec 2026 09:35:53 -0800 (PST)
Received: from pooyan (78-82-127-150.customers.ownit.se. [78.82.127.150])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecefe1sm99824766b.54.2026.12.16.09.35.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:35:53 -0800 (PST)
From: Pooyan Azad <pooyan.azadparvar@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	dmitry.torokhov@gmail.com,
	meatuni001@gmail.com
Subject: [PATCH 6.1.y] Input: raydium_i2c_ts - validate report parameters
Date: Wed, 16 Dec 2026 18:35:28 +0100
Message-ID: <20261216173528.29900-1-pooyan.azadparvar@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121609-robin-squid-9403@gregkh>
References: <2026121609-robin-squid-9403@gregkh>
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

[ Upstream commit 47d15cbc6b0d602f237108e415f15e57640fb7c7 ]

The controller supplies packet and per-contact sizes used to allocate and
parse touch reports. The driver trusts these values without validation.

A packet size smaller than the two-byte checksum makes report_size wrap,
allowing the IRQ handler to read beyond the report buffer. A zero or
undersized contact size can cause a divide by zero or make the contact
parser read beyond a record.

Validate both sizes before publishing them, and reject reports that
describe more contacts than the input device has slots. Return main
firmware query errors from initialization as well; otherwise rejecting
invalid parameters would not stop probe or firmware update.

Fixes: 48a2b783483b ("Input: add Raydium I2C touchscreen driver")
Cc: stable@vger.kernel.org
Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
Signed-off-by: Pooyan Azad <pooyan.azadparvar@gmail.com>
Link: https://patch.msgid.link/26ac42dd18a98c4928cbe7f6b6adb4b396be4c8e.1790612085.git.pooyan.azadparvar@gmail.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
[ Adjust the include context for 6.1.y, where the driver lacks
  <linux/pm_wakeirq.h>. ]
Signed-off-by: Pooyan Azad <pooyan.azadparvar@gmail.com>
---
 drivers/input/touchscreen/raydium_i2c_ts.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/input/touchscreen/raydium_i2c_ts.c b/drivers/input/touchscreen/raydium_i2c_ts.c
index 3d9c5758d8a4..686e265af43f 100644
--- a/drivers/input/touchscreen/raydium_i2c_ts.c
+++ b/drivers/input/touchscreen/raydium_i2c_ts.c
@@ -21,6 +21,7 @@
 #include <linux/interrupt.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/overflow.h>
 #include <linux/regulator/consumer.h>
 #include <linux/slab.h>
 #include <asm/unaligned.h>
@@ -63,6 +64,7 @@
 #define RM_CONTACT_PRESSURE_POS	5
 #define RM_CONTACT_WIDTH_X_POS	6
 #define RM_CONTACT_WIDTH_Y_POS	7
+#define RM_MIN_CONTACT_SIZE	(RM_CONTACT_WIDTH_Y_POS + 1)
 
 /* Bootloader relative info */
 #define RM_BL_WRT_CMD_SIZE	3	/* bl flash wrt cmd size */
@@ -336,6 +338,7 @@ static int raydium_i2c_query_ts_info(struct raydium_data *ts)
 	struct i2c_client *client = ts->client;
 	struct raydium_data_info data_info;
 	__le32 query_bank_addr;
+	u8 report_size;
 
 	int error, retry_cnt;
 
@@ -345,6 +348,17 @@ static int raydium_i2c_query_ts_info(struct raydium_data *ts)
 		if (error)
 			continue;
 
+		if (check_sub_overflow(data_info.pkg_size, RM_PACKET_CRC_SIZE,
+				       &report_size) ||
+		    data_info.tp_info_size < RM_MIN_CONTACT_SIZE ||
+		    data_info.tp_info_size > report_size ||
+		    report_size / data_info.tp_info_size > RM_MAX_TOUCH_NUM) {
+			dev_err(&client->dev,
+				"invalid report sizes: packet=%u contact=%u\n",
+				data_info.pkg_size, data_info.tp_info_size);
+			return -EINVAL;
+		}
+
 		/*
 		 * Warn user if we already allocated memory for reports and
 		 * then the size changed (due to firmware update?) and keep
@@ -356,7 +370,7 @@ static int raydium_i2c_query_ts_info(struct raydium_data *ts)
 				 ts->pkg_size, data_info.pkg_size);
 		} else {
 			ts->pkg_size = data_info.pkg_size;
-			ts->report_size = ts->pkg_size - RM_PACKET_CRC_SIZE;
+			ts->report_size = report_size;
 		}
 
 		ts->contact_size = data_info.tp_info_size;
@@ -432,7 +446,7 @@ static int raydium_i2c_initialize(struct raydium_data *ts)
 	if (ts->boot_mode == RAYDIUM_TS_BLDR)
 		raydium_i2c_query_ts_bootloader_info(ts);
 	else
-		raydium_i2c_query_ts_info(ts);
+		error = raydium_i2c_query_ts_info(ts);
 
 	return error;
 }

base-commit: 69b5e7ce35d05db6f1ce2d86e6aa3251eef12e96
-- 
2.53.0

