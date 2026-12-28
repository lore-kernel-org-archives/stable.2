Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444397;
	b=hu0I2KRzMHttX4+/bcY2oFIl1qoAL9tinGlPZ+V8iRROnECKvooifqDRWs+RM8jcf8S1
	 NPh4s4Cjr24H6Of8Xj+3YL0Ydnxrobv+WwGitlryOQ71gCHw5YtT4OwvObmvAYu8iLB9R
	 xlS6qoYQshleQF3+11wCylBFcmv6G//a/W1k6u/50LXjTXJ4+IYT6qihWtoKL9zghSFW4
	 Ukesw280OMjoDtE6zuO78V3xEDylcWgRyt3bJ9uPxZ8Id/WP2FaiWBrT2tLljvI8CMVec
	 ATjnklH3dgZPhzZ0VgYatKIYv64Prk4RmWzVkdMlmEsQYsh5xYkotx95EQ3Om+eFr5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U2Ni89cPpHV7LaURuuEECuIxOejpWvwTYlkjmxqnuqE=;
	b=Bi5tnJTaRKXXry4thrgCRY5oEqpZ4oPkVxNvNPdXTVjcayKnJIDizlhMJgcYg0HgeQkz
	 GTlN/35f6qahyE3I8QSuFeM/XC97IHCMM31j/XqZw/AGSY4EXLmHxLHmlMbk5Ep7lq3uh
	 U1SlSNc9VdjqWJhAKUXt14xd+E8jBzQgefiwqUiLt7LWBJ/4xdVcfLB0L+UKeTt50zXYu
	 Z4gCC3s0PyQfqaPvfpQ0q3fBkbYFW+dA/6Lkf6vzN1Ioxe9FwskTW52NtlgMDCWSQwX6K
	 bhVcVYOEOnPVY8UG53dCPMo54GrC/a3rqxP1x8UuVehW347LDbEh/0C7+VCPZPS8tpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RZ5O7nsX;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30795606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 07:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30795606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RZ5O7nsX
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso2208493a91.2
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 23:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798444394; x=1799049194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U2Ni89cPpHV7LaURuuEECuIxOejpWvwTYlkjmxqnuqE=;
        b=RZ5O7nsXQlbWobT2D1xfNZic/o/pm6YwMPDZ3PNscHOT7YvAkepghv10UF4Z83MH9b
         kN8OA9COL9cHlhY7vthdL19q7TeVg94c2wZ7p2/xvFKE4pIgy+lnFxvF3DubV6quhpMa
         y3p95XfNYkIeNuO9cOBKz2pHBbDk/996ChbiqgaVL8H6ILcsrj2WV0crtjfR9z8SFMJ/
         03Ov+iLstgII0dWrbW1FpUjaVHVpkTCiMwyDg0vQh2QlCT9mvwWvEPRrra8TB3W+dDQl
         ujoFH/rmaK6zNVvThZbMeRDkEozGQOCoGr11B75kTArLTZHTpUftThT5SNUW9uqtg/ly
         jdRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444394; x=1799049194;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U2Ni89cPpHV7LaURuuEECuIxOejpWvwTYlkjmxqnuqE=;
        b=mGgDy6xM/vmHEdTexOEwPKBJSLHM4G/4VgmeZdTV1gv7U/3mgMOFBCjblSTScr4I1/
         IspVPnUtN1kR0O8GXqYX6AgcaJ+aviOxJyFjTf+zPWtryEvKqhlMdFRTfV5T4jAi0vjD
         ipzzR3BFCEY60vZtSjPJY8pvmembb1K/tI5NaUTpXRtwoPVMdTNbwGiiVldsExI/mnlZ
         +9CXRjzXlOPXKqFA6s17Tu6DQPXhhLQ7LLT7RXyjJD3Y1FHvlA5PK3vIwpQrYiQt0xq2
         BORCxGuYoHpMlk6Kd1b8MeOAJ96FKTYiXT+CvVv2WdeePMela4FbtzHy7DexymqcXuOj
         NOSA==
X-Forwarded-Encrypted: i=1; AL+hErFZUWLb886w+KiGK7s8uexU6yaKTJY5wzl3m0jb9q5THv7+SXCT3Ja8hh1Vg68vwZurYBh2acQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbLUrST6OPzv/SS4j+KzpQVSD21aTGwRf/6kIJwNbNTGMMk0+6
	Qy50sVBldkRgnpczpPjttyAVNAIjoCFecdpEO8V66IaRUDqOzONe3Zsa
X-Gm-Gg: AZFdTZdcJ/0OfMgdCje/2JPj7xSuKekjEw3TgliwbG08FXbNu6E2707Q3WwiLrfb5GP
	YwnT2Iwj6H/2aCcOtLjiQQznMpJJLpeTXCU9n3acgf8psREMx08dWEa4Wv6OhAN2ISXeEoI1ZBf
	JycQfOj/teLYWWpF3I69Ilc0sx85frY2zrZDztt1aPwkqL7abupo+dRakCzKX6TNSrGDLB0cTjF
	xAStEs98FcZyqhxsvFPlt/DsywyIFClsvtPTeiX1CpUviiPwCYxh5CVXCeif62XAkIuigRjIsH1
	fjXa2pZYx+LgX1Hi8+GOoTiAM2tuklmNe3Y98UWtq4lMQwZb+SK014Ly52DIhu6CtFzE9a9FMwv
	9q3PGDWddoF/MpSvvH7GO8Qr0okTBWYs2Xzu9vH9VC0lD8l5nPFCRE3+EFRSEAe+DGaG/6oNrNx
	Iup4sZ+zGNO+O9yJVIeogRmppNFHbuB6ucewrr1fE/efUHgySsNJbz/iqJ4CxFdBXwhL7Zt2+v+
	vf5foKCwt9YJ0ClRN1ZE188QuTf+bkvCUvozImsiQpodGg/6smNXf9FMCHcMXotMB3ultcPnCJV
	j0+Sj24OIlPS1nrHKNZmIq8WGupTZnjin8JGBZdWIR3bDV/xa68vH8PX/4CQHL9c4WZ47XtcuDO
	0g/FNeU3w0SkiIhLuZWUE9+giD5NfkHgHDizS
X-Received: by 2002:a17:90b:3c02:b0:3b9:736f:d6ed with SMTP id 98e67ed59e1d1-3bbbaed25acmr12659405a91.2.1798444394016;
        Sun, 27 Dec 2026 23:53:14 -0800 (PST)
Received: from WR5220G5-Peking-BMC.labs.lenovo.com ([103.244.59.5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm40891772a91.17.2026.12.27.23.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:53:13 -0800 (PST)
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
Subject: [PATCH net v7] net/ncsi: keep the request alive through transmit
Date: Mon, 28 Dec 2026 15:53:06 +0800
Message-ID: <20261228075306.2010545-1-xuyuqiabc@gmail.com>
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
queued in arrival order and processed by one drainer. The queue is
bounded, the drain runs in bounded batches, and a shared skb is cloned
before it is queued. While the transmit result is unknown,
ncsi_rcv_rsp() queues an early response in nr->rsp behind the transmit
instead of processing it; later AENs wait behind it, so a stashed
response is applied before events that arrived after it. On a negative
return, unlink and release the request and any stashed response
synchronously and return the error to the caller. On a successful
return, hand the queued response to the RX tasklet or take a second
reference and arm the response timer. A positive qdisc return is
converted with net_xmit_errno(), so a dropped packet takes the error
path. RX can claim the timer reference only if timer_delete() succeeds.
If the timer expires, the timeout callback drops that reference.

Response and AEN handlers run in RX context or in the RX tasklet under
an RCU read lock, not directly from the sender after dev_queue_xmit(),
so a deferred AEN cannot stop the channel monitor timer from inside
its own callback. The sender holds the RCU read lock from the start of
ncsi_xmit_cmd() through the transmit so teardown waits for an
in-flight sender; new senders are rejected with -ENODEV once stopping
is set. Netlink and VLAN lookups take a device reference while using
ndp.

Run channel selection and every configure and suspend step on the
state machine work item. External callers only queue channels and
reserve an idle work item under ndp->lock before waking it; channel
dequeue, active-channel ownership and state transitions stay
serialized by the work item. Reset and probe take the same ownership
before dropping ndp->lock, and link reporting does not write
nd->state. A response completion can requeue the work item before the
current step publishes the next nd->state; the work item is not
reentrant, so the requeued step observes the updated state. On
configure or suspend failure, restore a consistent channel state,
restart the monitor when the channel stays ACTIVE, account for
outstanding event-driven requests, release active-channel ownership
and hand recovery to a single work item pass before reporting the link
down. Shared flag updates take ndp->lock, the final request put wakes
the worker under that lock, and reset marks itself executing before
scanning channels. An aborted operation cancels only the reset it was
executing, preserving reset requests deferred by another operation or
during the reset; synchronous transmit failures do not requeue the
state machine worker.

Unlink packages and channels with list_del_rcu(), remove channels from
the channel queue, and release them, along with the channel filter
arrays, in RCU callbacks after a grace period; the netlink-driven
timeout path takes an RCU read lock around its package and channel
lookup and derives the fallback package ID from the network header.

In ncsi_unregister_dev(), set stopping, wait for lookup references,
disable the workqueue, wait for an RCU grace period, kill the RX
tasklet, stop all channel monitors, unlink packages, shut down all
request timers, flush the queued RX events, release tracked VLAN IDs
and release ndp with kfree_rcu().

In ftgmac100_remove(), take rtnl_lock(), save priv->ndev, clear it and
call ncsi_unregister_dev() before unregister_netdev(); ftgmac100_open()
and ftgmac100_stop() use a local snapshot of priv->ndev.

Detach the skbs on the last put, except that ncsi_flush_rx_events()
clears nr->rsp under ndp->lock and releases that queued response before
dropping the request reference. For event-driven requests with a
command skb, decrement pending_req_num and test for zero under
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
Link: https://lore.kernel.org/r/20261225053559.971389-1-xuyuqiabc@gmail.com/
Signed-off-by: Yuqi Xu <xuyq21@lenovo.com>
---
Changes in v7:
- Hold the RCU read lock from the start of ncsi_xmit_cmd(); reject new
  senders with -ENODEV and stop scheduling the RX tasklet once stopping
  is set.
- Take a device reference in netlink and VLAN lookups; teardown waits
  for lookup references before tearing down.
- Wrap RCU list walks in registration, netlink and VLAN lookups in RCU
  read-side sections.
- Set stopping, disable work, wait for an RCU grace period, kill the RX
  tasklet and stop all channel monitors before unlinking packages in
  ncsi_unregister_dev(); then shut down request timers, flush queued RX
  events, release tracked VLAN IDs and release ndp with kfree_rcu().
- Validate and detach the queued response under ndp->lock in
  ncsi_flush_rx_events().
- Always synchronize the channel monitor timer in
  ncsi_stop_channel_monitor().
- Bound the RX event queue, drain in bounded batches, and unshare the
  skb before queueing it.
- Remove channels from the channel queue before scheduling their RCU
  free callback.
- Run channel selection and configure/suspend steps on ndp->work;
  external callers reserve the idle worker, reset/probe take ownership
  before dropping ndp->lock, and link reporting does not change state.
  Failures restore channel state, account for pending requests, hand
  recovery to one work item pass, and preserve reset demand raised
  during an executing reset while suppressing failure-generated wakeups.
  Wakeups and reset execution ownership are published under ndp->lock,
  and only successful channel selection is handed off by reset.
- Convert positive dev_queue_xmit() qdisc returns with net_xmit_errno().
- Take rtnl_lock(), save and clear priv->ndev in ftgmac100_remove(), and
  use a local snapshot in ftgmac100_open()/ftgmac100_stop().
- Use skb_network_header() in the timeout fallback package ID and drop
  the stray get_net() references in netlink handlers.
- Fix the sender and unregister order comments.

 drivers/net/ethernet/faraday/ftgmac100.c |  20 +-
 net/ncsi/internal.h                      |  27 +-
 net/ncsi/ncsi-aen.c                      |   2 +-
 net/ncsi/ncsi-cmd.c                      |  92 ++++-
 net/ncsi/ncsi-manage.c                   | 495 ++++++++++++++++++-----
 net/ncsi/ncsi-netlink.c                  | 106 +++--
 net/ncsi/ncsi-rsp.c                      | 256 +++++++++---
 7 files changed, 795 insertions(+), 203 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 6d2fe5c2f39..2d94b0a547a 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -1561,6 +1561,7 @@ static int ftgmac100_mii_probe(struct net_device *netdev)
 static int ftgmac100_open(struct net_device *netdev)
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
+	struct ncsi_dev *nd = priv->ndev;
 	int err;
 
 	/* Allocate ring buffers  */
@@ -1610,12 +1611,12 @@ static int ftgmac100_open(struct net_device *netdev)
 		/* If we have a PHY, start polling */
 		phy_start(netdev->phydev);
 	}
-	if (priv->use_ncsi) {
+	if (nd) {
 		/* If using NC-SI, set our carrier on and start the stack */
 		netif_carrier_on(netdev);
 
 		/* Start the NCSI device */
-		err = ncsi_start_dev(priv->ndev);
+		err = ncsi_start_dev(nd);
 		if (err)
 			goto err_ncsi;
 	}
@@ -1640,6 +1641,7 @@ static int ftgmac100_open(struct net_device *netdev)
 static int ftgmac100_stop(struct net_device *netdev)
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
+	struct ncsi_dev *nd = priv->ndev;
 
 	/* Note about the reset task: We are called with the rtnl lock
 	 * held, so we are synchronized against the core of the reset
@@ -1657,8 +1659,8 @@ static int ftgmac100_stop(struct net_device *netdev)
 	netif_napi_del(&priv->napi);
 	if (netdev->phydev)
 		phy_stop(netdev->phydev);
-	if (priv->use_ncsi)
-		ncsi_stop_dev(priv->ndev);
+	if (nd)
+		ncsi_stop_dev(nd);
 
 	ftgmac100_stop_hw(priv);
 	free_irq(netdev->irq, netdev);
@@ -2102,13 +2104,19 @@ static int ftgmac100_probe(struct platform_device *pdev)
 static void ftgmac100_remove(struct platform_device *pdev)
 {
 	struct net_device *netdev;
+	struct ncsi_dev *nd;
 	struct ftgmac100 *priv;
 
 	netdev = platform_get_drvdata(pdev);
 	priv = netdev_priv(netdev);
 
-	if (priv->ndev)
-		ncsi_unregister_dev(priv->ndev);
+	rtnl_lock();
+	nd = priv->ndev;
+	priv->ndev = NULL;
+	rtnl_unlock();
+
+	if (nd)
+		ncsi_unregister_dev(nd);
 	unregister_netdev(netdev);
 
 	/* There's a small chance the reset task will have been re-queued,
diff --git a/net/ncsi/internal.h b/net/ncsi/internal.h
index 2c9d1f22c16..6417f5da484 100644
--- a/net/ncsi/internal.h
+++ b/net/ncsi/internal.h
@@ -6,6 +6,11 @@
 #ifndef __NCSI_INTERNAL_H__
 #define __NCSI_INTERNAL_H__
 
+#include <linux/interrupt.h>
+#include <linux/refcount.h>
+#include <linux/skbuff.h>
+#include <linux/wait.h>
+
 enum {
 	NCSI_CAP_BASE		= 0,
 	NCSI_CAP_GENERIC	= 0,
@@ -239,6 +244,7 @@ struct ncsi_channel {
 	} monitor;
 	struct list_head            node;
 	struct list_head            link;
+	struct rcu_head             rcu; /* Deferred free */
 };
 
 struct ncsi_package {
@@ -249,6 +255,7 @@ struct ncsi_package {
 	unsigned int         channel_num; /* Number of channels     */
 	struct list_head     channels;    /* List of channels        */
 	struct list_head     node;        /* Form list of packages  */
+	struct rcu_head      rcu;         /* Deferred free          */
 
 	bool                 multi_channel; /* Enable multiple channels  */
 	u32                  channel_whitelist; /* Channels to configure */
@@ -257,15 +264,15 @@ struct ncsi_package {
 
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
@@ -317,11 +324,16 @@ struct vlan_vid {
 
 struct ncsi_dev_priv {
 	struct ncsi_dev     ndev;            /* Associated NCSI device     */
+	struct rcu_head     rcu;             /* Deferred free              */
+	atomic_t            users;           /* Lookup references          */
+	wait_queue_head_t   users_wq;        /* Wait for users to drop     */
 	unsigned int        flags;           /* NCSI device flags          */
 #define NCSI_DEV_PROBED		1            /* Finalized NCSI topology    */
 #define NCSI_DEV_HWA		2            /* Enabled HW arbitration     */
 #define NCSI_DEV_RESHUFFLE	4
 #define NCSI_DEV_RESET		8            /* Reset state of NC          */
+#define NCSI_DEV_RESETTING	16           /* Reset operation in progress */
+#define NCSI_DEV_RESET_PENDING	32           /* New reset while resetting  */
 	unsigned int        gma_flag;        /* OEM GMA flag               */
 	struct sockaddr_storage pending_mac; /* MAC address received from GMA */
 	spinlock_t          lock;            /* Protect the NCSI device    */
@@ -336,9 +348,14 @@ struct ncsi_dev_priv {
 	unsigned int        pending_req_num; /* Number of pending requests */
 	struct ncsi_package *active_package; /* Currently handled package  */
 	struct ncsi_channel *active_channel; /* Currently handled channel  */
+	bool                busy;            /* State machine owns a channel */
 	struct list_head    channel_queue;   /* Config queue of channels   */
 	struct work_struct  work;            /* For channel management     */
 	struct packet_type  ptype;           /* NCSI packet Rx handler     */
+	struct sk_buff_head rx_events;       /* Ordered RX events          */
+	bool                rx_draining;     /* The queue is being drained */
+	bool                stopping;        /* Device teardown has started */
+	struct tasklet_struct rx_tasklet;    /* Drains RX events           */
 	struct list_head    node;            /* Form NCSI device list      */
 #define NCSI_MAX_VLAN_VIDS	15
 	struct list_head    vlan_vids;       /* List of active VLAN IDs */
@@ -397,7 +414,7 @@ void ncsi_find_package_and_channel(struct ncsi_dev_priv *ndp,
 				   struct ncsi_channel **nc);
 struct ncsi_request *ncsi_alloc_request(struct ncsi_dev_priv *ndp,
 					unsigned int req_flags);
-void ncsi_free_request(struct ncsi_request *nr);
+void ncsi_put_request(struct ncsi_request *nr);
 struct ncsi_dev *ncsi_find_dev(struct net_device *dev);
 int ncsi_process_next_channel(struct ncsi_dev_priv *ndp);
 bool ncsi_channel_has_link(struct ncsi_channel *channel);
@@ -411,8 +428,12 @@ int ncsi_update_tx_channel(struct ncsi_dev_priv *ndp,
 /* Packet handlers */
 u32 ncsi_calculate_checksum(unsigned char *data, int len);
 int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca);
+struct ncsi_dev_priv *ncsi_dev_get(struct net_device *dev);
+void ncsi_dev_put(struct ncsi_dev_priv *ndp);
 int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
 		 struct packet_type *pt, struct net_device *orig_dev);
+void ncsi_rx_init(struct ncsi_dev_priv *ndp);
+void ncsi_rx_schedule(struct ncsi_dev_priv *ndp);
 int ncsi_aen_handler(struct ncsi_dev_priv *ndp, struct sk_buff *skb);
 
 #endif /* __NCSI_INTERNAL_H__ */
diff --git a/net/ncsi/ncsi-aen.c b/net/ncsi/ncsi-aen.c
index 040a3155720..63477d665de 100644
--- a/net/ncsi/ncsi-aen.c
+++ b/net/ncsi/ncsi-aen.c
@@ -91,9 +91,9 @@ static int ncsi_aen_handler_lsc(struct ncsi_dev_priv *ndp,
 
 	if (!ndp->multi_package && !nc->package->multi_channel) {
 		if (had_link) {
-			ndp->flags |= NCSI_DEV_RESHUFFLE;
 			ncsi_stop_channel_monitor(nc);
 			spin_lock_irqsave(&ndp->lock, flags);
+			ndp->flags |= NCSI_DEV_RESHUFFLE;
 			list_add_tail_rcu(&nc->link, &ndp->channel_queue);
 			spin_unlock_irqrestore(&ndp->lock, flags);
 			return ncsi_process_next_channel(ndp);
diff --git a/net/ncsi/ncsi-cmd.c b/net/ncsi/ncsi-cmd.c
index b3ff37a181d..3800f57f10a 100644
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
 
@@ -320,11 +321,31 @@ static struct ncsi_request *ncsi_alloc_command(struct ncsi_cmd_arg *nca)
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
 
+	/* Hold the RCU read lock from before touching ndp so device
+	 * removal waits for an in-flight sender. RX events are queued on
+	 * ndp->rx_events and processed in RX context under the caller's
+	 * RCU read lock, or by the RX tasklet which takes its own, for
+	 * package and channel lookups while packages and channels are
+	 * released after an RCU grace period.
+	 */
+	rcu_read_lock();
+
+	spin_lock_irqsave(&ndp->lock, flags);
+	if (ndp->stopping) {
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		ret = -ENODEV;
+		goto err_unlock;
+	}
+	spin_unlock_irqrestore(&ndp->lock, flags);
+
 	/* Use OEM generic handler for Netlink request */
 	if (nca->req_flags == NCSI_REQ_FLAG_NETLINK_DRIVEN)
 		type = NCSI_PKT_CMD_OEM;
@@ -346,7 +367,8 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 	if (!nch) {
 		netdev_err(nca->ndp->ndev.dev,
 			   "Cannot send packet with type 0x%02x\n", nca->type);
-		return -ENOENT;
+		ret = -ENOENT;
+		goto err_unlock;
 	}
 
 	/* Get packet payload length and allocate the request
@@ -357,8 +379,10 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 	if (nch->payload >= 0)
 		nca->payload = nch->payload;
 	nr = ncsi_alloc_command(nca);
-	if (!nr)
-		return -ENOMEM;
+	if (!nr) {
+		ret = -ENOMEM;
+		goto err_unlock;
+	}
 
 	/* track netlink information */
 	if (nca->req_flags == NCSI_REQ_FLAG_NETLINK_DRIVEN) {
@@ -371,8 +395,14 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 	nca->id = nr->id;
 	ret = nch->handler(nr->cmd, nca);
 	if (ret) {
-		ncsi_free_request(nr);
-		return ret;
+		spin_lock_irqsave(&ndp->lock, flags);
+		if (nr->flags & NCSI_REQ_FLAG_EVENT_DRIVEN) {
+			nr->flags &= ~NCSI_REQ_FLAG_EVENT_DRIVEN;
+			ndp->pending_req_num--;
+		}
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		ncsi_put_request(nr);
+		goto err_unlock;
 	}
 
 	/* Fill the ethernet header */
@@ -389,20 +419,50 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 	else
 		eth_broadcast_addr(eh->h_source);
 
-	/* Start the timer for the request that might not have
-	 * corresponding response. Given NCSI is an internal
-	 * connection a 1 second delay should be sufficient.
+	/* Arm the response timer only after a successful transmit and
+	 * only if no early response was queued.
 	 */
-	nr->enabled = true;
-	mod_timer(&nr->timer, jiffies + 1 * HZ);
+	skb = skb_get(nr->cmd);
+	spin_lock_irqsave(&ndp->lock, flags);
+	nr->xmit = true;
+	spin_unlock_irqrestore(&ndp->lock, flags);
 
-	/* Send NCSI packet */
-	skb_get(nr->cmd);
-	ret = dev_queue_xmit(nr->cmd);
+	ret = dev_queue_xmit(skb);
+	if (ret > 0)
+		ret = net_xmit_errno(ret);
+
+	spin_lock_irqsave(&ndp->lock, flags);
+	nr->xmit = false;
 	if (ret < 0) {
-		ncsi_free_request(nr);
+		/* Drop the early response; it is still on rx_events. */
+		if (nr->rsp)
+			__skb_unlink(nr->rsp, &ndp->rx_events);
+		/* The caller handles the failure; do not wake the worker. */
+		if (nr->flags & NCSI_REQ_FLAG_EVENT_DRIVEN) {
+			nr->flags &= ~NCSI_REQ_FLAG_EVENT_DRIVEN;
+			ndp->pending_req_num--;
+		}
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
+
+err_unlock:
+	rcu_read_unlock();
+	return ret;
 }
diff --git a/net/ncsi/ncsi-manage.c b/net/ncsi/ncsi-manage.c
index c5cf2ca0385..dac8b1b70d9 100644
--- a/net/ncsi/ncsi-manage.c
+++ b/net/ncsi/ncsi-manage.c
@@ -55,7 +55,6 @@ static void ncsi_report_link(struct ncsi_dev_priv *ndp, bool force_down)
 	struct ncsi_channel *nc;
 	unsigned long flags;
 
-	nd->state = ncsi_dev_state_functional;
 	if (force_down) {
 		nd->link_up = 0;
 		goto report;
@@ -86,6 +85,91 @@ static void ncsi_report_link(struct ncsi_dev_priv *ndp, bool force_down)
 	nd->handler(nd);
 }
 
+static void ncsi_set_idle(struct ncsi_dev_priv *ndp)
+{
+	unsigned long flags;
+	bool reset = false;
+	bool kick = false;
+
+	spin_lock_irqsave(&ndp->lock, flags);
+	ndp->active_channel = NULL;
+	ndp->active_package = NULL;
+	ndp->ndev.state = ncsi_dev_state_functional;
+	if (ndp->pending_req_num) {
+		ndp->busy = true;
+	} else if (ndp->flags & NCSI_DEV_RESET) {
+		ndp->busy = true;
+		reset = true;
+	} else {
+		kick = !ndp->stopping &&
+		       !list_empty(&ndp->channel_queue);
+		ndp->busy = kick;
+	}
+	spin_unlock_irqrestore(&ndp->lock, flags);
+
+	if (reset || kick)
+		schedule_work(&ndp->work);
+}
+
+static unsigned int ncsi_count_pending_locked(struct ncsi_dev_priv *ndp)
+{
+	unsigned int pending = 0;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(ndp->requests); i++) {
+		struct ncsi_request *nr = &ndp->requests[i];
+
+		if ((nr->flags & NCSI_REQ_FLAG_EVENT_DRIVEN) && nr->cmd)
+			pending++;
+	}
+	return pending;
+}
+
+/* The active channel failed to configure, suspend or probe. Restore its
+ * previous state, release active-channel ownership and report the link down.
+ * Outstanding event-driven requests are accounted for and queued channels
+ * are handed to the work item once no request remains.
+ */
+static void ncsi_abort_active_channel(struct ncsi_dev_priv *ndp,
+				      int channel_state)
+{
+	struct ncsi_channel *nc = ndp->active_channel;
+	unsigned long flags;
+	bool kick = false;
+	bool restart = false;
+
+	if (nc && channel_state >= 0) {
+		spin_lock_irqsave(&nc->lock, flags);
+		nc->state = channel_state;
+		if (channel_state == NCSI_CHANNEL_ACTIVE &&
+		    !nc->monitor.enabled)
+			restart = true;
+		spin_unlock_irqrestore(&nc->lock, flags);
+		if (restart)
+			ncsi_start_channel_monitor(nc);
+	}
+
+	spin_lock_irqsave(&ndp->lock, flags);
+	ndp->active_channel = NULL;
+	ndp->active_package = NULL;
+	ndp->ndev.state = ncsi_dev_state_functional;
+	if (ndp->flags & NCSI_DEV_RESETTING) {
+		ndp->flags &= ~(NCSI_DEV_RESET | NCSI_DEV_RESETTING);
+		if (ndp->flags & NCSI_DEV_RESET_PENDING) {
+			ndp->flags &= ~NCSI_DEV_RESET_PENDING;
+			ndp->flags |= NCSI_DEV_RESET;
+		}
+	}
+	ndp->pending_req_num = ncsi_count_pending_locked(ndp);
+	ndp->busy = !ndp->stopping;
+	kick = !ndp->stopping && !ndp->pending_req_num;
+	spin_unlock_irqrestore(&ndp->lock, flags);
+
+	ncsi_report_link(ndp, true);
+	if (kick)
+		schedule_work(&ndp->work);
+}
+
 static void ncsi_channel_monitor(struct timer_list *t)
 {
 	struct ncsi_channel *nc = timer_container_of(nc, t, monitor.timer);
@@ -141,7 +225,9 @@ static void ncsi_channel_monitor(struct timer_list *t)
 		netdev_err(ndp->ndev.dev, "NCSI Channel %d timed out!\n",
 			   nc->id);
 		ncsi_report_link(ndp, true);
+		spin_lock_irqsave(&ndp->lock, flags);
 		ndp->flags |= NCSI_DEV_RESHUFFLE;
+		spin_unlock_irqrestore(&ndp->lock, flags);
 
 		ncm = &nc->modes[NCSI_MODE_LINK];
 		spin_lock_irqsave(&nc->lock, flags);
@@ -182,10 +268,6 @@ void ncsi_stop_channel_monitor(struct ncsi_channel *nc)
 	unsigned long flags;
 
 	spin_lock_irqsave(&nc->lock, flags);
-	if (!nc->monitor.enabled) {
-		spin_unlock_irqrestore(&nc->lock, flags);
-		return;
-	}
 	nc->monitor.enabled = false;
 	spin_unlock_irqrestore(&nc->lock, flags);
 
@@ -242,28 +324,38 @@ struct ncsi_channel *ncsi_add_channel(struct ncsi_package *np, unsigned char id)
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
+	struct ncsi_dev_priv *ndp = nc->package->ndp;
 	struct ncsi_package *np = nc->package;
 	unsigned long flags;
 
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
+	spin_lock_irqsave(&ndp->lock, flags);
+	list_del_init(&nc->link);
+	spin_unlock_irqrestore(&ndp->lock, flags);
+
+	call_rcu(&nc->rcu, ncsi_free_channel_rcu);
 }
 
 struct ncsi_package *ncsi_find_package(struct ncsi_dev_priv *ndp,
@@ -320,13 +412,13 @@ void ncsi_remove_package(struct ncsi_package *np)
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
@@ -360,24 +452,26 @@ struct ncsi_request *ncsi_alloc_request(struct ncsi_dev_priv *ndp,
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
@@ -387,29 +481,26 @@ struct ncsi_request *ncsi_alloc_request(struct ncsi_dev_priv *ndp,
 	return nr;
 }
 
-void ncsi_free_request(struct ncsi_request *nr)
+void ncsi_put_request(struct ncsi_request *nr)
 {
 	struct ncsi_dev_priv *ndp = nr->ndp;
 	struct sk_buff *cmd, *rsp;
 	unsigned long flags;
 	bool driven;
 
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
-	spin_unlock_irqrestore(&ndp->lock, flags);
-
-	if (driven && cmd && --ndp->pending_req_num == 0)
+	if (driven && cmd && !--ndp->pending_req_num)
 		schedule_work(&ndp->work);
+	spin_unlock_irqrestore(&ndp->lock, flags);
 
 	/* Release command and response */
 	consume_skb(cmd);
@@ -428,6 +519,38 @@ struct ncsi_dev *ncsi_find_dev(struct net_device *dev)
 	return NULL;
 }
 
+struct ncsi_dev_priv *ncsi_dev_get(struct net_device *dev)
+{
+	struct ncsi_dev_priv *ndp = NULL;
+	struct ncsi_dev *nd;
+	unsigned long flags;
+
+	rcu_read_lock();
+	nd = ncsi_find_dev(dev);
+	if (nd) {
+		ndp = TO_NCSI_DEV_PRIV(nd);
+		spin_lock_irqsave(&ndp->lock, flags);
+		if (ndp->stopping) {
+			spin_unlock_irqrestore(&ndp->lock, flags);
+			ndp = NULL;
+		} else {
+			atomic_inc(&ndp->users);
+			spin_unlock_irqrestore(&ndp->lock, flags);
+		}
+	}
+	rcu_read_unlock();
+
+	return ndp;
+}
+
+void ncsi_dev_put(struct ncsi_dev_priv *ndp)
+{
+	rcu_read_lock();
+	if (atomic_dec_and_test(&ndp->users))
+		wake_up_all(&ndp->users_wq);
+	rcu_read_unlock();
+}
+
 static void ncsi_request_timeout(struct timer_list *t)
 {
 	struct ncsi_request *nr = timer_container_of(nr, t, timer);
@@ -435,33 +558,20 @@ static void ncsi_request_timeout(struct timer_list *t)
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
@@ -471,12 +581,15 @@ static void ncsi_suspend_channel(struct ncsi_dev_priv *ndp)
 	struct ncsi_channel *nc, *tmp;
 	struct ncsi_cmd_arg nca;
 	unsigned long flags;
+	bool channel_disabled;
 	int ret;
 
 	np = ndp->active_package;
 	nc = ndp->active_channel;
 	nca.ndp = ndp;
 	nca.req_flags = NCSI_REQ_FLAG_EVENT_DRIVEN;
+	channel_disabled = nd->state == ncsi_dev_state_suspend_dc ||
+			   nd->state == ncsi_dev_state_suspend_deselect;
 	switch (nd->state) {
 	case ncsi_dev_state_suspend:
 		nd->state = ncsi_dev_state_suspend_select;
@@ -591,7 +704,14 @@ static void ncsi_suspend_channel(struct ncsi_dev_priv *ndp)
 
 	return;
 error:
-	nd->state = ncsi_dev_state_functional;
+	/* DCNT has been attempted once the state advanced to suspend_dc,
+	 * so the channel may already be disabled. A DC or DP failure leaves
+	 * the channel INACTIVE; it stays link-down until a new reset or
+	 * start request reconfigures it. Earlier failures restore ACTIVE.
+	 */
+	ncsi_abort_active_channel(ndp, channel_disabled ?
+				  NCSI_CHANNEL_INACTIVE :
+				  NCSI_CHANNEL_ACTIVE);
 }
 
 /* Check the VLAN filter bitmap for a set filter, and construct a
@@ -1231,7 +1351,7 @@ static void ncsi_configure_channel(struct ncsi_dev_priv *ndp)
 	return;
 
 error:
-	ncsi_report_link(ndp, true);
+	ncsi_abort_active_channel(ndp, NCSI_CHANNEL_INACTIVE);
 }
 
 static int ncsi_choose_active_channel(struct ncsi_dev_priv *ndp)
@@ -1315,6 +1435,7 @@ static int ncsi_choose_active_channel(struct ncsi_dev_priv *ndp)
 	} else if (!found) {
 		netdev_warn(ndp->ndev.dev,
 			    "NCSI: No channel found to configure!\n");
+		ncsi_set_idle(ndp);
 		ncsi_report_link(ndp, true);
 		return -ENODEV;
 	}
@@ -1528,7 +1649,7 @@ static void ncsi_probe_channel(struct ncsi_dev_priv *ndp)
 	netdev_err(ndp->ndev.dev,
 		   "NCSI: Failed to transmit cmd 0x%x during probe\n",
 		   nca.type);
-	ncsi_report_link(ndp, true);
+	ncsi_abort_active_channel(ndp, -1);
 }
 
 static void ncsi_dev_work(struct work_struct *work)
@@ -1536,6 +1657,8 @@ static void ncsi_dev_work(struct work_struct *work)
 	struct ncsi_dev_priv *ndp = container_of(work,
 			struct ncsi_dev_priv, work);
 	struct ncsi_dev *nd = &ndp->ndev;
+	unsigned long flags;
+	bool queued;
 
 	switch (nd->state & ncsi_dev_state_major) {
 	case ncsi_dev_state_probe:
@@ -1547,6 +1670,23 @@ static void ncsi_dev_work(struct work_struct *work)
 	case ncsi_dev_state_config:
 		ncsi_configure_channel(ndp);
 		break;
+	case ncsi_dev_state_functional:
+		spin_lock_irqsave(&ndp->lock, flags);
+		if (ndp->pending_req_num) {
+			spin_unlock_irqrestore(&ndp->lock, flags);
+			break;
+		}
+		if (ndp->flags & NCSI_DEV_RESET) {
+			spin_unlock_irqrestore(&ndp->lock, flags);
+			ncsi_reset_dev(nd);
+			break;
+		}
+		queued = !list_empty(&ndp->channel_queue);
+		ndp->busy = queued;
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		if (queued)
+			ncsi_process_next_channel(ndp);
+		break;
 	default:
 		netdev_warn(nd->dev, "Wrong NCSI state 0x%x in workqueue\n",
 			    nd->state);
@@ -1558,16 +1698,57 @@ int ncsi_process_next_channel(struct ncsi_dev_priv *ndp)
 	struct ncsi_channel *nc;
 	int old_state;
 	unsigned long flags;
+	bool kick = false;
+
+	/* Channel selection and active-channel ownership belong to the
+	 * state machine work item. External callers have already queued
+	 * the channel; reserve the idle state machine before scheduling
+	 * the worker so another kick cannot queue a second invocation
+	 * while the first has not claimed its channel yet.
+	 */
+	if (current_work() != &ndp->work) {
+		spin_lock_irqsave(&ndp->lock, flags);
+		if (!ndp->busy && !ndp->stopping &&
+		    ndp->ndev.state == ncsi_dev_state_functional &&
+		    !list_empty(&ndp->channel_queue)) {
+			ndp->busy = true;
+			kick = true;
+		}
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		if (kick)
+			schedule_work(&ndp->work);
+		return 0;
+	}
 
 	spin_lock_irqsave(&ndp->lock, flags);
 	nc = list_first_or_null_rcu(&ndp->channel_queue,
 				    struct ncsi_channel, link);
 	if (!nc) {
+		ndp->active_channel = NULL;
+		ndp->active_package = NULL;
+		if (ndp->flags & NCSI_DEV_RESET) {
+			ndp->ndev.state = ncsi_dev_state_functional;
+			ndp->busy = true;
+			spin_unlock_irqrestore(&ndp->lock, flags);
+			schedule_work(&ndp->work);
+			return 0;
+		}
+		if (ndp->flags & NCSI_DEV_RESHUFFLE) {
+			ndp->flags &= ~NCSI_DEV_RESHUFFLE;
+			spin_unlock_irqrestore(&ndp->lock, flags);
+			return ncsi_choose_active_channel(ndp);
+		}
+		ndp->ndev.state = ncsi_dev_state_functional;
+		ndp->busy = false;
 		spin_unlock_irqrestore(&ndp->lock, flags);
-		goto out;
+		ncsi_report_link(ndp, false);
+		return -ENODEV;
 	}
 
 	list_del_init(&nc->link);
+	ndp->active_channel = nc;
+	ndp->active_package = nc->package;
+	ndp->busy = true;
 	spin_unlock_irqrestore(&ndp->lock, flags);
 
 	spin_lock_irqsave(&nc->lock, flags);
@@ -1575,9 +1756,6 @@ int ncsi_process_next_channel(struct ncsi_dev_priv *ndp)
 	nc->state = NCSI_CHANNEL_INVISIBLE;
 	spin_unlock_irqrestore(&nc->lock, flags);
 
-	ndp->active_channel = nc;
-	ndp->active_package = nc->package;
-
 	switch (old_state) {
 	case NCSI_CHANNEL_INACTIVE:
 		ndp->ndev.state = ncsi_dev_state_config;
@@ -1594,22 +1772,12 @@ int ncsi_process_next_channel(struct ncsi_dev_priv *ndp)
 	default:
 		netdev_err(ndp->ndev.dev, "Invalid state 0x%x on %d:%d\n",
 			   old_state, nc->package->id, nc->id);
+		ncsi_set_idle(ndp);
 		ncsi_report_link(ndp, false);
 		return -EINVAL;
 	}
 
 	return 0;
-
-out:
-	ndp->active_channel = NULL;
-	ndp->active_package = NULL;
-	if (ndp->flags & NCSI_DEV_RESHUFFLE) {
-		ndp->flags &= ~NCSI_DEV_RESHUFFLE;
-		return ncsi_choose_active_channel(ndp);
-	}
-
-	ncsi_report_link(ndp, false);
-	return -ENODEV;
 }
 
 static int ncsi_kick_channels(struct ncsi_dev_priv *ndp)
@@ -1667,39 +1835,44 @@ int ncsi_vlan_rx_add_vid(struct net_device *dev, __be16 proto, u16 vid)
 	struct ncsi_dev_priv *ndp;
 	unsigned int n_vids = 0;
 	struct vlan_vid *vlan;
-	struct ncsi_dev *nd;
 	bool found = false;
+	int ret;
 
 	if (vid == 0)
 		return 0;
 
-	nd = ncsi_find_dev(dev);
-	if (!nd) {
+	ndp = ncsi_dev_get(dev);
+	if (!ndp) {
 		netdev_warn(dev, "NCSI: No net_device?\n");
 		return 0;
 	}
 
-	ndp = TO_NCSI_DEV_PRIV(nd);
-
 	/* Add the VLAN id to our internal list */
+	rcu_read_lock();
 	list_for_each_entry_rcu(vlan, &ndp->vlan_vids, list) {
 		n_vids++;
 		if (vlan->vid == vid) {
+			rcu_read_unlock();
 			netdev_dbg(dev, "NCSI: vid %u already registered\n",
 				   vid);
+			ncsi_dev_put(ndp);
 			return 0;
 		}
 	}
+	rcu_read_unlock();
 	if (n_vids >= NCSI_MAX_VLAN_VIDS) {
 		netdev_warn(dev,
 			    "tried to add vlan id %u but NCSI max already registered (%u)\n",
 			    vid, NCSI_MAX_VLAN_VIDS);
+		ncsi_dev_put(ndp);
 		return -ENOSPC;
 	}
 
 	vlan = kzalloc_obj(*vlan);
-	if (!vlan)
+	if (!vlan) {
+		ncsi_dev_put(ndp);
 		return -ENOMEM;
+	}
 
 	vlan->proto = proto;
 	vlan->vid = vid;
@@ -1708,8 +1881,9 @@ int ncsi_vlan_rx_add_vid(struct net_device *dev, __be16 proto, u16 vid)
 	netdev_dbg(dev, "NCSI: Added new vid %u\n", vid);
 
 	found = ncsi_kick_channels(ndp) != 0;
-
-	return found ? ncsi_process_next_channel(ndp) : 0;
+	ret = found ? ncsi_process_next_channel(ndp) : 0;
+	ncsi_dev_put(ndp);
+	return ret;
 }
 EXPORT_SYMBOL_GPL(ncsi_vlan_rx_add_vid);
 
@@ -1717,20 +1891,18 @@ int ncsi_vlan_rx_kill_vid(struct net_device *dev, __be16 proto, u16 vid)
 {
 	struct vlan_vid *vlan, *tmp;
 	struct ncsi_dev_priv *ndp;
-	struct ncsi_dev *nd;
 	bool found = false;
+	int ret;
 
 	if (vid == 0)
 		return 0;
 
-	nd = ncsi_find_dev(dev);
-	if (!nd) {
+	ndp = ncsi_dev_get(dev);
+	if (!ndp) {
 		netdev_warn(dev, "NCSI: no net_device?\n");
 		return 0;
 	}
 
-	ndp = TO_NCSI_DEV_PRIV(nd);
-
 	/* Remove the VLAN id from our internal list */
 	list_for_each_entry_safe(vlan, tmp, &ndp->vlan_vids, list)
 		if (vlan->vid == vid) {
@@ -1742,12 +1914,14 @@ int ncsi_vlan_rx_kill_vid(struct net_device *dev, __be16 proto, u16 vid)
 
 	if (!found) {
 		netdev_err(dev, "NCSI: vid %u wasn't registered!\n", vid);
+		ncsi_dev_put(ndp);
 		return -EINVAL;
 	}
 
 	found = ncsi_kick_channels(ndp) != 0;
-
-	return found ? ncsi_process_next_channel(ndp) : 0;
+	ret = found ? ncsi_process_next_channel(ndp) : 0;
+	ncsi_dev_put(ndp);
+	return ret;
 }
 EXPORT_SYMBOL_GPL(ncsi_vlan_rx_kill_vid);
 
@@ -1762,7 +1936,9 @@ struct ncsi_dev *ncsi_register_dev(struct net_device *dev,
 	int i;
 
 	/* Check if the device has been registered or not */
+	rcu_read_lock();
 	nd = ncsi_find_dev(dev);
+	rcu_read_unlock();
 	if (nd)
 		return nd;
 
@@ -1776,8 +1952,11 @@ struct ncsi_dev *ncsi_register_dev(struct net_device *dev,
 	nd->dev = dev;
 	nd->handler = handler;
 	ndp->pending_req_num = 0;
+	atomic_set(&ndp->users, 0);
+	init_waitqueue_head(&ndp->users_wq);
 	INIT_LIST_HEAD(&ndp->channel_queue);
 	INIT_LIST_HEAD(&ndp->vlan_vids);
+	ncsi_rx_init(ndp);
 	INIT_WORK(&ndp->work, ncsi_dev_work);
 	ndp->package_whitelist = UINT_MAX;
 
@@ -1817,15 +1996,23 @@ EXPORT_SYMBOL_GPL(ncsi_register_dev);
 int ncsi_start_dev(struct ncsi_dev *nd)
 {
 	struct ncsi_dev_priv *ndp = TO_NCSI_DEV_PRIV(nd);
+	unsigned long flags;
 
 	if (nd->state != ncsi_dev_state_registered &&
 	    nd->state != ncsi_dev_state_functional)
 		return -ENOTTY;
 
 	if (!(ndp->flags & NCSI_DEV_PROBED)) {
+		spin_lock_irqsave(&ndp->lock, flags);
+		if (ndp->busy) {
+			spin_unlock_irqrestore(&ndp->lock, flags);
+			return -EBUSY;
+		}
 		ndp->package_probe_id = 0;
 		ndp->channel_probe_id = 0;
 		nd->state = ncsi_dev_state_probe;
+		ndp->busy = true;
+		spin_unlock_irqrestore(&ndp->lock, flags);
 		schedule_work(&ndp->work);
 		return 0;
 	}
@@ -1875,6 +2062,16 @@ int ncsi_reset_dev(struct ncsi_dev *nd)
 
 	spin_lock_irqsave(&ndp->lock, flags);
 
+	if ((ndp->flags & NCSI_DEV_RESETTING) &&
+	    current_work() != &ndp->work) {
+		/* Record demand for a newer configuration update while
+		 * an executing reset may still fail and be cancelled.
+		 */
+		ndp->flags |= NCSI_DEV_RESET_PENDING;
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		return 0;
+	}
+
 	if (!(ndp->flags & NCSI_DEV_RESET)) {
 		/* Haven't been called yet, check states */
 		switch (nd->state & ncsi_dev_state_major) {
@@ -1892,13 +2089,32 @@ int ncsi_reset_dev(struct ncsi_dev *nd)
 			ndp->flags |= NCSI_DEV_RESET;
 			spin_unlock_irqrestore(&ndp->lock, flags);
 			return 0;
+		case ncsi_dev_state_functional:
+			if (ndp->busy) {
+				/* A worker kick already owns the transition
+				 * out of the idle state.
+				 */
+				ndp->flags |= NCSI_DEV_RESET;
+				spin_unlock_irqrestore(&ndp->lock, flags);
+				return 0;
+			}
+			break;
 		}
 	} else {
 		switch (nd->state) {
 		case ncsi_dev_state_suspend_done:
 		case ncsi_dev_state_config_done:
+			if (current_work() != &ndp->work) {
+				spin_unlock_irqrestore(&ndp->lock, flags);
+				return 0;
+			}
+			break;
 		case ncsi_dev_state_functional:
-			/* Ok */
+			if (ndp->busy &&
+			    current_work() != &ndp->work) {
+				spin_unlock_irqrestore(&ndp->lock, flags);
+				return 0;
+			}
 			break;
 		default:
 			/* Current reset operation happening */
@@ -1912,6 +2128,8 @@ int ncsi_reset_dev(struct ncsi_dev *nd)
 		list_for_each_entry_safe(nc, tmp, &ndp->channel_queue, link)
 			list_del_init(&nc->link);
 	}
+	ndp->flags |= NCSI_DEV_RESET | NCSI_DEV_RESETTING;
+	ndp->busy = true;
 	spin_unlock_irqrestore(&ndp->lock, flags);
 
 	active = NULL;
@@ -1934,24 +2152,99 @@ int ncsi_reset_dev(struct ncsi_dev *nd)
 	}
 
 	if (!active) {
+		bool kick;
+		int ret;
+
 		/* Done */
 		spin_lock_irqsave(&ndp->lock, flags);
-		ndp->flags &= ~NCSI_DEV_RESET;
+		ndp->flags &= ~(NCSI_DEV_RESET | NCSI_DEV_RESETTING |
+				NCSI_DEV_RESET_PENDING);
+		ndp->active_channel = NULL;
+		ndp->active_package = NULL;
 		spin_unlock_irqrestore(&ndp->lock, flags);
-		return ncsi_choose_active_channel(ndp);
+
+		ret = ncsi_choose_active_channel(ndp);
+		if (!ret && current_work() != &ndp->work) {
+			spin_lock_irqsave(&ndp->lock, flags);
+			kick = !ndp->stopping && !ndp->pending_req_num &&
+			       !list_empty(&ndp->channel_queue);
+			spin_unlock_irqrestore(&ndp->lock, flags);
+			if (kick)
+				schedule_work(&ndp->work);
+		}
+		return ret;
 	}
 
 	spin_lock_irqsave(&ndp->lock, flags);
-	ndp->flags |= NCSI_DEV_RESET;
 	ndp->active_channel = active;
 	ndp->active_package = active->package;
+	nd->state = ncsi_dev_state_suspend;
+	ndp->busy = true;
 	spin_unlock_irqrestore(&ndp->lock, flags);
 
-	nd->state = ncsi_dev_state_suspend;
 	schedule_work(&ndp->work);
 	return 0;
 }
 
+static void ncsi_flush_vlan_vids(struct ncsi_dev_priv *ndp)
+{
+	struct vlan_vid *vlan, *tmp;
+
+	list_for_each_entry_safe(vlan, tmp, &ndp->vlan_vids, list) {
+		list_del_rcu(&vlan->list);
+		kfree_rcu(vlan, rcu_head);
+	}
+}
+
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
+		if (!skb) {
+			spin_unlock_irqrestore(&ndp->lock, flags);
+			break;
+		}
+
+		hdr = (struct ncsi_pkt_hdr *)skb_network_header(skb);
+		if (hdr->type == NCSI_PKT_AEN) {
+			spin_unlock_irqrestore(&ndp->lock, flags);
+			consume_skb(skb);
+			continue;
+		}
+
+		nr = &ndp->requests[hdr->id];
+		if (nr->rsp != skb) {
+			spin_unlock_irqrestore(&ndp->lock, flags);
+			WARN_ON_ONCE(1);
+			kfree_skb(skb);
+			continue;
+		}
+		nr->rsp = NULL;
+		spin_unlock_irqrestore(&ndp->lock, flags);
+
+		consume_skb(skb);
+		ncsi_put_request(nr);
+	}
+}
+
 void ncsi_unregister_dev(struct ncsi_dev *nd)
 {
 	struct ncsi_dev_priv *ndp = TO_NCSI_DEV_PRIV(nd);
@@ -1960,15 +2253,35 @@ void ncsi_unregister_dev(struct ncsi_dev *nd)
 
 	dev_remove_pack(&ndp->ptype);
 
-	list_for_each_entry_safe(np, tmp, &ndp->packages, node)
-		ncsi_remove_package(np);
-
 	spin_lock_irqsave(&ncsi_dev_lock, flags);
 	list_del_rcu(&ndp->node);
 	spin_unlock_irqrestore(&ncsi_dev_lock, flags);
 
+	spin_lock_irqsave(&ndp->lock, flags);
+	ndp->stopping = true;
+	spin_unlock_irqrestore(&ndp->lock, flags);
+
+	wait_event(ndp->users_wq, atomic_read(&ndp->users) == 0);
+
 	disable_work_sync(&ndp->work);
+	synchronize_rcu();
+
+	tasklet_kill(&ndp->rx_tasklet);
+
+	list_for_each_entry(np, &ndp->packages, node) {
+		struct ncsi_channel *nc;
+
+		list_for_each_entry(nc, &np->channels, node)
+			ncsi_stop_channel_monitor(nc);
+	}
+
+	list_for_each_entry_safe(np, tmp, &ndp->packages, node)
+		ncsi_remove_package(np);
+
+	ncsi_shutdown_requests(ndp);
+	ncsi_flush_rx_events(ndp);
+	ncsi_flush_vlan_vids(ndp);
 
-	kfree(ndp);
+	kfree_rcu(ndp, rcu);
 }
 EXPORT_SYMBOL_GPL(ncsi_unregister_dev);
diff --git a/net/ncsi/ncsi-netlink.c b/net/ncsi/ncsi-netlink.c
index 8cc538358f6..3c25bbaf3ee 100644
--- a/net/ncsi/ncsi-netlink.c
+++ b/net/ncsi/ncsi-netlink.c
@@ -35,8 +35,6 @@ static struct ncsi_dev_priv *ndp_from_ifindex(struct net *net, u32 ifindex)
 {
 	struct ncsi_dev_priv *ndp;
 	struct net_device *dev;
-	struct ncsi_dev *nd;
-	struct ncsi_dev;
 
 	if (!net)
 		return NULL;
@@ -47,9 +45,7 @@ static struct ncsi_dev_priv *ndp_from_ifindex(struct net *net, u32 ifindex)
 		return NULL;
 	}
 
-	nd = ncsi_find_dev(dev);
-	ndp = nd ? TO_NCSI_DEV_PRIV(nd) : NULL;
-
+	ndp = ncsi_dev_get(dev);
 	dev_put(dev);
 	return ndp;
 }
@@ -97,46 +93,50 @@ static int ncsi_write_package_info(struct sk_buff *skb,
 	struct nlattr *pnest, *cnest, *nest;
 	struct ncsi_package *np;
 	struct ncsi_channel *nc;
-	bool found;
-	int rc;
+	bool found = false;
+	int rc = 0;
 
 	if (id > ndp->package_num - 1) {
 		netdev_info(ndp->ndev.dev, "NCSI: No package with id %u\n", id);
 		return -ENODEV;
 	}
 
-	found = false;
+	rcu_read_lock();
 	NCSI_FOR_EACH_PACKAGE(ndp, np) {
 		if (np->id != id)
 			continue;
 		pnest = nla_nest_start_noflag(skb, NCSI_PKG_ATTR);
-		if (!pnest)
-			return -ENOMEM;
+		if (!pnest) {
+			rc = -ENOMEM;
+			goto out_unlock;
+		}
 		rc = nla_put_u32(skb, NCSI_PKG_ATTR_ID, np->id);
 		if (rc) {
 			nla_nest_cancel(skb, pnest);
-			return rc;
+			goto out_unlock;
 		}
 		if ((0x1 << np->id) == ndp->package_whitelist)
 			nla_put_flag(skb, NCSI_PKG_ATTR_FORCED);
 		cnest = nla_nest_start_noflag(skb, NCSI_PKG_ATTR_CHANNEL_LIST);
 		if (!cnest) {
 			nla_nest_cancel(skb, pnest);
-			return -ENOMEM;
+			rc = -ENOMEM;
+			goto out_unlock;
 		}
 		NCSI_FOR_EACH_CHANNEL(np, nc) {
 			nest = nla_nest_start_noflag(skb, NCSI_CHANNEL_ATTR);
 			if (!nest) {
 				nla_nest_cancel(skb, cnest);
 				nla_nest_cancel(skb, pnest);
-				return -ENOMEM;
+				rc = -ENOMEM;
+				goto out_unlock;
 			}
 			rc = ncsi_write_channel_info(skb, ndp, nc);
 			if (rc) {
 				nla_nest_cancel(skb, nest);
 				nla_nest_cancel(skb, cnest);
 				nla_nest_cancel(skb, pnest);
-				return rc;
+				goto out_unlock;
 			}
 			nla_nest_end(skb, nest);
 		}
@@ -146,9 +146,11 @@ static int ncsi_write_package_info(struct sk_buff *skb,
 	}
 
 	if (!found)
-		return -ENODEV;
+		rc = -ENODEV;
 
-	return 0;
+out_unlock:
+	rcu_read_unlock();
+	return rc;
 }
 
 static int ncsi_pkg_info_nl(struct sk_buff *msg, struct genl_info *info)
@@ -175,13 +177,16 @@ static int ncsi_pkg_info_nl(struct sk_buff *msg, struct genl_info *info)
 		return -ENODEV;
 
 	skb = genlmsg_new(NLMSG_DEFAULT_SIZE, GFP_KERNEL);
-	if (!skb)
+	if (!skb) {
+		ncsi_dev_put(ndp);
 		return -ENOMEM;
+	}
 
 	hdr = genlmsg_put(skb, info->snd_portid, info->snd_seq,
 			  &ncsi_genl_family, 0, NCSI_CMD_PKG_INFO);
 	if (!hdr) {
 		kfree_skb(skb);
+		ncsi_dev_put(ndp);
 		return -EMSGSIZE;
 	}
 
@@ -190,6 +195,7 @@ static int ncsi_pkg_info_nl(struct sk_buff *msg, struct genl_info *info)
 	attr = nla_nest_start_noflag(skb, NCSI_ATTR_PACKAGE_LIST);
 	if (!attr) {
 		kfree_skb(skb);
+		ncsi_dev_put(ndp);
 		return -EMSGSIZE;
 	}
 	rc = ncsi_write_package_info(skb, ndp, package_id);
@@ -202,10 +208,13 @@ static int ncsi_pkg_info_nl(struct sk_buff *msg, struct genl_info *info)
 	nla_nest_end(skb, attr);
 
 	genlmsg_end(skb, hdr);
-	return genlmsg_reply(skb, info);
+	rc = genlmsg_reply(skb, info);
+	ncsi_dev_put(ndp);
+	return rc;
 
 err:
 	kfree_skb(skb);
+	ncsi_dev_put(ndp);
 	return rc;
 }
 
@@ -228,7 +237,7 @@ static int ncsi_pkg_info_all_nl(struct sk_buff *skb,
 	if (!attrs[NCSI_ATTR_IFINDEX])
 		return -EINVAL;
 
-	ndp = ndp_from_ifindex(get_net(sock_net(skb->sk)),
+	ndp = ndp_from_ifindex(sock_net(skb->sk),
 			       nla_get_u32(attrs[NCSI_ATTR_IFINDEX]));
 
 	if (!ndp)
@@ -236,12 +245,16 @@ static int ncsi_pkg_info_all_nl(struct sk_buff *skb,
 
 	package_id = cb->args[0];
 	package = NULL;
+	rcu_read_lock();
 	NCSI_FOR_EACH_PACKAGE(ndp, np)
 		if (np->id == package_id)
 			package = np;
+	rcu_read_unlock();
 
-	if (!package)
+	if (!package) {
+		ncsi_dev_put(ndp);
 		return 0; /* done */
+	}
 
 	hdr = genlmsg_put(skb, NETLINK_CB(cb->skb).portid, cb->nlh->nlmsg_seq,
 			  &ncsi_genl_family, NLM_F_MULTI,  NCSI_CMD_PKG_INFO);
@@ -265,10 +278,12 @@ static int ncsi_pkg_info_all_nl(struct sk_buff *skb,
 	genlmsg_end(skb, hdr);
 
 	cb->args[0] = package_id + 1;
+	ncsi_dev_put(ndp);
 
 	return skb->len;
 err:
 	genlmsg_cancel(skb, hdr);
+	ncsi_dev_put(ndp);
 	return rc;
 }
 
@@ -289,7 +304,7 @@ static int ncsi_set_interface_nl(struct sk_buff *msg, struct genl_info *info)
 	if (!info->attrs[NCSI_ATTR_PACKAGE_ID])
 		return -EINVAL;
 
-	ndp = ndp_from_ifindex(get_net(sock_net(msg->sk)),
+	ndp = ndp_from_ifindex(sock_net(msg->sk),
 			       nla_get_u32(info->attrs[NCSI_ATTR_IFINDEX]));
 	if (!ndp)
 		return -ENODEV;
@@ -297,26 +312,32 @@ static int ncsi_set_interface_nl(struct sk_buff *msg, struct genl_info *info)
 	package_id = nla_get_u32(info->attrs[NCSI_ATTR_PACKAGE_ID]);
 	package = NULL;
 
+	rcu_read_lock();
 	NCSI_FOR_EACH_PACKAGE(ndp, np)
 		if (np->id == package_id)
 			package = np;
+	rcu_read_unlock();
 	if (!package) {
 		/* The user has set a package that does not exist */
+		ncsi_dev_put(ndp);
 		return -ERANGE;
 	}
 
 	channel = NULL;
 	if (info->attrs[NCSI_ATTR_CHANNEL_ID]) {
 		channel_id = nla_get_u32(info->attrs[NCSI_ATTR_CHANNEL_ID]);
+		rcu_read_lock();
 		NCSI_FOR_EACH_CHANNEL(package, nc)
 			if (nc->id == channel_id) {
 				channel = nc;
 				break;
 			}
+		rcu_read_unlock();
 		if (!channel) {
 			netdev_info(ndp->ndev.dev,
 				    "NCSI: Channel %u does not exist!\n",
 				    channel_id);
+			ncsi_dev_put(ndp);
 			return -ERANGE;
 		}
 	}
@@ -347,9 +368,9 @@ static int ncsi_set_interface_nl(struct sk_buff *msg, struct genl_info *info)
 			    package_id);
 
 	/* Update channel configuration */
-	if (!(ndp->flags & NCSI_DEV_RESET))
-		ncsi_reset_dev(&ndp->ndev);
+	ncsi_reset_dev(&ndp->ndev);
 
+	ncsi_dev_put(ndp);
 	return 0;
 }
 
@@ -365,7 +386,7 @@ static int ncsi_clear_interface_nl(struct sk_buff *msg, struct genl_info *info)
 	if (!info->attrs[NCSI_ATTR_IFINDEX])
 		return -EINVAL;
 
-	ndp = ndp_from_ifindex(get_net(sock_net(msg->sk)),
+	ndp = ndp_from_ifindex(sock_net(msg->sk),
 			       nla_get_u32(info->attrs[NCSI_ATTR_IFINDEX]));
 	if (!ndp)
 		return -ENODEV;
@@ -376,6 +397,7 @@ static int ncsi_clear_interface_nl(struct sk_buff *msg, struct genl_info *info)
 	ndp->multi_package = false;
 	spin_unlock_irqrestore(&ndp->lock, flags);
 
+	rcu_read_lock();
 	NCSI_FOR_EACH_PACKAGE(ndp, np) {
 		spin_lock_irqsave(&np->lock, flags);
 		np->multi_channel = false;
@@ -383,18 +405,19 @@ static int ncsi_clear_interface_nl(struct sk_buff *msg, struct genl_info *info)
 		np->preferred_channel = NULL;
 		spin_unlock_irqrestore(&np->lock, flags);
 	}
+	rcu_read_unlock();
 	netdev_info(ndp->ndev.dev, "NCSI: Cleared preferred package/channel\n");
 
 	/* Update channel configuration */
-	if (!(ndp->flags & NCSI_DEV_RESET))
-		ncsi_reset_dev(&ndp->ndev);
+	ncsi_reset_dev(&ndp->ndev);
 
+	ncsi_dev_put(ndp);
 	return 0;
 }
 
 static int ncsi_send_cmd_nl(struct sk_buff *msg, struct genl_info *info)
 {
-	struct ncsi_dev_priv *ndp;
+	struct ncsi_dev_priv *ndp = NULL;
 	struct ncsi_pkt_hdr *hdr;
 	struct ncsi_cmd_arg nca;
 	unsigned char *data;
@@ -427,7 +450,7 @@ static int ncsi_send_cmd_nl(struct sk_buff *msg, struct genl_info *info)
 		goto out;
 	}
 
-	ndp = ndp_from_ifindex(get_net(sock_net(msg->sk)),
+	ndp = ndp_from_ifindex(sock_net(msg->sk),
 			       nla_get_u32(info->attrs[NCSI_ATTR_IFINDEX]));
 	if (!ndp) {
 		ret = -ENODEV;
@@ -480,6 +503,8 @@ static int ncsi_send_cmd_nl(struct sk_buff *msg, struct genl_info *info)
 				      ret);
 	}
 out:
+	if (ndp)
+		ncsi_dev_put(ndp);
 	return ret;
 }
 
@@ -552,8 +577,8 @@ int ncsi_send_netlink_timeout(struct ncsi_request *nr,
 		nla_put_u32(skb, NCSI_ATTR_PACKAGE_ID, np->id);
 	else
 		nla_put_u32(skb, NCSI_ATTR_PACKAGE_ID,
-			    NCSI_PACKAGE_INDEX((((struct ncsi_pkt_hdr *)
-						 nr->cmd->data)->channel)));
+			    NCSI_PACKAGE_INDEX(((struct ncsi_pkt_hdr *)
+						skb_network_header(nr->cmd))->channel));
 
 	if (nc)
 		nla_put_u32(skb, NCSI_ATTR_CHANNEL_ID, nc->id);
@@ -608,7 +633,7 @@ static int ncsi_set_package_mask_nl(struct sk_buff *msg,
 	if (!info->attrs[NCSI_ATTR_PACKAGE_MASK])
 		return -EINVAL;
 
-	ndp = ndp_from_ifindex(get_net(sock_net(msg->sk)),
+	ndp = ndp_from_ifindex(sock_net(msg->sk),
 			       nla_get_u32(info->attrs[NCSI_ATTR_IFINDEX]));
 	if (!ndp)
 		return -ENODEV;
@@ -635,10 +660,10 @@ static int ncsi_set_package_mask_nl(struct sk_buff *msg,
 
 	if (!rc) {
 		/* Update channel configuration */
-		if (!(ndp->flags & NCSI_DEV_RESET))
-			ncsi_reset_dev(&ndp->ndev);
+		ncsi_reset_dev(&ndp->ndev);
 	}
 
+	ncsi_dev_put(ndp);
 	return rc;
 }
 
@@ -663,33 +688,40 @@ static int ncsi_set_channel_mask_nl(struct sk_buff *msg,
 	if (!info->attrs[NCSI_ATTR_CHANNEL_MASK])
 		return -EINVAL;
 
-	ndp = ndp_from_ifindex(get_net(sock_net(msg->sk)),
+	ndp = ndp_from_ifindex(sock_net(msg->sk),
 			       nla_get_u32(info->attrs[NCSI_ATTR_IFINDEX]));
 	if (!ndp)
 		return -ENODEV;
 
 	package_id = nla_get_u32(info->attrs[NCSI_ATTR_PACKAGE_ID]);
 	package = NULL;
+	rcu_read_lock();
 	NCSI_FOR_EACH_PACKAGE(ndp, np)
 		if (np->id == package_id) {
 			package = np;
 			break;
 		}
-	if (!package)
+	rcu_read_unlock();
+	if (!package) {
+		ncsi_dev_put(ndp);
 		return -ERANGE;
+	}
 
 	spin_lock_irqsave(&package->lock, flags);
 
 	channel = NULL;
 	if (info->attrs[NCSI_ATTR_CHANNEL_ID]) {
 		channel_id = nla_get_u32(info->attrs[NCSI_ATTR_CHANNEL_ID]);
+		rcu_read_lock();
 		NCSI_FOR_EACH_CHANNEL(np, nc)
 			if (nc->id == channel_id) {
 				channel = nc;
 				break;
 			}
+		rcu_read_unlock();
 		if (!channel) {
 			spin_unlock_irqrestore(&package->lock, flags);
+			ncsi_dev_put(ndp);
 			return -ERANGE;
 		}
 		netdev_dbg(ndp->ndev.dev,
@@ -718,9 +750,9 @@ static int ncsi_set_channel_mask_nl(struct sk_buff *msg,
 	spin_unlock_irqrestore(&package->lock, flags);
 
 	/* Update channel configuration */
-	if (!(ndp->flags & NCSI_DEV_RESET))
-		ncsi_reset_dev(&ndp->ndev);
+	ncsi_reset_dev(&ndp->ndev);
 
+	ncsi_dev_put(ndp);
 	return 0;
 }
 
diff --git a/net/ncsi/ncsi-rsp.c b/net/ncsi/ncsi-rsp.c
index 84cc8ac0ca2..5f9cd1d0683 100644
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
@@ -1266,8 +1237,195 @@ int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
 	}
 
 out:
-	ncsi_free_request(nr);
+	ncsi_put_request(nr);
 	return ret;
+}
+
+#define NCSI_RX_EVENTS_MAX	512
+#define NCSI_RX_DRAIN_BUDGET	64
+
+static void ncsi_rx_drain(struct ncsi_dev_priv *ndp)
+{
+	struct ncsi_request *nr;
+	struct ncsi_pkt_hdr *hdr;
+	struct sk_buff *skb;
+	unsigned long flags;
+	int budget = NCSI_RX_DRAIN_BUDGET;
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
+		if (!budget) {
+			ndp->rx_draining = false;
+			spin_unlock_irqrestore(&ndp->lock, flags);
+			ncsi_rx_schedule(ndp);
+			return;
+		}
+		budget--;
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
+	unsigned long flags;
+
+	spin_lock_irqsave(&ndp->lock, flags);
+	if (!ndp->stopping)
+		tasklet_schedule(&ndp->rx_tasklet);
+	spin_unlock_irqrestore(&ndp->lock, flags);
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
+	skb = skb_share_check(skb, GFP_ATOMIC);
+	if (!skb)
+		return -ENOMEM;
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
+		if (skb_queue_len(&ndp->rx_events) >= NCSI_RX_EVENTS_MAX) {
+			spin_unlock_irqrestore(&ndp->lock, flags);
+			ret = -ENOBUFS;
+			goto err_free_skb;
+		}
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
+	 * response for the RX drainer to process after a successful
+	 * send.
+	 */
+	if (nr->xmit) {
+		if (skb_queue_len(&ndp->rx_events) >= NCSI_RX_EVENTS_MAX) {
+			spin_unlock_irqrestore(&ndp->lock, flags);
+			ret = -ENOBUFS;
+			goto err_free_skb;
+		}
+		nr->rsp = skb;
+		__skb_queue_tail(&ndp->rx_events, skb);
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		ncsi_rx_drain(ndp);
+		return 0;
+	}
+
+	if (skb_queue_len(&ndp->rx_events) >= NCSI_RX_EVENTS_MAX) {
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		ret = -ENOBUFS;
+		goto err_free_skb;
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

