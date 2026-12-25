Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221221;
	b=ckj85Cy/31SlLS4qiiI+ldQBe8fSlusdHLsM+aocboHGr7T7P3jPwLofa81ok0SQv67Z
	 ZQr3AkmKYNtUc9lEv1LQKTOqWLWQWCdqTdOqVwMY1TryanWpIX+C4zIjrlfXw9Ft4IwBj
	 zQ7BStWcWmj2tpiXVwNn8woMbm66ersJYhCYpT8/+4wvuQJl8MOXeGinxsmev0B+TnYXl
	 Qv2KutwoHVhUhJTyd8iZgNR7Sj89SaZlTO8sFc+WWpfTGz+URRyLVeVNWy8VZjZmmvVBr
	 +j9gBx+F1OmkKCGV+HcO54qNjfgvXaGUoi749rEf85gRkxRdV/V6xUMd3RqBldeLQnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AdHVVzwSGpJYX2wYc91b1utgULxtVwW838eQ/GOKfDg=;
	b=c1Mv0+yBPnsF16CZUCN/udNocGHSL6TGPKhtBqcoqmTxmvAd7sQnK7iZiArAMK/jYoRB
	 BKzJRmeIUAJUDxdQngzyD2XevUeVplHcVM7fErh6Dv7Pzkg00btgPDNflwpPgXd2NUFeH
	 FqJ68rWDR5lIZhbhlWGHojaqGJZwIaaUNgtID2VXYTAvW4Tgom3c0aOr1twaWkMQVu/wA
	 od8G9Vz1RbUqCUpM/b/2zppjbVM+f2puOqcenFMESQrZQVwXm3SJe5YDRtQghHwUm6XA5
	 pHNB5401k9MF0/3aiUJIlFQNlrgc4EzSWe7fBgySqGMM0YBwKa0cyky9dOtvcQyZxyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9ZXSRrS;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62610606A322
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 17:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62610606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9ZXSRrS
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-56077e737d8so40130151cf.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 09:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798221220; x=1798826020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AdHVVzwSGpJYX2wYc91b1utgULxtVwW838eQ/GOKfDg=;
        b=U9ZXSRrStPSxVVPHy3ylPq5oLEzCcxwwAActOfk7KKBN+A/6V0YF1jyIKpTZUGjhMC
         ag/3F3v3fusesdOT0I/3Bk0MxUWZUusfMTPuzPus5yI6kNF7DZgFdeFv88pfXTV9MriZ
         UQ6yuv8jSpSJlALCxiB8nypXjN4EcwtMg+k2NWj3xpl8dgYdMHd5nu4HryYnQ3g8Ma7v
         DIwCwLu+BfyeEhaCr8tlKDcNUI8nQNegWXXPi+kEznxci47RcS9Z7l7vz48iWL1j3/aZ
         ddXwaEBA1JhFff6F3LRA05NeFFLeulzbqzoflbekAQPQ3orFyH/Z844JSRhs8uAgMznH
         n/Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798221220; x=1798826020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AdHVVzwSGpJYX2wYc91b1utgULxtVwW838eQ/GOKfDg=;
        b=IFdwDankCf5tVgcYIWeLzbw4kgvweziaIrMn15SaQwe/q0rcUnXlebCJia+OcgJbpE
         hO4SIRZZ/nv/oAiaUnULnpS7N4AXvB5IxxhfkE5VoH+zrYJ5VwRTA7Oh+qHfH28bLcb9
         23bOsbEEsbdEn/1jJcUGaC9JMbhFaarAnO8s3z24cmXBLyVb9Q7YoeQQiFodQEjh8Iv6
         BAsysu0GKDwTZiquLowpeRJUZO8z2t/bSkQZ+InCoD7lZ9Zg5lTM4zwptw5p+M+uZAHF
         z0ETlhzepxZMkyinjr09EUNCwR0shFa8f8N24/R1x23gOcl9aOwYOPgk5Ex3Nr3pgvx+
         h40Q==
X-Forwarded-Encrypted: i=1; AL+hErGR0+O8nO9846oQ9rr8PDs1BR89SsQe33sYpA49JT+4GSSuZ0l71pkPgf2tU1bOpHZp7jJfXnI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0kghuTpJqInhNHzqULbnHz+Qxjq8tbJwK7OivIY0mxFyuYjr2
	H3aeZc4UrD1Nr9ujiiEy9ZOtXiXbB3cVeogcVmxN7CMnlrvncGK6qURD
X-Gm-Gg: AZFdTZfLfY66eYryMRX6njpcBTMDR1VKcFH660ccjmjg2g7teIyOg/7fGzLE+ttGUMX
	t6ccyL4JKP+0q5HbVYIZ5vfuw+2ZwXn5ujykcXzmO2JPi2jAz2seQsdzeShqhH8aDi91CSIwAAX
	BrZ8xCcSKHmFCqWJdgq9u37gjz3Mk7CaF2qvZ4v8Fe5j4mYeEX5TjwpuM4TrEjpTu/VGPilbyCL
	ByPrA+LaGWuWx4W2sa3N848v5T9xW4fONzZxi7T69AEuDGaXtYm5QA2+Pbj4pDvVxonEzpdmd7W
	h3Pm/yUeyecigRefsYrA9K4GOzQIHxn7paCn260tyiojikQNkjqGqRUiOXhfxBvXjH5z2JiH66Z
	arSOw/sde/eBL2kpdQK9ZJszpwfcRyMQ+9btqkaKxoxbpqDrMmv5LbbqBbAk4yJXgfAC/70F1JF
	SYVf8GzFbivDPddEM6+zZ++zfDL7DyDT9ca4RHnWOjc6rGRLPvnZN7Y4jTckkSQHZdf+zMHwIUu
	4dayfGVhWtusWGSftFyE09nNeRvm6iKIR0NGHLb+BJmnC5dBn6ii18/GpRHlw/nR7xnEbF4S+5F
	wrp8Hy+f8rWkPSvM12O6IQXcYAhTQt6oNj9LXrLmRWsPQ5pwm+2q4zdVeJC38Uv3oTJAaXCO7Do
	EMdis389k7yv5VzdtqOCzp0ZT2JBy8nBKgK9HhOFkxzJ86uoEpNc2OBG9JlgayPf4Wb/I4CYFOx
	c4CJ/TXRBJFnjFjHypoX1Y62TnyCwiepKgXInz1JFT2GE2lw==
X-Received: by 2002:ac8:5d13:0:b0:560:45f5:ff2b with SMTP id d75a77b69052e-5608ed658f6mr193895511cf.0.1798221220356;
        Fri, 25 Dec 2026 09:53:40 -0800 (PST)
Received: from localhost.localdomain ([172.58.126.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249eee1920sm104564436d6.1.2026.12.25.09.53.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 09:53:40 -0800 (PST)
From: Dongwon Shin <dongwon.shin@gmail.com>
X-Google-Original-From: Dongwon Shin <Dongwon.Shin@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Dongwon Shin <Dongwon.Shin@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH rtw-next 2/3] wifi: rtlwifi: rtl8192ee: really wait for the RX buffer descriptor
Date: Fri, 25 Dec 2026 12:53:32 -0500
Message-ID: <20261225175333.40665-3-Dongwon.Shin@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225175333.40665-1-Dongwon.Shin@gmail.com>
References: <20261225175333.40665-1-Dongwon.Shin@gmail.com>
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

rtl92ee_rx_check_dma_ok() polls the RX buffer descriptor until it is
completed, with plain reads and without using the result. The compiler is
free to drop all of it, and does: with GCC the function is empty, both in
a MIPS build and in the x86-64 module of a distribution kernel
(Ubuntu 7.0.0-48-generic).

The wait is needed. On an RTL8192ER in an RTL8198C based router the index
register was sometimes ahead of the descriptor in memory: 6 of 104393
descriptors were not completed when the driver looked at them once. With
a wait of 1 us between two reads, none of 191768 was left incomplete, and
at most two more reads were needed.

Poll with READ_ONCE() and a delay of 1 us between two reads, for up to
500 us, and order the reads of the frame after the descriptor.

The problem was found and the patch was written with an AI assistant
(Claude Opus 5.6).

Fixes: b1a3bfc97cd9 ("rtlwifi: rtl8192ee: Move driver from staging to the regular tree")
Cc: stable@vger.kernel.org
Signed-off-by: Dongwon Shin <Dongwon.Shin@gmail.com>
---
 .../wireless/realtek/rtlwifi/rtl8192ee/trx.c  | 33 ++++++++-----------
 drivers/net/wireless/realtek/rtlwifi/wifi.h   |  1 +
 2 files changed, 14 insertions(+), 20 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
index 658591bad..8b92c8284 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
@@ -429,30 +429,23 @@ bool rtl92ee_rx_query_desc(struct ieee80211_hw *hw,
 void rtl92ee_rx_check_dma_ok(struct ieee80211_hw *hw, u8 *header_desc8,
 			     u8 queue_index)
 {
-	u8 first_seg = 0;
-	u8 last_seg = 0;
-	u16 total_len = 0;
-	u16 read_cnt = 0;
 	__le32 *header_desc = (__le32 *)header_desc8;
+	__le32 desc;
 
-	if (header_desc == NULL)
+	if (!header_desc)
 		return;
 
-	total_len = (u16)get_rx_buffer_desc_total_length(header_desc);
-
-	first_seg = (u8)get_rx_buffer_desc_fs(header_desc);
-
-	last_seg = (u8)get_rx_buffer_desc_ls(header_desc);
-
-	while (total_len == 0 && first_seg == 0 && last_seg == 0) {
-		read_cnt++;
-		total_len = (u16)get_rx_buffer_desc_total_length(header_desc);
-		first_seg = (u8)get_rx_buffer_desc_fs(header_desc);
-		last_seg = (u8)get_rx_buffer_desc_ls(header_desc);
-
-		if (read_cnt > 20)
-			break;
-	}
+	/* LS, FS and the total length stay zero until the device is done. The
+	 * index register can be ahead of the descriptor in memory.
+	 */
+	if (read_poll_timeout_atomic(READ_ONCE, desc,
+				     desc & cpu_to_le32(GENMASK(30, 15)),
+				     1, 500, false, *header_desc))
+		rtl_dbg(rtl_priv(hw), COMP_RXDESC, DBG_DMESG,
+			"RX buffer descriptor is not completed\n");
+
+	/* Read the frame only after its descriptor */
+	dma_rmb();
 }
 
 u16 rtl92ee_rx_desc_buff_remained_cnt(struct ieee80211_hw *hw, u8 queue_index)
diff --git a/drivers/net/wireless/realtek/rtlwifi/wifi.h b/drivers/net/wireless/realtek/rtlwifi/wifi.h
index 23697704f..e1c426975 100644
--- a/drivers/net/wireless/realtek/rtlwifi/wifi.h
+++ b/drivers/net/wireless/realtek/rtlwifi/wifi.h
@@ -13,6 +13,7 @@
 #include <linux/usb.h>
 #include <net/mac80211.h>
 #include <linux/completion.h>
+#include <linux/iopoll.h>
 #include <linux/bitfield.h>
 #include "debug.h"
 
-- 
2.53.0

