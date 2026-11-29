Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795967235;
	b=RxIzbBtltrDCjjm8B7ZDlS6wxA1W39KNbAIeY5o7PH5c/5PCdgVHKH1OW3sY57kf25rD
	 fy45MumIAOm4pb1OI5ZUPlZrKIo6BYG2JAlsjt//pQAVWR7Imp7P1+BFfafHEtdbVu8u4
	 gcFr5Nphw7OIxdpZ72e4ocUWeEDhDkEA63dR/x+XHUsnDbluNmWgxPmtOPUPUN+AXetHI
	 YRiD4DGfT3rRhRPiDm+8rAUb/Ew8dDghl6QXdO0h+OPSEncRPDzwws+JT02ljR8YX1dzK
	 RmYwW35F2PHG6GmPrvQDb1sJo8P6xGut1c4X/nGLYWnO9j/GyX6XvKrVZKCd+k3zLag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795967235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r+Y5gcSJT751xumyNaFt+MAGHV1+NY5NBYzUzo2nkmA=;
	b=487MICOfAjhhyey7TsP5WUYYhtFYK+25BIuC53z8ykcHIqsbT7ZkXWW7lZPrDsgsZ1Vd
	 MJzj8/rFPOpOs+wE5URhRP2S+Ug3RKUAqe7fL+ZLgE5yLHTlBunPuYu8g4rzfYoBOPINZ
	 eIR7FKQLVB0TNWPZUQ0KeoEf3osKOf/Sy2wa2ueBaO3nMP9Nx/gZ030Ksy8rD2/L6+n6W
	 uDYXgXoGe64YBsuSOOBUgx4BbVcN3MOWbQaCLYPM3hYq8XLRtjC2cxCh+tLRBdVKUqUlh
	 KmHUUBdcQfUjiNWW60vsG8IeYNe8o+jI26PF3l0bV9XxpspBodxBwiVYsczr0c6vGcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dFGZLndu;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB920606A327
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 15:47:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB920606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dFGZLndu
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so87499295e9.1
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 07:47:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795967233; x=1796572033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r+Y5gcSJT751xumyNaFt+MAGHV1+NY5NBYzUzo2nkmA=;
        b=dFGZLndueIbQ4v9P7Bj2aGYB/CVZucQManSSv4JJyRf/srNkTmZxEYQDBA7clAh7QU
         JidPfJmnzaYfguJWFQxES5jnxVUWdAFXvAiCQvLSyylW4OsTlIxZBm1Piq9DxzA1Oi0b
         rkyTWq8Kbklqrf9fppsc2vnsWOVZUkUSVB6xvpPmoRAfHLiRxqRNRrF6YjSrS5IWraua
         DiaVly30ByopkT42SNkDl8MqvBrRWdFu+XIs+7/p6V/ocgmc4LwTXSXW1MgrzfW0etXX
         BirQOgXrhc95nH3uySzoa9+J4+jGdLIsvzjRBI0Lk/tnQvyg+Vybv/VKyK4np3LQrEVB
         KsUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795967233; x=1796572033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r+Y5gcSJT751xumyNaFt+MAGHV1+NY5NBYzUzo2nkmA=;
        b=yGJpvz4aKvKkhYkiw65QD6puOvxJ88RBrGQzjtad0SrIDvyd5ONouf0NemtstO0RSz
         WESFyVnYnG50KBezJ9qIyu7ccS0HjD+98Dz4burTxfIWc2xeDPvZJj7h/SQUiqv5wtBE
         v1ZWMNty9p2567bQe551SxMBiGofjy+DOonqqpYavGSqH02kkV1r4+XXZmi8lHlVem1u
         wUhDAyn3A4Yg1TXkZpEYhCYt/wUiU0+pMvLfrFr8eFUjaKPtGMLUKhozfOQ/BlWcTa15
         F4iQZrNMqrf6k+EIVsWjf1nwmkfKQ/xm3URQbhQmhkAUlBAqyF9XBcADjEGaFTmqBGkp
         CxTw==
X-Forwarded-Encrypted: i=1; AL+hErHwEANyMuKSfjAfpYdP3ePVwW8XrvUuYv3V/UyASIB29Z/XQYcPx0nCOKHO9CMNkBmVdAm9OZM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MYx/ehrdDgKX/37NqbonNsp9BGnYfXaOHywNh8GHy3WNGXxkB
	72DcxHP7GzlRoDRDh5FHj3zoOB/IpAwS9eXXU5P/WDg+RkKbtq8AUxS0
X-Gm-Gg: AZFdTZcwLj+zYg+acTzEW8BkhY8Os6VZ3JgWeRW9EiPBhUUd3vcjyo7IaBvW6fdK+GT
	DRV5PGw40UICu+vIA/Eszcs6eBU2J8gbF7WpvwlpfVaLWbOOo7JL2tczgzq4Z+STXh6wkult4hY
	AiDws3vpFHobH9iOanA0Jr7RfOZlkypbhajoh3+BcVn/+BlOgi8yINfzGwEoPPibplihgFEGnf9
	mpiZkL1OiKG6EInRIF7QCh+eNqDC/Fe7DosAK0emFhHwLo6lYgPJzq2dRsLLS3BTghSOz+MsuiR
	9DUg/lI45CEfAcZ2jtZ+H3y6tLZz36XSbwA5T+OWTpiXrI85+kZtc6U9dz1ifV2OIPk9y36BeE9
	J4YWC6ifrTrYGwS2gFmjvTYWaMFZ6WTCHVU860iIkBl4lB2Y+VOs8i89i70qLTrla39CvgYwLdR
	xZXCgUrNXn/cXxhK3ybNhcW3yC3ezDCWx7WE7LDxpKhH2iZxHV3I1vibVQBcEUQ9y9+IpJVbx7W
	woiHFhy770iX06i1GYHhlwQnvY6NUe+0iLHNrE6wP6ztmptrJ7P9IGt3S1wS3crgxzoJ9T6bdnQ
	aLQCvOgh7rNj40A7JerhGySrSK4mI4S6jxxGnSZmiXXIG3Zwvz0ZVAAkDZ8Tmg7BCm3bUxErkz+
	5cTXEFjh/kW8LoaYtJmq6CQbAgl4nr4K+EJcxIjg7ZAUPyK5mc25aqqmzwwCMxUznF+s5CPqBP8
	YSQsfGaQiIcMm4M9OsiisCH1l1HzlyzUdcNuYXC6+jMM+x56Aw6detuL9ALnMVWvc4YAJ+XyRf8
	Q==
X-Received: by 2002:a05:600c:4e0d:b0:4a5:e6fd:65e5 with SMTP id 5b1f17b1804b1-4bb88922a67mr588297055e9.31.1795967232983;
        Sun, 29 Nov 2026 07:47:12 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8526cbd0sm1161558905e9.0.2026.11.29.07.47.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 07:47:12 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH ath-next 1/3] wifi: ath6kl: use little-endian BMI command fields
Date: Sun, 29 Nov 2026 16:47:08 +0100
Message-ID: <20261129154710.86640-2-pepe.schlehofer@gmail.com>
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

BMI command fields are little-endian, but ath6kl copies u32 values in
host byte order. This makes BMI commands fail on big-endian hosts, and
the first one, BMI_GET_TARGET_INFO, times out.

Use put_unaligned_le32() and cpu_to_le32() for the request fields and
get_unaligned_le32() for the 32-bit replies of BMI_EXECUTE and
BMI_READ_SOC_REGISTER. Memory payloads stay as they are. Also decode
the target info fields in the log messages with le32_to_cpu().

Fixes: bdcd81707973 ("Add ath6kl cleaned up driver")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Tested on a big-endian QCA9563 with an AR6006 hw1.1 USB device, using
local AR6006 support patches. Target info, register accesses, memory
writes and the LZ upload work, and the firmware boots. This chip does
not use BMI_EXECUTE or BMI_SET_APP_START.

 drivers/net/wireless/ath/ath6kl/bmi.c | 55 ++++++++++++++-------------
 1 file changed, 29 insertions(+), 26 deletions(-)

diff --git a/drivers/net/wireless/ath/ath6kl/bmi.c b/drivers/net/wireless/ath/ath6kl/bmi.c
index 5a9e93fd1..771cd7270 100644
--- a/drivers/net/wireless/ath/ath6kl/bmi.c
+++ b/drivers/net/wireless/ath/ath6kl/bmi.c
@@ -15,6 +15,8 @@
  * OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
  */
 
+#include <linux/unaligned.h>
+
 #include "core.h"
 #include "hif-ops.h"
 #include "target.h"
@@ -23,7 +25,7 @@
 int ath6kl_bmi_done(struct ath6kl *ar)
 {
 	int ret;
-	u32 cid = BMI_DONE;
+	__le32 cid = cpu_to_le32(BMI_DONE);
 
 	if (ar->bmi.done_sent) {
 		ath6kl_dbg(ATH6KL_DBG_BMI, "bmi done skipped\n");
@@ -46,13 +48,14 @@ int ath6kl_bmi_get_target_info(struct ath6kl *ar,
 {
 	int ret;
 	u32 cid = BMI_GET_TARGET_INFO;
+	__le32 cmd = cpu_to_le32(cid);
 
 	if (ar->bmi.done_sent) {
 		ath6kl_err("bmi done sent already, cmd %d disallowed\n", cid);
 		return -EACCES;
 	}
 
-	ret = ath6kl_hif_bmi_write(ar, (u8 *)&cid, sizeof(cid));
+	ret = ath6kl_hif_bmi_write(ar, (u8 *)&cmd, sizeof(cmd));
 	if (ret) {
 		ath6kl_err("Unable to send get target info: %d\n", ret);
 		return ret;
@@ -102,13 +105,13 @@ int ath6kl_bmi_get_target_info(struct ath6kl *ar,
 
 		if (ret) {
 			ath6kl_err("Unable to read target info (%d bytes): %d\n",
-				   targ_info->byte_count, ret);
+				   le32_to_cpu(targ_info->byte_count), ret);
 			return ret;
 		}
 	}
 
 	ath6kl_dbg(ATH6KL_DBG_BMI, "target info (ver: 0x%x type: 0x%x)\n",
-		   targ_info->version, targ_info->type);
+		   le32_to_cpu(targ_info->version), le32_to_cpu(targ_info->type));
 
 	return 0;
 }
@@ -143,11 +146,11 @@ int ath6kl_bmi_read(struct ath6kl *ar, u32 addr, u8 *buf, u32 len)
 		rx_len = (len_remain < ar->bmi.max_data_size) ?
 					len_remain : ar->bmi.max_data_size;
 		offset = 0;
-		memcpy(&(ar->bmi.cmd_buf[offset]), &cid, sizeof(cid));
+		put_unaligned_le32(cid, &ar->bmi.cmd_buf[offset]);
 		offset += sizeof(cid);
-		memcpy(&(ar->bmi.cmd_buf[offset]), &addr, sizeof(addr));
+		put_unaligned_le32(addr, &ar->bmi.cmd_buf[offset]);
 		offset += sizeof(addr);
-		memcpy(&(ar->bmi.cmd_buf[offset]), &rx_len, sizeof(rx_len));
+		put_unaligned_le32(rx_len, &ar->bmi.cmd_buf[offset]);
 		offset += sizeof(len);
 
 		ret = ath6kl_hif_bmi_write(ar, ar->bmi.cmd_buf, offset);
@@ -215,11 +218,11 @@ int ath6kl_bmi_write(struct ath6kl *ar, u32 addr, u8 *buf, u32 len)
 		}
 
 		offset = 0;
-		memcpy(&(ar->bmi.cmd_buf[offset]), &cid, sizeof(cid));
+		put_unaligned_le32(cid, &ar->bmi.cmd_buf[offset]);
 		offset += sizeof(cid);
-		memcpy(&(ar->bmi.cmd_buf[offset]), &addr, sizeof(addr));
+		put_unaligned_le32(addr, &ar->bmi.cmd_buf[offset]);
 		offset += sizeof(addr);
-		memcpy(&(ar->bmi.cmd_buf[offset]), &tx_len, sizeof(tx_len));
+		put_unaligned_le32(tx_len, &ar->bmi.cmd_buf[offset]);
 		offset += sizeof(tx_len);
 		memcpy(&(ar->bmi.cmd_buf[offset]), src, tx_len);
 		offset += tx_len;
@@ -259,11 +262,11 @@ int ath6kl_bmi_execute(struct ath6kl *ar, u32 addr, u32 *param)
 		   addr, *param);
 
 	offset = 0;
-	memcpy(&(ar->bmi.cmd_buf[offset]), &cid, sizeof(cid));
+	put_unaligned_le32(cid, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(cid);
-	memcpy(&(ar->bmi.cmd_buf[offset]), &addr, sizeof(addr));
+	put_unaligned_le32(addr, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(addr);
-	memcpy(&(ar->bmi.cmd_buf[offset]), param, sizeof(*param));
+	put_unaligned_le32(*param, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(*param);
 
 	ret = ath6kl_hif_bmi_write(ar, ar->bmi.cmd_buf, offset);
@@ -278,7 +281,7 @@ int ath6kl_bmi_execute(struct ath6kl *ar, u32 addr, u32 *param)
 		return ret;
 	}
 
-	memcpy(param, ar->bmi.cmd_buf, sizeof(*param));
+	*param = get_unaligned_le32(ar->bmi.cmd_buf);
 
 	return 0;
 }
@@ -305,9 +308,9 @@ int ath6kl_bmi_set_app_start(struct ath6kl *ar, u32 addr)
 	ath6kl_dbg(ATH6KL_DBG_BMI, "bmi set app start: addr: 0x%x\n", addr);
 
 	offset = 0;
-	memcpy(&(ar->bmi.cmd_buf[offset]), &cid, sizeof(cid));
+	put_unaligned_le32(cid, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(cid);
-	memcpy(&(ar->bmi.cmd_buf[offset]), &addr, sizeof(addr));
+	put_unaligned_le32(addr, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(addr);
 
 	ret = ath6kl_hif_bmi_write(ar, ar->bmi.cmd_buf, offset);
@@ -341,9 +344,9 @@ int ath6kl_bmi_reg_read(struct ath6kl *ar, u32 addr, u32 *param)
 	ath6kl_dbg(ATH6KL_DBG_BMI, "bmi read SOC reg: addr: 0x%x\n", addr);
 
 	offset = 0;
-	memcpy(&(ar->bmi.cmd_buf[offset]), &cid, sizeof(cid));
+	put_unaligned_le32(cid, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(cid);
-	memcpy(&(ar->bmi.cmd_buf[offset]), &addr, sizeof(addr));
+	put_unaligned_le32(addr, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(addr);
 
 	ret = ath6kl_hif_bmi_write(ar, ar->bmi.cmd_buf, offset);
@@ -357,7 +360,7 @@ int ath6kl_bmi_reg_read(struct ath6kl *ar, u32 addr, u32 *param)
 		ath6kl_err("Unable to read from the device: %d\n", ret);
 		return ret;
 	}
-	memcpy(param, ar->bmi.cmd_buf, sizeof(*param));
+	*param = get_unaligned_le32(ar->bmi.cmd_buf);
 
 	return 0;
 }
@@ -386,11 +389,11 @@ int ath6kl_bmi_reg_write(struct ath6kl *ar, u32 addr, u32 param)
 		    addr, param);
 
 	offset = 0;
-	memcpy(&(ar->bmi.cmd_buf[offset]), &cid, sizeof(cid));
+	put_unaligned_le32(cid, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(cid);
-	memcpy(&(ar->bmi.cmd_buf[offset]), &addr, sizeof(addr));
+	put_unaligned_le32(addr, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(addr);
-	memcpy(&(ar->bmi.cmd_buf[offset]), &param, sizeof(param));
+	put_unaligned_le32(param, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(param);
 
 	ret = ath6kl_hif_bmi_write(ar, ar->bmi.cmd_buf, offset);
@@ -432,9 +435,9 @@ int ath6kl_bmi_lz_data(struct ath6kl *ar, u8 *buf, u32 len)
 			  len_remain : (ar->bmi.max_data_size - header);
 
 		offset = 0;
-		memcpy(&(ar->bmi.cmd_buf[offset]), &cid, sizeof(cid));
+		put_unaligned_le32(cid, &ar->bmi.cmd_buf[offset]);
 		offset += sizeof(cid);
-		memcpy(&(ar->bmi.cmd_buf[offset]), &tx_len, sizeof(tx_len));
+		put_unaligned_le32(tx_len, &ar->bmi.cmd_buf[offset]);
 		offset += sizeof(tx_len);
 		memcpy(&(ar->bmi.cmd_buf[offset]), &buf[len - len_remain],
 		       tx_len);
@@ -477,9 +480,9 @@ int ath6kl_bmi_lz_stream_start(struct ath6kl *ar, u32 addr)
 		    addr);
 
 	offset = 0;
-	memcpy(&(ar->bmi.cmd_buf[offset]), &cid, sizeof(cid));
+	put_unaligned_le32(cid, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(cid);
-	memcpy(&(ar->bmi.cmd_buf[offset]), &addr, sizeof(addr));
+	put_unaligned_le32(addr, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(addr);
 
 	ret = ath6kl_hif_bmi_write(ar, ar->bmi.cmd_buf, offset);
-- 
2.54.0 (Apple Git-157)

