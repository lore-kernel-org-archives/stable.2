Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470328;
	b=qsvPwRNRKTS6voL5gLz/xovwlSC+tfBYKTC9UeCeU49Acy9seadA5sQVIdb6UWOm6f2V
	 rIcZm03nxevI2GzuuE3ExKDYG02n9GYjnWEyRR/Uye712EBMnZWn995HdnQcxfu42HWRr
	 LEynC42pQf7LIBL+eEElwcV2XEzh4C5fjePZkJvLqXhEap54bQdEyVf+p11PyWfmLOCdv
	 1n0xr04haMDqAAtOPiefm6u8CJPbLXuq1TFRWI4ynXYUHHUNSLRHHBcqAYpdiZCWjpo6a
	 lRbnkVgzRbtEHzZAZnEG+zbg66Q4/mqwA+L5hHAmtP84gD4zw+1aBP3krtUtiF5r56g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470328;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ekOwV3A/pwLL6tQWqfc9dj6L0T0GQEbkX134mPNqQdo=;
	b=1D9Jhfy3ocjeHpzPOtM7D6wqVomDWCa/GOy/RIJqqYXFdh1d1XeQpNu4A84r+QToVGGZ
	 HfxP1li1XJTEqk9TkeroZufLAX9T99whmPCn+pa+ae5jFT0J9c0Tlf/Z4zc4e31sVRJbz
	 GKHjrKloKmrtu6M0Cyl0aGEyY5afxDw3QZclZje5uTQ3U14+Gk8MvNxyQQgIrLx1MmJFh
	 tH050RAIM3wKH9NSnu3BDTV8nXbeb1ySLs1vhbQs59OVgQoGG9HcAv8xieZN7j0vboobd
	 vpv0tBRmc6UJUJMBBxzGPlptusMGKjxX3vRmCBV9l1pGMNhxD2s8yYg5uPEkRbpTACg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FgUIlK4E;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05BD6606A324
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05BD6606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FgUIlK4E
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-386bd881d39so357807eec.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:18:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470326; x=1798075126;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ekOwV3A/pwLL6tQWqfc9dj6L0T0GQEbkX134mPNqQdo=;
        b=II20bO9IeYCP47bhfwggyVodAu1eUmqM4A07EYQ3efDoVXIiGUFtf/7FGXyOFG316i
         8ucwTkxqfxpJfHNQrN/f029iFfJ5YvMutv6jafiqsZ/YNQoLI1WFNcQf3TnFMPwMKOz3
         74roJF9lJ1AWoMUQUvzLYPaTP+X25+dKWHqlba+QorxczLwyIFZpP1G/i1cPWvdi3mtX
         Jacr6XPraqAq5McoQs6yJ2NUWD8FHZ2TXbzzbqKkx3T93abDbg7CTP3m9vrHJiCYiwvj
         c45HM9I77zMbu90qKb6jdupEvHueunXqkO7jPwes5FLsc5N5JCA047iEiSRRdfQpGaSH
         wsqQ==
X-Gm-Message-State: AB4q+uGuN850EpB1paivVCrxFn733hmPZoA2Uc+JDuEzSkNmZytbf2/2
	cJvNOQ7QgCJssPNOfQek5zEuQ1SxpxmashPiuEUjK5G9uGLxGiEd+c0odM7nlGo5T4b1p7Bf091
	Z2U4hfBYXTgzKxGNoLWs110g+l1XwtBo3QTmnOeSvk7OSirtbfLVUB1RbMTjfWcERtYOhTWcYKi
	T1Gm0U6FjjWLnjao+KZXekpe6A4Tqe7tski0XHbmdK5yaa5QZkuhNXHsL5ijynOmAm7TstqlMFs
	3X+9OBZGTVwMA0G
X-Gm-Gg: AZFdTZc0eaMS5drXJKQiqCEDZiZ78tYs4qYJy+zwTsmUSBXHFP4sLnoAwHMRX7OB03T
	azBbJumbe/oT+9nhLnGKhM9eqncgLwqze1PLy7FlMMpqt195PalRx1HHMi6xs+A8xRL+zZKe06s
	E1NmpOSWhsJtDj9uzKduWI6oFzB8oe3+trmFccl2phtdt053+zQ5xZR3T88Aqcgf/Knmrz+yqD+
	6pCDdicvRXK61U5xgW0jBEQlz5vA/cy7zoYJVpocxf6DBo8wUh2gqAWwjQuwS2cxeo5mi+8rQKe
	Hi4hmXdhUMbJ7EIH+WP58DjSVYFN7kyvoMRBtBN+FZtjYAbMCUdRBK+2KAfbf9+EwVS4naq6bLM
	4VtXl5Z5XtYtYLcIC76eBtSa9z93dawwKIeDQd85BesmUYQYXrQJ9HF4Q2JjKhECVuF+jHLtmAx
	ysLFx93aT7vHmDYR/8jV8YW99q6JeMjhM55d8ucFxHbaq3ekMZo7w=
X-Received: by 2002:a05:7300:8bac:b0:389:e910:b742 with SMTP id 5a478bee46e88-38a7267c169mr125198eec.32.1797470325920;
        Wed, 16 Dec 2026 17:18:45 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a419176ecsm705638eec.12.2026.12.16.17.18.45
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:18:45 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f33438950so59769085a.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797470324; x=1798075124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ekOwV3A/pwLL6tQWqfc9dj6L0T0GQEbkX134mPNqQdo=;
        b=FgUIlK4E7xcz4w36ntcdbHs/ZTG2HYm1Bd8uNNa1PIvq5gwXz0MovT3ikYmMSWOG9S
         Y5mAWXEeM7Gr7H47jdTPN34RskQpihupLTt2TTMUFCQU/CYe98N00AkOb5ClJJ7yopKC
         pYIDhnjDpMjl4eF48Fr66NlY+1ICNrhNAoo2Y=
X-Received: by 2002:a05:620a:aa16:b0:94c:9233:ed4e with SMTP id af79cd13be357-94f12c9c970mr20076985a.77.1797470324188;
        Wed, 16 Dec 2026 17:18:44 -0800 (PST)
X-Received: by 2002:a05:620a:aa16:b0:94c:9233:ed4e with SMTP id af79cd13be357-94f12c9c970mr20071285a.77.1797470323527;
        Wed, 16 Dec 2026 17:18:43 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94dfe81f958sm193215885a.15.2026.12.16.17.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:42 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	netdev@vger.kernel.org (open list:NETWORKING [GENERAL])
Subject: [PATCH stable 6.18 1/2] tcp: move reqsk_fastopen_remove to net/ipv4/tcp_fastopen.c
Date: Wed, 16 Dec 2026 17:18:34 -0800
Message-ID: <20261217011835.3171692-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217011835.3171692-1-florian.fainelli@broadcom.com>
References: <20261217011835.3171692-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Eric Dumazet <edumazet@google.com>

commit a90765c6f60317fe28a4cd2cdc7b13f97ed6e12f upstream.

This function belongs to TCP stack, not to net/core/request_sock.c

We get rid of the now empty request_sock.c n the following patch.

Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20260204055147.1682705-3-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 net/core/request_sock.c | 85 ----------------------------------------
 net/ipv4/tcp_fastopen.c | 86 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 86 insertions(+), 85 deletions(-)

diff --git a/net/core/request_sock.c b/net/core/request_sock.c
index 31389f875b19..e6c451e549ce 100644
--- a/net/core/request_sock.c
+++ b/net/core/request_sock.c
@@ -16,88 +16,3 @@
 
 #include <net/request_sock.h>
 
-/*
- * This function is called to set a Fast Open socket's "fastopen_rsk" field
- * to NULL when a TFO socket no longer needs to access the request_sock.
- * This happens only after 3WHS has been either completed or aborted (e.g.,
- * RST is received).
- *
- * Before TFO, a child socket is created only after 3WHS is completed,
- * hence it never needs to access the request_sock. things get a lot more
- * complex with TFO. A child socket, accepted or not, has to access its
- * request_sock for 3WHS processing, e.g., to retransmit SYN-ACK pkts,
- * until 3WHS is either completed or aborted. Afterwards the req will stay
- * until either the child socket is accepted, or in the rare case when the
- * listener is closed before the child is accepted.
- *
- * In short, a request socket is only freed after BOTH 3WHS has completed
- * (or aborted) and the child socket has been accepted (or listener closed).
- * When a child socket is accepted, its corresponding req->sk is set to
- * NULL since it's no longer needed. More importantly, "req->sk == NULL"
- * will be used by the code below to determine if a child socket has been
- * accepted or not, and the check is protected by the fastopenq->lock
- * described below.
- *
- * Note that fastopen_rsk is only accessed from the child socket's context
- * with its socket lock held. But a request_sock (req) can be accessed by
- * both its child socket through fastopen_rsk, and a listener socket through
- * icsk_accept_queue.rskq_accept_head. To protect the access a simple spin
- * lock per listener "icsk->icsk_accept_queue.fastopenq->lock" is created.
- * only in the rare case when both the listener and the child locks are held,
- * e.g., in inet_csk_listen_stop() do we not need to acquire the lock.
- * The lock also protects other fields such as fastopenq->qlen, which is
- * decremented by this function when fastopen_rsk is no longer needed.
- *
- * Note that another solution was to simply use the existing socket lock
- * from the listener. But first socket lock is difficult to use. It is not
- * a simple spin lock - one must consider sock_owned_by_user() and arrange
- * to use sk_add_backlog() stuff. But what really makes it infeasible is the
- * locking hierarchy violation. E.g., inet_csk_listen_stop() may try to
- * acquire a child's lock while holding listener's socket lock.
- *
- * This function also sets "treq->tfo_listener" to false.
- * treq->tfo_listener is used by the listener so it is protected by the
- * fastopenq->lock in this function.
- */
-void reqsk_fastopen_remove(struct sock *sk, struct request_sock *req,
-			   bool reset)
-{
-	struct sock *lsk = req->rsk_listener;
-	struct fastopen_queue *fastopenq;
-
-	fastopenq = &inet_csk(lsk)->icsk_accept_queue.fastopenq;
-
-	RCU_INIT_POINTER(tcp_sk(sk)->fastopen_rsk, NULL);
-	spin_lock_bh(&fastopenq->lock);
-	fastopenq->qlen--;
-	tcp_rsk(req)->tfo_listener = false;
-	if (req->sk)	/* the child socket hasn't been accepted yet */
-		goto out;
-
-	if (!reset || lsk->sk_state != TCP_LISTEN) {
-		/* If the listener has been closed don't bother with the
-		 * special RST handling below.
-		 */
-		spin_unlock_bh(&fastopenq->lock);
-		reqsk_put(req);
-		return;
-	}
-	/* Wait for 60secs before removing a req that has triggered RST.
-	 * This is a simple defense against TFO spoofing attack - by
-	 * counting the req against fastopen.max_qlen, and disabling
-	 * TFO when the qlen exceeds max_qlen.
-	 *
-	 * For more details see CoNext'11 "TCP Fast Open" paper.
-	 */
-	req->rsk_timer.expires = jiffies + 60*HZ;
-	if (fastopenq->rskq_rst_head == NULL)
-		fastopenq->rskq_rst_head = req;
-	else
-		fastopenq->rskq_rst_tail->dl_next = req;
-
-	req->dl_next = NULL;
-	fastopenq->rskq_rst_tail = req;
-	fastopenq->qlen++;
-out:
-	spin_unlock_bh(&fastopenq->lock);
-}
diff --git a/net/ipv4/tcp_fastopen.c b/net/ipv4/tcp_fastopen.c
index 07a0b35ea3a5..1cd32a33b1da 100644
--- a/net/ipv4/tcp_fastopen.c
+++ b/net/ipv4/tcp_fastopen.c
@@ -5,6 +5,92 @@
 #include <net/tcp.h>
 #include <net/busy_poll.h>
 
+/*
+ * This function is called to set a Fast Open socket's "fastopen_rsk" field
+ * to NULL when a TFO socket no longer needs to access the request_sock.
+ * This happens only after 3WHS has been either completed or aborted (e.g.,
+ * RST is received).
+ *
+ * Before TFO, a child socket is created only after 3WHS is completed,
+ * hence it never needs to access the request_sock. things get a lot more
+ * complex with TFO. A child socket, accepted or not, has to access its
+ * request_sock for 3WHS processing, e.g., to retransmit SYN-ACK pkts,
+ * until 3WHS is either completed or aborted. Afterwards the req will stay
+ * until either the child socket is accepted, or in the rare case when the
+ * listener is closed before the child is accepted.
+ *
+ * In short, a request socket is only freed after BOTH 3WHS has completed
+ * (or aborted) and the child socket has been accepted (or listener closed).
+ * When a child socket is accepted, its corresponding req->sk is set to
+ * NULL since it's no longer needed. More importantly, "req->sk == NULL"
+ * will be used by the code below to determine if a child socket has been
+ * accepted or not, and the check is protected by the fastopenq->lock
+ * described below.
+ *
+ * Note that fastopen_rsk is only accessed from the child socket's context
+ * with its socket lock held. But a request_sock (req) can be accessed by
+ * both its child socket through fastopen_rsk, and a listener socket through
+ * icsk_accept_queue.rskq_accept_head. To protect the access a simple spin
+ * lock per listener "icsk->icsk_accept_queue.fastopenq->lock" is created.
+ * only in the rare case when both the listener and the child locks are held,
+ * e.g., in inet_csk_listen_stop() do we not need to acquire the lock.
+ * The lock also protects other fields such as fastopenq->qlen, which is
+ * decremented by this function when fastopen_rsk is no longer needed.
+ *
+ * Note that another solution was to simply use the existing socket lock
+ * from the listener. But first socket lock is difficult to use. It is not
+ * a simple spin lock - one must consider sock_owned_by_user() and arrange
+ * to use sk_add_backlog() stuff. But what really makes it infeasible is the
+ * locking hierarchy violation. E.g., inet_csk_listen_stop() may try to
+ * acquire a child's lock while holding listener's socket lock.
+ *
+ * This function also sets "treq->tfo_listener" to false.
+ * treq->tfo_listener is used by the listener so it is protected by the
+ * fastopenq->lock in this function.
+ */
+void reqsk_fastopen_remove(struct sock *sk, struct request_sock *req,
+			   bool reset)
+{
+	struct sock *lsk = req->rsk_listener;
+	struct fastopen_queue *fastopenq;
+
+	fastopenq = &inet_csk(lsk)->icsk_accept_queue.fastopenq;
+
+	RCU_INIT_POINTER(tcp_sk(sk)->fastopen_rsk, NULL);
+	spin_lock_bh(&fastopenq->lock);
+	fastopenq->qlen--;
+	tcp_rsk(req)->tfo_listener = false;
+	if (req->sk)	/* the child socket hasn't been accepted yet */
+		goto out;
+
+	if (!reset || lsk->sk_state != TCP_LISTEN) {
+		/* If the listener has been closed don't bother with the
+		 * special RST handling below.
+		 */
+		spin_unlock_bh(&fastopenq->lock);
+		reqsk_put(req);
+		return;
+	}
+	/* Wait for 60secs before removing a req that has triggered RST.
+	 * This is a simple defense against TFO spoofing attack - by
+	 * counting the req against fastopen.max_qlen, and disabling
+	 * TFO when the qlen exceeds max_qlen.
+	 *
+	 * For more details see CoNext'11 "TCP Fast Open" paper.
+	 */
+	req->rsk_timer.expires = jiffies + 60*HZ;
+	if (fastopenq->rskq_rst_head == NULL)
+		fastopenq->rskq_rst_head = req;
+	else
+		fastopenq->rskq_rst_tail->dl_next = req;
+
+	req->dl_next = NULL;
+	fastopenq->rskq_rst_tail = req;
+	fastopenq->qlen++;
+out:
+	spin_unlock_bh(&fastopenq->lock);
+}
+
 void tcp_fastopen_init_key_once(struct net *net)
 {
 	u8 key[TCP_FASTOPEN_KEY_LENGTH];
-- 
2.56.1

