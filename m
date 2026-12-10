Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891138;
	b=fGcJeYgXD9jyubQ4YABt6WnmrJ1pPTjGwY/EDYPLD3SRBISjsjTE6d7s73G7Ni7pRpsV
	 UOeHvQ8b9VvDblPwr77q1pHe7k6+v0BjW4IJTbAIZs457T8399OJAj7UojHNlBOs/MBd7
	 V8BlaEcqI1NM1noWcRvHrN5XnVZ3kv50UloOo3aOx+zrjlfV9XK6CpuTIT8bVf03jghka
	 3FOXyaFPtwaJjS/5kNgmjF2xEyYeVvSpGUqVoCdQMfhKXfukIA0JuRcUIg0hdGQBx+q4U
	 Hjt8n91VDBsmxkgXNq/lfaFvIb1CyHZAt29W7DwDkMwqM799yrafh94U28sK3NE4Rbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891138;
	h=DMARC-Filter:DKIM-Signature:Subject:Content-Transfer-Encoding:
	 Content-Type:Date:From:Message-Id:X-Original-From:X-Mailer:To:Cc:
	 Mime-Version:X-Lms-Return-Path;
	bh=Ft7ktWc8yUknvd61b2jbH9wUu8qtXkLaWU3EvcwfeYM=;
	b=hfLHY2NdqJtiAfMaDmTMnci0UtkKtyC8fRg4rQpIuYrUox8yKnpIaZ9DwcpVTVjwYkbE
	 FRVLjCVDlJYzvzs6EoDU8e10p46z9cud7mq9dfeE/9jKgDubBgrc7Hto9UHIF2TGP10nt
	 xihgGP5vickpM6+jDmD4NNd+iwxjmxn1HSNPeMZMEiyW1X7hqDim01grBSAerJuayvef3
	 s2n8BCEw1UyE82k/rBtp6wH7fvoeXCGGla+UOxsBwQ2t20WbZJ/YlGxcttWiWZ5MwhX4w
	 0UygMepsxoI/y/uvjZxVHByNqCopU6cf7NnChxc1uSYV9eJg437dbt08P9zCppiFmOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Fi1x37r8;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B22B606A330
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 08:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B22B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Fi1x37r8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796891129; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Ft7ktWc8yUknvd61b2jbH9wUu8qtXkLaWU3EvcwfeYM=;
 b=Fi1x37r84AjsfOZwsKt6260Nt178pAqb/nmsIwLavTVnWCGV0ZgpPSNjbB1GQjG+ay51OE
 4EfZvNTKSKkC8/Ru8QkK6uiEdebI1szWcaCUICJxWMuSir8sUvtFSollIUXRzfSt81X1vI
 1E4Zps3N4vu3MtwTxQuNoLsOR6F0r5nCUE/Tk/cygYBVCiN92PWfDGWrFFPIm4csMadVbq
 +2lUm0dPcCe3Qr328+kYoabe+Bgn7wkX1Q+4wG7F0svAWh9sSjNiJFWiF3kFZyNlDEhmU3
 GKY0WH1uQAVaaazxFOS0kuZe+HGqjDctVT0+neTpiSbE1dC9Aa+YzvIyZtaPFA==
Subject: [PATCH] rtc: test: avoid adding a pending alarm timer
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 16:24:58 +0800
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Message-Id: <20261210082458.34924-1-zhaogongyi@bytedance.com>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
To: "Alexandre Belloni" <alexandre.belloni@bootlin.com>
Cc: <linux-rtc@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b1a61f7+ae5f2a+vger.kernel.org+zhaogongyi@bytedance.com>

test_rtc_set_alarm() arms the alarm timer when RTC_WKALM_SET enables
an alarm. A subsequent RTC_AIE_ON calls test_rtc_alarm_irq_enable(),
which adds the pending timer again and triggers a warning in
add_timer():

  add_timer
  test_rtc_alarm_irq_enable
  rtc_alarm_irq_enable
  rtc_dev_ioctl

Only add the timer if it is not already pending, leaving an armed
alarm and its expiry unchanged.

Fixes: 8be090299402 ("rtc: test: emulate alarms using timers")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
---
 drivers/rtc/rtc-test.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/rtc/rtc-test.c b/drivers/rtc/rtc-test.c
index 9214497ece0a5..65d6a3c15b33e 100644
--- a/drivers/rtc/rtc-test.c
+++ b/drivers/rtc/rtc-test.c
@@ -83,10 +83,12 @@ static int test_rtc_alarm_irq_enable(struct device *dev, unsigned int enable)
 	struct rtc_test_data *rtd = dev_get_drvdata(dev);
 
 	rtd->alarm_en = enable;
-	if (enable)
-		add_timer(&rtd->alarm);
-	else
+	if (enable) {
+		if (!timer_pending(&rtd->alarm))
+			add_timer(&rtd->alarm);
+	} else {
 		timer_delete(&rtd->alarm);
+	}
 
 	return 0;
 }

base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
-- 
2.39.5 (Apple Git-154)
