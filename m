Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364416;
	b=QEQJUTtxlxwH4+jd1uMLJe9LF5PydsQ4mIhreVA8j49DbVXGrLYaSLkK7zasbXkVgx4g
	 rbW5+zpE0Hn5hWJuoFTFcRpTbN/5w423mjLwktk+20XCa/khqtpVFh9e3/yymrhbzYbAr
	 uUDVfkHXZTa8d6EBbWSBZHZA6mTFexfIIsfxdaqQ6MKWUKojfg5IL07cG0h3iwkhU5ON9
	 GAhT/0f29xRop1K/eC4u4JdUCwfvbUK6gQTqupzW5faojCAdo/k+UCcKXgbhTGNRroXH7
	 bqlBav32WO1+hHYakpMisRofsfhvzsjYH/gO2R/R5bnhC9B8lu8fWVDPOZcYooro6FQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364416;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=torxJjXMejFywcUVdjCJJDUV7DhLyNVKN6QfC9CDGoY=;
	b=4HMm+J7pdVJJKzKlkP+C819Fj9lbk9m8LIeMjAg9PbbmhJVRGYAu9Q6jL7Mia2ymyQJG
	 wDQaZann0Lyi6Bm+JQN4tqCNqD/dUR+l/dE1i4XuyvXBp2ufXbCmrhl9Y/3mnDdVMAQ8h
	 nmbbblCJw3tb3zc+M9OOKYpUnTumYPV+XRA9FpXQLTEY3CUrycCBSCI6uAkPDACD8CrvW
	 RALxjeoB1k2iihX5ycmZMnMHTuUrw0GDhKFtBSLsOVG3N6yeyaZh1H4Gn9MSQFVed0i8L
	 LFoQGqgOyMXodEtpAgh0KrXAS570iG8JitJcq64PEQV6fL1LKm8cNrddhpcY+jhfrNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgTGOL1m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B91A60A2626;
	Fri,  4 Dec 2026 06:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgTGOL1m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796364416;
	b=aPyGWQbPHeebH+PTso5U8LWF0hJZ86o5S9p1vlQpDO4aG5BQwMGV2NOjocGtbPB2fD3n
	 8UBiZnfYtt2QJ8zsNVGWsn8r92g/ICszjE2I4gNqawX7dYT+NGLpaMqQrpiHDnmxtydhP
	 /SQyHlCkWOBa9BirEoYW+VhTg/Lg/IOLakq+EFllozvE+hpG8f3pIslZopWzeUF6+e99v
	 rMU7eCcusvuOCHNTtKtpuDw6ktJHvdU4KXWg3BAZ/yY6G70MCUnvFdA6NL31BFA4VtxW0
	 l5SWbAFv4FrEw2s6UMW8tKc7+eIZxswD+6OJNOFyVsYa+iXwEJyJEtSH2bMXsEZhwCg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796364416;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=torxJjXMejFywcUVdjCJJDUV7DhLyNVKN6QfC9CDGoY=;
	b=oOZgSz/+XnI8/72yUoxRu0ZkbfSQb27LNAy9K764rPDD+4RTQabwleF/p8FtKTyCxdCn
	 oc9aTc2B/eZpgwgMkFf7jrtZqvwQPoWt2C57rhKzU0MtBTU5TdJIRYkVBGslkUKzfzFd5
	 O3+tCUR5WMTj5nvvlVEFcdIwkj1RTNzvDWIXdyBHYLLvDqsSiSB71n1ulGzpDlbrINcJ5
	 YtG/fcZOFM2J9s7ZUoWTIZP7QmAB956Y08fQLlJ0fMJ3hTlM8+RVZbdU50M4czoxw8xMZ
	 CHFtNKJ5V7Q/dVZB5J8q7criT2igsZXQMjvrAPgOR9HE+8zjHfrggegPkvohFKBU/7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 598751F00A0E;
	Fri,  4 Dec 2026 06:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364416;
	bh=torxJjXMejFywcUVdjCJJDUV7DhLyNVKN6QfC9CDGoY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=XgTGOL1mXCDkEl3LCe1xJkXfZ+K9NEmRH9S4TfYHUCiU9CbcelAnmwbo7voful9R9
	 0Ik2ac6EFD2RP4iIP2kXGPuRQBlBPt5cW+HuGdP6Im5pd9B/lFSeAU1XsSFWBwX+i2
	 +7PqVFyRSozX90793Bh+Tti4eKfHtlvuDlWNr6M8uKvQ0lCqYdoPI+EpJtxA4Dp5BI
	 PXIwHJnn/hGTEtNABiFkBzKBQntOe4rR1HTC4iTQBu7mO99cGl7O3gWXPIVXV6ERXM
	 dxtLidmB3v3nGuCrJBpNRkLRs5V5edRX4rDtki4LBzGkNTjNIgIVxCNJQStvPS2lEP
	 9ec4p6JVilovg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E16E74D940;
	Fri,  4 Dec 2026 06:06:54 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Heidelberg <david@ixit.cz>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH net v2 1/2] nfc: rawsock: serialize SEND_SHUTDOWN and write
 queue teardown
Date: Fri, 04 Dec 2026 14:06:52 +0800
Message-ID: <20261204060651.488-2-luob87709@gmail.com>
In-Reply-To: <20261204060651.488-1-luob87709@gmail.com>
References: <20261204060651.488-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796364411; l=6152;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=r6/bvnbCSTs5EAbCU9ZMLW4Z/3+BkV4qcDMtKvSFk+Q=;
 b=yeXFv3RYByQaVisp3Qgxs6xzNZ7fvlTpWeaiLpgxmsHX6rVJVcMA1KmxQpT92vfs8NS4LMTgF
 QwCfyJmRJQWBKwczdJtTQlVRg5R3B/XvDpa76NHuUaJW/9QL1oAHUTZ
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
Reply-To: luob87709@gmail.com
Content-Transfer-Encoding: 7bit

From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>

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
   skb_get_kcov_handle(skb) without checking for NULL.  If
   rawsock_report_error() or rawsock_release() purges sk_write_queue in
   between, skb is NULL and skb_get_kcov_handle() dereferences NULL.

Serialize SEND_SHUTDOWN updates/checks, write-queue purging, and
tx_work scheduling under sk->sk_write_queue.lock:

- In rawsock_release(), set SEND_SHUTDOWN and purge sk_write_queue
  under sk_write_queue.lock before calling cancel_work_sync().
- In rawsock_data_exchange_complete() and rawsock_sendmsg(), refuse to
  enqueue or schedule tx_work once SEND_SHUTDOWN is set.
- In rawsock_tx_work(), check SEND_SHUTDOWN and dequeue skb under
  sk_write_queue.lock, returning cleanly if the queue is empty.
- In rawsock_report_error(), update sk_shutdown and purge
  sk_write_queue under sk_write_queue.lock.

Discovered by static analysis and AI-assisted code review.  Confirmed by
inspecting the window between cancel_work_sync() and
rawsock_write_queue_purge() via ftrace without modifying the kernel;
not triggered standalone without delay injection, and regression-tested
in QEMU KVM (KASAN, LOCKDEP, DEBUG_OBJECTS) against virtual_ncidev
teardown loops and tools/testing/selftests/nci/nci_dev (8/8 passed).

Fixes: d793458c45df ("nfc: rawsock: cancel tx_work before socket teardown")
Fixes: 7e8cdc97148c ("nfc: Add KCOV annotations")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>
---
Changes in v2:
- Resend cleanly via b4 web relay (v1 patch was line-wrapped by Gmail)
  and include both dependent rawsock patches as a threaded series.

 net/nfc/rawsock.c | 44 ++++++++++++++++++++++++++++++--------------
 1 file changed, 30 insertions(+), 14 deletions(-)

diff --git a/net/nfc/rawsock.c b/net/nfc/rawsock.c
index f7d7a59..291f509 100644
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
 
+	spin_lock_bh(&sk->sk_write_queue.lock);
 	sk->sk_shutdown = SHUTDOWN_MASK;
+	__rawsock_write_queue_purge(sk);
+	spin_unlock_bh(&sk->sk_write_queue.lock);
+
 	sk->sk_err = -err;
 	sk_error_report(sk);
-
-	rawsock_write_queue_purge(sk);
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



