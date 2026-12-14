Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230744;
	b=Oc3Kz4FTj93jqwVrwpvs6uhPguwFBreOFgOCgbP5pdRO/Voqq+AF6B+yIlLGPFplbE+5
	 mGAfN6EKI6XLViQdr0IDrDLcJHgXqKyKAhzdp1TYfkdzPECAja2yNopnmMoyILuNgauQ2
	 ARt5c3qVaDcV5wGkCJmVGL3+QO/C3wwhn6Oujm61I9DP00XML9PODloEC+AscDgEo6Mzy
	 YWqy3muNpZo60+imf+3n9ztlhYED3kQtCzV7evkdjihMaRq/HyeQna2i2JoqdIVTLwbb5
	 YTX8QFOOwjD3/qKYvTB4/YarNlNXrsW8UmJf1DsK9sclYGvDXVG1b3hIJ0YW8iSlfGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z81q8LuZrCb3MmDTAKvcQGHaksjWY8Gbmtr3/9YTHYY=;
	b=N0LinGtBaOy0rkfMktHpj68h9VOXMxo+wr9A7zwPAzg8VjXVdrEUJGVNJREy9A0nclOB
	 FxMEorjPu9p2n4OrZwlT9JvEf3ONR8pmoTESiIr1EqJj6nb8NFDYmM6Nj4s0vBxXDzjHP
	 Quwhuan1/JADXoQI8XQNzm/QDkPbsmTm0N0oG+LCajYNDGNl21gSxhklryHMsqhaQVtio
	 gFFIFDICP0qaFj1UJjXMpoUEE4hJfqO/2IrN5O37XsPHkh75hX60+Hwj+awSvMjFU/CCs
	 us8EZItfop1VcCchqOZrsf3mXc1FxeVTc0hZuZf+lYatlJoWN5pMUklwyQEinUvzW/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UzFuytCe;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A27606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 06:45:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25A27606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UzFuytCe
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso1588158a91.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797230742; x=1797835542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z81q8LuZrCb3MmDTAKvcQGHaksjWY8Gbmtr3/9YTHYY=;
        b=UzFuytCe40EIMRKSAEV/owQOcKSTHGuCu4hcxQCbEFk6uZ1PNi/xo9BsUuQJ4zHm5a
         rYWjHbeb9zgJ2YIg2S9OFQj5YeLmKroAHeoP+VuqMu6gV5Kh01+avPqFO9ZgtyjH09nd
         +1eQeAQS1cjnpIbeRQvqfesC7WV8sl9V1moHAbBzlbxrFMx4h4fRdEmOeci5NWaVU5zM
         PtPQpWABJ6P+p37UAZnVQPdynI7LBhIAiV/xcBJ6rEcNmv7FqLGeLZ0iXV6KnbVrJ2ar
         pqqjjZtTwg7pbglYelTJz1lw1cARxa1n0wPpq/W344LoLYLWbvcWu/d/+if2v/Xjp4rR
         zDvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797230742; x=1797835542;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z81q8LuZrCb3MmDTAKvcQGHaksjWY8Gbmtr3/9YTHYY=;
        b=g8H5IGmZ4AZpfyKIs5hX7qcIv9FYYZJhqcDHxy+nB+UnSBQ098iH+aJiYnj4eEdx57
         qEUq88zWHAV4q9vz2jNvQBnU0WRRFpCzMuiYwy/255+gI6M+zOJyuTP9sDIAQunmfwr2
         CR48bq/l9lsH3s+xUQNX8jF1WvYuMDAjnS4rjMTdovF9xlOPdxJ/0Zgw0aZ/iCc2faa4
         SKN8OuNaARfWKw9ekmVDZPVsE5ZVDhf2IpVZPtk6XvOodv+v6NltNSOaiZ76XK5/yLcK
         hIGm7FXwp2wcGmaJ4HtCbLNQHXKdJK6oW20sIiPumacCs4GGbsTaNbBcfkunf1JNO0Sh
         RcbA==
X-Forwarded-Encrypted: i=1; AL+hErFU2ch3lDsd0ZSyYOc2EW64XdO8Sa2jVy9w5yuN4/MG+yd1bVdmAg/2u/P4dPcwexSCQZzIuLw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWZqJ5Pk6D4SSFpmAXDpyhToJt5itJaCwvnqKaOXXGVsH5b6cC
	zyJ5OE0i8dDFtIi/+OU1JARcAnBV4bV3JM+/DZOM3XqADX4L/Jmc/AmF
X-Gm-Gg: AZFdTZevZAGNJ9Xvm4d+7eZPauqPM+7rRHPSAcd0oFQhzKjpOq5BQm3Cq7xP4wrYq2e
	RED81OAPQJRpIZ0Fm/mwS6jOYG165lkTi4/a7gXrcpCnCkXzeNhdpSeNAjbdIOZJf9tUh3kOk1m
	M6WdYoqELukZVaSctIgZWWtGwRtDNpNpwcqE4wc+KLngQuzr8hSEidCDZGUbdG+SOqrNlmkfPRv
	ydHrk0f4VzeLIYXE0u4KN169bnmQ0M3E7Mq3lRJCYlJnd5p24N6BEaN2o8iu5ZqRO0xLpUw0azv
	XZ5F7POZZbM+6K/UP6WMoZAUxO9SvgfwMn0P+GA5qvu2Y9RykWL4Y0ALtlJbSlxljkMO1CG9JCr
	asztPq4cA+IwGRjo8JYcRESIjz3Tzr5Fk+UsUwyCpPkuGWSBmV/Tnw9PZ82WpayTRfWJXdoEuGG
	lZEL6hXQ0GUOcoCq0bBfhemZbMf7EQAXjy1YRySqydWRKAU4IPKGaJNgYuerNYeFNxNotOd09nj
	J7TuivcH63+jOUJ1AH6MBxmsydt/T2XnrcrTJ95aKabcZ+B3QMcJM18p0w4QKJuQBWQ1H4xcFxF
	PW2QJ4Y18W0SJpOeyF6c7HE+ZgmGMlqiSMBHrTeF0KXHWtuCDH0ezfw+oEr8F0YT7JZw5PvC6+k
	sg4OlbWYeHHpQphg=
X-Received: by 2002:a17:90b:4ac3:b0:3ad:6090:a189 with SMTP id 98e67ed59e1d1-3b8ea012d71mr4344058a91.45.1797230742304;
        Sun, 13 Dec 2026 22:45:42 -0800 (PST)
Received: from WR5220G5-Peking-BMC.labs.lenovo.com ([103.244.59.5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm15515169a91.6.2026.12.13.22.45.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:45:41 -0800 (PST)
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
	Yuqi Xu <xuyq21@lenovo.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net/ncsi: keep the request alive through transmit
Date: Mon, 14 Dec 2026 14:44:54 +0800
Message-ID: <20261214064454.178863-1-xuyuqiabc@gmail.com>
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

A shared NCSI port in the field hit a NULL pointer dereference in
__dev_queue_xmit(). ncsi_xmit_cmd() arms the response timer before
passing nr->cmd to dev_queue_xmit(). If the timer expires first, the
timeout handler can clear nr->cmd. Taking a local skb reference alone
would still leave the transmit error path using a request slot that
may already have been recycled.

Keep a reference to the request until the sender has handled the
transmit result. Give the timer a second reference when publishing
the request under ndp->lock. A response or a transmit error takes over
that reference only if timer_delete() succeeds. Otherwise the path
that cancelled the timer, or the timeout callback itself, owns it.
This also handles a response received before dev_queue_xmit() returns.

Detach the skbs and account for the completed request only on the last
put. Serialize the transition to zero with allocation under ndp->lock
so that a new sender cannot reuse the slot before cleanup.

Built net/ncsi/ with W=1 for x86-64 allyesconfig and allmodconfig.
In a QEMU/KVM guest with four vCPUs and four sender threads per port,
32768 command/response round trips completed and 384 requests were
reclaimed by the timeout, with KASAN and lockdep enabled and a packet
capture matching every command with its response. A local UML KUnit
harness covers the orderings that cannot be forced over the wire:
transmit failure, response before dev_queue_xmit() returns, and
timeout before transmit failure. The reported crash was not reproduced
on hardware and no hardware retest was run.

Fixes: 6389eaa7fa9c ("net/ncsi: NCSI command packet handler")
Cc: stable@vger.kernel.org
Signed-off-by: Yuqi Xu <xuyq21@lenovo.com>
---
v2:
  - Keep the request slot pinned until the sender is done, including
    the transmit error path pointed out by Sashiko.
  - Use timer cancellation to arbitrate completion between RX, TX
    failure and timeout. Update the ownership description accordingly.
  - Add build and local test results.

v1: https://lore.kernel.org/netdev/20261210042756.3044177-1-xuyuqiabc@gmail.com/
Review: https://lore.kernel.org/netdev/179722352943.3136.13202794743542277558@kernel.org/

 net/ncsi/internal.h    |  7 +++---
 net/ncsi/ncsi-cmd.c    | 37 +++++++++++++++++---------------
 net/ncsi/ncsi-manage.c | 48 ++++++++++++------------------------------
 net/ncsi/ncsi-rsp.c    | 11 +++++-----
 4 files changed, 44 insertions(+), 59 deletions(-)

diff --git a/net/ncsi/internal.h b/net/ncsi/internal.h
index 2c9d1f22c..8ac01ece6 100644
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
@@ -257,7 +259,7 @@ struct ncsi_package {
 
 struct ncsi_request {
 	unsigned char        id;      /* Request ID - 0 to 255           */
-	bool                 used;    /* Request that has been assigned  */
+	refcount_t           refs;    /* Sender and pending completion   */
 	unsigned int         flags;   /* NCSI request property           */
 #define NCSI_REQ_FLAG_EVENT_DRIVEN	1
 #define NCSI_REQ_FLAG_NETLINK_DRIVEN	2
@@ -265,7 +267,6 @@ struct ncsi_request {
 	struct sk_buff       *cmd;    /* Associated NCSI command packet  */
 	struct sk_buff       *rsp;    /* Associated NCSI response packet */
 	struct timer_list    timer;   /* Timer on waiting for response   */
-	bool                 enabled; /* Time has been enabled or not    */
 	u32                  snd_seq;     /* netlink sending sequence number */
 	u32                  snd_portid;  /* netlink portid of sender        */
 	struct nlmsghdr      nlhdr;       /* netlink message header          */
@@ -397,7 +398,7 @@ void ncsi_find_package_and_channel(struct ncsi_dev_priv *ndp,
 				   struct ncsi_channel **nc);
 struct ncsi_request *ncsi_alloc_request(struct ncsi_dev_priv *ndp,
 					unsigned int req_flags);
-void ncsi_free_request(struct ncsi_request *nr);
+void ncsi_put_request(struct ncsi_request *nr);
 struct ncsi_dev *ncsi_find_dev(struct net_device *dev);
 int ncsi_process_next_channel(struct ncsi_dev_priv *ndp);
 bool ncsi_channel_has_link(struct ncsi_channel *channel);
diff --git a/net/ncsi/ncsi-cmd.c b/net/ncsi/ncsi-cmd.c
index b3ff37a18..7bea1fc73 100644
--- a/net/ncsi/ncsi-cmd.c
+++ b/net/ncsi/ncsi-cmd.c
@@ -303,7 +303,7 @@ static struct ncsi_request *ncsi_alloc_command(struct ncsi_cmd_arg *nca)
 	/* Allocate skb */
 	skb = alloc_skb(len, GFP_ATOMIC);
 	if (!skb) {
-		ncsi_free_request(nr);
+		ncsi_put_request(nr);
 		return NULL;
 	}
 
@@ -320,7 +320,10 @@ static struct ncsi_request *ncsi_alloc_command(struct ncsi_cmd_arg *nca)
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
@@ -371,7 +374,7 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 	nca->id = nr->id;
 	ret = nch->handler(nr->cmd, nca);
 	if (ret) {
-		ncsi_free_request(nr);
+		ncsi_put_request(nr);
 		return ret;
 	}
 
@@ -389,20 +392,20 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 	else
 		eth_broadcast_addr(eh->h_source);
 
-	/* Start the timer for the request that might not have
-	 * corresponding response. Given NCSI is an internal
-	 * connection a 1 second delay should be sufficient.
+	/* Keep the sender's reference until dev_queue_xmit() returns.
+	 * The timer owns a second reference which a response or a transmit
+	 * error can claim by cancelling the timer before it expires.
 	 */
-	nr->enabled = true;
-	mod_timer(&nr->timer, jiffies + 1 * HZ);
-
-	/* Send NCSI packet */
-	skb_get(nr->cmd);
-	ret = dev_queue_xmit(nr->cmd);
-	if (ret < 0) {
-		ncsi_free_request(nr);
-		return ret;
-	}
-
-	return 0;
+	skb = skb_get(nr->cmd);
+	spin_lock_irqsave(&ndp->lock, flags);
+	refcount_inc(&nr->refs);
+	mod_timer(&nr->timer, jiffies + HZ);
+	spin_unlock_irqrestore(&ndp->lock, flags);
+
+	ret = dev_queue_xmit(skb);
+	if (ret < 0 && timer_delete(&nr->timer))
+		ncsi_put_request(nr);
+	ncsi_put_request(nr);
+
+	return ret < 0 ? ret : 0;
 }
diff --git a/net/ncsi/ncsi-manage.c b/net/ncsi/ncsi-manage.c
index c5cf2ca03..514271950 100644
--- a/net/ncsi/ncsi-manage.c
+++ b/net/ncsi/ncsi-manage.c
@@ -360,11 +360,11 @@ struct ncsi_request *ncsi_alloc_request(struct ncsi_dev_priv *ndp,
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
 		ndp->request_id = i + 1;
 		goto found;
@@ -372,11 +372,11 @@ struct ncsi_request *ncsi_alloc_request(struct ncsi_dev_priv *ndp,
 
 	/* Fail back to check from the starting cursor */
 	for (i = NCSI_REQ_START_IDX; i < ndp->request_id; i++) {
-		if (ndp->requests[i].used)
+		if (refcount_read(&ndp->requests[i].refs))
 			continue;
 
 		nr = &ndp->requests[i];
-		nr->used = true;
+		refcount_set(&nr->refs, 1);
 		nr->flags = req_flags;
 		ndp->request_id = i + 1;
 		goto found;
@@ -387,24 +387,21 @@ struct ncsi_request *ncsi_alloc_request(struct ncsi_dev_priv *ndp,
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
 	driven = !!(nr->flags & NCSI_REQ_FLAG_EVENT_DRIVEN);
 	spin_unlock_irqrestore(&ndp->lock, flags);
 
@@ -435,33 +432,16 @@ static void ncsi_request_timeout(struct timer_list *t)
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
index 84cc8ac0c..43282684c 100644
--- a/net/ncsi/ncsi-rsp.c
+++ b/net/ncsi/ncsi-rsp.c
@@ -1211,18 +1211,19 @@ int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
 	/* Associate with the request */
 	spin_lock_irqsave(&ndp->lock, flags);
 	nr = &ndp->requests[hdr->id];
-	if (!nr->used) {
+	if (!refcount_read(&nr->refs)) {
 		spin_unlock_irqrestore(&ndp->lock, flags);
 		ret = -ENODEV;
 		goto err_free_skb;
 	}
 
-	nr->rsp = skb;
-	if (!nr->enabled) {
+	/* Only the caller that stops the timer owns its reference. */
+	if (!timer_delete(&nr->timer)) {
 		spin_unlock_irqrestore(&ndp->lock, flags);
 		ret = -ENOENT;
-		goto out;
+		goto err_free_skb;
 	}
+	nr->rsp = skb;
 
 	/* Validate the packet */
 	spin_unlock_irqrestore(&ndp->lock, flags);
@@ -1266,7 +1267,7 @@ int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
 	}
 
 out:
-	ncsi_free_request(nr);
+	ncsi_put_request(nr);
 	return ret;
 
 err_free_skb:

base-commit: 3caa9b7e43fc622e8edefb207a69941472b46570
-- 
2.56.1

