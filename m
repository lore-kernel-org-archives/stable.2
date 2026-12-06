Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796554335;
	b=KWP8P+ihM/B/PvTTdqCBvOq5K1m2obwvdQ7tz4eSpvzFGNMYiCtMuWmDj05CutcA75TN
	 I8jyKiq6ySGKrkTx6KxBilTsp3X/k6u9qKjpa5leqE+ZbPoqifWNy/rLPXRC2QHvzpFcu
	 JEbPApxLCPkv6SjOi4j3FZF+08q0Spyffiz+j37FGyjSxIbt09FykIVphM7pKkxeQmk/4
	 9Z7hXg5YqH1rEIHW20+HaKzDYyqNmudM3jam9pL9BzZ1S4SA9jCNpNtZKWDiEmFSUP7XN
	 LmAkxfuOxJuRu4wm6ms0Ml7MdG9DFHlwNlzpSdV0/Yamy8O2d2QboCY433EvdN9uvsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554335;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=yY/exvypssciMjYYvlcsOGUgLr/n3t+7FT2XDGG8nWo=;
	b=TbUAdhEwDP8PgxynV7vHl66VRJUoXviQg4jULFARVFy51ouQNaiGX0TiU5+Ymclnd469
	 GlmwS1QxZRJCXyb54V8fBFsPvzzreVbqb1RjmMm6277Bpclc72ysFWgfzfufpaRXi0Lvf
	 J7ZC35tUImH86WwDJTq8nP03EYIhvCF9shsNZwPuE64ucyKOdPBp4BZCHIaBC5JFkbFXl
	 Y4PUPj9GN/6jg32XUnSrIwslfBhrWpIpoFJ6TnCocBcJp3HmhFxR05DJBxi/8a5EksuS/
	 MPVtVyFij/2Jd0H85YINO8JsfQ4hohP9ljwdaqieMJGmNEUnr83Kno+CyMshJMayB8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arB9K2lJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71D3606A338;
	Sun,  6 Dec 2026 10:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arB9K2lJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796554335;
	b=CaULie5UdEoj+54XRDySO38fELJBBx28P6NEchaSpsBefb/QGK3mbuFJ9IZZqyE43YNd
	 m2RFMqTQq/xTCND6lA5MKvk6M83TOme3OxYACFMJouNsWRgzr36dBpfXK4tQzJUNgfUDH
	 62w8acMyr5ySJB8fJ2ahYAzgX4FJV7KOXrOSN7Mvnm6v/a8PaK4b3PbYlFzImtFsamggw
	 Xj5c/AWH7VaqKVIuASL1Av1tRU2KktQ0ChQOEWFlXg1xLiEhOr2G6WzOUPQMQI+8WyQOb
	 cRfpdyUDIyxOJW8XY9CPv3qzUTDVx1AH1jNBtu0+OVX5nXtkNJFzklH6a0ThmBiT8lg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796554335;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=yY/exvypssciMjYYvlcsOGUgLr/n3t+7FT2XDGG8nWo=;
	b=klZu9R0CL1v36N5nRaBsloAgCnsil6K7oq7m0o4uNzP5zUdoX522hw/Ubz7UX5zKQEkY
	 W/d/Z17syxfhg/TQ7Ay2Mys4GOQLA6mkgZxoY9vvZbn6p+ztDMYXt7mlS6E0HbL7E9i2U
	 KZDlsMVAPqUAc+HpmZcZtHj6uRronoNlKi6l9zOCNlTrLub8iUICQEykEzbGMhNmxB8YL
	 E6fluvTAko5sN2Aa6oYmkwdFinlsXlEOHf/h4uORTYy1pHfAfPJlseZkwbyoIWn7vAztI
	 BN1m3LYoANyBESU1onEqVKcKhLJGLqsdGlu3gVRHDRvvn8R51ZXPKPVGcDKCxSijWQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 899171F0092B;
	Sun,  6 Dec 2026 10:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796554335;
	bh=yY/exvypssciMjYYvlcsOGUgLr/n3t+7FT2XDGG8nWo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=arB9K2lJ0n8T8Z5dTH9WQaRZPZe+3LMuv/hewtF3BfHWXqt+rPbAWxkHEHlus1WzM
	 TaROfeaGyKynhVqE41j/izbsdcO7QQqFiQ8fys/54ReijUM2sodW7iEw73FfI0vHBL
	 cP77n61G1vel680VIWzMfwjxyyL4+bVnJk6VHSpHCwWKL/plqdn7B0mMXNVJz+Okxo
	 Li3bchyscT2dI5PbPfuFgSeWEaogquzciOOrDtsZaCfKJj3SCSISqOvZDDz3qtgrFG
	 aHn5ruxDpiFhnIMDnkGdWwx90XBqRHPm3k/l5aU/eP/42PEKmAht+YzV8xrAS3ANJO
	 1jwA7eoUcV8Og==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1A29650717;
	Sun,  6 Dec 2026 10:52:14 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Heidelberg <david@ixit.cz>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH net v3 2/2] nfc: rawsock: avoid synchronous target
 deactivation in rawsock_destruct()
Date: Sun, 06 Dec 2026 10:52:11 -0000
Message-ID: <20261206105211.379-3-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796554331; l=8427;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=+MeQmTqyTFLhV3DSTJy4IEsgoRrwp86YA28EfwqnNqk=;
 b=lMJS2jsmm7hzoUmjmI6qRVBCVyzP+rYXR2BZks4zBlJJ7WN1Yv61WzVi48tYHJsWUfXoeSMJ0
 TtDoG8MM7NkD78F7Q0Uv9s5iQ3Egs/Uxb0hItHSGv0tI8hLW5VviRUt
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

rawsock_destruct() currently calls nfc_deactivate_target(), which
acquires device_lock(&dev->dev) and, for NCI devices, invokes
nci_request(ndev, nci_rf_deactivate_req, ..., NCI_RF_DEACTIVATE_TIMEOUT)
to synchronously wait up to 30 seconds for an RF_DEACTIVATE_RSP/NTF
exchange processed on ndev->rx_wq.

When rawsock_release() drops its reference while an nfc_data_exchange()
is still in flight, rawsock_data_exchange_complete() drops the final
socket reference directly from ndev->rx_wq (inside nci_rx_work()).
That invokes rawsock_destruct() -> nfc_deactivate_target() ->
nci_request() on ndev->rx_wq itself, causing ndev->rx_wq to block for
the full 30-second NCI_RF_DEACTIVATE_TIMEOUT waiting on a response that
only ndev->rx_wq can process:

  nci: __nci_request: wait_for_completion_interruptible_timeout failed 0

Deactivating immediately in rawsock_release() without waiting for an
in-flight nfc_data_exchange() would race with driver completion paths
such as pn533_data_exchange_complete() operating on dev->resp_q.

Track whether a data exchange is currently in flight under
sk->sk_write_queue.lock:

- In rawsock_release(), after cancelling tx_work, deactivate the target
  synchronously if no data exchange is in flight; otherwise mark
  deact_pending so deactivation waits for the in-flight completion.
- In rawsock_data_exchange_complete() (on both success and error
  paths), clear tx_in_flight; if deact_pending is set, transfer the
  in-flight socket reference to a dedicated unbound rawsock_wq work
  item (rawsock_deact_work) that calls nfc_deactivate_target() outside
  ndev->rx_wq and then drops the socket reference.
- Keep nfc_put_device() in rawsock_destruct() so the nfc_dev reference
  remains valid until deactivation finishes, and destroy rawsock_wq in
  rawsock_exit() before unregistering the protocol.

Tested in QEMU KVM (KASAN, LOCKDEP, DEBUG_OBJECTS) with:
- tools/testing/selftests/nci/nci_dev (8/8 passed)
- deferred deactivation invariant tests (10/10 in-flight close deferred
  until after completion, 20/20 idle close synchronous, 5/5 error path)
- 300 single-frame + 300 multi-frame virtual_ncidev teardown race loops
  (600/600 deactivations, 0 timeouts, 0 KASAN/LOCKDEP/WARNING reports)

Fixes: 23b7869c0fd0 ("NFC: add the NFC socket raw protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v3:
- Fix race with in-flight driver completions (such as pn533 resp_q
  handling) by tracking tx_in_flight under sk_write_queue.lock and
  deferring nfc_deactivate_target() to a dedicated unbound rawsock_wq
  work item when close() occurs while an exchange is still in flight.
- Normalize From:/Signed-off-by: author metadata.

Changes in v2:
- Resend cleanly via b4 web relay and include both dependent rawsock
  patches as a threaded series.

 net/nfc/nfc.h     |  3 ++
 net/nfc/rawsock.c | 73 ++++++++++++++++++++++++++++++++++++++++-------
 2 files changed, 66 insertions(+), 10 deletions(-)

diff --git a/net/nfc/nfc.h b/net/nfc/nfc.h
index 82c5dfd..2819ccd 100644
--- a/net/nfc/nfc.h
+++ b/net/nfc/nfc.h
@@ -29,7 +29,10 @@ struct nfc_rawsock {
 	struct nfc_dev *dev;
 	u32 target_idx;
 	struct work_struct tx_work;
+	struct work_struct deact_work;
 	bool tx_work_scheduled;
+	bool tx_in_flight;
+	bool deact_pending;
 };
 
 struct nfc_sock_list {
diff --git a/net/nfc/rawsock.c b/net/nfc/rawsock.c
index 2fa0f05..b8aa2de 100644
--- a/net/nfc/rawsock.c
+++ b/net/nfc/rawsock.c
@@ -20,6 +20,18 @@ static struct nfc_sock_list raw_sk_list = {
 	.lock = __RW_LOCK_UNLOCKED(raw_sk_list.lock)
 };
 
+static struct workqueue_struct *rawsock_wq;
+
+static void rawsock_deact_work(struct work_struct *work)
+{
+	struct nfc_rawsock *rsk = container_of(work, struct nfc_rawsock,
+					       deact_work);
+	struct sock *sk = &rsk->sk;
+
+	nfc_deactivate_target(rsk->dev, rsk->target_idx, NFC_TARGET_MODE_IDLE);
+	sock_put(sk);
+}
+
 static void nfc_sock_link(struct nfc_sock_list *l, struct sock *sk)
 {
 	write_lock(&l->lock);
@@ -68,6 +80,8 @@ static int rawsock_release(struct socket *sock)
 		nfc_sock_unlink(&raw_sk_list, sk);
 
 	if (sk->sk_state = TCP_ESTABLISHED) {
+		bool do_deact = false;
+
 		/* Prevent rawsock_tx_work from starting new transmits and
 		 * wait for any in-progress work to finish.  This must happen
 		 * before the socket is orphaned to avoid a race where
@@ -78,6 +92,18 @@ static int rawsock_release(struct socket *sock)
 		__rawsock_write_queue_purge(sk);
 		spin_unlock_bh(&sk->sk_write_queue.lock);
 		cancel_work_sync(&nfc_rawsock(sk)->tx_work);
+
+		spin_lock_bh(&sk->sk_write_queue.lock);
+		if (nfc_rawsock(sk)->tx_in_flight)
+			nfc_rawsock(sk)->deact_pending = true;
+		else
+			do_deact = true;
+		spin_unlock_bh(&sk->sk_write_queue.lock);
+
+		if (do_deact)
+			nfc_deactivate_target(nfc_rawsock(sk)->dev,
+					      nfc_rawsock(sk)->target_idx,
+					      NFC_TARGET_MODE_IDLE);
 	}
 
 	sock_orphan(sk);
@@ -153,6 +179,7 @@ static void rawsock_data_exchange_complete(void *context, struct sk_buff *skb,
 					   int err)
 {
 	struct sock *sk = (struct sock *) context;
+	bool defer_deact = false;
 
 	BUG_ON(in_hardirq());
 
@@ -170,14 +197,22 @@ static void rawsock_data_exchange_complete(void *context, struct sk_buff *skb,
 		goto error_skb;
 
 	spin_lock_bh(&sk->sk_write_queue.lock);
-	if (!(sk->sk_shutdown & SEND_SHUTDOWN) &&
-	    !skb_queue_empty(&sk->sk_write_queue))
+	nfc_rawsock(sk)->tx_in_flight = false;
+	if (nfc_rawsock(sk)->deact_pending) {
+		nfc_rawsock(sk)->tx_work_scheduled = false;
+		defer_deact = true;
+	} else if (!(sk->sk_shutdown & SEND_SHUTDOWN) &&
+		   !skb_queue_empty(&sk->sk_write_queue)) {
 		schedule_work(&nfc_rawsock(sk)->tx_work);
-	else
+	} else {
 		nfc_rawsock(sk)->tx_work_scheduled = false;
+	}
 	spin_unlock_bh(&sk->sk_write_queue.lock);
 
-	sock_put(sk);
+	if (defer_deact)
+		queue_work(rawsock_wq, &nfc_rawsock(sk)->deact_work);
+	else
+		sock_put(sk);
 	return;
 
 error_skb:
@@ -185,7 +220,15 @@ error_skb:
 
 error:
 	rawsock_report_error(sk, err);
-	sock_put(sk);
+	spin_lock_bh(&sk->sk_write_queue.lock);
+	nfc_rawsock(sk)->tx_in_flight = false;
+	defer_deact = nfc_rawsock(sk)->deact_pending;
+	spin_unlock_bh(&sk->sk_write_queue.lock);
+
+	if (defer_deact)
+		queue_work(rawsock_wq, &nfc_rawsock(sk)->deact_work);
+	else
+		sock_put(sk);
 }
 
 static void rawsock_tx_work(struct work_struct *work)
@@ -211,6 +254,7 @@ static void rawsock_tx_work(struct work_struct *work)
 		spin_unlock_bh(&sk->sk_write_queue.lock);
 		return;
 	}
+	nfc_rawsock(sk)->tx_in_flight = true;
 	spin_unlock_bh(&sk->sk_write_queue.lock);
 	kcov_remote_start_common(skb_get_kcov_handle(skb));
 
@@ -219,6 +263,9 @@ static void rawsock_tx_work(struct work_struct *work)
 			       rawsock_data_exchange_complete, sk);
 	if (rc) {
 		rawsock_report_error(sk, rc);
+		spin_lock_bh(&sk->sk_write_queue.lock);
+		nfc_rawsock(sk)->tx_in_flight = false;
+		spin_unlock_bh(&sk->sk_write_queue.lock);
 		sock_put(sk);
 	}
 	kcov_remote_stop();
@@ -332,12 +379,8 @@ static void rawsock_destruct(struct sock *sk)
 {
 	pr_debug("sk=%p\n", sk);
 
-	if (sk->sk_state = TCP_ESTABLISHED) {
-		nfc_deactivate_target(nfc_rawsock(sk)->dev,
-				      nfc_rawsock(sk)->target_idx,
-				      NFC_TARGET_MODE_IDLE);
+	if (sk->sk_state = TCP_ESTABLISHED)
 		nfc_put_device(nfc_rawsock(sk)->dev);
-	}
 
 	skb_queue_purge(&sk->sk_receive_queue);
 
@@ -377,7 +420,10 @@ static int rawsock_create(struct net *net, struct socket *sock,
 		nfc_sock_link(&raw_sk_list, sk);
 	else {
 		INIT_WORK(&nfc_rawsock(sk)->tx_work, rawsock_tx_work);
+		INIT_WORK(&nfc_rawsock(sk)->deact_work, rawsock_deact_work);
 		nfc_rawsock(sk)->tx_work_scheduled = false;
+		nfc_rawsock(sk)->tx_in_flight = false;
+		nfc_rawsock(sk)->deact_pending = false;
 	}
 
 	return 0;
@@ -437,12 +483,19 @@ int __init rawsock_init(void)
 {
 	int rc;
 
+	rawsock_wq = alloc_workqueue("nfc_rawsock", WQ_UNBOUND, 0);
+	if (!rawsock_wq)
+		return -ENOMEM;
+
 	rc = nfc_proto_register(&rawsock_nfc_proto);
+	if (rc)
+		destroy_workqueue(rawsock_wq);
 
 	return rc;
 }
 
 void rawsock_exit(void)
 {
+	destroy_workqueue(rawsock_wq);
 	nfc_proto_unregister(&rawsock_nfc_proto);
 }
-- 
2.43.0



