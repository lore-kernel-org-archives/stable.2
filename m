Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719599;
	b=Ut8Odq+2zOkiNzZtdyJigJ+blyNqJEsbPd/Hrfqlhnn05/fbc1BjCS6GulATuO8x4rpN
	 JriaBMhBB98NoTr/PDpiaeCeRoexfg+vu+xnxq0zVCGqz7NKAIy4E/e5ek2w2r4YMC03f
	 1O4Q7lGASvgfR8SKx2kL7l+1TDhvb6OwbSmRKTwKHkKwTbwJGbBKlmfHfvefEAkWn+zJH
	 kWb8u07T8y/tGu9KqsuR7ceiaJLXqcGrLtvh7CqzX9ybFJCFSYNSNzD0b2vykFTsnIAyq
	 PLkC2Ug8oFy0djXfhM1kFKQYk+6I/Z4AHGS+2mNJ58faxfeHSFfZTNXHPSdwCb9aNwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719599;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tT+ViavMzX8cpVYhQTSKasch3fnAaDnwTlgproADUiE=;
	b=g3GQL2kVfyJehFPBeQmTV9hKcAFwZZdWOdRzTmUxXaQwFe4I64AcgHiCWoHqGOVGFwgd
	 1/W91vvb534UgxAeeAnQo+A5NUj8sz3ZVVQrJOdl2BPFPkqvdwwddCJ6OpAUZwdul7I5O
	 f52kD7ZKv+ysILUerRUmWkrfqchVh+JdXJD/ANGWfE0PRAQrSXZqjRKIaumqdCNGUEXf0
	 Ja12DqsUA5zD/Pm3ydZLQlCLUumKPFoj5yO6e5CEW3nMIGDQ50QpgOkuJzPDxbUFlSlgO
	 kVdK555j91baD7YDWq5kXDQyieYy3/79pFSMJD76oEJrQtLNIj/3hsQ9GTRu9UcvRdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=wLpxetse;
	arc=none smtp.remote-ip=93.77.172.69
Received: from forward105e.mail.yandex.net (forward105e.mail.yandex.net [93.77.172.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B5E606A31D;
	Tue,  8 Dec 2026 08:46:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B5E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=wLpxetse
Received: from mail-nwsmtp-smtp-production-main-83 (mail-nwsmtp-smtp-production-main-83.yp-c.yandex.net)
	by forward105e.mail.yandex.net (postfix) with ESMTPS id C5420C23E0;
	Tue, 08 Dec 2026 11:46:33 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-83 with ESMTPSA id VkM8Xi6cUW20-bEnQcGXf;
	Tue, 08 Dec 2026 11:46:33 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1796719593; bh=tT+ViavMzX8cpVYhQTSKasch3fnAaDnwTlgproADUiE=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=wLpxetseWrYHDHiA2qxTKK7LugQZqh57mUmYgUmKzl6Zue3bpofsTZqXyldvXPTNi
	 NS3lnBPnRpQAr9kWhZ+w2NOTvz47ntXK/fDuL3airU4evp3S1TpM5uA1js69C2xLq7
	 kY9ZOvwTnN7OfRiXWZViAFhf2/WIWuSalW4apcTY=
Authentication-Results: mail-nwsmtp-smtp-production-main-83; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Mehmet Fide <mehmet.fide@gmail.com>,
	Kalle Valo <kvalo@kernel.org>
Cc: Navid Emamdoost <navid.emamdoost@gmail.com>,
	Qiujun Huang <hqjagain@gmail.com>,
	linux-wireless@vger.kernel.org,
	lvc-project@linuxtesting.org,
	Dmitry Antipov <dmantipov@yandex.ru>,
	stable@vger.kernel.org
Subject: [PATCH] wifi: ath9k: fix skb leak in ath9k_wmi_cmd()
Date: Tue,  8 Dec 2026 11:46:22 +0300
Message-ID: <20261208084622.192714-1-dmantipov@yandex.ru>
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

Initially this leak was claimed to be fixed in commit 728c1e2a05e4
("ath9k: release allocated buffer if timed out"), but later it was
reverted in commit ced21a4c726b ("ath9k: Fix use-after-free Read
in htc_connect_service"). Actual problem arises when WMI commands
are sent to the bulk TX pipe as requested by the device in its
connect response, and hif_usb_send_tx() drops them without sending
or freeing. So adjust the latter to handle this case with -ENODEV,
thus enforcing ath9k_wmi_cmd() to reclaim skb in question.

Tested-by: Mehmet Fide <mehmet.fide@gmail.com>
Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
Cc: stable@vger.kernel.org
---
 drivers/net/wireless/ath/ath9k/hif_usb.c | 2 ++
 drivers/net/wireless/ath/ath9k/htc.h     | 1 +
 2 files changed, 3 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/hif_usb.c b/drivers/net/wireless/ath/ath9k/hif_usb.c
index 7d2f292e20c5..a40ae8144dce 100644
--- a/drivers/net/wireless/ath/ath9k/hif_usb.c
+++ b/drivers/net/wireless/ath/ath9k/hif_usb.c
@@ -394,6 +394,8 @@ static int hif_usb_send_tx(struct hif_device_usb *hif_dev, struct sk_buff *skb)
 	spin_unlock_irqrestore(&hif_dev->tx.tx_lock, flags);
 
 	tx_ctl = HTC_SKB_CB(skb);
+	if (unlikely(tx_ctl->type == ATH9K_HTC_NONE))
+		return -ENODEV;
 
 	/* Mgmt/Beacon frames don't use the TX buffer pool */
 	if ((tx_ctl->type == ATH9K_HTC_MGMT) ||
diff --git a/drivers/net/wireless/ath/ath9k/htc.h b/drivers/net/wireless/ath/ath9k/htc.h
index 59e0b3cf7f0f..dddaf9c76a86 100644
--- a/drivers/net/wireless/ath/ath9k/htc.h
+++ b/drivers/net/wireless/ath/ath9k/htc.h
@@ -60,6 +60,7 @@ enum htc_opmode {
 	HTC_M_WDS	= 2
 };
 
+#define ATH9K_HTC_NONE   0
 #define ATH9K_HTC_AMPDU  1
 #define ATH9K_HTC_NORMAL 2
 #define ATH9K_HTC_BEACON 3
-- 
2.56.1

