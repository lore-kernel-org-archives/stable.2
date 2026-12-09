Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801676;
	b=JDDc1z6EH22eDt/WMfOLNkCFQGtMFxS0Q617MzZbP2m1ze7JJSTBs3ERdwgZGScbv566
	 nNU9SDrwKffNiprkfAtY7TZoa+SPeHXJJhEiypxdvOp6U5RubySWhwXnUEb6YxApigV4y
	 6HMigdWP03RXfN793P7TXPfCEnIwk8DKsWEQuS/00t4ciz4VmoSe/64fq4GBmSUjUTNSo
	 QCUU/SFm1M/UaKi2dD2IAI0jIfzMblq1QNkpYGIhZKQQtdVv/39UtHucCPgE5P5mXAH0D
	 adO6TSHuhUv7KvtXr9HteMw8qoNjlQuSZjT+xdlnJPL2iNVBWZMl/+FY+a1Xo1DQDuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+A7qx2fCU5SWw5OkWup3gxSaoQ+3P0j+UL3vKjCF5xQ=;
	b=FBbgbq+CTtrd1TL4OGTK7UgE74R4BbTWZzmaHdoZ6Tk1cBbrNrYs69OU8cbhuJ3pS7JN
	 xy8k58syc9LhNcUmHnlqE4eIlimfylb+A+dA9B6k4DJRLiaIScSiYwI+Hoh3O4Q/uACX9
	 PCIrk5ztOfjD4Nc7zKOcn7XxBWkA8nAldXY81N2velgWo5zYuuPPno9qY51cKHroIjwAP
	 SQy65iil6PnGuhTF+KviEUM0/MBefmgUVzuzBH6gySC0jDRNk9e95s03gUJAQ4Q3ZfC9O
	 740W2Y5uLSbwt1VRz0CW/XUafZU7gk2YleJnebamlWDooK3VaAjuxsT6nStTGL13aig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=eT4QWbsv;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63F260A2637
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 07:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B63F260A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=eT4QWbsv
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-949680e6d83so65338485a.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 23:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796801674; x=1797406474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+A7qx2fCU5SWw5OkWup3gxSaoQ+3P0j+UL3vKjCF5xQ=;
        b=eT4QWbsvaax/RRgxCV2XCg0yKzgENmprT2vw2cJUzu4uUQNWixX2vaICfyK6lkdw00
         dsWvf0Mpvj6nBxk31D7HF/gzS1rGNhjCwyqfD2i0a2S0U+OBCv8FmI0uphmik5+KQ32f
         Fu9Sh7+LGyqvdArOkrpNmcf9yg2SP2xmRHPkA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801674; x=1797406474;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+A7qx2fCU5SWw5OkWup3gxSaoQ+3P0j+UL3vKjCF5xQ=;
        b=0q17Ns9+YMHeTYTyLDhelfT51wFoQxHBwDO51ytjN1gleJbhpwwiMUc9jjObov8Jbz
         6Ob/s3xFxlN6NkPsHzTRpQviVobrMkMv2hIu7/6pIzynPOJMSe6K/iL6tlhJvyCDkgvC
         6/aO1zqjBkxKT4wNaesWvixEL5FffwciGWkReMEIAV8AiH1szQjZh2dsj1CA2putoXJW
         3Q9wZe2FUdhYSeE1xDOBC8emMvYXIFSkV8mZ2ujkFSdqkuSU33dArRRTJsKf0zzbEedy
         OC8gxdwNs4f4fgvjHqO7xBSPx0jQmw7Nn9dQaz/NJlHApDC+EmkVq50lMVckWSt4BI10
         zahw==
X-Forwarded-Encrypted: i=1; AL+hErE9a29HJWqfrqtk3RWJrqXn3ovaKKzh96huuqi1oCl9WZhXRKPCVtliDQDMG61/SmE7J6aKYpY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RpcholGThyXQ/vFhfq13JvNOGZAwKKPmTAtDj96IQ36r2fCCX
	IVRfIXoVRSirdvbZAvn4FK3lA/g6S1Jn0WheP8OT+TJHcsPmDq+SrMyoMJwjGj91Ew==
X-Gm-Gg: AZFdTZddrtKAMd0Dlf0cBHRMeVWOy1jq8h8ZsAsV3e+W3cSuClWz+cq6Tm4defwb92/
	EbCD6NA7n0U66aTDYMkmGOPCQOChkFpWnFFCOmFa8hNuxAYGBU4c9rULIJ43uxY1sdQsMKiJ6Vx
	tu2utUk6CfDs70943XAwOU++KgbQFj7/KaAEo4rgmq9ePj86hEKIASzQWDdBTPxF+ZZRoUwsomU
	ur4L9QDWov3b3UaNwdvTPUzThPeCT99JcyGFPaFaswOm6l+jYVnQdq2HEnvptbSU2VZatqm4Q6r
	PEC08R8ODPsU9j231Y1IN6Sp1eHcDDlR2IiqynY3YL7nNCadI5YGka5VHXCskAz6vOs0EsEgpQP
	vIlYvfPETUpwY4bbuMLYEBNoDTKG6u4Kxarrc4yh4XmdWQFqNKhV08IL4Jka1fz2pVBhecP71k7
	u4HRgt7V6Pr5B7aNA1KiXR3HkPpMxyR/sqpbpZrrqi9izlqq/uDt8uXviKnBFqPNNN3kvw/dAHN
	42E5dNVTPBvaTuIFPdTjmmEf1svmyzO5BJwjMZUPjG3UOXr9weTth9F9/GDRfeDbJD0Mo9EcZ11
	7m5mhz7fecw7KXpNTiQRCHjzfJzH12EGAHyOp9F6vnHFZ4UNsTYcPXwUvtnycNOcuA+wY+OPGc/
	DfjqU318voMAfVoWXXRqIND79FQtQ8B5/V9thjvBD8Xz/Sn2XJlRlMUtfPe+zEpwLtPJFwb3sVW
	o=
X-Received: by 2002:a05:620a:280f:b0:949:2ac0:2a32 with SMTP id af79cd13be357-94ac2f2fc78mr327757085a.26.1796801674380;
        Tue, 08 Dec 2026 23:34:34 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289c3sm116535585a.22.2026.12.08.23.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:34:33 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Eli Cohen <elic@nvidia.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Victor Nogueira <victor@mojatatu.com>,
	Qihang <q.h.hack.winter@gmail.com>,
	sashiko-bot@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net/sched: cls_api: unwind a failed indirect bind
Date: Wed,  9 Dec 2026 02:33:36 -0500
Message-ID: <CORE-YCVG.v3.r0.20261207115554-1@mojatatu.com>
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

This is a followup of commit 1fac52da5942c ("net: flow_offload:
consolidate indirect flow_block infrastructure") as reported by Sashiko.

The issue:
When an indirect bind fails, tcf_block_bind()'s err_unroll frees the
callbacks that the indirect provider created. flow_indr_block_cb_alloc()
had linked each callback on flow_block_indr_list, but err_unroll leaves
that link in place, so the next flow_indr_dev_unregister() walks the list
and reads freed memory; the cleanup it then runs touches the same freed
node.

The failed bind also leaves the flow_indir_dev_info that
flow_indr_dev_setup_offload() recorded on flow_indir_dev_list. A later
indirect-provider registration replays it and splices into the freed
block's cb_list.

We observed the first on a KASAN kernel with an indirect provider:
"BUG: KASAN: slab-use-after-free in flow_indr_dev_unregister", allocated
from flow_indr_block_cb_alloc() and freed by tcf_block_bind()'s
err_unroll.

The Fix:
Initialise both callback lists when the callback is allocated. On the
failed bind, unlink the callback from flow_block_indr_list under
flow_indr_block_lock unless a concurrent flow_indr_dev_unregister() has
already claimed it; a claimed callback is left to that path, which owns
the free, and every claimed callback pins the block with a reference
until that path runs. The cleanup reads the handoff state under the
block's callback lock. A callback that was never played back, either
from a failed bind or from replaying an existing block when a provider
registers, is unlinked from the block before it is freed. Remove the
flow_indir_dev_info recorded for this bind, matched by the binding
device, so no later registration replays it into a freed block. A
callback records the bind's unlocked_driver_cb setting so the deferred
unbind keeps lockeddevcnt balanced.

Conditions to recreate the bug:
- a shared block offloaded by a device with ndo_setup_tc(), plus a
  classifier without ->reoffload on the same block;
- bind a device without ndo_setup_tc() to that block; the bind fails in
  tcf_block_bind() playback;
- CONFIG_KASAN=y, and a device that registers an indirect provider
  (hardware, or a software provider built for testing);
- removing the indirect provider then walks flow_block_indr_list and reads
  the freed callback; re-registering one replays the stale record.
- CAP_NET_ADMIN in the device's network namespace (unshare -Urn).

Fixes: 1fac52da5942c ("net: flow_offload: consolidate indirect flow_block infrastructure")
Fixes: 74fc4f828769c ("net: Fix offloading indirect devices dependency on qdisc order creation")
Reported-by: Qihang <q.h.hack.winter@gmail.com>
Link: https://lore.kernel.org/netdev/20261013162949.25622-1-q.h.hack.winter@gmail.com/
Link: https://lore.kernel.org/netdev/20261018112955.61470-1-q.h.hack.winter@gmail.com/
Reported-by: Sashiko (gemini) <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261018112955.61470-1-q.h.hack.winter%40gmail.com
Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261018112955.61470-1-q.h.hack.winter%40gmail.com
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Cc: stable@vger.kernel.org
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
Note: this replaces the two earlier postings of this unwinding (Links above)
with the complete change, and folds in the stale-record cleanup from the
companion posting of the same failed-bind path. Both halves are one failed-bind
cleanup, so they ship as one patch; the diff is a full replacement, not a delta
on either earlier posting.

 include/net/flow_offload.h |  6 ++++
 net/core/flow_offload.c    | 63 ++++++++++++++++++++++++++++++++------
 net/sched/cls_api.c        | 49 +++++++++++++++++++++++------
 3 files changed, 98 insertions(+), 20 deletions(-)

diff --git a/include/net/flow_offload.h b/include/net/flow_offload.h
index 70a02ee14308..f08a31cb8c19 100644
--- a/include/net/flow_offload.h
+++ b/include/net/flow_offload.h
@@ -615,6 +615,9 @@ struct flow_block_indr {
 	void				*data;
 	void				*cb_priv;
 	void				(*cleanup)(struct flow_block_cb *block_cb);
+	bool				block_ref;
+	bool				unlocked;
+	bool				claimed;
 };
 
 struct flow_block_cb {
@@ -626,6 +629,7 @@ struct flow_block_cb {
 	void			(*release)(void *cb_priv);
 	struct flow_block_indr	indr;
 	unsigned int		refcnt;
+	bool			bound;
 };
 
 struct flow_block_cb *flow_block_cb_alloc(flow_setup_cb_t *cb,
@@ -640,6 +644,8 @@ struct flow_block_cb *flow_indr_block_cb_alloc(flow_setup_cb_t *cb,
 					       void *indr_cb_priv,
 					       void (*cleanup)(struct flow_block_cb *block_cb));
 void flow_block_cb_free(struct flow_block_cb *block_cb);
+bool flow_indr_block_cb_unlink(struct flow_block_cb *block_cb);
+int flow_indr_dev_remove(void *data, struct net_device *dev, struct Qdisc *sch);
 
 struct flow_block_cb *flow_block_cb_lookup(struct flow_block *block,
 					   flow_setup_cb_t *cb, void *cb_ident);
diff --git a/net/core/flow_offload.c b/net/core/flow_offload.c
index 5071d7fe6ce2..bc838453e22e 100644
--- a/net/core/flow_offload.c
+++ b/net/core/flow_offload.c
@@ -266,6 +266,9 @@ struct flow_block_cb *flow_block_cb_alloc(flow_setup_cb_t *cb,
 	if (!block_cb)
 		return ERR_PTR(-ENOMEM);
 
+	INIT_LIST_HEAD(&block_cb->driver_list);
+	INIT_LIST_HEAD(&block_cb->indr.list);
+
 	block_cb->cb = cb;
 	block_cb->cb_ident = cb_ident;
 	block_cb->cb_priv = cb_priv;
@@ -465,8 +468,10 @@ static void __flow_block_indr_cleanup(void (*release)(void *cb_priv),
 
 	list_for_each_entry_safe(this, next, &flow_block_indr_list, indr.list) {
 		if (this->release == release &&
-		    this->indr.cb_priv == cb_priv)
+		    this->indr.cb_priv == cb_priv) {
 			list_move(&this->indr.list, cleanup_list);
+			this->indr.claimed = true;
+		}
 	}
 }
 
@@ -523,6 +528,7 @@ static void flow_block_indr_init(struct flow_block_cb *flow_block,
 	flow_block->indr.dev = dev;
 	flow_block->indr.sch = sch;
 	flow_block->indr.cleanup = cleanup;
+	flow_block->indr.unlocked = bo->unlocked_driver_cb;
 }
 
 struct flow_block_cb *flow_indr_block_cb_alloc(flow_setup_cb_t *cb,
@@ -586,19 +592,56 @@ static int indir_dev_add(void *data, struct net_device *dev, struct Qdisc *sch,
 	return 0;
 }
 
-static int indir_dev_remove(void *data)
+static int indir_dev_remove(void *data, struct net_device *dev,
+			    struct Qdisc *sch)
 {
-	struct flow_indir_dev_info *info;
+	struct flow_indir_dev_info *cur;
 
-	info = find_indir_dev(data);
-	if (!info)
-		return -ENOENT;
+	/* A record is made once per block, by the first indirect binder; match
+	 * dev and sch too, or a later binder's failure removes it.
+	 */
+	list_for_each_entry(cur, &flow_indir_dev_list, list) {
+		if (cur->data != data || cur->dev != dev || cur->sch != sch)
+			continue;
+		list_del(&cur->list);
+		kfree(cur);
+		return 0;
+	}
 
-	list_del(&info->list);
+	return -ENOENT;
+}
 
-	kfree(info);
-	return 0;
+/* Drop the record of a failed indirect bind so a later provider
+ * registration cannot replay it.
+ */
+int flow_indr_dev_remove(void *data, struct net_device *dev, struct Qdisc *sch)
+{
+	int err;
+
+	mutex_lock(&flow_indr_block_lock);
+	err = indir_dev_remove(data, dev, sch);
+	mutex_unlock(&flow_indr_block_lock);
+
+	return err;
+}
+EXPORT_SYMBOL(flow_indr_dev_remove);
+
+/* True when the caller still owns the callback; false once a concurrent
+ * unregister has claimed it and owns the free.
+ */
+bool flow_indr_block_cb_unlink(struct flow_block_cb *block_cb)
+{
+	bool ours;
+
+	mutex_lock(&flow_indr_block_lock);
+	ours = !block_cb->indr.claimed;
+	if (ours)
+		list_del_init(&block_cb->indr.list);
+	mutex_unlock(&flow_indr_block_lock);
+
+	return ours;
 }
+EXPORT_SYMBOL(flow_indr_block_cb_unlink);
 
 int flow_indr_dev_setup_offload(struct net_device *dev,	struct Qdisc *sch,
 				enum tc_setup_type type, void *data,
@@ -614,7 +657,7 @@ int flow_indr_dev_setup_offload(struct net_device *dev,	struct Qdisc *sch,
 		if (bo->command == FLOW_BLOCK_BIND)
 			indir_dev_add(data, dev, sch, type, cleanup, bo);
 		else if (bo->command == FLOW_BLOCK_UNBIND)
-			indir_dev_remove(data);
+			indir_dev_remove(data, dev, sch);
 	}
 
 	list_for_each_entry(this, &flow_block_indr_dev_list, list) {
diff --git a/net/sched/cls_api.c b/net/sched/cls_api.c
index bd0d635fe3fe..205fcefa4a65 100644
--- a/net/sched/cls_api.c
+++ b/net/sched/cls_api.c
@@ -808,6 +808,7 @@ static void tcf_block_offload_init(struct flow_block_offload *bo,
 
 static void tcf_block_unbind(struct tcf_block *block,
 			     struct flow_block_offload *bo);
+static void tcf_block_refcnt_put(struct tcf_block *block, bool rtnl_held);
 
 static void tc_block_indr_cleanup(struct flow_block_cb *block_cb)
 {
@@ -816,17 +817,33 @@ static void tc_block_indr_cleanup(struct flow_block_cb *block_cb)
 	struct Qdisc *sch = block_cb->indr.sch;
 	struct netlink_ext_ack extack = {};
 	struct flow_block_offload bo = {};
+	bool put;
 
 	tcf_block_offload_init(&bo, dev, sch, FLOW_BLOCK_UNBIND,
 			       block_cb->indr.binder_type,
 			       &block->flow_block, tcf_block_shared(block),
 			       &extack);
+	bo.unlocked_driver_cb = block_cb->indr.unlocked;
+
+	/* bound and block_ref are written under cb_lock; read them there. */
 	rtnl_lock();
 	down_write(&block->cb_lock);
-	list_del(&block_cb->driver_list);
-	list_move(&block_cb->list, &bo.cb_list);
-	tcf_block_unbind(block, &bo);
+	put = block_cb->indr.block_ref;
+	if (!block_cb->bound) {
+		/* Never played back (failed bind, or replayed from an existing
+		 * block): no offload to unwind, but unlink it before freeing.
+		 */
+		list_del_init(&block_cb->driver_list);
+		list_del_init(&block_cb->list);
+		flow_block_cb_free(block_cb);
+	} else {
+		list_del_init(&block_cb->driver_list);
+		list_move(&block_cb->list, &bo.cb_list);
+		tcf_block_unbind(block, &bo);
+	}
 	up_write(&block->cb_lock);
+	if (put)
+		tcf_block_refcnt_put(block, true);
 	rtnl_unlock();
 }
 
@@ -897,8 +914,11 @@ static int tcf_block_offload_bind(struct tcf_block *block, struct Qdisc *q,
 	return 0;
 
 no_offload_dev_inc:
-	if (tcf_block_offload_in_use(block))
+	if (tcf_block_offload_in_use(block)) {
+		if (!dev->netdev_ops->ndo_setup_tc)
+			flow_indr_dev_remove(block, dev, q);
 		goto err_unlock;
+	}
 
 	err = 0;
 	block->nooffloaddevcnt++;
@@ -1642,7 +1662,7 @@ static int tcf_block_bind(struct tcf_block *block,
 			  struct flow_block_offload *bo)
 {
 	struct flow_block_cb *block_cb, *next;
-	int err, i = 0;
+	int err;
 
 	lockdep_assert_held(&block->cb_lock);
 
@@ -1653,10 +1673,10 @@ static int tcf_block_bind(struct tcf_block *block,
 						  bo->extack);
 		if (err)
 			goto err_unroll;
+		block_cb->bound = true;
+		block_cb->indr.unlocked = bo->unlocked_driver_cb;
 		if (!bo->unlocked_driver_cb)
 			block->lockeddevcnt++;
-
-		i++;
 	}
 	list_splice(&bo->cb_list, &block->flow_block.cb_list);
 
@@ -1664,9 +1684,18 @@ static int tcf_block_bind(struct tcf_block *block,
 
 err_unroll:
 	list_for_each_entry_safe(block_cb, next, &bo->cb_list, list) {
-		list_del(&block_cb->driver_list);
-		if (i-- > 0) {
-			list_del(&block_cb->list);
+		/* Unlink first: a freed node must not stay a list neighbour. */
+		list_del_init(&block_cb->list);
+		if (!flow_indr_block_cb_unlink(block_cb)) {
+			/* Claimed by a concurrent unregister, which owns the
+			 * free; pin the block until its cleanup runs.
+			 */
+			refcount_inc(&block->refcnt);
+			block_cb->indr.block_ref = true;
+			continue;
+		}
+		list_del_init(&block_cb->driver_list);
+		if (block_cb->bound) {
 			tcf_block_playback_offloads(block, block_cb->cb,
 						    block_cb->cb_priv, false,
 						    tcf_block_offload_in_use(block),
-- 
2.43.0

