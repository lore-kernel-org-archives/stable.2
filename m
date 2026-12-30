Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615993;
	b=FWeAY+fbUenPg24Ifq0HPXbA2FAUsvydpqeBvZFqYMw/Z+9HcBgwjWiP0v94Xp9bVFsU
	 psVVjmO+GsgwTWF/lzAJ3KixNHZVIHwMgSZQoqONzxzYxZDizkiTQCoQsKTJyZGQ8d9Qb
	 kDTrySe9oqHAi1nr7q1EzWi5Y3n8+bpQDZi3FPGvJ0dTJJNoPh7+d+f70E70PsE3Tn7Pr
	 67abT4Elm7yIRpxwtVuSdFq3PykMrE8XBVTFchjC1Na5YX8N97k8otnRTVFuNjV6QdV48
	 QdNvAnSvQgclZzxCqhj3xtS8tlblVvOQzDMt17O33IG++IhHyoT4d3w+CAgcYGDumPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pTewqNVc1ujycamXXLqTGE/5RI1jXOnTzPqDlo6RsDo=;
	b=ikeNqUb3ZGih9eHxJgQ8nYVmhM3XJvfnTw54lhFf6mIABi+Xi3jVQEL+p6W637kkxJV2
	 c8+FF/YoTjSHvDmmTFv8OSmeUoGydJfJPVJeTl9Bm9v7OUYR8ipbjQv9xgkfPwvl2k0jj
	 ZQ88GgOaIqubBApvPBKjsPynjjSC2sBKCweC+7GgUhMpG/bKlXlBmGyc8827NCv8iWSAL
	 d8SczbmaQMA6OL0ade/h+wn6jbety1GprU0k1dbNmqEuBzBlX9DHA4RbTMPp14SzuGOwh
	 vGgvnhZBuDyUpRU/dCNqU2Te94zi8fjC2y9DHoeCpQJCdKiB6/PN9iOuMoECabNMHWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D/mA1lhX";
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD8B606A682
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BD8B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D/mA1lhX
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so7396998b3a.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 23:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798615992; x=1799220792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pTewqNVc1ujycamXXLqTGE/5RI1jXOnTzPqDlo6RsDo=;
        b=D/mA1lhXIOyxyOYjAmd3/bEswzTR5uPf6ghhnyL+QyEVZqrOiTV4LiBOOVGrLM/5eV
         MiB5eA5lx60U2EREq0ctjRWgGUwWT/p8j/fk2QZ3Q54/IrjipXoB4kN5zWSPrxHGQCim
         p/9G3HyZB6aMpVpLKPUWboBnoX99gO9318jfAeW27YWEGl8C3tD6CISp8wbV/MBXZsgZ
         33r/h4/Djcb+/dMf4HkSWyftv88wsfuAKELMF7M1IOEuBjqDnYAataAcT2AV2qh9S3hl
         AnKuVMQvfq8cv8PCleX76kk7HlQget+8Jf4dFirqPpkGYw7OXF+aRyMjv5KcoFixgRsX
         ShSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798615992; x=1799220792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pTewqNVc1ujycamXXLqTGE/5RI1jXOnTzPqDlo6RsDo=;
        b=MClRwaRZjdeC5kNJa3r8K1CCnkgazlJ29IK8qo2Cspm625TbpRAoMK9I8NtPxm8StR
         n3XebWfaAlWpdQnR51mIkRFnug3g5IpSetm83FH5QSDTYKnPvsTk09cLyctTbdG/RJlb
         3LpAUYiNFqPlePa7GrWn+URisfhI2WZFXd92Zq7ORabjqat1Oh3ZExsOKQUjp/BflQi4
         N8tcp1PC9pLSd76Ql2cVpYbVufLxcprFv5viQEcNwOyZjKeQRWFelw0YsBM7YacwKEED
         xSo0As2wJLnYaYrUswXsjvSti6vAxiVF63iirXHhqqtKPpnBZ1kl8BXkR1G0Klku0B9s
         2rkA==
X-Forwarded-Encrypted: i=1; AL+hErGWwRht87zptTLowza9AZb/nFqcVGY0ipkt3j8u3XLK6arFBEqgyr/h7JIT/3neZ+nREvKBbD0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYQI7w8HRWHadDv49PuJbMUSCwNnheYXyxqD0M6RGpNmTgE3MM
	iZxVkjMkSZeIYlSByYcBdTTQWlCV4Y84wAHFQHBJyNpcqmnP/P2rQVY9
X-Gm-Gg: AZFdTZdQxZQJYsmbS6HuB92+dyaxo+S0Ld3GbXlvn7vASX9EHoOz/+2ChIcg2HmeV1h
	kgWBOsphvpDCoSW5zAmG524D72FDqqsOE53QvkSrS4SmyxOOyPcbr6JxkWdCdF9u/zCxHZ7/kR9
	CJ/WIrNi7aOjPj6ieMFDGSmKRMu44n1nYCh9q60F0Tq+JNa3WIWGZ9voyakI3yVaedQj7TKIBM9
	LrymguGG0AdJcJIzLvI6t3mUTJr3jckcPIG/REzHt5qjC/vWL7yZAjKRClv3koZ+jeHf1OqHt1H
	ocOxKJSybVFhj7/BLgvwZqCwuryEpFvHYEN2I8pQCvbh5OmkUieGIegBI8jXgJHtK/6gWSQ/c2S
	Vu6iVhHqHyOXvU2Q6+772OBCkXE2zkpu2tvRVj70NUcpOm76IgXoufAYHMgOpLmGxww2XHk8fwR
	Dj/HEVl61kNLPapCKt/rhDrvtTAp3N5yQCpQi6qLArlTws34QhRIUjF0fOa3GbYSAh1eEDgAMrC
	lWLRT7tTp/RgV5eBY8/oql2gOfDJQ62Royw1Q5GeW6auh+71uBNbykSVmnRSapB+Xd4S+yb+jjC
	CQkvZSR50LqL8YDRfp7gM0peDyLXJFpM4RR7r4Mw7nFeKvP8Vb8UD4//n/NYOXwA/RnNiOh+5tx
	guK2Qa6Nyru01PuOb62LuWW8=
X-Received: by 2002:a17:90a:da90:b0:3bc:5228:73cd with SMTP id 98e67ed59e1d1-3bc52287454mr10613068a91.41.1798615992357;
        Tue, 29 Dec 2026 23:33:12 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:3705::57b:1d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm51345725a91.14.2026.12.29.23.33.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 23:33:11 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	netdev@vger.kernel.org
Cc: Xuanqiang Luo <xuanqiang.luo@linux.dev>,
	Victor Nogueira <victor@mojatatu.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>,
	stable@vger.kernel.org,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Subject: [PATCH net v4 2/3] net/sched: cbs: update all instances on link changes
Date: Wed, 30 Dec 2026 15:32:38 +0800
Message-ID: <e9293282585a3cd425ae4f9fe5350c09e482174b.1798609869.git.zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1798609869.git.zhiqizhangg@gmail.com>
References: <cover.1798609869.git.zhiqizhangg@gmail.com>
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

cbs_dev_notifier() stops at the first CBS instance attached to the
notified device. Since new instances are added at the head of cbs_list,
only the most recently created instance refreshes its port_rate on
NETDEV_UP or NETDEV_CHANGE. Older instances continue to calculate
credits and packet transmission times using the previous link speed.

Found by manual source inspection. Reproduce with two software CBS
children under a prio root on a TAP device: cache a 10 Mbit/s link speed,
change the advertised speed to 100 Mbit/s, then bring the device up or
toggle its carrier. With a 50 Mbit/s idleslope, the older instance shapes
at about 8.6 Mbit/s until identical CBS parameters are reapplied.

The CBS instance list is updated by cbs_init() and cbs_destroy(), and
traversed by cbs_dev_notifier(), while RTNL is held. Drop cbs_list_lock,
mirroring the taprio list handling, and walk the list once under RTNL.
Query the port rate lazily when the first matching instance is found,
then store that same rate in every CBS instance attached to the notified
device.

Match the device through the CBS qdisc in q->watchdog.qdisc. The child
qdisc can be noop_qdisc if cbs_graft() fails to allocate its default
replacement; using the child's device would skip that CBS instance.
Sashiko's automated review identified this allocation-failure case by
source inspection.

Keep cbs_set_port_rate() as the helper that stores the rate for an
individual instance, and add cbs_get_port_rate() for the notifier path
that needs to reuse one link-speed query across several instances.

The regression selftest in the next patch fails both NETDEV_UP and
NETDEV_CHANGE cases on the unpatched net base and passes both with this
fix in arm64 QEMU. Both instances then shape at about 50 Mbit/s, while
the unrelated-device control stays near 5 Mbit/s. The original regression
was reproduced without kernel instrumentation or error injection.

A separate failslab run forces the default-child allocation in cbs_graft()
to fail and verifies the noop child through rtnetlink. With that child in
place during the notification, restoring only a FIFO child afterwards
leaves both tests passing. Reverting only the notifier device lookup to
the child makes both tests fail.

Fixes: e0a7683d30e9 ("net/sched: cbs: fix port_rate miscalculation")
Link: https://lore.kernel.org/netdev/179809838966.179043.3670436986782052813@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
Reviewed-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
---
 net/sched/sch_cbs.c | 44 +++++++++++++++++++++++++-------------------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
index b4da23bbc4..85efb7cc4b 100644
--- a/net/sched/sch_cbs.c
+++ b/net/sched/sch_cbs.c
@@ -65,7 +65,6 @@
 #include <net/pkt_sched.h>
 
 static LIST_HEAD(cbs_list);
-static DEFINE_SPINLOCK(cbs_list_lock);
 
 struct cbs_sched_data {
 	bool offload;
@@ -320,27 +319,34 @@ static int cbs_enable_offload(struct net_device *dev, struct cbs_sched_data *q,
 	return 0;
 }
 
-static void cbs_set_port_rate(struct net_device *dev, struct cbs_sched_data *q)
+static s64 cbs_get_port_rate(struct net_device *dev, int *speed)
 {
 	struct ethtool_link_ksettings ecmd;
-	int speed = SPEED_10;
-	s64 port_rate;
 	int err;
 
+	*speed = SPEED_10;
+
 	err = netif_get_link_ksettings(dev, &ecmd);
 	if (err < 0)
 		goto skip;
 
 	if (ecmd.base.speed && ecmd.base.speed != SPEED_UNKNOWN)
-		speed = ecmd.base.speed;
+		*speed = ecmd.base.speed;
 
 skip:
-	port_rate = (s64)speed * 1000 * BYTES_PER_KBIT;
+	return (s64)*speed * 1000 * BYTES_PER_KBIT;
+}
+
+static void cbs_set_port_rate(struct net_device *dev, struct cbs_sched_data *q)
+{
+	s64 port_rate;
+	int speed;
+
+	port_rate = cbs_get_port_rate(dev, &speed);
 
 	atomic64_set(&q->port_rate, port_rate);
 	netdev_dbg(dev, "cbs: set %s's port_rate to: %lld, linkspeed: %d\n",
-		   dev->name, (long long)atomic64_read(&q->port_rate),
-		   speed);
+		   dev->name, atomic64_read(&q->port_rate), speed);
 }
 
 static int cbs_dev_notifier(struct notifier_block *nb, unsigned long event,
@@ -348,26 +354,30 @@ static int cbs_dev_notifier(struct notifier_block *nb, unsigned long event,
 {
 	struct net_device *dev = netdev_notifier_info_to_dev(ptr);
 	struct cbs_sched_data *q;
-	struct net_device *qdev;
 	bool found = false;
+	s64 port_rate = 0;
+	int speed;
 
 	ASSERT_RTNL();
 
 	if (event != NETDEV_UP && event != NETDEV_CHANGE)
 		return NOTIFY_DONE;
 
-	spin_lock(&cbs_list_lock);
 	list_for_each_entry(q, &cbs_list, cbs_list) {
-		qdev = qdisc_dev(q->qdisc);
-		if (qdev == dev) {
+		if (qdisc_dev(q->watchdog.qdisc) != dev)
+			continue;
+
+		if (!found) {
+			port_rate = cbs_get_port_rate(dev, &speed);
 			found = true;
-			break;
 		}
+
+		atomic64_set(&q->port_rate, port_rate);
 	}
-	spin_unlock(&cbs_list_lock);
 
 	if (found)
-		cbs_set_port_rate(dev, q);
+		netdev_dbg(dev, "cbs: set %s's port_rate to: %lld, linkspeed: %d\n",
+			   dev->name, port_rate, speed);
 
 	return NOTIFY_DONE;
 }
@@ -428,9 +438,7 @@ static int cbs_init(struct Qdisc *sch, struct nlattr *opt,
 	if (!q->qdisc)
 		return -ENOMEM;
 
-	spin_lock(&cbs_list_lock);
 	list_add(&q->cbs_list, &cbs_list);
-	spin_unlock(&cbs_list_lock);
 
 	qdisc_hash_add(q->qdisc, false);
 
@@ -456,9 +464,7 @@ static void cbs_destroy(struct Qdisc *sch)
 	qdisc_watchdog_cancel(&q->watchdog);
 	cbs_disable_offload(dev, q);
 
-	spin_lock(&cbs_list_lock);
 	list_del(&q->cbs_list);
-	spin_unlock(&cbs_list_lock);
 
 	qdisc_put(q->qdisc);
 }
-- 
2.54.0 (Apple Git-157)

