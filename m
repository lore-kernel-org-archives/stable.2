Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762867;
	b=NToD8yq+qjq1xUvu10zDn4C2tCEsYVZvOmiuuwI54TP4UW+AJ78yLhLTMmiOIrmVoWj5
	 rrxhUuBJuuAVJ42IpEnzGxWiJmxQri/izbOyRsaiNLVnbm8rFyRRLfsRv5pZ7HTtJ0Lmf
	 G4dN/LK1Uzlcchfb1AXOhxB1nnKTaVjr2tswPRNQWGhnPLe/IiOQzPNW8rY3cWeHVoUEv
	 JrEAD6mkJWMNfsjO+GLv1+ZP2yPvhzdKEHO1NOq2mSleWmm7h1A+4btZYGXlG5klbn9hd
	 wYH2HQi16JbhTKePEEf84v+oty8VIyw4O6UoKkrq1BJuooDTsIJ6RVDg+aQ/EPpsTaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762867;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=+COigURgZIvFihGNDnnwxv7JoLA5Ui/mr8yHl5VQOTI=;
	b=SmvGm2EQNHmvr78udrPowAz8fh7Lyrs1ZrUplwUaddsLKFRqnwiNTzj5n+L5dUjFksy4
	 Rey5BM71Qd9WoifiK0Ad2YA/wmNI4nns9jxF/7OwnGo0AmJ0+rYM+hhY3GR9l64BJwOOi
	 zgwdUGFXX/gq515ALdr8i8RagkDsY/uNdyJFqokfjNFlUhHRPy86hp7SFqES0PXfh3qWz
	 BcgkKhQK7jZ1QfWtDMHqx5wkdn5jzhKSsuRUB5TNGw+VS07uFDWD2kXoa6ZdnEIfXBQ61
	 oyMUzCGMEQeveCY4I+XfP0KT61GijAd1BMXFIbxHPcXIHSm/BTVti9c6/mIFFv6H0RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=SuypAVWT;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E177606A338;
	Sun, 20 Dec 2026 10:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E177606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=SuypAVWT
Received: from PC-202605011814.localdomain (unknown [223.112.146.162])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7190f8f9e;
	Sun, 20 Dec 2026 18:34:19 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Elad Nachman <eladv6@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Vadym Kochan <vadym.kochan@plvision.eu>,
	Serhiy Boiko <serhiy.boiko@plvision.eu>,
	Taras Chornyi <taras.chornyi@plvision.eu>,
	Andrii Savka <andrii.savka@plvision.eu>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH net] net: marvell: prestera: Protect sw->event_handlers updates with a mutex
Date: Sun, 20 Dec 2026 19:34:19 +0900
Message-Id: <20261220103419.4086464-1-runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa29304428503a1kunm7e79cc75ac149
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSEoYVkMZHh4aSR1CSkIeGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSkpJVUpPTVVKTUlZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=SuypAVWTJgpRu1OQdaguCx3TvEE3u8gcyqDVVRqdy2bUk6ttWHLUDmAkkMwmyYr3gxxZVhJGj3m93oQF8tnx6lhgc7/wRaY5GDh/6BWUjLz23Dt9Ybd2daQs9JfITOsBe+FE91En8TvTrCySgfCnQSWai5hZeZmuBkNSoWxFNMs=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=+COigURgZIvFihGNDnnwxv7JoLA5Ui/mr8yHl5VQOTI=;
	h=date:mime-version:subject:message-id:from;

__find_event_handler() traverses sw->event_handlers with the 3-argument
list_for_each_entry_rcu(). While prestera_find_event_handler() holds
rcu_read_lock(), prestera_hw_event_handler_register() and
prestera_hw_event_handler_unregister() call __find_event_handler() and
mutate sw->event_handlers without rcu_read_lock() or any updater lock,
triggering a suspicious RCU usage warning under CONFIG_PROVE_RCU_LIST.

Add sw->event_handlers_lock to serialize event handler registration and
unregistration, and pass lockdep_is_held(&sw->event_handlers_lock) to
list_for_each_entry_rcu() in __find_event_handler().

This issue was found by a static analysis tool and validated by manual
code inspection (not reproduced at runtime). An LLM assisted with this
patch.

No Marvell Prestera switch hardware was available for runtime testing.
Compile-tested only (x86_64 allyesconfig and allmodconfig W=1 builds
with GCC 15.2.0 and CONFIG_WERROR disabled; zero warnings in
drivers/net/ethernet/marvell/prestera/prestera_hw.c). Kernel selftests
were not run.

Fixes: 501ef3066c89 ("net: marvell: prestera: Add driver for Prestera family ASIC devices")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 .../net/ethernet/marvell/prestera/prestera.h  |  1 +
 .../ethernet/marvell/prestera/prestera_hw.c   | 32 +++++++++++++++----
 2 files changed, 26 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/marvell/prestera/prestera.h b/drivers/net/ethernet/marvell/prestera/prestera.h
index 35554ee805cd0..4ae83c3bab5c3 100644
--- a/drivers/net/ethernet/marvell/prestera/prestera.h
+++ b/drivers/net/ethernet/marvell/prestera/prestera.h
@@ -291,6 +291,7 @@ struct prestera_switch {
 	struct prestera_acl *acl;
 	struct prestera_span *span;
 	struct list_head event_handlers;
+	struct mutex event_handlers_lock; /* protects event_handlers */
 	struct notifier_block netdev_nb;
 	struct prestera_trap_data *trap_data;
 	char base_mac[ETH_ALEN];
diff --git a/drivers/net/ethernet/marvell/prestera/prestera_hw.c b/drivers/net/ethernet/marvell/prestera/prestera_hw.c
index 7695cbb2ce626..0137377eb94ae 100644
--- a/drivers/net/ethernet/marvell/prestera/prestera_hw.c
+++ b/drivers/net/ethernet/marvell/prestera/prestera_hw.c
@@ -920,7 +920,8 @@ __find_event_handler(const struct prestera_switch *sw,
 {
 	struct prestera_fw_event_handler *eh;
 
-	list_for_each_entry_rcu(eh, &sw->event_handlers, list) {
+	list_for_each_entry_rcu(eh, &sw->event_handlers, list,
+				lockdep_is_held(&sw->event_handlers_lock)) {
 		if (eh->type == type)
 			return eh;
 	}
@@ -1060,6 +1061,7 @@ int prestera_hw_switch_init(struct prestera_switch *sw)
 	int err;
 
 	INIT_LIST_HEAD(&sw->event_handlers);
+	mutex_init(&sw->event_handlers_lock);
 
 	prestera_hw_build_tests();
 
@@ -1087,6 +1089,7 @@ int prestera_hw_switch_init(struct prestera_switch *sw)
 void prestera_hw_switch_fini(struct prestera_switch *sw)
 {
 	WARN_ON(!list_empty(&sw->event_handlers));
+	mutex_destroy(&sw->event_handlers_lock);
 }
 
 int prestera_hw_switch_ageing_set(struct prestera_switch *sw, u32 ageing_ms)
@@ -2251,14 +2254,21 @@ int prestera_hw_event_handler_register(struct prestera_switch *sw,
 				       void *arg)
 {
 	struct prestera_fw_event_handler *eh;
+	int err = 0;
+
+	mutex_lock(&sw->event_handlers_lock);
 
 	eh = __find_event_handler(sw, type);
-	if (eh)
-		return -EEXIST;
+	if (eh) {
+		err = -EEXIST;
+		goto out;
+	}
 
 	eh = kmalloc_obj(*eh);
-	if (!eh)
-		return -ENOMEM;
+	if (!eh) {
+		err = -ENOMEM;
+		goto out;
+	}
 
 	eh->type = type;
 	eh->func = fn;
@@ -2268,7 +2278,10 @@ int prestera_hw_event_handler_register(struct prestera_switch *sw,
 
 	list_add_rcu(&eh->list, &sw->event_handlers);
 
-	return 0;
+out:
+	mutex_unlock(&sw->event_handlers_lock);
+
+	return err;
 }
 
 void prestera_hw_event_handler_unregister(struct prestera_switch *sw,
@@ -2277,12 +2290,17 @@ void prestera_hw_event_handler_unregister(struct prestera_switch *sw,
 {
 	struct prestera_fw_event_handler *eh;
 
+	mutex_lock(&sw->event_handlers_lock);
+
 	eh = __find_event_handler(sw, type);
 	if (!eh)
-		return;
+		goto out;
 
 	list_del_rcu(&eh->list);
 	kfree_rcu(eh, rcu);
+
+out:
+	mutex_unlock(&sw->event_handlers_lock);
 }
 
 int prestera_hw_counter_trigger(struct prestera_switch *sw, u32 block_id)
-- 
2.34.1

