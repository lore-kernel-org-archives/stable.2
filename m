Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797645598;
	b=wr7RCw9m7Mk9nT/iSPaz676wC77gSW9vZ0PJWYF84XNh1X0zEffMW75l6sqfNYDmTYGq
	 eHixvuvCPW1g3zmSsqiD3tS3u1A6g6Xj+lFmU2atmNUC8d/EO5Nfb7DZqAwX61/ofulP6
	 rrHUk+sgNZcSefaNb+bF9IwLSKRYp+IPMGDx2i1INDvA10EkxoIl1lZIUD3ryoeQRStgb
	 ch/Qgln2rCi5F6l67LWzEk6vxDBRCosO/lvJeoEyr4FOdqx6s2WH674whU9FUl9P59aCj
	 18vWt+091v9VZNaTBXbqSK/wCe53RkCbG43f+1v9g9Tdd+qko8XY6WqThVLER8d3lJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797645598;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=AGLVgV0Trs8X2ZZvJzRSf8DrdCxfrmtUV/XZBSM3IIk=;
	b=YVdbDfr/3cICZGOJP7OdrRKi0eHCYsSYqnnfm9OPKVHZcta+AzGtNQuBg/l+RXwgn8Ai
	 bUPkjyZxHmu5U5oj7Q+yFxboIHx/PBiDIFOnDvCH9gTND2lLm6ldJYpJkG4UKSCp1ESjV
	 u4b/BNDJVDMGkWAT9XtPLJSQBgRWg78Ts/WUBhKF0UWZwNqBfPZObfB9DFXy6RKUrBHcS
	 xdt+4Z+kYkbIwhdmUxaLdBLvKs1hETYb0HTb/kOc4yKsuNcLNQliHr5IMicNtXS0wpaRU
	 bFDOtBkvS1Ty7Bz1JxVehA+jz35bsjf56ctNg03o2UHrozUai4iwVJofodvHtTgof0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HN3rqv+A;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5F5606A32D;
	Sat, 19 Dec 2026 01:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F5F5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HN3rqv+A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=AG
	LVgV0Trs8X2ZZvJzRSf8DrdCxfrmtUV/XZBSM3IIk=; b=HN3rqv+AFbSJ364J6p
	lhWngGCtPVoKQsY0pstVoIfilq7TDYKKZHAy9+C9q+kh3UwpK3pIGj+Dv37goQ06
	Sx32yOTXfBMyzZoNVAZ12K3Qtmai7nFR/uLpGA9Dh0JvthTv41l78OsMCqpNVJTE
	jZtzZ/kZxlDS4/7iSK+zsGbas=
Received: from 163.com (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnL4XK5CVrChg6QA--.5000S2;
	Sat, 19 Dec 2026 09:58:35 +0800 (CST)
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
Subject: [PATCH net v2] net: wwan: t7xx: Serialize FSM notifier callbacks with unregistration
Date: Sat, 19 Dec 2026 09:58:34 +0800
Message-Id: <20261219015834.255461-1-guomin16600@163.com>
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
X-CM-TRANSID:_____wDnL4XK5CVrChg6QA--.5000S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Gr1UZF4xJr15Ww4UKF1ftFb_yoW7GFW7pa
	95G390gFWkZ34UWa1jqF4I9F1UW3yDWF17Wry8K34rArsIvry3K3ykAry5JFWrtrZrWrsx
	Z3yjqrnxAayUCw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jjwZ7UUUUU=
X-CM-SenderInfo: 5jxrzxbqrwliqq6rljoofrz/xtbC6wyQVmsl5Mxu2gAA3z

fsm_state_notify() drops notifier_lock before invoking a callback.
This allows another thread to unregister the current notifier while
the callback runs. When the list walk resumes, it can follow the
next pointer poisoned by list_del().

QEMU Q35 fuzzing triggered this fault during modem shutdown. If the
wait for FSM_CMD_PRE_STOP times out, t7xx_md_exit() proceeds to
t7xx_ccmni_exit(), which unregisters the CCMNI notifier while the
FSM thread may still be running its callback.

Replace the spinlock with a mutex and hold it across the list walk
and callbacks so that unregistration waits for both to finish.
All callers run in task context. The CCMNI callback can sleep and
does not modify the notifier list.

Fixes: 13e920d93e37 ("net: wwan: t7xx: Add core components")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: XinCheng Wang <guomin16600@163.com>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
v2:
  - Describe the race with unregistration before the reproduction
    details, as suggested by Loic Poulain.
  - Add Loic's Reviewed-by and move the AI disclosure to Assisted-by.
  - No code changes.

v1: https://lore.kernel.org/netdev/20261218013857.65431-1-guomin16600@163.com/

Built drivers/net/wwan/t7xx/ on x86-64 with W=1 under allmodconfig
and allyesconfig. The fix has not been runtime-tested.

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

