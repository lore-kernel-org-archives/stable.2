Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796626380;
	b=gGPxlAQNZWnoRE19/8shrnuz21hS8+AfPUKofKyUvpMzE3zY9y31OXRUCLztFySFo9JG
	 VDlufkzsDYVcd7BWO3TteoG/CbyMHFDdEHC8lin35DDA1ohac6yv/y/5jRo0zTmv7XT9W
	 5kIVdmrcREqdpfEGVGyc6UrXMUiQITzzD6leFjzVBpKdO+OjcgHWezeLJ2GF/0UWcvHNc
	 ySqdHfZV3TKrJnbOrPyt7air/7kEwHEWS7bhCbjTsLun9kuRnaT7PRvF+Q42dEnk4xf2R
	 Wl4j8xMYdYOtF+eqHNARLj8G+TJzISMkeUb4FoTNQ9RPbf2XLbf4fwQf2uErxtzHDWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626380;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=mvW3Z3o8rnPjMRLa5KO+vjAk9gpS6XtpQJMDJqW7SmE=;
	b=ZByBvroaVnrZZkmSGz5HJ+aakgEhkH62QBQ+UfwA8YBldGvfK0N74VsCBY9Jzj1wiMot
	 UMIomaT2+SH0iaHVFLv7GplT7VHG4f/UympN1hEDQzj1wv5GNA1n96vKaAmZCYQAVZb1O
	 nPECNx45L+F+N42SjTZets4wZzCD1PJM2ia88+m15eZV+rZkW08j9HuDaLBwfkHJjRuHY
	 2ze0fvqUuNKkgRNlSONN8z5o1UobDrAaZ/kzKLbMJKOh3mxmh3DH1r4+H5Jk64K2MWQu4
	 S/S7omS6dwlGa978qdDcxYqpFO2dltzPaD6ygaisRcQabxtnLxk2Hdh6+34Q5tNS9cQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlCJdFbr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 509D4606A336;
	Mon,  7 Dec 2026 06:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlCJdFbr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796626379;
	b=o2QVSvd/M2Wi8ZbGASfCSrMrF+8uNw6BjUuNLDbkmUsTq7ij7+Bz7vx2u1sYB9i+ZNGu
	 dAxvwA1/9bq/u+0ZSm5OzlWuWJlAbIWy1eUc3V8u6B+H1GVPlPup/rCwhI5VxaVowyUd5
	 twQXxWlFnEGcUNi3KJJ1nr98MX2topTbiReqHh9mu7u4GtGvsxJngPuYcW5yEGK+7Ymvr
	 /Jl9TEj+f2mfX7Ws8dDzOpWlcK7Xme0jWauwamdsBp6hr6DcJT1p8TSvebBa4fLLJunfZ
	 N265CbitexMg1/8FD03+JY+E12KDJB6Xfjb+FncSbQyvC51XrfC1aW/KsCwZ2BjHiIA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796626379;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=mvW3Z3o8rnPjMRLa5KO+vjAk9gpS6XtpQJMDJqW7SmE=;
	b=tAdU0v/LFvHxb3Hn7s1656uUgockIEVdfCzgiQWuerWBrS1uKALwQJ86/aTsMusR22+p
	 hgXzVg5KIcvuhY6oKboULqF6wdy7Z7oo6IflUmF5LSo131ZvyD7sUSyW0hV1qe/qx/HHP
	 btPkuxkVShLqDbSIhwsDSSdLvgu9vncQbFQWgqmYmnLKUNDaiKgCgEOEBlGqE7Zo6ITdv
	 YPHg9jVv+0o7QWK9wSKdQR1xgaXr6q3Nk57KnbSUSW5Ed9Tc3qmlqTRhLaPVmm4y6+crF
	 BOjLeWRNRW0F8XxwYKe6hg/5Pb5zxb/7fCyfI9ceiqtd85wbS3oX1kUNxpbU+Dwrshg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 406A91F0093B;
	Mon,  7 Dec 2026 06:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796626379;
	bh=mvW3Z3o8rnPjMRLa5KO+vjAk9gpS6XtpQJMDJqW7SmE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=BlCJdFbr2Hi4Jf2jRo0EPf7H9XQyLH4NSMZBlIl7Vonzd77UTUHVMB0rz5O2jcPK8
	 anZ1Mc68yDn2lKNC163PoxS4qOdXazg7X8NeMbBtqfWAhwcYLZ9RriphWiagGtN4tP
	 TKsO0DrFleR5RrDEoU8oW5P49WFuQSyevtvQLS8rc1j/rS4Dr1XOvFfXlr8tc1QsfH
	 llo02rGpLO0wSdkKL4wYdUJtzAlOXCEndL45HrP8MIGmnIRRuhXp7vHfHUiekqVAIT
	 F31Z9Rn56xeLLotDP+aKR+47lgh3etnkvOEMX9P7vFXVMW8S2Ce3ovjtq6HZzhDsLT
	 POEGzTw0v+bRA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C071950B1C;
	Mon,  7 Dec 2026 06:52:58 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Heidelberg <david@ixit.cz>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH net v4 1/2] nfc: rawsock: serialize SEND_SHUTDOWN and write
 queue teardown
Date: Mon, 07 Dec 2026 14:52:57 +0800
Message-ID: <20261207065256.457-2-luob87709@gmail.com>
In-Reply-To: <20261207065256.457-1-luob87709@gmail.com>
References: <20261207065256.457-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796626376; l=6405;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=SRxlLu7XhO/zpvEzRCYWbjRF0KssLOzw4baRO4e7MoI=;
 b=EoZmqlBZ5ngaSv+OycljQP4V6xnSwuUhvjIZTFvR4HeQtuSZbbJxMRPIOoSS+MczB8itZaLO5
 gl4v+fbaVjVC4ZvVDQtksp59sBJc8k0Fa1kmdzwBCc13+dcq6TdI1tC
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
Changes in v4:
- Resend with 8bit transfer encoding; v3 failed to apply because
  quoted-printable mangled '==' into '='. No code changes from v3.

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



