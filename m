Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706581;
	b=QpQUGB7WOeYuI9JdYoRM3WYU3YOFpAuuXD8lG89wxlU6KMV9HNudBKXJXFV4aInWMWKq
	 UvBrVB141enTSdrpg6KGxUESFi1ym6oxls+UCHkhm2gU5NtMaYVyhQaItsvMn6p0HFpMs
	 4u8Nbt/xyrrcA559qnnI/Q1Ma8u2lHGoyWNHGl+NQx8H8K2aXaahwah5iNDhMptikcFGD
	 04wZ3/P/tK7tvM+DsRqiLG7Au8yzv0drx3StNTfWBPWhGXKaKU9WHOBnVkQlO1QAvsH0k
	 zh1xhpJq6CDqqxW2l0hbi+FBBXU7YWqrCQqmx3PeKpKytYHbDEuVWL6FUp8B962Kp4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E8fec00XM5ElfPeITHfKKwusXRxozYCBIdzrvhDjytw=;
	b=b3Mt9ez7S4Y2fq4isDk3aSIjybzP05rjOvl2WJVkibrS78gze/GaFSMGDDW+pmQtTXyM
	 a0N/4pkfWE72YTLIMaFmrdaoi2/BcBnmkk4c92UnF184Fq3w69FQvBVMgw/nKGKcLE65U
	 Kua1GwFTjQllCf+8r8DIbr/j+FotCfhsODBV4neOn5EyOOezK2Ug4nHh2RXUzFiA9pHil
	 HSCGmwS1LAq0GnYaey2SSK5LAhCARyX7GP8Z2HaubvxE3kG9zLOrbYo5CiENodv+WI8/5
	 FEgKv2klA1HjgiMUqZ9BnktvukVPb5XR0jZfa5dLWC1PigWz8dJ4n5UA7GxDzoO1mRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDTc7T77;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28787606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 08:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28787606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDTc7T77
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f151f8c807so4773079f8f.3
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 00:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706579; x=1799311379; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E8fec00XM5ElfPeITHfKKwusXRxozYCBIdzrvhDjytw=;
        b=aDTc7T77V6nrXEjIv5/h95V366iyJ42Lhs5ttZ5gKzSKBeaVcsYzukyNOq75d9EEdk
         OGHYmSdOqvc+GYWJdcDZ9+tOajMc0VdTNQuijkjXoT6j39U9eM0yzcuCPzEkDzSvZMC4
         UZPvh2rh9k0lJIqjbRDofzwFWGxfN+DPLo84LD33Z9DJvJ2O/n95BhhauWktPyvGzBt3
         wbr49twDZNjxVyEMXc3Q+uPpRsAxbX1CYqueIkcJrQXEvjEI6uN7UwXRlPHt2bZWdPJ3
         /IZ4ZOqvtLfdbWwtOLHuOPDk8CCXhOyha/AJPKptJYMg3USAFsV8fwbz6UG/SEmqu9x4
         jDEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706579; x=1799311379;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E8fec00XM5ElfPeITHfKKwusXRxozYCBIdzrvhDjytw=;
        b=1+6oyAo2ipTba0lD8uiKWdG9WaEIEFP9qQA3V8/oYNQS3/YPTYDG1rHfi38/CkBFsr
         h9MPLVsrxlPCV/xXNbnGxbqVJwrDAbvs/1KC2N1eg0E3tV4c47f1G255I6B1CPxTah+O
         xY4Iei72e1tjJv5oLwyy2z6pEILbuIl6YUfMHpPGQl996BfzVCgXcbTiiUMyYIKfpBjy
         u5jfDSZCawnpID/G7PzmC1axit5vdYsmlU74HGE/Z4EFcHWokg3TZlyTu2AR2rNzoQci
         agy4WLmcCxEh0+oODBLT/c06t8Fm9qtIg5ozxTu+0QAoXdy/RNSQHQzj7NfD995uAjVv
         WVqg==
X-Forwarded-Encrypted: i=1; AL+hErGlpBrh/j2fHpFGNRtukAGytEGyF+arroNRPP5Nko7Yr/rvXn27s0lL8cS36Dze0JucDpcuuCg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhoMH/n3ukFGx3qX1nWAxsNfPKgGZeCzqykIhtd1G5CM8NC0PL
	ZTty2p0ZQx0XbV+p+awcX3kErl0ju6ClLEkVYvJiND4PPyRJ1RkDtTGMfsmI4KHO
X-Gm-Gg: AZFdTZeH+ml6s5+hd163U9DVyoYL1oQ7gDQY2Yy6AUYFyNsXKTWUsIVUQTEGTdA/7tF
	B8DlGSeeyhhYLCLMVXrMSOpFp5XoWHsfsEnspBRkx4Nmsy1AT+bBujkBzeI4dlkBtG7mF23SeJR
	A5ygZykLnuBvsO0sxGAnWCMxoDiErEC+G5JprwuXck3g+BPfI89tRQESeUobHmfob9/9ZJW4Z8N
	G5Z4SlhDvV84AhiwR0usnUzxAMdQsOIG39kuk9rFbNPZdpfsSA2FV62ZfJek4qVDfDQhqKS9hn6
	HDwC+NXPm46gWb7+ivOwi9kTtQOYfG0zOn4XbjPbekgwNAxKlVDCITI9bczehvf7V7X7D8xC+kU
	P97iA58S96BKtA/t0TyvcXWR5w0NWknOz/D46m+YAZeEA7xNlf062/3TtrWpljwEXgVxr61altL
	0L4kyShNj5YCEccdZBPhVjdMa28f/RfqJRZtROhCsJoJwXHBaFXuMx/mz4ZTruTAnDWFAnxcYFC
	fQP8QtwMjqJ08yPY02HuofCx2JCYkv+zW5kItdbq4oz+vpCnGPhf+xXRU5lmq9UedkNol/TBvUB
	BV/OtdpSkuvhxN8HXent6vEWLi8g7nEMoDV4yE8colN4BNNea/MJ
X-Received: by 2002:a05:600c:3baa:b0:4bd:d328:83d4 with SMTP id 5b1f17b1804b1-4bdd3288777mr413004735e9.3.1798706579507;
        Thu, 31 Dec 2026 00:42:59 -0800 (PST)
Received: from alex-laptop ([2a00:6020:4693:df00:49f3:259:c12c:30f0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm900276995e9.3.2026.12.31.00.42.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:42:58 -0800 (PST)
From: Alexander Mergel <alexion4@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	Alexander Mergel <alexion4@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH rtw-next] wifi: rtlwifi: usb: keep register buffers in separate cache lines
Date: Thu, 31 Dec 2026 09:42:16 +0100
Message-ID: <20261231084216.26653-1-alexion4@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The buffers for register accesses are 4-byte slots in one contiguous
array. Each slot is mapped for DMA on its own, so several slots share a
cache line. This breaks on machines without coherent DMA when two
threads access registers at the same time:

 - Thread A waits for a register read. The device stores the reply in
   A's slot in memory.
 - Thread B reads another slot in the same cache line, which pulls the
   old content of A's slot into the cache, and then stores the value for
   its next register write there. The cache line is now dirty.
 - Writing back that line replaces A's reply with the old content.

Thread A then gets the value of some earlier register access, and no
error is reported. Since the baseband registers are updated with
read-modify-write, the wrong value ends up in the chip.

On a Raspberry Pi Model B Plus (ARM1176) with an RTL8188CUS stick this
made the receiver go deaf after one to three hours. The connection was
lost, scans found no networks, and only reloading the driver helped. A
trace of the register writes showed rtl92c_dm_watchdog() running at the
same time as rtl92cu_phy_set_bw_mode_callback() during a background scan
when the first wrong value was written, for example 0x252d2d2d instead
of 0x00000b40 to register 0xd00. 0x2d2d2d2d is a TX power setting that
had been written to another register shortly before.

Writes have been using these buffers since they were made synchronous.
Before that, the CPU did not store to the slots at runtime, so the
shared cache lines did not get dirty.

Place the slots far enough apart that each has its own cache lines.
Nothing changes where dma_get_cache_alignment() returns 1.

A test which reads registers with constant values from two threads, each
also writing a register after every read, got 6315 wrong values in
118127 reads without this change and none in 124419 reads with it.

The bug was tracked down with the help of an AI assistant (Claude Opus
5.6), which also wrote the fix, the test and this description.

Fixes: 178cc55d5129 ("wifi: rtlwifi: rtl_usb: Use sync register writes")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Alexander Mergel <alexion4@gmail.com>
---
Tested on a Raspberry Pi Model B Plus with 6.18.65 (Raspberry Pi OS
kernel) and an Edimax EW-7811Un (7392:7811). The patch applies there
unchanged. On rtw-next it is only compile-tested (x86_64, W=1).

Without the patch the stick stopped receiving four times within about
twelve hours. With the patch it has been running for 48 hours without
getting stuck.

The test is a debug module parameter that is not part of this patch. I
can send it if that is useful.

 drivers/net/wireless/realtek/rtlwifi/usb.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/usb.c b/drivers/net/wireless/realtek/rtlwifi/usb.c
index 0048591c2..08f96a13c 100644
--- a/drivers/net/wireless/realtek/rtlwifi/usb.c
+++ b/drivers/net/wireless/realtek/rtlwifi/usb.c
@@ -8,6 +8,7 @@
 #include "ps.h"
 #include "rtl8192c/fw_common.h"
 #include <linux/export.h>
+#include <linux/dma-mapping.h>
 #include <linux/module.h>
 
 MODULE_AUTHOR("lizhaoming	<chaoming_li@realsil.com.cn>");
@@ -57,6 +58,15 @@ static void _usbctrl_vendorreq_sync(struct usb_device *udev, u8 reqtype,
 		       value, status, *(u32 *)pdata, reqtype);
 }
 
+/* Every slot is the target or source of its own DMA transfer. Slots must not
+ * share a cache line: on non-coherent machines the CPU writing to one slot
+ * could otherwise overwrite what the device has just stored in another one.
+ */
+static unsigned int rtl_usb_data_stride(void)
+{
+	return ALIGN(sizeof(__le32), dma_get_cache_alignment()) / sizeof(__le32);
+}
+
 static u32 _usb_read_sync(struct rtl_priv *rtlpriv, u32 addr, u16 len)
 {
 	struct device *dev = rtlpriv->io.dev;
@@ -68,7 +78,8 @@ static u32 _usb_read_sync(struct rtl_priv *rtlpriv, u32 addr, u16 len)
 	spin_lock_irqsave(&rtlpriv->locks.usb_lock, flags);
 	if (++rtlpriv->usb_data_index >= RTL_USB_MAX_RX_COUNT)
 		rtlpriv->usb_data_index = 0;
-	data = &rtlpriv->usb_data[rtlpriv->usb_data_index];
+	data = &rtlpriv->usb_data[rtlpriv->usb_data_index *
+				  rtl_usb_data_stride()];
 	spin_unlock_irqrestore(&rtlpriv->locks.usb_lock, flags);
 
 	wvalue = (u16)addr;
@@ -88,7 +99,8 @@ static void _usb_write_sync(struct rtl_priv *rtlpriv, u32 addr, u32 val, u16 len
 	spin_lock_irqsave(&rtlpriv->locks.usb_lock, flags);
 	if (++rtlpriv->usb_data_index >= RTL_USB_MAX_RX_COUNT)
 		rtlpriv->usb_data_index = 0;
-	data = &rtlpriv->usb_data[rtlpriv->usb_data_index];
+	data = &rtlpriv->usb_data[rtlpriv->usb_data_index *
+				  rtl_usb_data_stride()];
 	spin_unlock_irqrestore(&rtlpriv->locks.usb_lock, flags);
 
 	wvalue = (u16)(addr & 0x0000ffff);
@@ -918,7 +930,8 @@ int rtl_usb_probe(struct usb_interface *intf,
 	}
 	rtlpriv = hw->priv;
 	rtlpriv->hw = hw;
-	rtlpriv->usb_data = kcalloc(RTL_USB_MAX_RX_COUNT, sizeof(u32),
+	rtlpriv->usb_data = kcalloc(RTL_USB_MAX_RX_COUNT,
+				    rtl_usb_data_stride() * sizeof(__le32),
 				    GFP_KERNEL);
 	if (!rtlpriv->usb_data) {
 		ieee80211_free_hw(hw);

base-commit: ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a
-- 
2.53.0

