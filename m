Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033509;
	b=glFSQlKfWN+LdD/+Nta+oIouQIRUPupwc20S3Mp08HvllCTgoyj9aQn/1sdtcLc7JD7V
	 M5trcwEOBdjcr07fWh9Dbyd7tZ5BFXUWbBWZENNJFs2OAXx0QTwHbBg7FkVdAI2DyP9uc
	 +hC/n5ltSsFkHQi6CxPQbeQSAiw4MbjSwrHA/KyO6lV0QTb6rAMQe+uaYKUU0VKuVCWoU
	 fEoN5nfg5LzRwu2LyCkID3DhF7FA7J1ZaupHAXbyhkGcoj7vCOf4VohB/jwRJDzKVrjDk
	 0ezDydENwNO0ytR7WddcV0I+7vR5JJgaK3WSU8uU2BWd6FJ4GsemFaWJKVy7mg+/nGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033509;
	h=DMARC-Filter:DKIM-Signature:To:Date:X-Mailer:X-Lms-Return-Path:
	 Subject:Message-Id:Mime-Version:X-Original-From:Content-Type:Cc:From:
	 Content-Transfer-Encoding;
	bh=6w7vxULUiuKpWRpRtep+sNnOAk4bs7qXvn8oNsesbNI=;
	b=o01zp0v0QcNgDoqtzI1rsrQu3n0Rm9Ps7fS37VEuzNBhB8eLzfamNlufPDcgzzppza6z
	 Cc2Szezud4v0mrqWuf5cqLEOSmtI18u15Qhxw27FKEryZRiwRZvIgQgcP1a+Jwflg39yM
	 d+uXhMdTQN9luM6Y7lweAnoRYFLDF0ng9hYImlL08jcpmoy4YV0GzAeRsu/C/BB6f3Pxu
	 AxeLqXV/X8sXxzB1822AzbD9eA2a8cLfJTXwLDSRhXDFf26PC/8ctthcf398IbxgHqWLB
	 HVeXChDFNzI3UAqIsvHpNcYDpXd8dZUYUTLqWi+3aMlJu+ZW+R6YelQJcG7W2Kx4P3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=oHCFKxlR;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5339F606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5339F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=oHCFKxlR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796033503; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=6w7vxULUiuKpWRpRtep+sNnOAk4bs7qXvn8oNsesbNI=;
 b=oHCFKxlR1ysV1EIn0L4rbXLKSw8qs0h8os0gS+K93CDfeQDqDrVtkN0ZXuhWifReSHbc9u
 VhkCN6AwaGzpop2oUqu38SoGYr3htDawAdoB8lQ0p7SNcruGVU7+pUveUDHyULrBuYJC9u
 22XdT8yZl12Cep2aSfriapFjxANP+fyWpEhZfRoXYURUFC/XfHbJsSO4qNStc/0BF3nzhq
 1nGj4pX71FAY5wsLwRBY1/C81uVEE52nHkFiQ6eRrm8iVbN3APd73VMXiEW7EiiA1Ed3PO
 bU0YRxvbY2/JHwF8y0wKAtSArLwVgvyNvWKNJeKyKOnjp8GIRuTh8YdvyB0drw==
To: <netdev@vger.kernel.org>, "Andrew Lunn" <andrew@lunn.ch>, 
	"Jakub Kicinski" <kuba@kernel.org>
Date: Mon, 30 Nov 2026 18:11:20 +0800
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Lms-Return-Path: <lba+26b0d4bdd+795824+vger.kernel.org+zhaogongyi@bytedance.com>
Subject: [PATCH net] ethtool: tsinfo: avoid holding a netdev reference across dumps
Message-Id: <20261130101120.71070-1-zhaogongyi@bytedance.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: "Zhao Gongyi" <zhaogongyi@bytedance.com>, 
	"David S . Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, 
	"Willem de Bruijn" <willemb@google.com>, 
	"Simon Horman" <horms@kernel.org>, 
	"Kory Maincent" <kory.maincent@bootlin.com>, 
	"Hui Peng" <benquike@gmail.com>, <stable@vger.kernel.org>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Content-Transfer-Encoding: 7bit

A syzkaller workload issuing filtered TSINFO dumps reproduced a device
unregister stall on arm64. A reduced six-call syzkaller program also
reproduced the stall. With CONFIG_NET_DEV_REFCNT_TRACKER enabled, the
remaining tracked reference was attributed to ethnl_tsinfo_start():

  unregister_netdevice: waiting for syz_tun to become free. Usage count = 2
  ref_tracker: netdev@0000000068a552dd has 1/1 users at
       netdev_get_by_index+0x54/0x98
       ethnl_parse_header_dev_get+0xb0/0x2d4
       ethnl_tsinfo_start+0x7c/0x164
       genl_start+0x124/0x1a8
       __netlink_dump_start+0x17c/0x2bc

Filtered dumps retain this reference from .start() until .done(), making
device removal depend on dump completion or socket teardown. This does
not require a multi-skb reply: the initial netlink_dump() can fail its
allocation or receive-buffer checks before calling .dumpit(), leaving
the dump active for a later recvmsg() or socket release.

Save the requested ifindex and release the parsed reference in .start().
Look up the device under the ops compat lock for each dump callback,
validating registration and namespace state before accessing it. Return
-ENODEV if the device is no longer available.

On the older arm64 test kernel, replays of the reduced syzkaller
program with this fix reported no crash in a 30-second run and a
six-minute run.

Fixes: b9e3f7dc9ed9 ("net: ethtool: tsinfo: Enhance tsinfo to support several hwtstamp by net topology")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
---
Earlier proposal by Hui Peng:
  https://lore.kernel.org/netdev/20260919204803.2811673-1-benquike@gmail.com/
Maintainer feedback:
  https://lore.kernel.org/netdev/20260924090715.029f1550@kernel.org/

This version uses the ops-compat lookup helper to validate the device
under the lock.

Runtime testing used the older arm64 setup tagged
 af32da41b0327b9c6a37856ba82b6760d6c8d10e-mpam-workaround,
rather than the net/main base below. The unpatched failure is from
November 28; the fixed replays are from November 30. Contemporaneous
Image/config hashes are missing for the unpatched run, so these
records do not establish a paired runtime test on the submission base.

Build comparison on the net/main base used arm64 GCC 8.3 / binutils
2.31.1, W=1, and allyesconfig/allmodconfig with CONFIG_WERROR=n.
Clean builds before and after this patch produced identical warning
and error diagnostics in each configuration. tsinfo.o compiled without
diagnostics. All four full builds failed at the same EFI zboot link:
  ld: unknown architecture of input file 'arch/arm64/boot/vmlinuz.o'
      is incompatible with aarch64 output

 net/ethtool/tsinfo.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/net/ethtool/tsinfo.c b/net/ethtool/tsinfo.c
index c9b680a9cc3fd080f032e3b38dd6afc4999eed14..5e3939ac4408a4d9523e348846e112a82902c5cc 100644
--- a/net/ethtool/tsinfo.c
+++ b/net/ethtool/tsinfo.c
@@ -297,6 +297,7 @@ struct ethnl_tsinfo_dump_ctx {
 	bool				netdev_dump_done;
 	unsigned long			pos_phyindex;
 	enum hwtstamp_provider_qualifier pos_phcqualifier;
+	int				req_ifindex;
 };
 
 static void *ethnl_tsinfo_prepare_dump(struct sk_buff *skb,
@@ -476,10 +477,12 @@ int ethnl_tsinfo_dumpit(struct sk_buff *skb, struct netlink_callback *cb)
 	struct net *net = sock_net(skb->sk);
 	int ret = 0;
 
-	if (ctx->req_info->base.dev) {
-		struct net_device *dev = ctx->req_info->base.dev;
+	if (ctx->req_ifindex) {
+		struct net_device *dev;
 
-		netdev_lock_ops_compat(dev);
+		dev = netdev_get_by_index_lock_ops_compat(net, ctx->req_ifindex);
+		if (!dev)
+			return -ENODEV;
 		ret = ethnl_tsinfo_dump_one_net_topo(skb, dev, cb);
 		netdev_unlock_ops_compat(dev);
 		return ret;
@@ -530,6 +533,12 @@ int ethnl_tsinfo_start(struct netlink_callback *cb)
 		goto err_dev_put;
 	}
 
+	if (req_info->base.dev) {
+		ctx->req_ifindex = req_info->base.dev->ifindex;
+		ethnl_parse_header_dev_put(&req_info->base);
+		req_info->base.dev = NULL;
+	}
+
 	ctx->req_info = req_info;
 	ctx->reply_data = reply_data;
 	ctx->pos_ifindex = 0;

base-commit: e2fb9368a41662bc54624f9be87ea8989b109306
