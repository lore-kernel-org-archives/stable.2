Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405798;
	b=mDQrh1G75Wzkq1fejyiPrMLkaJGCl0HGN2v9ua4/OKOuAZOZNGxSmV2quyOjJLbtpepB
	 +qSnRe3uK4xnZY10P06NisLGlG6gdVzjynmhb1eQtsTx6SKFIJyi7vXOCKGfH49upIwPm
	 gil8k4y6U1I/lOdSAwg0bxdV2TJgXxlzr41yDpUXINjuJkQoqGZBJBYV2hApC+OrCXopb
	 s+g4Oi/n16p7WXNUqaPrOpbZhPyzqIuxqxkizUYRutw5oZ4ZFQcTk0O9uX2KyNK1sdrwh
	 KjenmT5yfK11NTMTiQbNyzP6orMEtt5sMI+NxPLULhLmCfkh1GDJe/ZL1v/UL3GD+Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KF0enb7M0eoCWe8cPpHnr9e2VeTdZPKWjDNhF4bKCU0=;
	b=EMLUOZEZ8A9sCyCO6Q32Q9I3UQxArH3+b4s948Kw/9uOdvuVr6ktbIsXh9uszy09zfOU
	 k9OwPh/3T0fFCbJGJ7G0M/CHQtX9GN7UY2Xb7BcUbDkSB4Unohpaq//SscCqtiGx8JCr2
	 kbUcz7UbjQUleTwzXYmNwoJZjrJC5xM3cCjE5f+NjkvNl7r/ytFZ44/hgP9VSDLKuw4Z3
	 fsg8AHXsaeVUHKQ1vWgIE8GIJi89zf4x5Qey6NjdriWc7mLdkXZEaWnmu0lwSuPGNYE0z
	 rU/oYB54W6Xt4UPOqosQ7ijlxvN5EJV5Ge2/UKo0boxu+JTNegpLWo4EWFGJkVkYfSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YCeOsXEy;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73307606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73307606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YCeOsXEy
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0621eec70so14944385ad.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797405798; x=1798010598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KF0enb7M0eoCWe8cPpHnr9e2VeTdZPKWjDNhF4bKCU0=;
        b=YCeOsXEyjVvS3+bWswTs1/TSrtO+tXWE2nRiIdPQlxlcn4E5cJqAbk61JwwXg1h671
         4qDQSygynm7Zi9DCFq09qrVks0krrlJLaw++8s5gmqvR6NzslKZrgBrS1WD62skoz5fP
         Sn2ofYsG/BhyVIKgTSseF8wjkKgv9PXoQZ+IDiUn4Xv21EfmDxmeKb2A1OV/Wl3Vtx7f
         Uz/Tcb8EoYFun7GUPjEB6RgVicSvbbV0yZ27AC1cM59pacSzAMBM1/Y+q2Hn/5NtUoZJ
         qa11vxCnWFzrcxE6XgH6rzv21mEIOalv6/4fhF3BI0MY/5qq28JNhiR1stuAAvopGdi/
         6OWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405798; x=1798010598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KF0enb7M0eoCWe8cPpHnr9e2VeTdZPKWjDNhF4bKCU0=;
        b=LFisrmIp+7jCkWb5uNKEt8re2UhCCNr+vJlSOQKLEBmonHzSCbuGYFiZusYnb80Te0
         10W3pfarOp7S7iTLBzN+wtl4wyGvgLANUoVpaaHjY/CFr33sF67HSABafXkqHq/C72pu
         yV1AtUiq8mbALtQ8KQJHJy4v1wVM4uNWN65w29EaDm0QRFVCeQ7JUnlnjtWI34ggWPaF
         xaysFwd5VwHCZEJEI584lv+KNBF+DdtP4IZfvFUf2mGwE2I39XSC5Iuic3hKhYDV5ivJ
         XFAFssUfv8csdugETpKVOHb+bQW7+WZn7VEIybrnnBdSC4yppxyMWVH+EUBuhdbznbDn
         Pc9w==
X-Forwarded-Encrypted: i=1; AL+hErHqZ/8InQ1FMJq6OARIr1J7Ob/nAdvBOTmukigh6xrgDBFVGthrCoZOh8EvyD9/h2zwIm+XPgI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHX4d1Q1oaUX9Lo73I27Dqw3tREgAjd2l7/Q1bGEAB6BMl2FxCP
	l1cdJ7nVZA5XP61KIjz1ZPE7+4rSHRnoAcKA93DXEJor9OMRM4JxRxep
X-Gm-Gg: AZFdTZcDttQ03UFNauaSBPzLo+mh6+h+scLIWwHjWXAkX/EKVMdCQAKVUWJKIADULIH
	co6C95upxlVj1GytkmKR43l8FV/IqQ6RnGSyuuBf9rmPHSpNNHhVlM14blh/n2Tk1epimiHx7Z3
	mj2igCTZFwKaWbxoOspUzIuR/oiB5BetFZBQ52yDObPFHdExZhuVr0Yu2A+l6+mbqmHxmlmH5TB
	MeOkN5Zzxs/YuM3FjA8S7YubqubJBglJPNXHdnXZkL2lscp0GFLf7ar+ESduSPTmN2wwKWyP4mS
	s9Ye3TDemZ+qjftIpFoZ4EOig0Li3Ujr9hjlGRIXE2+yt/SJMb56DNXxfApqlQFupyV+dxTru3W
	q6uCc1LgWkObvkpbp4RAu+cUwh394jGgDS3crRARm8eGibm+y2Z28Dk7mKBd2v8M5dwvN5+vlbT
	QFvBlvBnPQVbwnwd/hizIRcN8/ioOFuiPYaCplEv9wfnu9MIYgbBSjcnZJSE/fs04ri5cwtjp7y
	slLgwRxC10RbT84oMsK82XmbXsHnEX2XWGDyvQnD8VOTdoeYzIaOp4L/39hpjzRTVixlxY+5Lre
	lPoQP/FpB7KQC1DM97dTPip8fwk2ZUXN6sCV7Eakstwmi2ksYVZ/3cCxtD/n+02MyOriI2qxdoN
	43N+vNg3GY0uu6pPQBPRxxaguUDRDWRxEQ7M+
X-Received: by 2002:a17:902:e80a:b0:2ef:dc24:c71f with SMTP id d9443c01a7336-2f51ffb8cf3mr18696005ad.56.1797405797554;
        Tue, 15 Dec 2026 23:23:17 -0800 (PST)
Received: from WR5220G5-Peking-BMC.labs.lenovo.com ([103.244.59.5])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc8bc0sm38410025ad.65.2026.12.15.23.23.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:23:17 -0800 (PST)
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
Subject: [PATCH net v3] net/ncsi: keep the request alive through transmit
Date: Wed, 16 Dec 2026 15:23:03 +0800
Message-ID: <20261216072303.2220069-1-xuyuqiabc@gmail.com>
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
If dev_queue_xmit() fails after another path claimed the timer, return 0
and let that path report the completion result.

Detach the skbs, decrement pending_req_num and account for the
completed request only on the last put. Do the decrement and zero
check under ndp->lock together with request allocation so that a new
sender cannot reuse the slot before cleanup and concurrent completions
cannot lose an update.

Built net/ncsi/ with W=1 for x86-64 allyesconfig and allmodconfig.
A local QEMU/KVM test harness with four vCPUs and four sender threads
per port completed 32768 command/response round trips and 384 requests
were reclaimed by the timeout, with KASAN, lockdep and debug objects
enabled; pending_req_num matched the number of completed requests and
a packet capture matched every command with its response. A local UML
KUnit harness covers the orderings that cannot be forced over the wire:
transmit failure, response before dev_queue_xmit() returns, a transmit
failure after a response, and timeout before transmit failure. The
reported crash was not reproduced on hardware and no hardware retest
was run.

Fixes: 6389eaa7fa9c ("net/ncsi: NCSI command packet handler")
Cc: stable@vger.kernel.org
Signed-off-by: Yuqi Xu <xuyq21@lenovo.com>
---
Changes in v3:
- Move the pending_req_num decrement and zero check under ndp->lock,
  so concurrent process-context and softirq completions cannot lose an
  update.
- Return 0 from ncsi_xmit_cmd() when dev_queue_xmit() fails after RX or
  the timeout handler has already claimed the timer reference, so only
  the completing path reports the result.
- Add KUnit coverage for a transmit failure after a response and update
  the QEMU test to verify event-driven completion counts.
- Link to v2: https://lore.kernel.org/netdev/20261214064454.178863-1-xuyuqiabc@gmail.com/
- Link to v1: https://lore.kernel.org/netdev/20261210042756.3044177-1-xuyuqiabc@gmail.com/

 net/ncsi/internal.h    |  7 +++---
 net/ncsi/ncsi-cmd.c    | 36 ++++++++++++++++++----------
 net/ncsi/ncsi-manage.c | 54 ++++++++++++++----------------------------
 net/ncsi/ncsi-rsp.c    | 11 +++++----
 4 files changed, 51 insertions(+), 57 deletions(-)

diff --git a/net/ncsi/internal.h b/net/ncsi/internal.h
index 2c9d1f22c16..8ac01ece6aa 100644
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
index b3ff37a181d..636cce76366 100644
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
 
@@ -389,20 +392,27 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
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
+	skb = skb_get(nr->cmd);
+	spin_lock_irqsave(&ndp->lock, flags);
+	refcount_inc(&nr->refs);
+	mod_timer(&nr->timer, jiffies + HZ);
+	spin_unlock_irqrestore(&ndp->lock, flags);
 
-	/* Send NCSI packet */
-	skb_get(nr->cmd);
-	ret = dev_queue_xmit(nr->cmd);
+	ret = dev_queue_xmit(skb);
 	if (ret < 0) {
-		ncsi_free_request(nr);
-		return ret;
+		/* If the timer was already claimed, RX or the timeout
+		 * handler owns completion and will report the outcome.
+		 */
+		if (timer_delete(&nr->timer))
+			ncsi_put_request(nr);
+		else
+			ret = 0;
 	}
+	ncsi_put_request(nr);
 
-	return 0;
+	return ret < 0 ? ret : 0;
 }
diff --git a/net/ncsi/ncsi-manage.c b/net/ncsi/ncsi-manage.c
index c5cf2ca0385..513c6251544 100644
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
@@ -387,28 +387,27 @@ struct ncsi_request *ncsi_alloc_request(struct ncsi_dev_priv *ndp,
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
 	driven = !!(nr->flags & NCSI_REQ_FLAG_EVENT_DRIVEN);
+	if (driven && cmd && !--ndp->pending_req_num)
+		wake = true;
 	spin_unlock_irqrestore(&ndp->lock, flags);
 
-	if (driven && cmd && --ndp->pending_req_num == 0)
+	if (wake)
 		schedule_work(&ndp->work);
 
 	/* Release command and response */
@@ -435,33 +434,16 @@ static void ncsi_request_timeout(struct timer_list *t)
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
index 84cc8ac0ca2..43282684cbf 100644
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

base-commit: a219d9ce3b857f5ee15fd9c410213d24e78a56e4
-- 
2.56.1

