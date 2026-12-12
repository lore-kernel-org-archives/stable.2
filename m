Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047022;
	b=VdF8jmpVrUpMRQ3aJ3gNJ4XhWoONLw553LfTE88Vii0C0OweNVo5wftk6MyVskV+g3zC
	 ZEUcPWpA2aXavtXR8iGYDDNX0QVY3+Qoqp99wpRVVFJwXh5QvaoPgi4S0FefkgaMK1Y/M
	 ZFvGK6A1LLwPTjU9/S9I6NsiLb0IfgWShLzzQGJP93ISad4rMGg0gHVsxPTbZ52jlt30l
	 O4DcvuUDUQ0ufZ6Owqqfo/aHjHpsbzjwzsTTBIOBNy7WFA5FERKyMFrWqsXfnbLO0CSED
	 IPV3nK6g+RX0pEUa/51A1fFVTndeVqx6FdvW4GFhZXZIxAzCLaiFpgOfshBORowzSuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047022;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=mB6Xri4fegTF5y74e9igZCKXBqLHK6Hl8xeZOyYXB+k=;
	b=VvQNXlWaMgTAKtcYebXJi6kdzjXMSfJq3dlTTOHf+mULZgr/4mm4jf0yeTPgkh+3mNaN
	 OQshGv8ZLHU6+bjo6IBx5ZJdwo5YN2JyU6EqoXOt4tK2lVAGA7hgxKQSliJ2v4/qnqrVt
	 rdAWKJ9UnxPR6tsiPfGD2W/9Mdt0HrPVThVzqPaMiCpUfrV0HhEyeevXDbATNimBGO5ao
	 or9Pi4a2qrOeW9Qnft0q1N51moU76QRt6MzrOZoDlcGdKlplRxmoXL/DEMqv74uJKNZiQ
	 ha7zOZVqZgBZvEKEXDJt1ncxTzEaNQLGxPzxUigVUISv24WqmGn1yS5TSiigr7VQqag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=NkxsaQmN;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B7A606A31A;
	Sat, 12 Dec 2026 03:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70B7A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=NkxsaQmN
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a9670e1;
	Sat, 12 Dec 2026 11:43:37 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Christian Lamparter <chunkeey@googlemail.com>,
	linux-wireless@vger.kernel.org
Cc: "John W . Linville" <linville@tuxdriver.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: carl9170: init led_work before registering the hw
Date: Sat, 12 Dec 2026 11:43:34 +0800
Message-ID: <20261212034336.2877805-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa268595f3803a1kunma88ebc6c10054b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQxkdVk8eTxlPSx5LH04eTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=NkxsaQmNyufjLS4xhpS/ha33Ou83gVeT7rMLD65g4KML2NVpY927L5UJgkq5znRsNM6zobbCifU/twfmJME/IRDt+ztOs161saAf0LP4bePRAOMmOEWAvlipaYzPU+JkgNESr2Z30crOavM5X9Yo7iX5R+spkB2NYQ0JqFpk7qY=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=mB6Xri4fegTF5y74e9igZCKXBqLHK6Hl8xeZOyYXB+k=;
	h=date:mime-version:subject:message-id:from;

carl9170_register() calls ieee80211_register_hw() (main.c:1986) and only
then reaches carl9170_led_register(), which initialises ar->led_work
(led.c:168). ar comes from ieee80211_alloc_hw(), so until that line
led_work is an all-zero delayed_work.

The two register writes in carl9170_led_init() (main.c:2000) go through
carl9170_exec_cmd(), which waits up to HZ for the command completion and
sets -ETIMEDOUT if the device does not answer (usb.c:686-688). Any error
there takes the err_unreg label (main.c:2002), and carl9170_unregister()
-> carl9170_led_unregister() calls cancel_delayed_work_sync(&ar->led_work)
(led.c:161) without any setup check. Cancelling a work that was never
initialised hits the timer debug check in __timer_delete() and then
WARN_ON(!work->func) in __flush_work() (workqueue.c:4614). The same
rollback calls carl9170_cancel_worker() (main.c:2047), which reaches the
same uninitialised led_work through its own cancel at main.c:435.

On a 7.3 test kernel, a probe that stops at the LED register writes
reports these two traces from that rollback. The first one appears only
with CONFIG_DEBUG_OBJECTS_TIMERS:

 ODEBUG: assert_init not available (active state 0) object: ...
 WARNING: lib/debugobjects.c:629 at debug_print_object+0xd1/0x120, ...
 Call Trace:
  <TASK>
  debug_object_assert_init+0x1c2/0x250
  __timer_delete+0x6d/0x130
  try_to_grab_pending+0x48/0x3f0
  __cancel_work+0x7c/0x1a0
  cancel_delayed_work_sync+0x19/0xa0
  carl9170_register+0x4b8/0x6a0 [carl9170]
  carl9170_usb_firmware_step2+0x133/0x1b0 [carl9170]
  request_firmware_work_func+0xd7/0x200
  process_one_work+0x59e/0xd00
  </TASK>

 WARNING: kernel/workqueue.c:4409 at __flush_work+0x6be/0x6e0, ...
 Call Trace:
  <TASK>
  ? __pfx___flush_work+0x10/0x10
  ? __cancel_work+0x119/0x1a0
  cancel_delayed_work_sync+0x81/0xa0
  carl9170_register+0x4b8/0x6a0 [carl9170]
  carl9170_usb_firmware_step2+0x133/0x1b0 [carl9170]
  request_firmware_work_func+0xd7/0x200
  process_one_work+0x59e/0xd00
  </TASK>

The second warning is not behind any config option; with panic_on_warn
set that probe becomes a panic.

Initialise led_work in carl9170_alloc(), next to stat_work and tx_janitor,
and drop the initialisation from carl9170_led_register(). The work
function is a static address and ar exists at allocation time, so there
is nothing else to reorder; the failure path in carl9170_led_register()
stays correct because led_work is then already initialised.

Fixes: fe8ee9ad80b2 ("carl9170: mac80211 glue and command interface")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/wireless/ath/carl9170/carl9170.h | 1 +
 drivers/net/wireless/ath/carl9170/led.c      | 7 +++++--
 drivers/net/wireless/ath/carl9170/main.c     | 3 +++
 3 files changed, 9 insertions(+), 2 deletions(-)

Tested on a v7.3 kernel built with KASAN and lockdep, with carl9170
built from the unmodified v7.3 sources and bound to an emulated AR9170
USB device: the probe failed the LED register writes and the rollback
reported the two traces above in 3/3 runs.  With this patch applied
the same trigger produced no report in 1/1 run.  The patch applies to
master b3b75d4f18c4; checkpatch --strict has no ERROR or WARNING apart
from the Signed-off-by line, which the author adds.

diff --git a/drivers/net/wireless/ath/carl9170/carl9170.h b/drivers/net/wireless/ath/carl9170/carl9170.h
index e66e3e2ae952..165ce855d17a 100644
--- a/drivers/net/wireless/ath/carl9170/carl9170.h
+++ b/drivers/net/wireless/ath/carl9170/carl9170.h
@@ -594,6 +594,7 @@ int carl9170_update_beacon(struct ar9170 *ar, const bool submit);
 
 /* LEDs */
 #ifdef CONFIG_CARL9170_LEDS
+void carl9170_led_init_work(struct ar9170 *ar);
 int carl9170_led_register(struct ar9170 *ar);
 void carl9170_led_unregister(struct ar9170 *ar);
 #endif /* CONFIG_CARL9170_LEDS */
diff --git a/drivers/net/wireless/ath/carl9170/led.c b/drivers/net/wireless/ath/carl9170/led.c
index 2c74425f5059..1e5eeeef0b38 100644
--- a/drivers/net/wireless/ath/carl9170/led.c
+++ b/drivers/net/wireless/ath/carl9170/led.c
@@ -161,12 +161,15 @@ void carl9170_led_unregister(struct ar9170 *ar)
 	cancel_delayed_work_sync(&ar->led_work);
 }
 
+void carl9170_led_init_work(struct ar9170 *ar)
+{
+	INIT_DELAYED_WORK(&ar->led_work, carl9170_led_update);
+}
+
 int carl9170_led_register(struct ar9170 *ar)
 {
 	int err;
 
-	INIT_DELAYED_WORK(&ar->led_work, carl9170_led_update);
-
 	err = carl9170_led_register_led(ar, 0, "tx",
 					ieee80211_get_tx_led_name(ar->hw));
 	if (err)
diff --git a/drivers/net/wireless/ath/carl9170/main.c b/drivers/net/wireless/ath/carl9170/main.c
index 27c4f69382a4..e7be3bf397ce 100644
--- a/drivers/net/wireless/ath/carl9170/main.c
+++ b/drivers/net/wireless/ath/carl9170/main.c
@@ -1804,6 +1804,9 @@ void *carl9170_alloc(size_t priv_size)
 	INIT_WORK(&ar->ampdu_work, carl9170_ampdu_work);
 	INIT_DELAYED_WORK(&ar->stat_work, carl9170_stat_work);
 	INIT_DELAYED_WORK(&ar->tx_janitor, carl9170_tx_janitor);
+#ifdef CONFIG_CARL9170_LEDS
+	carl9170_led_init_work(ar);
+#endif /* CONFIG_CARL9170_LEDS */
 	INIT_LIST_HEAD(&ar->tx_ampdu_list);
 	rcu_assign_pointer(ar->tx_ampdu_iter,
 			   (struct carl9170_sta_tid *) &ar->tx_ampdu_list);
-- 
2.43.0
