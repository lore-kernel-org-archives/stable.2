Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992296;
	b=3FZbqeapVlY8aDkWIKwvz4lJqjFXNp1uBVygu5ky9eM40MMvNn7km4YzSSrhW6NB32KV
	 9hVO59c7tJWHlHZvfi4HJ6aqMdXkdiYbJyD8FuLf+BRFukETWKvAoZX+OnimhYq98GxRL
	 rPazony6eX6s7xKwnBfW36MLA+/QBtsUI0GpXVcTn1isQ8aRTM7nyUaD27uBsq263X526
	 e+1RxDl0b2QvqF+icln+SjG2MUs99zGLJxS5B2VYi755fyJHf/YUvesGxISL8OZnc1qYF
	 MdYl2HDtBTJcQsXr87MNLvJosC8TGXGOmymE1J3EXrgOBWwd7bWlShBezegixjJVU5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SeetXjcFcM/RE5kOLpzi5QAIeBSFAQ6TdOKx6ZRDT1Y=;
	b=vJc4AyG8kIWDJIB+HhMe7wuA5JYp4vAVcbYmIaylUOtll+8zFmi4DkD4SrnRJJLBfnDO
	 OgmB9peerOZkEHmAqMLbOvrmkX9UliiQGO4YYOwij6fP7YM8HPKab/KiVbKnKvikEJ9yS
	 WlPj3TD3zUA3GhpOyKJKanhQXNara2pkPCsn6AiRCaqqbYVu1WmK/fJRqFomO0E591qY6
	 f/4UyFfDdEYDP5FUfEZCR60JZ+/CRpbKln84FH6QSJ8ll9T/Mqmz9qxQowPy+EZGYJ5dK
	 uTSvJ7LKggo1aQb/h7BDoF4LOtV9EAtvWBdGye4Xaof5emC3FVjHBhYUxFlLmWlW11g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i4tnBBEz;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0BC606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E0BC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i4tnBBEz
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1ded16011so839796a12.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 18:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797992295; x=1798597095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SeetXjcFcM/RE5kOLpzi5QAIeBSFAQ6TdOKx6ZRDT1Y=;
        b=i4tnBBEz3Z5+t4W3M5bQXPoo3mTjoxmIVcYuHT1EuevF6kdV/rd9CAzRFglE9V3Chc
         u5PbPMcZ7tth2dvqu/M5pEmgXv6wxVQdCRqYPb1wXqg1enmqaQVw8MWA8fk3mR2q4fhd
         /9zh4OKYeCYffXK7xJjQO3FxmVihi2Lwcn1h1gGhHmc4qeeiwzcHGCxgHyaRR0Q11BMK
         Tog15AZLC3QCfnNIUvWgHpRFmPSFik0/O5d6Q4Z3/e6VPegKAhIB6BA/Xommw8FhJVd2
         fJry1cRHp+3QZkeiAvfGI3F3SJmc1oX1UtPWQlrakjFbbfANECH7SsoM5Bi91up63fHS
         uxEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797992295; x=1798597095;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SeetXjcFcM/RE5kOLpzi5QAIeBSFAQ6TdOKx6ZRDT1Y=;
        b=JpwtbmoyDzUMsclVmrAIceqsw1wjhoywFk3PGFbCCa9I6pIID5roAJqTz9XxB/xyVv
         GnD/GSrAu0BtG5v0m7VvblGaOUGI08uIoB5BQk+vioW9h9vNaNswZYwuTs2YFF9y2KQC
         4HKk1Z6jTnt3V9mK0Ep+IpC29eu4BpkJZADh20WPd4lhIEggae0GyqSTqeMAUqGdxeGj
         9z0qAWx75aYXqnAGezw8mY1LSRKvF51ho9/l32Q0nxBqbbFuQgWFhip+DlKLtEHtGLvK
         JOi2RM3DgSBOqj738seGLT2VGfTVENCULXYQdYRCwgXMlgM7HMb4niBDm2wDtIP3lG82
         5F6A==
X-Forwarded-Encrypted: i=1; AL+hErE301D66BudpIy8s2bnB6UFRaw/8ZQvrfTM/VJSmHzEmwbYr4CYWzkNmYrdEETSa2UJ693B7yI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMHx+swb3i/u4mp8OWKQ0VnholQBxBFsQ4g9JoQnPPkxMSLg1J
	WH38vmsugOV2j8bJVEFrMPUw2eyNreNSVvJ741gJ3cU5YwSzMAXCawYp
X-Gm-Gg: AZFdTZdqVfBC7426BuKBEQtKuMzLJJk9DYk3Nd9Viud9TGDTvbOLxWBvoQm4TnRWXJK
	Ev1i0DC1r17VsRbaZeAJg7T7jLxtnVRNGwHWEMxplEozxkApXPcs50f4KT7t36tBBihAnmFT/n3
	qKUuGval78t86sqnL2HzYYheSQDwX/CtJFXuc2AvjKub580x+mMBH9YXd8FFjGEVgYfNH4MMX2d
	HaoNW5pEclqH9+ho+VJVaFjsDrfZaeBrin3Py+JIgcwna0fi+uHP9n2dMrxff9Qfdj7TdGRIEJ4
	VdcNVX7R2HBgdzlBsmiPTbVaeBOr+K8oES2MZg4GWKM62JrsDwzVEB2gZNT8v8+SU4lUG/XYzeB
	cQHAvhInK2b1I7oolr/ZD7SvR3myj5u/3eqbLAb60ssvSEF5OgXGPnhKzi6v/HNYOmEmQEaA6bA
	E3g0CrUk7wMlxBZstrJ0PVb/EPrkSuiRPiFndPZRmXFTrowEhAk9Y69CebRdFRz2G/PKi/9qwRg
	V4dJ5mPEHeLIa7op74pEZC/Rb85QsxFTGVrcVWiJS6g8jAKzLWNylNyqvKs5pYUz7eaBMprxe9h
	PkqizvqQd8CuFvekGKhZ+IODjjeRiKxp1d1bWLNqS4QKlueNrWY+ADI0n/2VIXkLThj/lJy5X7b
	JC9dUBqB8xuZWqodLlunD0w9pGxB+gjAA4/oxXpY2aaTIn6nTWc7XS2MN6w==
X-Received: by 2002:a05:6a20:94ca:b0:42d:d386:b0ec with SMTP id adf61e73a8af0-430dd41bbe9mr4517466637.47.1797992294477;
        Tue, 22 Dec 2026 18:18:14 -0800 (PST)
Received: from WR5220G5-Peking-BMC.labs.lenovo.com ([103.244.59.5])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a10bsm10106351a12.9.2026.12.22.18.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:18:14 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev@vger.kernel.org
Cc: Samuel Mendoza-Jonas <sam@mendozajonas.com>,
	Paul Fertser <fercerpav@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Gavin Shan <gwshan@linux.vnet.ibm.com>,
	Joel Stanley <joel@jms.id.au>,
	lvsr1@lenovo.com,
	Yuqi Xu <xuyq21@lenovo.com>,
	stable@vger.kernel.org
Subject: [PATCH net v5] net/ncsi: keep the request alive through transmit
Date: Wed, 23 Dec 2026 10:18:06 +0800
Message-ID: <20261223021806.1409057-1-xuyuqiabc@gmail.com>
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

From: Yuqi Xu <xuyq21@lenovo.com>

A NULL pointer dereference in __dev_queue_xmit() was reported on a
shared NCSI port in the field. ncsi_xmit_cmd() arms the response timer
before passing nr->cmd to dev_queue_xmit(). If the timer expires first,
the timeout handler can clear nr->cmd. Taking a local skb reference
alone would still leave the transmit error path using a request slot
that may already have been recycled.

Keep a reference to the request across dev_queue_xmit(). While the
transmit result is unknown, ncsi_rcv_rsp() may stash one early response
in nr->rsp without processing it. On a negative return, release the
request and any stashed response synchronously and return the error to
the caller. On a nonnegative return, process a stashed response or take
a second reference and arm the response timer. RX can claim the timer
reference only if timer_delete() succeeds. If the timer expires, the
timeout callback drops that reference.

The sender holds an RCU read lock from before the transmit until a
stashed response has been processed, so the package and channel lookup
in the response path runs in a read-side critical section. Free
packages and channels with kfree_rcu() after unlinking them with
list_del_rcu(), so a lookup that started before removal finishes before
the memory is released.

Detach the skbs only on the last put. For event-driven requests with
a command skb, decrement pending_req_num and test for zero under
ndp->lock. Request allocation takes the same lock, so a new sender
cannot reuse the slot before both skbs are detached and concurrent
completions cannot lose an update.

Built net/ncsi/ with W=1 for x86-64 allyesconfig and allmodconfig.
A local QEMU/KVM harness ran with four vCPUs, four sender threads per
port, KASAN, lockdep and debug objects enabled. One port completed 32768
command/response round trips. A packet capture matched each of those
commands to its response. All 384 requests on the other port timed out
and were reclaimed. On each port, pending_req_num fell by the number of
completed requests. A local UML KUnit suite covered transmit failure,
processing an early response after transmit success, discarding it on
transmit failure, duplicate early responses, a response after the timer
was armed, and timeout. It also verified that transmit failure, early
response processing and timeout each took pending_req_num from one to
zero. The reported crash was not reproduced on hardware and no hardware
retest was run.

Fixes: 6389eaa7fa9c ("net/ncsi: NCSI command packet handler")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20261221031700.1017931-1-xuyuqiabc@gmail.com/
Signed-off-by: Yuqi Xu <xuyq21@lenovo.com>
---
Changes in v5:
- Free packages and channels with kfree_rcu() after unlinking them
  with list_del_rcu() so a lookup under rcu_read_lock() that started
  before removal completes before the memory is released.
- Add an rcu_head member to struct ncsi_package and struct ncsi_channel
  for the deferred free.

 net/ncsi/internal.h    |  11 +++-
 net/ncsi/ncsi-cmd.c    |  47 +++++++++++----
 net/ncsi/ncsi-manage.c |  65 ++++++++------------
 net/ncsi/ncsi-rsp.c    | 133 ++++++++++++++++++++++++++---------------
 4 files changed, 153 insertions(+), 103 deletions(-)

diff --git a/net/ncsi/internal.h b/net/ncsi/internal.h
index 2c9d1f22c16..817ab42149b 100644
--- a/net/ncsi/internal.h
+++ b/net/ncsi/internal.h
@@ -6,6 +6,8 @@
 #ifndef __NCSI_INTERNAL_H__
 #define __NCSI_INTERNAL_H__
 
+#include <linux/refcount.h>
+
 enum {
 	NCSI_CAP_BASE		= 0,
 	NCSI_CAP_GENERIC	= 0,
@@ -239,6 +241,7 @@ struct ncsi_channel {
 	} monitor;
 	struct list_head            node;
 	struct list_head            link;
+	struct rcu_head             rcu;
 };
 
 struct ncsi_package {
@@ -249,6 +252,7 @@ struct ncsi_package {
 	unsigned int         channel_num; /* Number of channels     */
 	struct list_head     channels;    /* List of channels        */
 	struct list_head     node;        /* Form list of packages  */
+	struct rcu_head      rcu;         /* Deferred free          */
 
 	bool                 multi_channel; /* Enable multiple channels  */
 	u32                  channel_whitelist; /* Channels to configure */
@@ -257,15 +261,15 @@ struct ncsi_package {
 
 struct ncsi_request {
 	unsigned char        id;      /* Request ID - 0 to 255           */
-	bool                 used;    /* Request that has been assigned  */
+	refcount_t           refs;    /* Sender and pending completion   */
 	unsigned int         flags;   /* NCSI request property           */
 #define NCSI_REQ_FLAG_EVENT_DRIVEN	1
 #define NCSI_REQ_FLAG_NETLINK_DRIVEN	2
+	bool                 xmit;    /* Transmit is in progress         */
 	struct ncsi_dev_priv *ndp;    /* Associated NCSI device          */
 	struct sk_buff       *cmd;    /* Associated NCSI command packet  */
 	struct sk_buff       *rsp;    /* Associated NCSI response packet */
 	struct timer_list    timer;   /* Timer on waiting for response   */
-	bool                 enabled; /* Time has been enabled or not    */
 	u32                  snd_seq;     /* netlink sending sequence number */
 	u32                  snd_portid;  /* netlink portid of sender        */
 	struct nlmsghdr      nlhdr;       /* netlink message header          */
@@ -397,7 +401,7 @@ void ncsi_find_package_and_channel(struct ncsi_dev_priv *ndp,
 				   struct ncsi_channel **nc);
 struct ncsi_request *ncsi_alloc_request(struct ncsi_dev_priv *ndp,
 					unsigned int req_flags);
-void ncsi_free_request(struct ncsi_request *nr);
+void ncsi_put_request(struct ncsi_request *nr);
 struct ncsi_dev *ncsi_find_dev(struct net_device *dev);
 int ncsi_process_next_channel(struct ncsi_dev_priv *ndp);
 bool ncsi_channel_has_link(struct ncsi_channel *channel);
@@ -413,6 +417,7 @@ u32 ncsi_calculate_checksum(unsigned char *data, int len);
 int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca);
 int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
 		 struct packet_type *pt, struct net_device *orig_dev);
+int ncsi_process_rsp(struct ncsi_request *nr);
 int ncsi_aen_handler(struct ncsi_dev_priv *ndp, struct sk_buff *skb);
 
 #endif /* __NCSI_INTERNAL_H__ */
diff --git a/net/ncsi/ncsi-cmd.c b/net/ncsi/ncsi-cmd.c
index b3ff37a181d..a2ecbaded1f 100644
--- a/net/ncsi/ncsi-cmd.c
+++ b/net/ncsi/ncsi-cmd.c
@@ -8,6 +8,7 @@
 #include <linux/init.h>
 #include <linux/etherdevice.h>
 #include <linux/netdevice.h>
+#include <linux/rcupdate.h>
 #include <linux/skbuff.h>
 
 #include <net/ncsi.h>
@@ -303,7 +304,7 @@ static struct ncsi_request *ncsi_alloc_command(struct ncsi_cmd_arg *nca)
 	/* Allocate skb */
 	skb = alloc_skb(len, GFP_ATOMIC);
 	if (!skb) {
-		ncsi_free_request(nr);
+		ncsi_put_request(nr);
 		return NULL;
 	}
 
@@ -320,7 +321,10 @@ static struct ncsi_request *ncsi_alloc_command(struct ncsi_cmd_arg *nca)
 int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 {
 	struct ncsi_cmd_handler *nch = NULL;
+	struct ncsi_dev_priv *ndp = nca->ndp;
 	struct ncsi_request *nr;
+	unsigned long flags;
+	struct sk_buff *skb;
 	unsigned char type;
 	struct ethhdr *eh;
 	int i, ret;
@@ -371,7 +375,7 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 	nca->id = nr->id;
 	ret = nch->handler(nr->cmd, nca);
 	if (ret) {
-		ncsi_free_request(nr);
+		ncsi_put_request(nr);
 		return ret;
 	}
 
@@ -389,20 +393,41 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 	else
 		eth_broadcast_addr(eh->h_source);
 
-	/* Start the timer for the request that might not have
-	 * corresponding response. Given NCSI is an internal
-	 * connection a 1 second delay should be sufficient.
+	/* Hold the RCU read lock from before the transmit until any
+	 * deferred response processing is done. RX can stash one early
+	 * response in nr->rsp while the transmit result is not known
+	 * yet, and the lock keeps that handoff inside one read-side
+	 * critical section, so the network synchronization performed
+	 * at device removal still covers the processing. Arm the
+	 * response timer only after the packet has been queued.
 	 */
-	nr->enabled = true;
-	mod_timer(&nr->timer, jiffies + 1 * HZ);
+	rcu_read_lock();
+	skb = skb_get(nr->cmd);
+	spin_lock_irqsave(&ndp->lock, flags);
+	nr->xmit = true;
+	spin_unlock_irqrestore(&ndp->lock, flags);
 
-	/* Send NCSI packet */
-	skb_get(nr->cmd);
-	ret = dev_queue_xmit(nr->cmd);
+	ret = dev_queue_xmit(skb);
+
+	spin_lock_irqsave(&ndp->lock, flags);
+	nr->xmit = false;
 	if (ret < 0) {
-		ncsi_free_request(nr);
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		rcu_read_unlock();
+		ncsi_put_request(nr);
 		return ret;
 	}
+	if (nr->rsp) {
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		ncsi_process_rsp(nr);
+		rcu_read_unlock();
+		return 0;
+	}
+	refcount_inc(&nr->refs);
+	mod_timer(&nr->timer, jiffies + HZ);
+	spin_unlock_irqrestore(&ndp->lock, flags);
+	rcu_read_unlock();
 
+	ncsi_put_request(nr);
 	return 0;
 }
diff --git a/net/ncsi/ncsi-manage.c b/net/ncsi/ncsi-manage.c
index c5cf2ca0385..df812b933cd 100644
--- a/net/ncsi/ncsi-manage.c
+++ b/net/ncsi/ncsi-manage.c
@@ -257,13 +257,13 @@ static void ncsi_remove_channel(struct ncsi_channel *nc)
 	spin_unlock_irqrestore(&nc->lock, flags);
 	ncsi_stop_channel_monitor(nc);
 
-	/* Remove and free channel */
+	/* Remove and free channel after an RCU grace period */
 	spin_lock_irqsave(&np->lock, flags);
 	list_del_rcu(&nc->node);
 	np->channel_num--;
 	spin_unlock_irqrestore(&np->lock, flags);
 
-	kfree(nc);
+	kfree_rcu(nc, rcu);
 }
 
 struct ncsi_package *ncsi_find_package(struct ncsi_dev_priv *ndp,
@@ -320,13 +320,13 @@ void ncsi_remove_package(struct ncsi_package *np)
 	list_for_each_entry_safe(nc, tmp, &np->channels, node)
 		ncsi_remove_channel(nc);
 
-	/* Remove and free package */
+	/* Remove and free package after an RCU grace period */
 	spin_lock_irqsave(&ndp->lock, flags);
 	list_del_rcu(&np->node);
 	ndp->package_num--;
 	spin_unlock_irqrestore(&ndp->lock, flags);
 
-	kfree(np);
+	kfree_rcu(np, rcu);
 }
 
 void ncsi_find_package_and_channel(struct ncsi_dev_priv *ndp,
@@ -360,24 +360,26 @@ struct ncsi_request *ncsi_alloc_request(struct ncsi_dev_priv *ndp,
 	/* Check if there is one available request until the ceiling */
 	spin_lock_irqsave(&ndp->lock, flags);
 	for (i = ndp->request_id; i < limit; i++) {
-		if (ndp->requests[i].used)
+		if (refcount_read(&ndp->requests[i].refs))
 			continue;
 
 		nr = &ndp->requests[i];
-		nr->used = true;
+		refcount_set(&nr->refs, 1);
 		nr->flags = req_flags;
+		nr->xmit = false;
 		ndp->request_id = i + 1;
 		goto found;
 	}
 
 	/* Fail back to check from the starting cursor */
 	for (i = NCSI_REQ_START_IDX; i < ndp->request_id; i++) {
-		if (ndp->requests[i].used)
+		if (refcount_read(&ndp->requests[i].refs))
 			continue;
 
 		nr = &ndp->requests[i];
-		nr->used = true;
+		refcount_set(&nr->refs, 1);
 		nr->flags = req_flags;
+		nr->xmit = false;
 		ndp->request_id = i + 1;
 		goto found;
 	}
@@ -387,28 +389,28 @@ struct ncsi_request *ncsi_alloc_request(struct ncsi_dev_priv *ndp,
 	return nr;
 }
 
-void ncsi_free_request(struct ncsi_request *nr)
+void ncsi_put_request(struct ncsi_request *nr)
 {
 	struct ncsi_dev_priv *ndp = nr->ndp;
 	struct sk_buff *cmd, *rsp;
 	unsigned long flags;
-	bool driven;
+	bool driven, wake = false;
 
-	if (nr->enabled) {
-		nr->enabled = false;
-		timer_delete_sync(&nr->timer);
-	}
+	/* Keep the slot unavailable until the last user detaches both skbs. */
+	if (!refcount_dec_and_lock_irqsave(&nr->refs, &ndp->lock, &flags))
+		return;
 
-	spin_lock_irqsave(&ndp->lock, flags);
 	cmd = nr->cmd;
 	rsp = nr->rsp;
 	nr->cmd = NULL;
 	nr->rsp = NULL;
-	nr->used = false;
+	nr->xmit = false;
 	driven = !!(nr->flags & NCSI_REQ_FLAG_EVENT_DRIVEN);
+	if (driven && cmd && !--ndp->pending_req_num)
+		wake = true;
 	spin_unlock_irqrestore(&ndp->lock, flags);
 
-	if (driven && cmd && --ndp->pending_req_num == 0)
+	if (wake)
 		schedule_work(&ndp->work);
 
 	/* Release command and response */
@@ -435,33 +437,16 @@ static void ncsi_request_timeout(struct timer_list *t)
 	struct ncsi_cmd_pkt *cmd;
 	struct ncsi_package *np;
 	struct ncsi_channel *nc;
-	unsigned long flags;
-
-	/* If the request already had associated response,
-	 * let the response handler to release it.
-	 */
-	spin_lock_irqsave(&ndp->lock, flags);
-	nr->enabled = false;
-	if (nr->rsp || !nr->cmd) {
-		spin_unlock_irqrestore(&ndp->lock, flags);
-		return;
-	}
-	spin_unlock_irqrestore(&ndp->lock, flags);
 
+	/* The timer expired, so neither RX nor TX cancelled it. */
 	if (nr->flags == NCSI_REQ_FLAG_NETLINK_DRIVEN) {
-		if (nr->cmd) {
-			/* Find the package */
-			cmd = (struct ncsi_cmd_pkt *)
-			      skb_network_header(nr->cmd);
-			ncsi_find_package_and_channel(ndp,
-						      cmd->cmd.common.channel,
-						      &np, &nc);
-			ncsi_send_netlink_timeout(nr, np, nc);
-		}
+		cmd = (struct ncsi_cmd_pkt *)skb_network_header(nr->cmd);
+		ncsi_find_package_and_channel(ndp, cmd->cmd.common.channel,
+					      &np, &nc);
+		ncsi_send_netlink_timeout(nr, np, nc);
 	}
 
-	/* Release the request */
-	ncsi_free_request(nr);
+	ncsi_put_request(nr);
 }
 
 static void ncsi_suspend_channel(struct ncsi_dev_priv *ndp)
diff --git a/net/ncsi/ncsi-rsp.c b/net/ncsi/ncsi-rsp.c
index 84cc8ac0ca2..77e20e27c4b 100644
--- a/net/ncsi/ncsi-rsp.c
+++ b/net/ncsi/ncsi-rsp.c
@@ -1165,67 +1165,38 @@ static struct ncsi_rsp_handler {
 	{ NCSI_PKT_RSP_GMCMA,  -1, ncsi_rsp_handler_gmcma   },
 };
 
-int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
-		 struct packet_type *pt, struct net_device *orig_dev)
+static struct ncsi_rsp_handler *ncsi_find_rsp_handler(unsigned char type)
 {
-	struct ncsi_rsp_handler *nrh = NULL;
-	struct ncsi_dev *nd;
-	struct ncsi_dev_priv *ndp;
-	struct ncsi_request *nr;
-	struct ncsi_pkt_hdr *hdr;
-	unsigned long flags;
-	int payload, i, ret;
+	int i;
 
-	/* Find the NCSI device */
-	nd = ncsi_find_dev(orig_dev);
-	ndp = nd ? TO_NCSI_DEV_PRIV(nd) : NULL;
-	if (!ndp) {
-		ret = -ENODEV;
-		goto err_free_skb;
+	for (i = 0; i < ARRAY_SIZE(ncsi_rsp_handlers); i++) {
+		if (ncsi_rsp_handlers[i].type != type)
+			continue;
+		return ncsi_rsp_handlers[i].handler ?
+		       &ncsi_rsp_handlers[i] : NULL;
 	}
 
-	/* Check if it is AEN packet */
-	hdr = (struct ncsi_pkt_hdr *)skb_network_header(skb);
-	if (hdr->type == NCSI_PKT_AEN)
-		return ncsi_aen_handler(ndp, skb);
-
-	/* Find the handler */
-	for (i = 0; i < ARRAY_SIZE(ncsi_rsp_handlers); i++) {
-		if (ncsi_rsp_handlers[i].type == hdr->type) {
-			if (ncsi_rsp_handlers[i].handler)
-				nrh = &ncsi_rsp_handlers[i];
-			else
-				nrh = NULL;
+	return NULL;
+}
 
-			break;
-		}
-	}
+int ncsi_process_rsp(struct ncsi_request *nr)
+{
+	struct ncsi_dev_priv *ndp = nr->ndp;
+	struct ncsi_rsp_handler *nrh;
+	struct ncsi_pkt_hdr *hdr;
+	int payload, ret;
 
+	hdr = (struct ncsi_pkt_hdr *)skb_network_header(nr->rsp);
+	nrh = ncsi_find_rsp_handler(hdr->type);
 	if (!nrh) {
-		netdev_err(nd->dev, "Received unrecognized packet (0x%x)\n",
+		netdev_err(ndp->ndev.dev,
+			   "Received unrecognized packet (0x%x)\n",
 			   hdr->type);
 		ret = -ENOENT;
-		goto err_free_skb;
-	}
-
-	/* Associate with the request */
-	spin_lock_irqsave(&ndp->lock, flags);
-	nr = &ndp->requests[hdr->id];
-	if (!nr->used) {
-		spin_unlock_irqrestore(&ndp->lock, flags);
-		ret = -ENODEV;
-		goto err_free_skb;
-	}
-
-	nr->rsp = skb;
-	if (!nr->enabled) {
-		spin_unlock_irqrestore(&ndp->lock, flags);
-		ret = -ENOENT;
 		goto out;
 	}
 
 	/* Validate the packet */
-	spin_unlock_irqrestore(&ndp->lock, flags);
 	payload = nrh->payload;
 	if (payload < 0)
 		payload = ntohs(hdr->length);
@@ -1266,8 +1237,72 @@ int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
 	}
 
 out:
-	ncsi_free_request(nr);
+	ncsi_put_request(nr);
 	return ret;
+}
+
+int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
+		 struct packet_type *pt, struct net_device *orig_dev)
+{
+	struct ncsi_dev *nd;
+	struct ncsi_dev_priv *ndp;
+	struct ncsi_request *nr;
+	struct ncsi_pkt_hdr *hdr;
+	unsigned long flags;
+	int ret;
+
+	/* Find the NCSI device */
+	nd = ncsi_find_dev(orig_dev);
+	ndp = nd ? TO_NCSI_DEV_PRIV(nd) : NULL;
+	if (!ndp) {
+		ret = -ENODEV;
+		goto err_free_skb;
+	}
+
+	/* Check if it is AEN packet */
+	hdr = (struct ncsi_pkt_hdr *)skb_network_header(skb);
+	if (hdr->type == NCSI_PKT_AEN)
+		return ncsi_aen_handler(ndp, skb);
+
+	if (!ncsi_find_rsp_handler(hdr->type)) {
+		netdev_err(nd->dev, "Received unrecognized packet (0x%x)\n",
+			   hdr->type);
+		ret = -ENOENT;
+		goto err_free_skb;
+	}
+
+	/* Associate with the request */
+	spin_lock_irqsave(&ndp->lock, flags);
+	nr = &ndp->requests[hdr->id];
+	if (!refcount_read(&nr->refs)) {
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		ret = -ENODEV;
+		goto err_free_skb;
+	}
+
+	/* While the transmit result is unknown, keep one early
+	 * response for the sender to process after a successful send.
+	 */
+	if (nr->xmit) {
+		if (nr->rsp) {
+			spin_unlock_irqrestore(&ndp->lock, flags);
+			ret = -ENOENT;
+			goto err_free_skb;
+		}
+		nr->rsp = skb;
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		return 0;
+	}
+
+	/* Only the caller that stops the timer owns its reference. */
+	if (!timer_delete(&nr->timer)) {
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		ret = -ENOENT;
+		goto err_free_skb;
+	}
+	nr->rsp = skb;
+	spin_unlock_irqrestore(&ndp->lock, flags);
+	return ncsi_process_rsp(nr);
 
 err_free_skb:
 	kfree_skb(skb);
-- 
2.56.1

