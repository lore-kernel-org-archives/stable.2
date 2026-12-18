Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558072;
	b=icCgyYC8lHpfQYYqI1xxFdQI+nqwsKcs32/8p5funG/mEUOr6GfTYSrVvaKzwE3zspK4
	 Jt9PAnaETbUkmG42e89JZjSgWAWVhXWy2wvLS1yDLqTUgKiTjzdLKUft3lpU2eK3Q4Xmw
	 ojIRXh4BgNCG7Bwv/lACcwXeZF2UkJoGtcF0TjpiYD7bP3hZKMTVgecDmBMiGQ9yCxHPz
	 CJDEufoL2lnTh0CIbor4q8z1T7zuO1rzdAaL8dIwt2WMSNT7uw/beI50GOzH6WoWaIiow
	 e6aJaZ4YKXNXQR4hEZ6kkU6sVrIOkQla/thyxeTWLnfWhr+W3XzuwoFIYPtvsaIWsIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558072;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=fyu2p56bP55JOd7FFaRj8x/a83wf7S73lDcearITwaU=;
	b=XTZYFQNzbpeSKOAo50mBaQnjsBDyAQcjgbf65EiOHHVbeaggka1UROfFmNcAJj48MX7e
	 iN3cRl7Rr0Q05Vky46mgkCSTIkgDYoRd71LQRa37WCDNilmSEGihzE3bECFpPrgio9SMi
	 F0hHzXDjxKy4HG4rpIJPxqDwJbAW6gC9Ns/MyBKh7bdE4PkanQAjIZQQMxMBSxY4KsoBd
	 1xEa8EV+sliHVAxxKLfkrJ4u0XDt8IZteSO0FsNHse2aA2Yfu2AFz3MGaIHCAd6pAPfou
	 HuPIrTvgiVGrnM8XdODL3HKF6aWOSZmBjowxTrBx0S6+N1NqQE45VHtE8ys7JqNbPSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cTO+DCJe;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE5D2606A31D;
	Fri, 18 Dec 2026 01:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE5D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cTO+DCJe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=fy
	u2p56bP55JOd7FFaRj8x/a83wf7S73lDcearITwaU=; b=cTO+DCJeiHHMk28Zk/
	JH0G9jrhK8U7tB+pMRQii33gvMjWGm/BLhGV3NK1ZLkFroL9Df2i/x3VqZoDlKCT
	4ggaBDFIwz6Q5If7nWtqneapBynRYdDbNv3982O0GqLNSH8uOsGjX9WCTlowb8Y3
	W1yavrtO8Hg5maKzv3cX6bkVU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wAX9A_zjiRrfzoDPg--.55281S2;
	Fri, 18 Dec 2026 09:40:16 +0800 (CST)
From: XinCheng Wang <guomin16600@163.com>
To: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Liu Haijun <haijun.liu@mediatek.com>,
	Ricardo Martinez <ricardo.martinez@linux.intel.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Shuo Qin <23159100078@stu.xidian.edu.cn>
Subject: [PATCH] net: wwan: t7xx: Serialize FSM notifier callbacks with unregistration
Date: Fri, 18 Dec 2026 09:38:57 +0800
Message-Id: <20261218013857.65431-1-guomin16600@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wAX9A_zjiRrfzoDPg--.55281S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZw1xGF47GFyfAry7Wr15Jwb_yoWrZF1fpa
	95Ga9YgFZ5Z34UWa1jqF4I9F1UW3yqgF17Wry8t34rArsFvr9xG3ykAry5JFWrtr9rWrsx
	Zw4YqrnxAayUCw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jjwZ7UUUUU=
X-CM-SenderInfo: 5jxrzxbqrwliqq6rljoofrz/xtbC7ADHjWskjwDSTgAA36

QEMU Q35 fuzzing triggered a fault in fsm_state_notify() during modem
shutdown. If the PRE_STOP wait times out, t7xx_md_exit() can unregister
the CCMNI notifier while the FSM thread drops notifier_lock to run its
callback. The next iteration then follows the poisoned next pointer.

Hold a mutex across the list walk and callbacks so unregister waits
for both to finish. All callers run in task context and the CCMNI
callback can sleep without modifying the notifier list. Codex helped
analyze the logs and draft the fix. Testing was limited to x86-64
driver builds with W=1.

Fixes: 13e920d93e37 ("net: wwan: t7xx: Add core components")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: XinCheng Wang <guomin16600@163.com>
---
 drivers/net/wwan/t7xx/t7xx_state_monitor.c | 20 +++++++-------------
 drivers/net/wwan/t7xx/t7xx_state_monitor.h |  3 ++-
 2 files changed, 9 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wwan/t7xx/t7xx_state_monitor.c b/drivers/net/wwan/t7xx/t7xx_state_monitor.c
index 091d7cabd630f2b4607ceefb8fb43a2b0e29bd78..7c1dbd0db136f29ae120f4509e8d69eb7f0316c4 100644
--- a/drivers/net/wwan/t7xx/t7xx_state_monitor.c
+++ b/drivers/net/wwan/t7xx/t7xx_state_monitor.c
@@ -57,42 +57,36 @@
 void t7xx_fsm_notifier_register(struct t7xx_modem *md, struct t7xx_fsm_notifier *notifier)
 {
 	struct t7xx_fsm_ctl *ctl = md->fsm_ctl;
-	unsigned long flags;
 
-	spin_lock_irqsave(&ctl->notifier_lock, flags);
+	mutex_lock(&ctl->notifier_lock);
 	list_add_tail(&notifier->entry, &ctl->notifier_list);
-	spin_unlock_irqrestore(&ctl->notifier_lock, flags);
+	mutex_unlock(&ctl->notifier_lock);
 }
 
 void t7xx_fsm_notifier_unregister(struct t7xx_modem *md, struct t7xx_fsm_notifier *notifier)
 {
 	struct t7xx_fsm_notifier *notifier_cur, *notifier_next;
 	struct t7xx_fsm_ctl *ctl = md->fsm_ctl;
-	unsigned long flags;
 
-	spin_lock_irqsave(&ctl->notifier_lock, flags);
+	mutex_lock(&ctl->notifier_lock);
 	list_for_each_entry_safe(notifier_cur, notifier_next, &ctl->notifier_list, entry) {
 		if (notifier_cur == notifier)
 			list_del(&notifier->entry);
 	}
-	spin_unlock_irqrestore(&ctl->notifier_lock, flags);
+	mutex_unlock(&ctl->notifier_lock);
 }
 
 static void fsm_state_notify(struct t7xx_modem *md, enum md_state state)
 {
 	struct t7xx_fsm_ctl *ctl = md->fsm_ctl;
 	struct t7xx_fsm_notifier *notifier;
-	unsigned long flags;
 
-	spin_lock_irqsave(&ctl->notifier_lock, flags);
+	mutex_lock(&ctl->notifier_lock);
 	list_for_each_entry(notifier, &ctl->notifier_list, entry) {
-		spin_unlock_irqrestore(&ctl->notifier_lock, flags);
 		if (notifier->notifier_fn)
 			notifier->notifier_fn(state, notifier->data);
-
-		spin_lock_irqsave(&ctl->notifier_lock, flags);
 	}
-	spin_unlock_irqrestore(&ctl->notifier_lock, flags);
+	mutex_unlock(&ctl->notifier_lock);
 }
 
 void t7xx_fsm_broadcast_state(struct t7xx_fsm_ctl *ctl, enum md_state state)
@@ -629,7 +623,7 @@ int t7xx_fsm_init(struct t7xx_modem *md)
 	spin_lock_init(&ctl->event_lock);
 	spin_lock_init(&ctl->command_lock);
 	ctl->exp_flg = false;
-	spin_lock_init(&ctl->notifier_lock);
+	mutex_init(&ctl->notifier_lock);
 
 	ctl->fsm_thread = kthread_run(fsm_main_thread, ctl, "t7xx_fsm");
 	return PTR_ERR_OR_ZERO(ctl->fsm_thread);
diff --git a/drivers/net/wwan/t7xx/t7xx_state_monitor.h b/drivers/net/wwan/t7xx/t7xx_state_monitor.h
index 6e0601bb752e51cdfc348e443a91c338964ccb0b..60480e168f5d7d30d4ffd83b48f283b91f7446ea 100644
--- a/drivers/net/wwan/t7xx/t7xx_state_monitor.h
+++ b/drivers/net/wwan/t7xx/t7xx_state_monitor.h
@@ -18,6 +18,7 @@
 #define __T7XX_MONITOR_H__
 
 #include <linux/bits.h>
+#include <linux/mutex.h>
 #include <linux/sched.h>
 #include <linux/spinlock.h>
 #include <linux/types.h>
@@ -94,7 +95,7 @@ struct t7xx_fsm_ctl {
 	spinlock_t		command_lock;		/* Protects command queue */
 	struct task_struct	*fsm_thread;
 	bool			exp_flg;
-	spinlock_t		notifier_lock;		/* Protects notifier list */
+	struct mutex		notifier_lock;		/* Protects list and callbacks */
 	struct list_head	notifier_list;
 	u32			status;			/* Device boot stage */
 };
-- 
2.34.1

