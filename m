Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176968;
	b=Sd0lDAb/DrMZzlMlIS1PNZLjPGoBoL2AN4ZS9wCSyz/vbz40/zTSe3QOtPpcSjDPk+/n
	 JeTp9Tj3HVnLZsMQhXPk2y2a60XX74OSZuHbF2a5eZ0WMtFRQsus50pDANae3xljEXWwv
	 MbL0Gj9Qty80jY5xswXNKVBw0l32G9DndNF9v8TiDKW7aG8tfTaG/+DifPYbKnl2B76oJ
	 FkcBzHI0TQGgR76TnZD6ym/7yzbwhePcybgyl5dH1Y7NsjRl7EvO+Om2oH3cXIYhJ1WnW
	 Lbhnpv48edfQQXM9lJBroVRrttEEiS/3YTluIHmtRVQ40P/YZDeqD+5r27HUNnwK1pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c/5IYy/Iw2OoO/7LdaJ3seewNh8ditpts4l0MghEqSw=;
	b=hNGI66lAoiPLWWQcnldWvu7DlhE0JA08qUqi7dSA14SEJhHE8dcwiFNp+h2fCRutfpP3
	 7UNj3Ft7AU2C/z/0eW/Fvy++Bume7keJqutKBs+iR5LdBe8oy5Y5Co7I90Zp1fMOGjSsG
	 UNuSCjT6ZSLAKeYHZYM1C4YrLfJBDnJHZTb/kbW3D94IAmyvSWd/lhzSvoyRajdeOST/T
	 txg8HKzvIbiJf+45144HA1LW/jxM/kAOuFfH81Em0fFCqyZCUrTG5wgo9ztRE28jf4TtD
	 fQ0Xt4z9+OCZ9/B1LE5/ABrXTpt13VFeLURGJ4nF/WPiVmTkUyG6inaZwwNQMRJox5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bUqIgd/C";
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86340606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 05:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86340606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUqIgd/C
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so2960540b3a.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 21:36:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798176967; x=1798781767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c/5IYy/Iw2OoO/7LdaJ3seewNh8ditpts4l0MghEqSw=;
        b=bUqIgd/C1samVUeLp3UmReNw5P2ilK/V+/o9KDRBxpV4cy3ENVslJN8kX7l+xukZaA
         UgYmNjtC2iPD8Lx8WB1sJqbcyhc3c7KQ9zbHoCMojI+oNqDPR31dv4BS/A0X+8D4wgRu
         SaErqSOVP3Odo8Qls8qZu6fE7wj7H1wTJmKB96FEB7TxGIi588d/kXBtEfarDyQCeDvc
         XtlT9kqG/EdTGP5l6oIej141JgG7YCqVYyzhoQeyva75klpyp6u1xWhmucNpjODGe2iR
         IGZAukYx1LejlnMvapsX3QZIJJ21QcL7WlWv+FvaY9AzxTYjt6up89TVNbDQtMcOk4rS
         knVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798176967; x=1798781767;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c/5IYy/Iw2OoO/7LdaJ3seewNh8ditpts4l0MghEqSw=;
        b=s/BIdyP8HPg4mFe1nvRlXU1wlD15g+eGc19cBJ7wtbMhTuGPsQtEZkL7N6Ubnr9v16
         fg5YrXeISxi/1o8AHNigQWj1Q+49CsLbLNRk0cilurc0YH7x9q4qzsAYNFCkGZDr0uAo
         01hGBdSL/5zZxr4YAn2vRDSEnuCYZb0BjmaUjTm5n/4KMhYNljqBbBljGcBCbQbxGw1y
         MyrnFCOfbVKT9MWITwfVwE6PG+S5NAzd8qZFfZo1PR7uFksSTan27Uu9CKp2nsdxuKTD
         KTYYhQmEFhX9LLT2l1KbgnQj7WOCJ0ChGimwdFcLBgA2zEm078JsEGRVy8PCGqfT1pPw
         Emlw==
X-Forwarded-Encrypted: i=1; AL+hErEhlYaEug15I0yYnTzgP+9FN0Xv8WkIq0L/Xe2HbUYCEb8JpxqeodjjtltsvXO1qVSfRlAOisQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFry9qAcvEwIV1pq6kFI3dwpacu89cZtp9jtxasg53PEXGK6NwI
	WlLBnvb6woUeSt7Dc3bVS5o0PEDeVCPonhK4mVormYrvnclRUQze5lT2
X-Gm-Gg: AZFdTZeHCav9Ow0ZCZwuinMfbc9LY4UJ3+9aybzFm6Ae9AiBmfR2uam7MituNZjTkbB
	VshLApVTNvVynMPrvLc1g4DIFMlE052x3LZm0UNlscOj8KmSSyBDEkKwDU+xg0FaGbr2hpj3zTt
	C9rtnFUlxFCCNI8Jmk35N+5P/NRVmxDwTT8i7Nxmh01R4W0qK4a1rgo1Xl6iHpqFz5Pw/TEqaeB
	+ChFet5vqZP0+xZ9ff7Lw4sCLy/ISk0EfhVSyABImpzt730YWhU4r5xTyP3Y6bRPbwE3AkNYVrI
	PyAda9H9hUmIuGwamtuTpduvlut4jp8Jlz8Hm9RF9iMfEyEILCGkHIG7+QiSxS5GCEQiGhvKbxL
	HVVZqcaRxGbRwtakOh7wcqAOjfcakm0HAbT2weTTBIQxupodTu2NQAHn/0ySD2A3f/HXhbCkTzz
	2JZw9qHWj815p0HxZgHwRNwsTs3lS7Vx3bEIUKIlfxLYtneeRuHfCvBc8rZRoGgKYTmHb1K00pE
	WjsdIDZfsE/EUi/Oo90PIDCjcWTCO0DrDBtup+YhX7ETrun7YjX3Ri1krbhM/WFHT9G1HeuT8F9
	z2JtPO4LsWqUhS5GnSOJypizgjdC5bDq07hOcj6VrdY5wbTenU7eEwJq8xZuA/av4lIfPZYGMkc
	fhBxMwIldXkzQSTeo1Q988RpMaMKWlyCOKdTC
X-Received: by 2002:a05:6a00:3021:b0:8f2:37f7:ddf7 with SMTP id d2e1a72fcca58-8f274da60bemr8871265b3a.19.1798176966517;
        Thu, 24 Dec 2026 21:36:06 -0800 (PST)
Received: from WR5220G5-Peking-BMC.labs.lenovo.com ([103.244.59.5])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b282sm13874085b3a.11.2026.12.24.21.36.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:36:06 -0800 (PST)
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
Subject: [PATCH net v6] net/ncsi: keep the request alive through transmit
Date: Fri, 25 Dec 2026 13:35:59 +0800
Message-ID: <20261225053559.971389-1-xuyuqiabc@gmail.com>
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
the timeout handler can clear nr->cmd. A stale or duplicate response
delivered during the transmit could clear it through the same path.
Taking a local skb reference alone would still leave the transmit
error path using a request slot that may already have been recycled.

Keep a reference to the request across dev_queue_xmit(). RX events are
queued in arrival order and processed by one drainer. While the
transmit result is unknown, ncsi_rcv_rsp() queues an early response in
nr->rsp behind the transmit instead of processing it; later AENs wait
behind it, so a stashed response is applied before events that arrived
after it. On a negative return, unlink and release the request and any
stashed response synchronously and return the error to the caller. On
a nonnegative return, hand the queued response to the RX tasklet or
take a second reference and arm the response timer. RX can claim the
timer reference only if timer_delete() succeeds. If the timer expires,
the timeout callback drops that reference.

Response and AEN handlers run in RX context or in the RX tasklet under
an RCU read lock, never on the sender stack, so a deferred AEN cannot
stop the channel monitor timer from inside its own callback. The
sender holds an RCU read lock across the transmit so device removal
waits for an in-flight sender. Unlink packages and channels with
list_del_rcu() and release them, along with the channel filter arrays,
in RCU callbacks after a grace period; the timeout path takes an RCU
read lock around its package and channel lookup.

Disable the workqueue and RX tasklet before unlinking packages in
ncsi_unregister_dev(), shut down all request timers, flush the queued
RX events and release ndp with kfree_rcu().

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
completed or timed-out requests. A local UML KUnit suite covered
transmit failure, processing an early response after transmit success,
discarding it on transmit failure, duplicate early responses, a
response after the timer was armed, timeout, and applying a later AEN
after an earlier stashed response. It also verified that transmit
failure, early response processing and timeout each took
pending_req_num from one to zero. The reported crash was not reproduced
on hardware and no hardware retest was run.

Fixes: 6389eaa7fa9c ("net/ncsi: NCSI command packet handler")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20261223021806.1409057-1-xuyuqiabc@gmail.com/
Signed-off-by: Yuqi Xu <xuyq21@lenovo.com>
---
Changes in v6:
- Queue RX responses and AEN packets in arrival order and drain them
  from RX context or an RX tasklet; never run handlers on the sender
  stack. Later AENs wait behind a stashed response, and a deferred AEN
  cannot stop the channel monitor timer from inside its own callback.
- Free packages and channels, including the channel filter arrays, in
  RCU callbacks after list_del_rcu().
- Take an RCU read lock around the timeout path's package and channel
  lookup.
- Release request and any stashed response synchronously on transmit
  failure, and keep the request puts inside the sender's RCU read lock.
- Disable the workqueue before removing packages, shut down request
  timers, kill the RX tasklet, flush queued RX events and release ndp
  with kfree_rcu() in ncsi_unregister_dev().
- Fix timer arming and timeout comments, and build with W=1 for both
  allyesconfig and allmodconfig.

 net/ncsi/internal.h    |  18 +++-
 net/ncsi/ncsi-cmd.c    |  53 +++++++---
 net/ncsi/ncsi-manage.c | 140 +++++++++++++++++---------
 net/ncsi/ncsi-rsp.c    | 219 ++++++++++++++++++++++++++++++++---------
 4 files changed, 319 insertions(+), 111 deletions(-)

diff --git a/net/ncsi/internal.h b/net/ncsi/internal.h
index 2c9d1f22c16..35cbaa6d1fb 100644
--- a/net/ncsi/internal.h
+++ b/net/ncsi/internal.h
@@ -6,6 +6,10 @@
 #ifndef __NCSI_INTERNAL_H__
 #define __NCSI_INTERNAL_H__
 
+#include <linux/refcount.h>
+#include <linux/skbuff.h>
+#include <linux/interrupt.h>
+
 enum {
 	NCSI_CAP_BASE		= 0,
 	NCSI_CAP_GENERIC	= 0,
@@ -239,6 +243,7 @@ struct ncsi_channel {
 	} monitor;
 	struct list_head            node;
 	struct list_head            link;
+	struct rcu_head             rcu; /* Deferred free */
 };
 
 struct ncsi_package {
@@ -249,6 +254,7 @@ struct ncsi_package {
 	unsigned int         channel_num; /* Number of channels     */
 	struct list_head     channels;    /* List of channels        */
 	struct list_head     node;        /* Form list of packages  */
+	struct rcu_head      rcu;         /* Deferred free          */
 
 	bool                 multi_channel; /* Enable multiple channels  */
 	u32                  channel_whitelist; /* Channels to configure */
@@ -257,15 +263,15 @@ struct ncsi_package {
 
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
@@ -317,6 +323,7 @@ struct vlan_vid {
 
 struct ncsi_dev_priv {
 	struct ncsi_dev     ndev;            /* Associated NCSI device     */
+	struct rcu_head     rcu;             /* Deferred free              */
 	unsigned int        flags;           /* NCSI device flags          */
 #define NCSI_DEV_PROBED		1            /* Finalized NCSI topology    */
 #define NCSI_DEV_HWA		2            /* Enabled HW arbitration     */
@@ -339,6 +346,9 @@ struct ncsi_dev_priv {
 	struct list_head    channel_queue;   /* Config queue of channels   */
 	struct work_struct  work;            /* For channel management     */
 	struct packet_type  ptype;           /* NCSI packet Rx handler     */
+	struct sk_buff_head rx_events;       /* Ordered RX events          */
+	bool                rx_draining;     /* The queue is being drained */
+	struct tasklet_struct rx_tasklet;    /* Drains RX events           */
 	struct list_head    node;            /* Form NCSI device list      */
 #define NCSI_MAX_VLAN_VIDS	15
 	struct list_head    vlan_vids;       /* List of active VLAN IDs */
@@ -397,7 +407,7 @@ void ncsi_find_package_and_channel(struct ncsi_dev_priv *ndp,
 				   struct ncsi_channel **nc);
 struct ncsi_request *ncsi_alloc_request(struct ncsi_dev_priv *ndp,
 					unsigned int req_flags);
-void ncsi_free_request(struct ncsi_request *nr);
+void ncsi_put_request(struct ncsi_request *nr);
 struct ncsi_dev *ncsi_find_dev(struct net_device *dev);
 int ncsi_process_next_channel(struct ncsi_dev_priv *ndp);
 bool ncsi_channel_has_link(struct ncsi_channel *channel);
@@ -413,6 +423,8 @@ u32 ncsi_calculate_checksum(unsigned char *data, int len);
 int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca);
 int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
 		 struct packet_type *pt, struct net_device *orig_dev);
+void ncsi_rx_init(struct ncsi_dev_priv *ndp);
+void ncsi_rx_schedule(struct ncsi_dev_priv *ndp);
 int ncsi_aen_handler(struct ncsi_dev_priv *ndp, struct sk_buff *skb);
 
 #endif /* __NCSI_INTERNAL_H__ */
diff --git a/net/ncsi/ncsi-cmd.c b/net/ncsi/ncsi-cmd.c
index b3ff37a181d..d00e6f967f9 100644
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
 
@@ -389,20 +393,45 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 	else
 		eth_broadcast_addr(eh->h_source);
 
-	/* Start the timer for the request that might not have
-	 * corresponding response. Given NCSI is an internal
-	 * connection a 1 second delay should be sufficient.
+	/* Hold the RCU read lock across the transmit so device removal
+	 * waits for an in-flight sender. Response and AEN processing is
+	 * queued to the rx tasklet, which takes its own RCU read lock
+	 * for the package and channel lookups while packages and
+	 * channels are released after an RCU grace period. Arm the
+	 * response timer only after dev_queue_xmit() returns a
+	 * nonnegative result and no early response was queued.
 	 */
-	nr->enabled = true;
-	mod_timer(&nr->timer, jiffies + 1 * HZ);
+	rcu_read_lock();
+	skb = skb_get(nr->cmd);
+	spin_lock_irqsave(&ndp->lock, flags);
+	nr->xmit = true;
+	spin_unlock_irqrestore(&ndp->lock, flags);
+
+	ret = dev_queue_xmit(skb);
 
-	/* Send NCSI packet */
-	skb_get(nr->cmd);
-	ret = dev_queue_xmit(nr->cmd);
+	spin_lock_irqsave(&ndp->lock, flags);
+	nr->xmit = false;
 	if (ret < 0) {
-		ncsi_free_request(nr);
+		/* Drop the early response; it is still on rx_events. */
+		if (nr->rsp)
+			__skb_unlink(nr->rsp, &ndp->rx_events);
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		ncsi_put_request(nr);
+		ncsi_rx_schedule(ndp);
+		rcu_read_unlock();
 		return ret;
 	}
-
+	if (nr->rsp) {
+		/* The queued response event owns this reference now. */
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		ncsi_rx_schedule(ndp);
+		rcu_read_unlock();
+		return 0;
+	}
+	refcount_inc(&nr->refs);
+	mod_timer(&nr->timer, jiffies + HZ);
+	spin_unlock_irqrestore(&ndp->lock, flags);
+	ncsi_put_request(nr);
+	rcu_read_unlock();
 	return 0;
 }
diff --git a/net/ncsi/ncsi-manage.c b/net/ncsi/ncsi-manage.c
index c5cf2ca0385..21238619840 100644
--- a/net/ncsi/ncsi-manage.c
+++ b/net/ncsi/ncsi-manage.c
@@ -242,6 +242,15 @@ struct ncsi_channel *ncsi_add_channel(struct ncsi_package *np, unsigned char id)
 	return nc;
 }
 
+static void ncsi_free_channel_rcu(struct rcu_head *head)
+{
+	struct ncsi_channel *nc = container_of(head, struct ncsi_channel, rcu);
+
+	kfree(nc->mac_filter.addrs);
+	kfree(nc->vlan_filter.vids);
+	kfree(nc);
+}
+
 static void ncsi_remove_channel(struct ncsi_channel *nc)
 {
 	struct ncsi_package *np = nc->package;
@@ -249,21 +258,17 @@ static void ncsi_remove_channel(struct ncsi_channel *nc)
 
 	spin_lock_irqsave(&nc->lock, flags);
 
-	/* Release filters */
-	kfree(nc->mac_filter.addrs);
-	kfree(nc->vlan_filter.vids);
-
 	nc->state = NCSI_CHANNEL_INACTIVE;
 	spin_unlock_irqrestore(&nc->lock, flags);
 	ncsi_stop_channel_monitor(nc);
 
-	/* Remove and free channel */
+	/* Remove and free channel after an RCU grace period */
 	spin_lock_irqsave(&np->lock, flags);
 	list_del_rcu(&nc->node);
 	np->channel_num--;
 	spin_unlock_irqrestore(&np->lock, flags);
 
-	kfree(nc);
+	call_rcu(&nc->rcu, ncsi_free_channel_rcu);
 }
 
 struct ncsi_package *ncsi_find_package(struct ncsi_dev_priv *ndp,
@@ -320,13 +325,13 @@ void ncsi_remove_package(struct ncsi_package *np)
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
@@ -360,24 +365,26 @@ struct ncsi_request *ncsi_alloc_request(struct ncsi_dev_priv *ndp,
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
@@ -387,28 +394,28 @@ struct ncsi_request *ncsi_alloc_request(struct ncsi_dev_priv *ndp,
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
@@ -435,33 +442,20 @@ static void ncsi_request_timeout(struct timer_list *t)
 	struct ncsi_cmd_pkt *cmd;
 	struct ncsi_package *np;
 	struct ncsi_channel *nc;
-	unsigned long flags;
 
-	/* If the request already had associated response,
-	 * let the response handler to release it.
+	/* The timer expired, so RX didn't cancel it. The callback owns
+	 * the timer reference, so nr->cmd stays attached until the put.
 	 */
-	spin_lock_irqsave(&ndp->lock, flags);
-	nr->enabled = false;
-	if (nr->rsp || !nr->cmd) {
-		spin_unlock_irqrestore(&ndp->lock, flags);
-		return;
-	}
-	spin_unlock_irqrestore(&ndp->lock, flags);
-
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
+		rcu_read_lock();
+		cmd = (struct ncsi_cmd_pkt *)skb_network_header(nr->cmd);
+		ncsi_find_package_and_channel(ndp, cmd->cmd.common.channel,
+					      &np, &nc);
+		ncsi_send_netlink_timeout(nr, np, nc);
+		rcu_read_unlock();
 	}
 
-	/* Release the request */
-	ncsi_free_request(nr);
+	ncsi_put_request(nr);
 }
 
 static void ncsi_suspend_channel(struct ncsi_dev_priv *ndp)
@@ -1778,6 +1772,7 @@ struct ncsi_dev *ncsi_register_dev(struct net_device *dev,
 	ndp->pending_req_num = 0;
 	INIT_LIST_HEAD(&ndp->channel_queue);
 	INIT_LIST_HEAD(&ndp->vlan_vids);
+	ncsi_rx_init(ndp);
 	INIT_WORK(&ndp->work, ncsi_dev_work);
 	ndp->package_whitelist = UINT_MAX;
 
@@ -1952,6 +1947,52 @@ int ncsi_reset_dev(struct ncsi_dev *nd)
 	return 0;
 }
 
+static void ncsi_shutdown_requests(struct ncsi_dev_priv *ndp)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(ndp->requests); i++) {
+		struct ncsi_request *nr = &ndp->requests[i];
+
+		if (timer_shutdown_sync(&nr->timer))
+			ncsi_put_request(nr);
+	}
+}
+
+static void ncsi_flush_rx_events(struct ncsi_dev_priv *ndp)
+{
+	struct ncsi_pkt_hdr *hdr;
+	struct ncsi_request *nr;
+	struct sk_buff *skb;
+	unsigned long flags;
+
+	for (;;) {
+		spin_lock_irqsave(&ndp->lock, flags);
+		skb = __skb_dequeue(&ndp->rx_events);
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		if (!skb)
+			break;
+
+		hdr = (struct ncsi_pkt_hdr *)skb_network_header(skb);
+		if (hdr->type == NCSI_PKT_AEN) {
+			consume_skb(skb);
+			continue;
+		}
+
+		nr = &ndp->requests[hdr->id];
+		if (nr->rsp != skb) {
+			WARN_ON_ONCE(1);
+			consume_skb(skb);
+			continue;
+		}
+
+		/* The queued response owns one request reference; its
+		 * final put releases the response skb.
+		 */
+		ncsi_put_request(nr);
+	}
+}
+
 void ncsi_unregister_dev(struct ncsi_dev *nd)
 {
 	struct ncsi_dev_priv *ndp = TO_NCSI_DEV_PRIV(nd);
@@ -1960,15 +2001,20 @@ void ncsi_unregister_dev(struct ncsi_dev *nd)
 
 	dev_remove_pack(&ndp->ptype);
 
-	list_for_each_entry_safe(np, tmp, &ndp->packages, node)
-		ncsi_remove_package(np);
-
 	spin_lock_irqsave(&ncsi_dev_lock, flags);
 	list_del_rcu(&ndp->node);
 	spin_unlock_irqrestore(&ncsi_dev_lock, flags);
 
 	disable_work_sync(&ndp->work);
 
-	kfree(ndp);
+	list_for_each_entry_safe(np, tmp, &ndp->packages, node)
+		ncsi_remove_package(np);
+
+	tasklet_kill(&ndp->rx_tasklet);
+
+	ncsi_shutdown_requests(ndp);
+	ncsi_flush_rx_events(ndp);
+
+	kfree_rcu(ndp, rcu);
 }
 EXPORT_SYMBOL_GPL(ncsi_unregister_dev);
diff --git a/net/ncsi/ncsi-rsp.c b/net/ncsi/ncsi-rsp.c
index 84cc8ac0ca2..f00e164d7cc 100644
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
+static int ncsi_process_rsp(struct ncsi_request *nr)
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
@@ -1266,8 +1237,158 @@ int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
 	}
 
 out:
-	ncsi_free_request(nr);
+	ncsi_put_request(nr);
 	return ret;
+}
+
+static void ncsi_rx_drain(struct ncsi_dev_priv *ndp)
+{
+	struct ncsi_request *nr;
+	struct ncsi_pkt_hdr *hdr;
+	struct sk_buff *skb;
+	unsigned long flags;
+	bool aen;
+
+	spin_lock_irqsave(&ndp->lock, flags);
+	if (ndp->rx_draining) {
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		return;
+	}
+	ndp->rx_draining = true;
+
+	for (;;) {
+		skb = skb_peek(&ndp->rx_events);
+		if (!skb)
+			break;
+
+		hdr = (struct ncsi_pkt_hdr *)skb_network_header(skb);
+		aen = hdr->type == NCSI_PKT_AEN;
+		nr = NULL;
+
+		if (!aen) {
+			nr = &ndp->requests[hdr->id];
+			if (nr->rsp != skb) {
+				WARN_ON_ONCE(1);
+				__skb_unlink(skb, &ndp->rx_events);
+				spin_unlock_irqrestore(&ndp->lock, flags);
+				kfree_skb(skb);
+				spin_lock_irqsave(&ndp->lock, flags);
+				continue;
+			}
+
+			/* A stashed response blocks events that
+			 * arrived after it.
+			 */
+			if (nr->xmit)
+				break;
+		}
+
+		__skb_unlink(skb, &ndp->rx_events);
+		spin_unlock_irqrestore(&ndp->lock, flags);
+
+		if (aen)
+			ncsi_aen_handler(ndp, skb);
+		else
+			ncsi_process_rsp(nr);
+
+		spin_lock_irqsave(&ndp->lock, flags);
+	}
+
+	ndp->rx_draining = false;
+	spin_unlock_irqrestore(&ndp->lock, flags);
+}
+
+static void ncsi_rx_tasklet(struct tasklet_struct *t)
+{
+	struct ncsi_dev_priv *ndp = from_tasklet(ndp, t, rx_tasklet);
+
+	rcu_read_lock();
+	ncsi_rx_drain(ndp);
+	rcu_read_unlock();
+}
+
+void ncsi_rx_init(struct ncsi_dev_priv *ndp)
+{
+	skb_queue_head_init(&ndp->rx_events);
+	tasklet_setup(&ndp->rx_tasklet, ncsi_rx_tasklet);
+}
+
+void ncsi_rx_schedule(struct ncsi_dev_priv *ndp)
+{
+	tasklet_schedule(&ndp->rx_tasklet);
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
+	if (hdr->type == NCSI_PKT_AEN) {
+		spin_lock_irqsave(&ndp->lock, flags);
+		__skb_queue_tail(&ndp->rx_events, skb);
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		ncsi_rx_drain(ndp);
+		return 0;
+	}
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
+	if (nr->rsp) {
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		ret = -ENOENT;
+		goto err_free_skb;
+	}
+
+	/* While the transmit result is unknown, keep one early
+	 * response for the sender to process after a successful send.
+	 */
+	if (nr->xmit) {
+		nr->rsp = skb;
+		__skb_queue_tail(&ndp->rx_events, skb);
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		ncsi_rx_drain(ndp);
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
+	__skb_queue_tail(&ndp->rx_events, skb);
+	spin_unlock_irqrestore(&ndp->lock, flags);
+	ncsi_rx_drain(ndp);
+	return 0;
 
 err_free_skb:
 	kfree_skb(skb);
-- 
2.56.1

