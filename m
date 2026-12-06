Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796554335;
	b=emLDeeYCrOsb/kjgtvfBv5XLlhKZY3ekkrlpYyi4tqpR8IcUyQ6rSbkqqIPUHcy1QRT1
	 ydHvLgvYlRTr6W0U4UCBgy2OxPhwLg3V5i9zJ804p1mirRe0nrRKPLslBmVESedXJ9QJO
	 LoFsBuRzYTWaXsXRSN/uCdWYrp8x5pglLlX+ZWoE1Fx9aXz2PLzhzC0djk6IqsWslaqvF
	 W6tbBnFUxeyL7ub230+nbHjliJ+vuX6E7CI33PjcUqdoMmcgGkyBJ/m7AubMO+dc1RYhb
	 ue+ne7d8xq09Dsmy9/knHVtsLYiITCWvP10Rvv6WzIzMV56vfb6Rwg3lLrQGAlhCx6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554335;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=2G2AdcmQevCrGxUK8ZuC2Pc2JqjYHtXsdeJTvNw94ns=;
	b=3KSKgufH4HNbLiTzUFUAf8Dr+toeR/zNnUFdhBfWnql0kPJG3rCmzdsWMFhm2OiyRDZ9
	 AvHOPVIFuQxAePpuovwBQf+RYVLmoLVgQVHTVVu/MBr7IXez3DveESbDRtjf9zg3uLiSv
	 dzZTXfisGZKjsAYvTPm4hjK9wcKxaNvkcxEj0kiM1llwaI0VDjamdAOHK5gTd0tF9RqDh
	 eGim5DlSPsO6Vw+8e96xEBI9PuqsWrf6gLJbaXKmD2ixUWfVH3v+5bhYWgYmMhgCAM90C
	 btoTsaD35tVBkGd2JjQuHW2xFyL0mcu582T/4i91yYJdr7ZV1euPSOdWc+C275bwKjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RmEq5azZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38959606A33A;
	Sun,  6 Dec 2026 10:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RmEq5azZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796554335;
	b=2eLB4O0J+BK6sUh/nVZu4hH2ZF9kuSQF6tKZsNIs6LctG5BFrPUgQIOM/rEwH/qJcSUs
	 FP2PSFgBeXTUuzaK4hggAlM1IAP+0pTuyPokPpp1MSf/SrbuY7jc+iEj32HnJJp4nFTbG
	 x/noSMxyYLxCezLdSuPvx+5HlkQKQwuUfm706lKfF1y1cKqFks172uAmVYRmWkTpKJKes
	 /YMCPS/EzBaDWcF4TTUmqRIcLZs+CcsDw6tv9tC3yXym2MHrJ2aLI8GWiJPFADCYgleM3
	 6CWtooTKlO1UAztVoWs/sH/rN7BvkQwKMg/vkxjmrhTlueMpWE8QIAxBCJDsXnnBlXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796554335;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=2G2AdcmQevCrGxUK8ZuC2Pc2JqjYHtXsdeJTvNw94ns=;
	b=1Y4TsTO0rKOJ52csPsXth0f3rqhK0ClrylBjUY/jEi4XkrgEBiFK05SDL7e7M1q7Dz+Z
	 nd7EHMIyNzA1dQoRsfPD0vLrqycWCshbaoFM9Gr/qUpyzpAgXQjvbAqqorfCoTgArS8tU
	 t327mkRekpk0fE/3Ea0KGCPMTeOqfHDu4EPg7utgMkVr7lfytD3FoPgVH5WE/00wBikd4
	 8VdLTvs3q1+rYO7zhROAsbMstm2WuCup1l0IgFyYhyIR2FQ0mH8LFAteckSBTxgb1GqHr
	 J5mue+8+B5njoewfXd6YrCMVzwOY2ElssUKmBoE87XCyNSY4L6xUr9sIWoDROwd9+uA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5F00C1F00A07;
	Sun,  6 Dec 2026 10:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796554335;
	bh=2G2AdcmQevCrGxUK8ZuC2Pc2JqjYHtXsdeJTvNw94ns=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=RmEq5azZthS5mnn42vjYHkAeFQvPT+KC07TEMfTDNaImuq9FUZOxIusREaWdfMCou
	 RjLiN6iKBrhPSsQD3DlWEnJA+DsWKhsp6QddZ1yCuZ5jQuFjO3mUWeEb1dUrV8hBK+
	 a3OlWGpFtsgU1tUbHQh386ty8SH9D75nHIWtWwpryG6IxYy+XqRdGQH8cFlAQB423Q
	 ja2qW9kFrMQjfJf8mO+nCmt+G1Qddfg7dUWNwZpxAzAo5dbOs7D9qU08pQjN8dXiPo
	 EALvzjz4RI+1SXV8DPAOj8dpqW22Oy/7b6m3wlE/70fidtntPYVJ5TjM40oYGUa6bH
	 PRg9lfV/GJbHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E309250711;
	Sun,  6 Dec 2026 10:52:13 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Heidelberg <david@ixit.cz>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH net v3 1/2] nfc: rawsock: serialize SEND_SHUTDOWN and write
 queue teardown
Date: Sun, 06 Dec 2026 10:52:11 -0000
Message-ID: <20261206105211.379-2-luob87709@gmail.com>
In-Reply-To: <20261206105211.379-1-luob87709@gmail.com>
References: <20261206105211.379-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796554331; l=6253;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=7kKs4me/YaEe+82gueCvQi+XZk7KKEIQ9SvaRv2+Td8=;
 b=M2urcPniecGmuX8zoOP5l6pCUPceqWeE+U4wqLmdECCBpsSuhwC/1xPcOfXg/u4hg3Olf28Vv
 CKxVEw4fpqDBAYCMickp07jiavUQBBas7b1b6y76WTVNBqU1g4M49r4
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

Commit d793458c45df ("nfc: rawsock: cancel tx_work before socket
teardown") set SEND_SHUTDOWN and called cancel_work_sync(&tx_work)
before rawsock_write_queue_purge() in rawsock_release().

However, two races remain on tx_work and sk_write_queue:

1. rawsock_release() sets SEND_SHUTDOWN without holding
   sk_write_queue.lock and purges sk_write_queue only after
   cancel_work_sync().  Meanwhile, rawsock_data_exchange_complete()
   checks !skb_queue_empty(&sk->sk_write_queue) without checking
   SEND_SHUTDOWN and schedules tx_work without holding a socket
   reference.  If an in-flight completion runs between
   cancel_work_sync() and rawsock_write_queue_purge(), it reschedules
   tx_work while rawsock_release() proceeds to drop the final socket
   reference, leaving tx_work queued on a freed sock.

2. rawsock_tx_work() checks SEND_SHUTDOWN without sk_write_queue.lock
   and then passes skb = skb_dequeue(&sk->sk_write_queue) directly to
   skb_get_kcov_handle(skb) and nfc_data_exchange() without checking
   for NULL.  If rawsock_report_error() purges sk_write_queue in
   between, skb is NULL and dereferencing it crashes.

Serialize SEND_SHUTDOWN updates/checks, write-queue purging, and
tx_work scheduling under sk->sk_write_queue.lock:

- In rawsock_release(), set SEND_SHUTDOWN and purge sk_write_queue
  under sk_write_queue.lock before calling cancel_work_sync().
- In rawsock_data_exchange_complete() and rawsock_sendmsg(), refuse to
  enqueue or schedule tx_work once SEND_SHUTDOWN is set.
- In rawsock_tx_work(), check SEND_SHUTDOWN and dequeue skb under
  sk_write_queue.lock, returning cleanly if the queue is empty.
- In rawsock_report_error(), record sk->sk_err with WRITE_ONCE() before
  acquiring sk_write_queue.lock so any waiters woken by sock_wfree()
  during queue purging observe the NFC error rather than -EPIPE, then
  call sk_error_report() after unlocking.

Fixes: d793458c45df ("nfc: rawsock: cancel tx_work before socket teardown")
Fixes: 23b7869c0fd0 ("NFC: add the NFC socket raw protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v3:
- In rawsock_report_error(), write sk->sk_err with WRITE_ONCE() before
  acquiring sk_write_queue.lock so waiters woken by sock_wfree() during
  write-queue purging see the NFC error instead of -EPIPE.
- Drop the inaccurate rawsock_release() mention from the race 2
  description and fix the second Fixes tag to 23b7869c0fd0.
- Normalize From:/Signed-off-by: author metadata.

Changes in v2:
- Resend cleanly via b4 web relay and include both dependent rawsock
  patches as a threaded series.

 net/nfc/rawsock.c | 46 +++++++++++++++++++++++++++++++---------------
 1 file changed, 31 insertions(+), 15 deletions(-)

diff --git a/net/nfc/rawsock.c b/net/nfc/rawsock.c
index f7d7a59..2fa0f05 100644
--- a/net/nfc/rawsock.c
+++ b/net/nfc/rawsock.c
@@ -34,25 +34,25 @@ static void nfc_sock_unlink(struct nfc_sock_list *l, struct sock *sk)
 	write_unlock(&l->lock);
 }
 
-static void rawsock_write_queue_purge(struct sock *sk)
+static void __rawsock_write_queue_purge(struct sock *sk)
 {
 	pr_debug("sk=%p\n", sk);
 
-	spin_lock_bh(&sk->sk_write_queue.lock);
 	__skb_queue_purge(&sk->sk_write_queue);
 	nfc_rawsock(sk)->tx_work_scheduled = false;
-	spin_unlock_bh(&sk->sk_write_queue.lock);
 }
 
 static void rawsock_report_error(struct sock *sk, int err)
 {
 	pr_debug("sk=%p err=%d\n", sk, err);
 
+	WRITE_ONCE(sk->sk_err, -err);
+	spin_lock_bh(&sk->sk_write_queue.lock);
 	sk->sk_shutdown = SHUTDOWN_MASK;
-	sk->sk_err = -err;
-	sk_error_report(sk);
+	__rawsock_write_queue_purge(sk);
+	spin_unlock_bh(&sk->sk_write_queue.lock);
 
-	rawsock_write_queue_purge(sk);
+	sk_error_report(sk);
 }
 
 static int rawsock_release(struct socket *sock)
@@ -73,9 +73,11 @@ static int rawsock_release(struct socket *sock)
 		 * before the socket is orphaned to avoid a race where
 		 * rawsock_tx_work runs after the NCI device has been freed.
 		 */
+		spin_lock_bh(&sk->sk_write_queue.lock);
 		sk->sk_shutdown |= SEND_SHUTDOWN;
+		__rawsock_write_queue_purge(sk);
+		spin_unlock_bh(&sk->sk_write_queue.lock);
 		cancel_work_sync(&nfc_rawsock(sk)->tx_work);
-		rawsock_write_queue_purge(sk);
 	}
 
 	sock_orphan(sk);
@@ -168,7 +170,8 @@ static void rawsock_data_exchange_complete(void *context, struct sk_buff *skb,
 		goto error_skb;
 
 	spin_lock_bh(&sk->sk_write_queue.lock);
-	if (!skb_queue_empty(&sk->sk_write_queue))
+	if (!(sk->sk_shutdown & SEND_SHUTDOWN) &&
+	    !skb_queue_empty(&sk->sk_write_queue))
 		schedule_work(&nfc_rawsock(sk)->tx_work);
 	else
 		nfc_rawsock(sk)->tx_work_scheduled = false;
@@ -195,12 +198,20 @@ static void rawsock_tx_work(struct work_struct *work)
 
 	pr_debug("sk=%p target_idx=%u\n", sk, target_idx);
 
+	spin_lock_bh(&sk->sk_write_queue.lock);
 	if (sk->sk_shutdown & SEND_SHUTDOWN) {
-		rawsock_write_queue_purge(sk);
+		__rawsock_write_queue_purge(sk);
+		spin_unlock_bh(&sk->sk_write_queue.lock);
 		return;
 	}
 
-	skb = skb_dequeue(&sk->sk_write_queue);
+	skb = __skb_dequeue(&sk->sk_write_queue);
+	if (!skb) {
+		nfc_rawsock(sk)->tx_work_scheduled = false;
+		spin_unlock_bh(&sk->sk_write_queue.lock);
+		return;
+	}
+	spin_unlock_bh(&sk->sk_write_queue.lock);
 	kcov_remote_start_common(skb_get_kcov_handle(skb));
 
 	sock_hold(sk);
@@ -239,14 +250,19 @@ static int rawsock_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
 	}
 
 	spin_lock_bh(&sk->sk_write_queue.lock);
-	__skb_queue_tail(&sk->sk_write_queue, skb);
-	if (!nfc_rawsock(sk)->tx_work_scheduled) {
-		schedule_work(&nfc_rawsock(sk)->tx_work);
-		nfc_rawsock(sk)->tx_work_scheduled = true;
+	if (sk->sk_shutdown & SEND_SHUTDOWN) {
+		rc = -EPIPE;
+		kfree_skb(skb);
+	} else {
+		__skb_queue_tail(&sk->sk_write_queue, skb);
+		if (!nfc_rawsock(sk)->tx_work_scheduled) {
+			schedule_work(&nfc_rawsock(sk)->tx_work);
+			nfc_rawsock(sk)->tx_work_scheduled = true;
+		}
 	}
 	spin_unlock_bh(&sk->sk_write_queue.lock);
 
-	return len;
+	return rc ? : len;
 }
 
 static int rawsock_recvmsg(struct socket *sock, struct msghdr *msg, size_t len,
-- 
2.43.0



