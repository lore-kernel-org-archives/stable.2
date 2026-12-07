Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.124.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633660;
	b=DHdTcGZID+ni8HjwVLUUZRh54cHWkJU17tPNO2Yez2kCd8mrEhfSkwxWm9Z7CzSbzlGH
	 bNOSQ64n6i3oOs56b3/NBc2pHTbnDOH3XObkFkMpkqQLvT+zohkkbywGtJTww4/TeCtOg
	 lPJo3UHXbz5MNMe4QgZxLh+UQ0xZDtmmLH2fHe0S+TYF1TfD71w94pi0r5ssWZp6vjmyq
	 oJR4/OwjXiyhsS3lIqd9zMXUbBMqpclTot/lxjWl6xlXzNxxrvWjY7mCl+UO3DbXyZaZ4
	 E51MXkS1xXqg99Z1nbhyrzlR+BKGdeK1mILY06EZwCEY9suN9toyKWHGaoMZw+IjTSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633660;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4o2gG6tOCkFK8wTCZc/FuqsY1+i9Chbjf4A7z4at+GM=;
	b=0KVGwHJUUgt2RVAX8brlOkmPsCw584wXEGvl/5w6kAy6yxW9mF7U7//Ig97knz9g2Pfy
	 ZclryI1JbKIVGOp8KzpnjWazI6w+IJ8K1TpSj5HaAHNBVJApj3cSYXcnnGT+Hi2qPZKdd
	 UB0Of3dqTjh7JS78du3FSAd3A5YtmQyozavVtujYrnYM1vSgw+mTR/D+UpxOZ8f4Cn35b
	 yu1kdODIVqybQiDcJvkv/Ado4kiToH/UFOTiIJYlz/62rylg7zcd+IWfG9etZgs52CDE4
	 0rnUDwnv9nhCbx0XCSME84IhBBuWUQpGgN1akc1czdW1diF18oD9FCzsVlAqEbutGBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=YP7n5ZTt;
	arc=none smtp.remote-ip=51.250.124.101
Received: from forward105a.mail.yandex.net (forward105a.mail.yandex.net [51.250.124.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF87E606A31F;
	Mon,  7 Dec 2026 08:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF87E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=YP7n5ZTt
Received: from mail-nwsmtp-smtp-production-main-82 (mail-nwsmtp-smtp-production-main-82.yp-c.yandex.net)
	by forward105a.mail.yandex.net (postfix) with ESMTPS id C67E71482EF;
	Mon, 07 Dec 2026 11:54:09 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-82 with ESMTPSA id 7sLi2asYFKo0-y9RfrQLJ;
	Mon, 07 Dec 2026 11:54:09 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1796633649; bh=4o2gG6tOCkFK8wTCZc/FuqsY1+i9Chbjf4A7z4at+GM=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=YP7n5ZTtxAG8X8ZDCDUnWwokBtG3TgqvMKOEE1adY/Ns0VWPLCd5bvgpo8o1MD62X
	 yLUQmCvj/CvIZM9rR6D3YBWLz5+yDteulXKnQdwZ4xCcvBDpq3+ABja9VE85KxuJT7
	 ATLHMIjtIhQV3SlEuvlXYVNv3wz+Rn6DBbMkgf0o=
Authentication-Results: mail-nwsmtp-smtp-production-main-82; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Kalle Valo <kvalo@kernel.org>
Cc: Navid Emamdoost <navid.emamdoost@gmail.com>,
	Qiujun Huang <hqjagain@gmail.com>,
	linux-wireless@vger.kernel.org,
	lvc-project@linuxtesting.org,
	Dmitry Antipov <dmantipov@yandex.ru>,
	stable@vger.kernel.org
Subject: [PATCH] wifi: ath9k: fix memory leak in ath9k_wmi_cmd() again
Date: Mon,  7 Dec 2026 11:53:38 +0300
Message-ID: <20261207085338.217146-1-dmantipov@yandex.ru>
X-Mailer: git-send-email 2.56.1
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

Local fuzzing of 6.12.118 has reported the following memory leak:

unreferenced object 0xffff8880163a5140 (size 240):
  comm "kworker/0:3", pid 4966, jiffies 4294959280
  hex dump (first 32 bytes):
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
  backtrace (crc 83462835):
    kmemleak_alloc_recursive include/linux/kmemleak.h:43 [inline]
    slab_post_alloc_hook mm/slub.c:4186 [inline]
    slab_alloc_node mm/slub.c:4231 [inline]
    kmem_cache_alloc_node_noprof+0x184/0x2d0 mm/slub.c:4283
    __alloc_skb+0x10f/0x470 net/core/skbuff.c:671
    alloc_skb include/linux/skbuff.h:1356 [inline]
    ath9k_wmi_cmd+0xb8/0x580 drivers/net/wireless/ath/ath9k/wmi.c:326
    ath9k_regread+0x7c/0xc0 drivers/net/wireless/ath/ath9k/htc_drv_init.c:242
    ath9k_hw_read_revisions drivers/net/wireless/ath/ath9k/hw.c:287 [inline]
    __ath9k_hw_init drivers/net/wireless/ath/ath9k/hw.c:572 [inline]
    ath9k_hw_init+0x4b4/0x21d0 drivers/net/wireless/ath/ath9k/hw.c:700
    ath9k_init_priv drivers/net/wireless/ath/ath9k/htc_drv_init.c:662 [inline]
    ath9k_init_device+0x74f/0x1bc0 drivers/net/wireless/ath/ath9k/htc_drv_init.c:839
    ath9k_htc_probe_device+0x1d0/0x280 drivers/net/wireless/ath/ath9k/htc_drv_init.c:963
    ath9k_htc_hw_init+0x32/0x70 drivers/net/wireless/ath/ath9k/htc_hst.c:532
    ath9k_hif_usb_firmware_cb+0x20b/0x4a0 drivers/net/wireless/ath/ath9k/hif_usb.c:1265
    request_firmware_work_func+0xd9/0x2f0 drivers/base/firmware_loader/main.c:1208
    process_one_work kernel/workqueue.c:3266 [inline]
    process_scheduled_works+0x83f/0x1110 kernel/workqueue.c:3347
    worker_thread+0x994/0xd90 kernel/workqueue.c:3428
    kthread+0x292/0x330 kernel/kthread.c:389
    ret_from_fork+0x4b/0x80 arch/x86/kernel/process.c:152
    ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:244

This leak was originally fixed in commit 728c1e2a05e4 ("ath9k: release
allocated buffer if timed out") but (probably unintentionally) reverted
in commit ced21a4c726b ("ath9k: Fix use-after-free Read in
htc_connect_service"). So restore call to kfree_skb() on WMI timeout
and adjust ath9k_wmi_cmd() control flow to simplify error handling.

Fixes: ced21a4c726b ("ath9k: Fix use-after-free Read in htc_connect_service")
Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
Cc: stable@vger.kernel.org
---
 drivers/net/wireless/ath/ath9k/wmi.c | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/wmi.c b/drivers/net/wireless/ath/ath9k/wmi.c
index 520bb2347dfc..1410272c17f1 100644
--- a/drivers/net/wireless/ath/ath9k/wmi.c
+++ b/drivers/net/wireless/ath/ath9k/wmi.c
@@ -345,8 +345,10 @@ int ath9k_wmi_cmd(struct wmi *wmi, enum wmi_cmd_id cmd_id,
 	}
 
 	ret = ath9k_wmi_cmd_issue(wmi, skb, cmd_id, cmd_len, rsp_buf, rsp_len);
-	if (ret)
+	if (ret) {
+		ath_dbg(common, WMI, "WMI failure for: %s\n", wmi_cmd_to_name(cmd_id));
 		goto out;
+	}
 
 	time_left = wait_for_completion_timeout(&wmi->cmd_wait, timeout);
 	if (!time_left) {
@@ -355,18 +357,12 @@ int ath9k_wmi_cmd(struct wmi *wmi, enum wmi_cmd_id cmd_id,
 		spin_lock_irqsave(&wmi->wmi_lock, flags);
 		wmi->last_seq_id = 0;
 		spin_unlock_irqrestore(&wmi->wmi_lock, flags);
-		mutex_unlock(&wmi->op_mutex);
-		return -ETIMEDOUT;
+		ret = -ETIMEDOUT;
+		goto out;
 	}
-
-	mutex_unlock(&wmi->op_mutex);
-
-	return 0;
-
 out:
-	ath_dbg(common, WMI, "WMI failure for: %s\n", wmi_cmd_to_name(cmd_id));
 	mutex_unlock(&wmi->op_mutex);
-	kfree_skb(skb);
-
+	if (ret)
+		kfree_skb(skb);
 	return ret;
 }
-- 
2.56.1

