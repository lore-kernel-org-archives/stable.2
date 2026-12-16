Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797390644;
	b=CGNHS/kHtiyBZiCkfkWzzlI2OhFXDRjJqW4FCClBfnxNES5TrFkf3lm6524x9YmSKWRa
	 oVTTAcW71/a/JQWGWPNdhPGpZZLKo5e7oA5RJdAwTPP9U4arxMK2Yj9bUfryUB3dI4Tab
	 jrZhytoV2cMYZ/ZLIhWVP5m3i6mpYALYIOeEiEcOh77AjhEMr8MTNJ3Yh3cIEA0XiVotk
	 5TQlyKGlYlzYYgWH763KphWrDWzzIjjFStAvk7hc3BsZfFOwuWkAmhAM4YS6YdtaQcPyi
	 HaM+YZNv+g4tWyqDmKJU3xCnAvkbm0VL1v1DT8aGtIU/PSeTfac2/cd6JCflYl8oMag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390644;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=2MUUQciFUU3CYcArqOecEvSToaxSdbMbL7Y/KRNG8rs=;
	b=v0rqasCxMsjmTOz+KoZe4ENqsiRW4Gdda5taipYxfsf1nNXxGrk2dRTkKOLni5gIhfsp
	 JO43ULsUHDjaTKLZzKTnNzcYSkyDYdc1uWNpt7ye8J87bk6UCJ94iLVxkibfEuVlDEpLa
	 9av2jfAvSXcjRDXokZGh9XKxJyScngb8hgRPUPYjILdo9110ob2YjkyjtE3h4t2PFCdCY
	 E/hooJkxTzQvj7/RxrukbITGgdRAbzA2UOJ+jnEo8FNvYj8HeQgsGKXwbI/LN0LLa4fs5
	 pzjA66aR8DzVbNEoJSrBM0W/iH/r4bUSbfeOKjZ/FcoVIeu89uP3a6KnNQtXDhub/+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P2ZQ7x/m";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E83606A687;
	Wed, 16 Dec 2026 03:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2ZQ7x/m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797390644;
	b=yTpHVdtGzdeFlVlqdavYo0sbvXge+vCbTz6sOy7MtB1f1VTnhrNG51E2AT13FcsTDNg4
	 1nSJymR8L4n2u0hEBKLUEb+n96QJdZaHgfRfnaA2y+IfDUq3o8IQOGsJquP8BpUFwk7wC
	 a3tP+MKx6IRj4HbUrtE/uhDD5EZsnF6Jv8oe9BSAraE1rw/aRRmBDTOYcpJDrJbBajBki
	 49z54VEKtJGY8jjKH6wf/A/cXkaAkk2rcV+OXibjGXRBHzwW6exqXB1U9F+cJNqcLvmHR
	 7isVxxam8UhK8+ahO2Lb2S8Hhnb3JmEcurnVvFpq/OxJDxPPA1X66NeFsXTVKpkT8ZQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797390644;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=2MUUQciFUU3CYcArqOecEvSToaxSdbMbL7Y/KRNG8rs=;
	b=Bp070gKuJnPg9wbpYlCev2EAoGblb/G1akDICGfQeBTIoib9j0DLTj+TOvrWdUdNEHBY
	 xoeWSY2nzct+p3XMxXAFzj1jHtA3eVC0CDCnrE6IGvdBYpUFCWwSbqX/3g0DujrOGLK8d
	 atx6/oGdUkBdXWY+NCcAh05YqsqFHaGa5h429MH6JKQlTdZho1ebq+gAnEnma594i8VnQ
	 FxsWwRSmQO/Y2EHlYqgmaD8E/pW2rsmZLfng9L/chK7DMC/QUpwmV0ULZC9lmRiU9pgnW
	 XEP3diuyCWW4kZiozpT8+pv0V6jWAYzBZUJTH4Xl1IBZ2kYzeQBJDDSr31UyE0pT2cg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D4101F0156E;
	Wed, 16 Dec 2026 03:10:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797390644;
	bh=2MUUQciFUU3CYcArqOecEvSToaxSdbMbL7Y/KRNG8rs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=P2ZQ7x/mrYbyE+TpBnhT2o1VISSKNBOAjcbqEBJ7jw5GdtctSd3hdsRupdglARvCz
	 jnQPgU1LggTx75hzOd3e9DiUVvPrE2GpsB3JxUuebLULfp554euvVkGfiRLdBKIp8Z
	 jJCDkcx7xwMlHZ8VKryAAQUxOPpqw0ZbavBh+wkPlfarGBRLRzqWuWVie3wvp0F6wC
	 XksIGn/0g+QnRP4lpD+B9O9mY8LFGNBxKKV3KQvq0NNF8YFNYnyx3U1hSQqCv5uegm
	 5ZONrVQwawRcwZ0Cl0dvlK55ern0Fhku4rN5dXCDz9Wa7dewo6YHK29oazCx2EgenY
	 /O+o+xgsZjnyg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0E22C54493;
	Wed, 16 Dec 2026 03:10:43 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Heidelberg <david@ixit.cz>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH net v5 2/2] nfc: rawsock: avoid synchronous target
 deactivation in rawsock_destruct()
Date: Wed, 16 Dec 2026 11:10:41 +0800
Message-ID: <20261216031039.478-3-luob87709@gmail.com>
In-Reply-To: <20261216031039.478-1-luob87709@gmail.com>
References: <20261216031039.478-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797390639; l=8623;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=NLciO0LRX6Cc+7pL2LnT3KUs44EUQRzFs/XywbIpMwM=;
 b=6MYj0Oy4oUquTIXnkFpVblPZP6X2hpbEgz9gS5rWGZWhWCFcMSSAupJ+eXApLnxNmS+/XZv+7
 OskpnjFDPfqCd2M/X0/ZcYRcDeK3zQzPZv66FGSeF4UEvBslxW+Hj43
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
Changes in v5:
- No code changes from v4.

Changes in v4:
- Resend with 8bit transfer encoding; v3 failed to apply because
  quoted-printable mangled '==' into '='. No code changes from v3.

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
index cd855e0..f00a01d 100644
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
 
 	if (sk->sk_state == TCP_ESTABLISHED) {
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
 
-	if (sk->sk_state == TCP_ESTABLISHED) {
-		nfc_deactivate_target(nfc_rawsock(sk)->dev,
-				      nfc_rawsock(sk)->target_idx,
-				      NFC_TARGET_MODE_IDLE);
+	if (sk->sk_state == TCP_ESTABLISHED)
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



