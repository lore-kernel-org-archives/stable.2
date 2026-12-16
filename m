Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797390644;
	b=WXQ7nj4qhSE6762C2ZuVBUU2cSnCo9H0sgJovmnhdozSzCW+iVAJhtEsntNPfxDz/SEn
	 bn2I0zVHlJR4uOZupeV51gJwYOeA/GL4IkPXQyjAXcn4WoZq1zgdJ5fQeO27KD9dntk12
	 YUuD+F0ylCofoV59fbCAKB805QxHaMMt4TCu9SaydYDS4coI4A0+lOwny144ygdfZyv75
	 nzWRlpEJgusje3hcSTAKhN3NcMeL71vz+Hv6h7HNIVYrcY4b082ssi7oD8WBL1z9xozq6
	 Byza0ICHn8cA+oAOW8IJ2LiKj2+WrWcad2NJF7Yd/F4vl4I7KEy01T0NGUCxZjVXiCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390644;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=IjKf93onQJvHB5kfai1DP9DoGXHpnOu7wCDql91s3wA=;
	b=bra4Injmg9LaD/jk6inrAWKvunD7gtWbbeXHkEff+P1hpgWqOLna0pqOrXeqO9MfXc54
	 bKI1jbLEkHlGooseMqIvc8nNaQMKYGRDL4aDNhqUytyJLZ3QEcTmvDloZPNJ1EeHybc0E
	 0eOAHbiz5gDJzhzNmmR7nBSOp4T531go4ESnCiGwSkhjdKP3l9iaqorfabRg1crkO4SBu
	 ol/2dsxNa+niqxD1B9PfZgEVdURPO6Dd8d77WK3lG3246i5ad6M/6v1kuaE5buykE7ujm
	 bb84iY9EVy/+ZBOU3HZiOr9UYAXYsHtgnt4Vy3qnYqEcxpfnwoOOvH25wJ+FRxMARkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+1XBS7m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41BD1606A33C;
	Wed, 16 Dec 2026 03:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+1XBS7m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797390644;
	b=mhdw47BoVdFLV7i6gbpEXyEkmdznElxegaAsh6n+mKsM+yyzbqc/0wEr65xOPwItsiKt
	 blY6KTeDupxoNMu8x3w4nm9zU8gAbSB5cgGTFZtkbLGbscI8VJfJfImYtqVzkMTSPlmzF
	 Xm8uhFPob81bLSx38e6E4Aw2jR7nrBAcPdz8CulXDOgaK8aeAnNs695v/cx0VzfwqOGRX
	 fDXSPZTI8fQ9aZ2DhkMt3GYfALuuXVen53J/WyIed/zGlAC0/RSe0qEgeEgDj0UZj0F69
	 KKIgSreFVgYk4BrqyBwoKTyxDu7lFicIV8dnjaP19Ld6ttQXbtTbIPmQMmVqqvLxgDw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797390644;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=IjKf93onQJvHB5kfai1DP9DoGXHpnOu7wCDql91s3wA=;
	b=sejXHni/snax6pg0v43IYNOXPi4bVLd6e9zvsL6NW51ViWvsyq1bOEC/TC0nZ7nBq2i2
	 b6r0hIonmhfaRdVGSi5XTSHEM2oFiVQ3i94kowGWml+Lp9ki9GKXpwb0fTtSyHU1Gteym
	 hFq562JsP6UJ8gYX9ddx4PZ5Do0JjByszay0dYSLdeHNreJaSJvinOFxGbMSWHfpR+Iqm
	 gXA++tO6AOrJetYqaelWYXnAcxUoTr3lGc1E10XDbfEylZr66QQI4U4BcPzDn9YQh60QE
	 M+nEyv6V22S9HBk1z/9i4t+TI589No8dm60dRmDw/EHzaXHg558wUrz4jCtRoMv5z1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4CED51F01569;
	Wed, 16 Dec 2026 03:10:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797390644;
	bh=IjKf93onQJvHB5kfai1DP9DoGXHpnOu7wCDql91s3wA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=k+1XBS7mgxlKkJAxSdXM4ERc/pSBRQkTEicrLCL9xnWzm0KzAuX3RKWMXvLIpps4E
	 4Qx+qXUmM4VR7+AxY7gBfmWq7QsS+b/eRAbyDdOVB1QVVaTXAjzmFb5RNiPG7HjEwZ
	 1ttNnNn8aOo4N2HofOr+2Lns3CYCHsuzW9TSiZ0Qc+qApxMG483eMLuWxH1BVKGHM9
	 OSu/HL/PXzIzneUEIFdAhBsM58kdfku6Snoxnc/mKKCH0h2OFQlI9DgX5FyixQYHJG
	 c0PaXwNFMfCuWbuLcVi4K+YAtaem6H+k0DoSeiQZvJ4Ul6f+sdCsnxiC2jeCU0vFfG
	 7HxN7U0kJ4m2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D210F54497;
	Wed, 16 Dec 2026 03:10:42 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Heidelberg <david@ixit.cz>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH net v5 1/2] nfc: rawsock: serialize SEND_SHUTDOWN and write
 queue teardown
Date: Wed, 16 Dec 2026 11:10:40 +0800
Message-ID: <20261216031039.478-2-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797390639; l=6675;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=M2urvC5U1IPYhidfrassTujHfuvyDUypIhKhMAJHld0=;
 b=plEKs0DxVXHmNhHgwRMu6uMrq2pQFR8rJmw2+lcYSjW3AvcQ26l0cR73jmCtNZYNwnglrehef
 dcvRYh9qc0DA4zEklj5GTLQ/HEKYmrzLgp2IwkOAP0LskhfMKNefiIb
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

However, a teardown race remains on tx_work and sk_write_queue:

rawsock_release() sets SEND_SHUTDOWN without holding sk_write_queue.lock
and purges sk_write_queue only after cancel_work_sync().  Meanwhile,
rawsock_data_exchange_complete() checks whether sk_write_queue is
non-empty without checking SEND_SHUTDOWN and schedules tx_work without
holding a socket reference.  If an in-flight completion runs between
cancel_work_sync() and rawsock_write_queue_purge(), it reschedules
tx_work while rawsock_release() proceeds to drop the final socket
reference, leaving tx_work queued on a freed sock.

In addition, as defensive hardening, rawsock_tx_work() currently checks
SEND_SHUTDOWN outside sk_write_queue.lock and passes skb =
skb_dequeue(&sk->sk_write_queue) directly to skb_get_kcov_handle(skb)
and nfc_data_exchange() without checking for NULL.

Serialize SEND_SHUTDOWN updates/checks, write-queue purging, and
tx_work scheduling under sk->sk_write_queue.lock:

- In rawsock_release(), set SEND_SHUTDOWN and purge sk_write_queue
  under sk_write_queue.lock before calling cancel_work_sync().
- In rawsock_data_exchange_complete() and rawsock_sendmsg(), refuse to
  enqueue or schedule tx_work once SEND_SHUTDOWN is set, returning any
  pending sock_error(sk) (or -EPIPE) in rawsock_sendmsg().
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
Changes in v5:
- In rawsock_sendmsg(), return sock_error(sk) ? : -EPIPE when
  SEND_SHUTDOWN is set so pending NFC driver errors are not masked.
- Clarify in the commit message that the locked __skb_dequeue() and NULL
  check in rawsock_tx_work() are defensive hardening.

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
index f7d7a59..cd855e0 100644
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
+		rc = sock_error(sk) ? : -EPIPE;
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



