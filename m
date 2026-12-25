Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209497;
	b=mkDu5Da9cw4kV+/oJrN0JgvvgNNHuz9xnQmFmKcnnSsWKm5QI/anKS6feufxkXiRSy0h
	 5UctfSA5y1Uc6Z4DTVyYiC76w0pOUgGQ8/z4/HiC40iwEvv9V59At0SwM8Yzdxt5TPgCX
	 0qxa8OTmRAphY7//ZO1xsgrccUwlglS+tAkAWnjh/idPAC5UECD3XynmNruJm4goqvFV/
	 AaSAb+ZcqoHhcpDUDQk1KIe5veFkGsIdCEH/0lV8kQa8QZe9xr/PqnNAUKZIxLhxcoz1t
	 lnYokrT9xlrlcC7rV0b8kWSjnI3ae47xnOGzexcguM4s4ViJTnJjnAgpGthVCZviAKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FOu9BXY9R/EYhA20Ic3eOUlBXLV0z+mcnV6eb9AUqCI=;
	b=B5g3oCMeNEqWfkH1lYLUlZqaycqt/88p8wO4FR+P4bekMwC9cmcNDE5pGlZv5P51y8kA
	 PYY8exH/OWe0wmJMIcPP65jc77oGViZTEvmJ6Bae6GJ7dtyn/sq/Fjii0MA+wykgBsmVx
	 WUEG+PZOxpV6o/5Ut6jXpEIejef0ydOKXi862fDFV7fxMFaQ5Ey7y4u9ciBbe4pUU9W6j
	 riOZZvZgttJ6xM7nvodWX1PT0BfjGKia3FqIwFL9w2w0FEXaHZAnakvQxQYy+xddRI2zn
	 aA4ipvj6lexZ91w/iQGCTkb9fbHmqzsjlFg8caLVcpMim1atFjGskUjUCq2nJoO3Lcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rEQy3qJE;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F864606A321
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 14:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F864606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rEQy3qJE
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so165998f8f.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 06:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798209495; x=1798814295; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOu9BXY9R/EYhA20Ic3eOUlBXLV0z+mcnV6eb9AUqCI=;
        b=rEQy3qJEcr8bpGEgP395Ut+gY8dfI7IA/stfTJZTl2UQGL2XXRUlodyMkPWhAlHTo8
         SVPsYYsiFeku6vczjrmEcgAwBt2ZVQngSR/wCSFcp1svTa1aE+cIWoRQbQ/+KSZ+jkDC
         vw3fiiVs+7/D4eLb46lpCeSJFYUQT4I5UIB61ZxwmgwJEokkLPiaZjOWx8wzxHZKTRQW
         RSyEywBqBjdvQNHgDtXDaOyMjt/wbibbZItQewxaIvGBKBEgl4idfybbgWL4TGqC7gbx
         OtD6CqM9WIsC9ia1eMjNy+kv6sFy8lQPxXPRPx/2l/grjAMy7j8VArDtc8hwgS3FfvSI
         5wDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209495; x=1798814295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FOu9BXY9R/EYhA20Ic3eOUlBXLV0z+mcnV6eb9AUqCI=;
        b=e4dp1uhdxrUOPosqN8iPB7emNlTdCvh1l3cjYNhUrmwg9fvKWRq+7Zq1HabGg6GsMf
         UlTkRlCgoml0oweJk6nsE9t3g7dLZIzyX4tMf/PDha3+SVDI4XGUFoO5XyFuV/F003UW
         E1K2qMzFSGLzSYqnHoS6j61FNh792MoA5vQIhVyWcOSQCHCN0fZXPGJXsMe7SoTFXXWn
         kon6supoZ6EFceXuOAAY8DMQx5PjSf6gMPvO4nyOsV9OwY35FMB9KB0ZJBEsNosFKx51
         W0itdx4m99KlqidiyC45R6ZcORVRSnfC6YbmtCbyrhRGLnMVDHM21+9McmryWdbAvJlM
         kuJw==
X-Gm-Message-State: AB4q+uGoKJfRX0nFgOh8egrEBRxHOSSRyBVRRePGKiJNbkHV1pJ4i3/R
	VrwmjQ/lQUElf6aJVAYiD7tZSH4yHvLGnLbqJJASJCq0EU39+NUmfofdl38JUT0mw/w=
X-Gm-Gg: AZFdTZf2oW10LiVNLYgKiM5l7s1DLmrwNgNrtsNipIVqe7qRHMmeUyeDEfLLQDl0VfX
	roC7Xo1s9RCctFbnDUfJlhsCjm0ve4GXI51X55OXSS2v04u7Pcz5VWds07W6PqlXqjTFbja5LDG
	XSWjWpD+dyDL7N15grFnfwqOBT2WiTTB0UBU7XjfMZcyXcSjSR3d7e7X0LKGj7mPWZyrzeWzCm9
	YrVv1JYcbLR0KPA3HvC8pCxcGbITPE/C1T5QAROrAS2XNHKZdhoIn3IawKPKc/ScWi9eHJnlVEG
	gOodG4e3TKude1PFw8uBv+EWvymnA7rb8lb4wUS0CPPVI0x5GU/YvVXku2Qhm/5vLhbt9LUC2M/
	svBohDr0WUaY2oCZXT22+LFg8qpadNJ8NMlrCazJX/x75GfRPD1/bx8N2wF7J+fKA3ta5MN5U7b
	H3ucTWRAqPUx11XrblZISWRDHYFr96eRXeCYcbrHS/bEiSb13Ji8ObsC3E1zE8CsvE5iRYqtM7K
	tQxWgwcKR4BONOzlEiY9rxyYFaSE4ARxs82AwmvokYpfmHCAt8MbZuRywSWDMIQUx6H8pgpdE8k
	+0hSCjXXny1DKhB8TNkWxlJUNFyC9hPpUILSvDJA4S8cyj42SJDegmD6JZJypfxmjIbgNJPnOGt
	yvg4haJI/k4QDNjRl6PegPYbnctkQqeZ8fOeI8ORU+dv9M/eTLGBZzAqtszacTnjrHfOyijqnwf
	uHJ6iM9qZV8W4RJadK6sRWkbK/PB7T7GZMSxFQc1U7C3Y+x8Z9c4P/AmJvjf0B5AytKNj7lDDtx
	MQ=
X-Received: by 2002:a05:6000:4555:b0:4ce:4963:cbe3 with SMTP id ffacd0b85a97d-4effbcc8e12mr14212579f8f.17.1798209495520;
        Fri, 25 Dec 2026 06:38:15 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-19f7-25d3-f5b2-5961.ipv6.o2.cz. [2a00:1028:8388:a84e:19f7:25d3:f5b2:5961])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm33979241f8f.46.2026.12.25.06.38.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:38:15 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: stable@vger.kernel.org
Cc: linux-wireless@vger.kernel.org,
	pkshih@realtek.com,
	rtl8821cerfe2@gmail.com,
	mehmet.fide@gmail.com
Subject: [PATCH 6.12.y 1/4] wifi: rtw88: usb: Copy instead of cloning the RX skb
Date: Fri, 25 Dec 2026 15:38:10 +0100
Message-ID: <20261225143813.23176-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
References: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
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

From: Bitterblue Smith <rtl8821cerfe2@gmail.com>

commit e9048e2935f7d797c2ba047c15b705b57c2fa99a upstream.

"iperf3 -c 192.168.0.1 -R --udp -b 0" shows about 40% of datagrams
are lost. Many torrents don't download faster than 3 MiB/s, probably
because the Bittorrent protocol uses UDP. This is somehow related to
the use of skb_clone() in the RX path.

Don't use skb_clone(). Instead allocate a new skb for each 802.11 frame
received and copy the data from the big (32768 byte) skb.

With this patch, "iperf3 -c 192.168.0.1 -R --udp -b 0" shows only 1-2%
of datagrams are lost, and torrents can reach download speeds of 36
MiB/s.

Tested with RTL8812AU and RTL8822CU.

Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/8c9d4f9d-ebd8-4dc0-a0c4-9ebe430521dd@gmail.com
[ 6.12 has no rtw_rx_query_rx_desc(), so the chip pointer stays. Context adjusted. ]
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/usb.c | 51 ++++++++++++++----------
 1 file changed, 31 insertions(+), 20 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/usb.c b/drivers/net/wireless/realtek/rtw88/usb.c
index e1df0ad..94e2a36 100644
--- a/drivers/net/wireless/realtek/rtw88/usb.c
+++ b/drivers/net/wireless/realtek/rtw88/usb.c
@@ -9,6 +9,7 @@
 #include <linux/usb.h>
 #include "main.h"
 #include "debug.h"
+#include "mac.h"
 #include "reg.h"
 #include "tx.h"
 #include "rx.h"
@@ -666,48 +667,58 @@ static void rtw_usb_rx_handler(struct work_struct *work)
 	struct rtw_usb *rtwusb = container_of(work, struct rtw_usb, rx_work);
 	struct rtw_dev *rtwdev = rtwusb->rtwdev;
 	const struct rtw_chip_info *chip = rtwdev->chip;
-	u32 pkt_desc_sz = chip->rx_pkt_desc_sz;
 	struct ieee80211_rx_status rx_status;
-	u32 pkt_offset, next_pkt, urb_len;
 	struct rtw_rx_pkt_stat pkt_stat;
-	struct sk_buff *next_skb;
+	struct sk_buff *rx_skb;
 	struct sk_buff *skb;
+	u32 pkt_desc_sz = rtwdev->chip->rx_pkt_desc_sz;
+	u32 max_skb_len = pkt_desc_sz + PHY_STATUS_SIZE * 8 +
+			  IEEE80211_MAX_MPDU_LEN_VHT_11454;
+	u32 pkt_offset, next_pkt, skb_len;
 	u8 *rx_desc;
 	int limit;
 
 	for (limit = 0; limit < 200; limit++) {
-		skb = skb_dequeue(&rtwusb->rx_queue);
-		if (!skb)
+		rx_skb = skb_dequeue(&rtwusb->rx_queue);
+		if (!rx_skb)
 			break;
 
 		if (skb_queue_len(&rtwusb->rx_queue) >= RTW_USB_MAX_RXQ_LEN) {
 			dev_dbg_ratelimited(rtwdev->dev, "failed to get rx_queue, overflow\n");
-			dev_kfree_skb_any(skb);
+			dev_kfree_skb_any(rx_skb);
 			continue;
 		}
 
-		urb_len = skb->len;
+		rx_desc = rx_skb->data;
 
 		do {
-			rx_desc = skb->data;
 			chip->ops->query_rx_desc(rtwdev, rx_desc, &pkt_stat,
 						 &rx_status);
 			pkt_offset = pkt_desc_sz + pkt_stat.drv_info_sz +
 				     pkt_stat.shift;
 
-			next_pkt = round_up(pkt_stat.pkt_len + pkt_offset, 8);
+			skb_len = pkt_stat.pkt_len + pkt_offset;
+			if (skb_len > max_skb_len) {
+				rtw_dbg(rtwdev, RTW_DBG_USB,
+					"skipping too big packet: %u\n",
+					skb_len);
+				goto skip_packet;
+			}
+
+			skb = alloc_skb(skb_len, GFP_KERNEL);
+			if (!skb) {
+				rtw_dbg(rtwdev, RTW_DBG_USB,
+					"failed to allocate RX skb of size %u\n",
+					skb_len);
+				goto skip_packet;
+			}
 
-			if (urb_len >= next_pkt + pkt_desc_sz)
-				next_skb = skb_clone(skb, GFP_KERNEL);
-			else
-				next_skb = NULL;
+			skb_put_data(skb, rx_desc, skb_len);
 
 			if (pkt_stat.is_c2h) {
-				skb_trim(skb, pkt_stat.pkt_len + pkt_offset);
 				rtw_fw_c2h_cmd_rx_irqsafe(rtwdev, pkt_offset, skb);
 			} else {
 				skb_pull(skb, pkt_offset);
-				skb_trim(skb, pkt_stat.pkt_len);
 				rtw_update_rx_freq_for_invalid(rtwdev, skb,
 							       &rx_status,
 							       &pkt_stat);
@@ -716,12 +727,12 @@ static void rtw_usb_rx_handler(struct work_struct *work)
 				ieee80211_rx_irqsafe(rtwdev->hw, skb);
 			}
 
-			skb = next_skb;
-			if (skb)
-				skb_pull(skb, next_pkt);
+skip_packet:
+			next_pkt = round_up(skb_len, 8);
+			rx_desc += next_pkt;
+		} while (rx_desc + pkt_desc_sz < rx_skb->data + rx_skb->len);
 
-			urb_len -= next_pkt;
-		} while (skb);
+		dev_kfree_skb_any(rx_skb);
 	}
 }
 
-- 
2.54.0 (Apple Git-157)

