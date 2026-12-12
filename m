Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087794;
	b=CxJjfWq1QHqX+GDFH7cweKKAKG2q4rWzKLMCjUwOvF/Qf03AdZJE5S1e67+UZozTINzV
	 9lM/1ylRgjdA1V4RtewhAnGt+KGWlLVSAWyzgXwByYQtRJiCX7Q3OQ8qFZCbMuAl2Tu9s
	 jmIfwtnzws2fQ7bsVbmmUR1Nuh34F17lbOmx6z0F+Yw//ihEj7RRcjKWwALRhK33BEGl0
	 H9vDLXUnbDp8Bkrq/mrkv5TWem7xyEE1zSUEvDzryfZUqj0G7PRCWkVKY2ssBiY3OsY07
	 Hlic86TMk7RPEn803mtDBw4VKRHDrBfKfOgXbEGtDod8JDesluEJc6KFahjSvoMVdug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087794;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=kPdaS2SmBPpkHXLFZDsUXqPWr3dPxS54EiPvEQrQngQ=;
	b=fPXYz+hbotnI/qKLwaZGWGC5SzdHX12oZhGWANg+19AI96TRPndGKL4/k67Irl1y21s7
	 FN8S8ceKmZ1coAHGYR4DKOBagbRZYkDumu0lF+B1NbCn6rtcIqRt6biazSn1RisZQmSJm
	 0ZBFoPsGB12Xj6/R5m4azu9CzhD9ZCiFh6+MA+FFkTihCA5TUW8Mta+wxXNE4sPo0Q6Zx
	 tBSM/3ZhpCdpV8x/2WZR/tceqV+SqmgkpvLA9bCMyLqyNqp0eLpAU9co1sF0uTgDAqLkO
	 duGNoDpINrHoaptnigBgZ5rcSxeJRDEMMy1PhipuL9DViZ3SJpLYjZ2otyTJCK57J9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=OLptHWLS;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F5B3606A31A;
	Sat, 12 Dec 2026 15:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F5B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=OLptHWLS
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b069369;
	Sat, 12 Dec 2026 23:03:08 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Lachlan Hodges <lachlan.hodges@morsemicro.com>,
	Dan Callaghan <dan.callaghan@morsemicro.com>,
	Arien Judge <arien.judge@morsemicro.com>,
	linux-wireless@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: mm81x: init rate control before ieee80211_register_hw()
Date: Sat, 12 Dec 2026 23:03:05 +0800
Message-ID: <20261212150306.3841908-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26ac77c3803a1kunm9740e851120ef5
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGU1KVhhLH0lOGkMeQ04YSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	JKVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=OLptHWLSu7vcg5C/eCf/Hc9E0ZSqRaw6xo6bxjQkEsUKpXO0mmFQn1Rb5gRP5N+aQ5nT+D+TaJE8WYR5k/TpoUpEPywOGiNpht2aJfE/QpppbD4KTBDYXBPmyBkxvW6Wjk33prTmqaablo/jLCRRLvVDY0GEctNXJ5IiBwY+Z6k=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=kPdaS2SmBPpkHXLFZDsUXqPWr3dPxS54EiPvEQrQngQ=;
	h=date:mime-version:subject:message-id:from;

mm81x_mac_register() calls ieee80211_register_hw() and only then
mm81x_rc_init(), which initializes mors->mrc.stas, mors->mrc.lock, the
work and the timer. ieee80211_register_hw() registers the wiphy and
creates the default wlan%d interface; once it drops rtnl and the wiphy
mutex, a station can be added through nl80211 while mors->mrc is still
zeroed.

The station transition to ASSOC ends in mm81x_rc_sta_add(), which takes
the uninitialized spinlock and inserts a node into the uninitialized
list. lockdep reports a non-static key for the lock, and list_add()
aborts on the {NULL, NULL} list head: list_add corruption turns into a
BUG with CONFIG_BUG_ON_DATA_CORRUPTION, a WARN with DEBUG_LIST, and a
NULL pointer write without either.

Call mm81x_rc_init() before ieee80211_register_hw(). The error path of
ieee80211_register_hw() calls mm81x_mac_unregister(), which calls
mm81x_rc_deinit(), so the moved initialization is undone there.

Fixes: b1906cea00b021acea22460225401d5b27bc7c36 ("wifi: mm81x: add mm81x Wi-Fi HaLow driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested on v7.3 (x86_64, KASAN and lockdep) with the v7.3 mm81x
sources built out of tree and a software bus stub around the exported
mm81x_core_alloc/init/register() entry points. The unmodified
mm81x_core.ko registers under a 40 s kretprobe window after
ieee80211_register_hw(), and a kernel thread calls the driver's
.sta_state inside the window. Unpatched, 3/3 runs report a lockdep
non-static key followed by kernel BUG at lib/list_debug.c:27
(list_add corruption) from mm81x_rc_sta_add(). With this patch applied,
the same in-window call reaches the driver and returns 0 with no
report. The changed object builds with no new warnings (default and
W=1) and checkpatch --strict is clean. On master the patch applies with
offsets; it was not built there.

 drivers/net/wireless/morsemicro/mm81x/mac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/morsemicro/mm81x/mac.c b/drivers/net/wireless/morsemicro/mm81x/mac.c
index 0fa80b1..4e0ee47 100644
--- a/drivers/net/wireless/morsemicro/mm81x/mac.c
+++ b/drivers/net/wireless/morsemicro/mm81x/mac.c
@@ -2374,6 +2374,8 @@ int mm81x_mac_register(struct mm81x *mors)
 	mm81x_mac_hw_scan_init(mors);
 	mm81x_mac_stale_tx_status_timer_init(mors);
 
+	mm81x_rc_init(mors);
+
 	ret = ieee80211_register_hw(hw);
 	if (ret) {
 		dev_err(mors->dev, "ieee80211_register_hw failed %d", ret);
@@ -2381,8 +2383,6 @@ int mm81x_mac_register(struct mm81x *mors)
 		return ret;
 	}
 
-	mm81x_rc_init(mors);
-
 	/*
 	 * At this stage, we know bus and pager system interrupts are enabled.
 	 * Trigger the receive workqueue to drain any incoming chip-to-host
-- 
2.43.0

