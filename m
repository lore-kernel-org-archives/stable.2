Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796282116;
	b=UkTxhBND+YFGDIYGoyE0aJepkYvoZmu2MzQuu792iXFMqkW1OhgZGxD1f8GaGKwgmQ8p
	 gjjKd+P+WalJwVrGGtZERtRIfv7Sg3Ga+N9jXpmEAXeeua9L3Lux5D50Wt0IBWBv0PBRq
	 6hYnpbzyqjVhvdXJoYWLcq6eNDEWz5dBfNNpM/Jygc+SXPqSONrTlk1E7hqn7i9Nb4Lrs
	 GlKGAbaL5J6hTmjl22Q9Cs7wWZRkwMDferH7Xk5Jv5dlPRcin5aV7MRJo8i1uDSmLoOiu
	 ffce+OGLh1qTlfjUhl6AAU0g+868YgKBZAI508flSdsgzCGI2lZS3swpclysoV8r9Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=M9Vk2Cl/5hro1s2s8ciXnoXscx+VhhliPTMADJx1hH0=;
	b=iv0j+tXpa/jyqVOHOqgQLm2AQx1lHrZlMxEcc1L1wX4qJIR44xLHkjgi5sxQnXuO2nKd
	 bpq6obpw9zfrDAq8ao4YobLUUM1V8td38Q9laggRgHuvqdBWvfhxjxbZD9BPiMuxPvbhm
	 qx6Qry8Oge4zraBcAM09sSx8dEv5xt4+cFj8DKcdhmth+Z4+iPdkNu/t00NK/qBxcD9V7
	 aqJE25k898tb+bc8HQJpfd6/YBYzXhttj8pWO+Z67ZBSTMWKneThik84RkrTsVbgKO5Y1
	 l9DQeA/q0xc9BNwCTlcqzw8d8j18OMyFQoG8rTURLyAl9gceN1CLt+nL5dhWHLWidEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljDZyKNC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1797B606A334
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 07:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1797B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljDZyKNC
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3aff7fb5faeso185031fa.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 23:15:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796282114; cv=none;
        d=google.com; s=arc-20260327;
        b=mNvZZhjb2F3CZm0v/YLYApzypDJKU1HhGM7Hn75IxPDjui/M8pCPOhZVwpcnRMyL02
         /zvLd4PVQEfTYAT8y1iNSeKiFTN0RpRDkSJp3RjQQ8oD+MsVZbT+Ftw2a1ZFu51HYfuO
         Ff/SWSXRrePVdh2FBQ7nhwEHqg4EX6eH4H9/YgOKx0SREj+aa8HghhobPAUwF53m/85C
         CThcuHU84IH0BFkBcq72fO0dbGzYXh63IsSV2D3CQvDIxwVQxnPVkvtn1i7GI/rzghb4
         7RR5aLDJKGgf/hH5RHeROAJ6947qQbsYoEkbvdz6DQWN5qtOhsFdJco67alVJsaxRc1e
         1nXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=M9Vk2Cl/5hro1s2s8ciXnoXscx+VhhliPTMADJx1hH0=;
        fh=OMFpJmA3G1T1ACIYk+U+DBY5Nm4obugCgbTHjC3x9ys=;
        b=NX9dX++7ZWt+y3OreTDvWEXAlxB1PYxq3rTwaI3SkK9yvjjIFNGps7ajLJG0vDzJ66
         kUsK2N4kXQ0gi0Fcx7qp4/ETgYR50ej+ukEJJbaFKRwdt+Xdy5gEOzwV3iMABAngia+D
         SJ4XfjYnWA9GeXRBWi0BThXTsgHDr6v1tApSYSJBeeRMycI0eCyxXUPZT6o8+5jkbYmC
         SdD2ERnlw2htqxtAAOWl4weUtdzbJoBDS9wckySgwtxqCkRxDVe490cTxtQs+1obOzK8
         FOVFhuYtVJPsjs6CwlLj0/2HSpWksOZf/eZ28kDAto7xI65TF4aTYIkSx+CjUEzzV7CG
         OvYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796282114; x=1796886914; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M9Vk2Cl/5hro1s2s8ciXnoXscx+VhhliPTMADJx1hH0=;
        b=ljDZyKNCl4ALv+R/G1d+rbVz99gOVq87//gn0lkdoxA/tKoKloESdLvyg9OadK7lTB
         Icxx4GeJnSwdnQp+aIpByup5SzIUgAGH6M7qDUEXY6PF0ddKFQF5ml9nQTEQUR/ZMIsG
         FTBY3Jy+Qdyo/1/W6Z54xZm9qq/D9Fr6WeTvNK+jfzrkNlgqJEUiShYLdqmYTGyW1Q43
         Bkf1LHBxy8+fqz6mmRXvgNsMweWdwmKNHEdSHPu1ssCNI5nQIq8L+yN2R+U0HTZKHIWv
         XDXg56Jnh+Ik5VBuWJEe6U/Gn6uvKiaQ3hPSSKXd7x+qxQ1vinjdjFyQrW5o81WWO3Po
         n5XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282114; x=1796886914;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M9Vk2Cl/5hro1s2s8ciXnoXscx+VhhliPTMADJx1hH0=;
        b=VPrlYhJpSkghxb0Uud0Y8ngMsX8B+6oXg4f63WptaHhKwtM0DA3d5l5IZOJ0GYtAfl
         WyyDffHKZ8pQEbgYh3Wg/i4/qdX5tz4ZF9neX4qqX2R08zWmH/rBCadZzQSxgdGioqgn
         4OuQypgHBt1IKuy1GiyuihRMiEff2BAoM7yns5BcEmO0EL2KfmmTmkXRhJV3Z66Fr3YG
         qLZVWDFAkFXa+EMIfpS5DCnshpvrFBDUnFNBrFPmH5Ygh4rnzIGMmtwqBs0PK2agLjUo
         h22Eyajw6WX9ZK1Nb3m/K/0Jp9O6F6jogqLYe33AzgtBJXNd/KUfUWmWVsKlsNjJGjup
         Vufw==
X-Forwarded-Encrypted: i=1; AL+hErFPS4l6SepkTkOEXn25okMKd9/49UDYECc+dVN1LzCY0xr64ealG+FEc7/S6ONbeohymSQt+ec=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GbfNBgsQbPFDeJFzeB55nokyz72V9pfy773L/lQl73oepjQ2H
	SE/aw34pJqfmLOfypNM3+GxQlL1IBEMG/qZjWJrzgLOymyfGJlRbt20iQQRVCaXqSp9Bvc0TL+e
	YHYUGFZZ+2blgKdZyt4mUAb1jU2d5mTA=
X-Gm-Gg: AZFdTZfOOoweLcvGnjMHk/pTQJ4Ab0L3oQL4T8I5KsMfQaOYSp9Q03pzz4DE/+3iS6H
	ovRuZutCAgdnLUM6/o60RHPRU60BrZGsrrFq94RyhmHX+hLCHCSrUSxgleZEc1LREo+djM4+sR2
	VCa4ctUP1TKoTAOGje6UnSjDV2LRekAxH9G7NNlTrwSGEiVCQHuLgfKr+siowTV2g+tsddLfU+W
	Yr69fES1eEhUXK2SGy5D528prV/lf7/8NttEpC7V7Xxu6pLUVih65Giv+jOf8+N9nFEUZc3jwAh
	BrLpqTeV8Ih/YaiN12qZ3nWzQAmmoNteth1/4qiULMqu/yG4hJvWeBwNShYUCNuXO0305dIjBDz
	uFIK3b7ZRxPb6x7LP+PzVVRLvCpr/03iZNG6uiu/PSK7uCPS8rY4ZzTA/xZgHj5O85hHysaFsVE
	BQFINDNdy/hOQxmfU6U+7ylCw7kVd5jePycn/KxFn/NPBWiMCh4hPXilbtLR9JlSVF578lMB8gU
	znUGAteWl0/dRo7016dN9eX
X-Received: by 2002:a05:651c:54f:b0:3ae:25fc:66ee with SMTP id
 38308e7fff4ca-3ae7fa20a4bmr128479431fa.14.1796282113974; Wed, 02 Dec 2026
 23:15:13 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 23:15:13 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 2 Dec 2026 23:15:13 -0800
X-Gm-Features: Aa3M54rIbtKtSWuqt6v5qIDW3QtQgMe0nCNo-EEk8aXoaI4Av0vvY_O4g_merRk
Message-ID: <CALa7h7EK5ASt=i65D69S=iaGhvNRbUdt7Pm371eU87dFi9vDaQ@mail.gmail.com>
Subject: [PATCH net] nfc: rawsock: serialize SEND_SHUTDOWN and write queue teardown
To: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Bin Luo (University of Electronic Science and Technology of
China) <luob87709@gmail.com>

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
Signed-off-by: Bin Luo (University of Electronic Science and
Technology of China) <luob87709@gmail.com>
---
 net/nfc/rawsock.c | 44 ++++++++++++++++++++++++++++++--------------
 1 file changed, 30 insertions(+), 14 deletions(-)

diff --git a/net/nfc/rawsock.c b/net/nfc/rawsock.c
index f7d7a59..291f509 100644
--- a/net/nfc/rawsock.c
+++ b/net/nfc/rawsock.c
@@ -34,25 +34,25 @@ static void nfc_sock_unlink(struct nfc_sock_list
*l, struct sock *sk)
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
@@ -168,7 +170,8 @@ static void rawsock_data_exchange_complete(void
*context, struct sk_buff *skb,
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
@@ -239,14 +250,19 @@ static int rawsock_sendmsg(struct socket *sock,
struct msghdr *msg, size_t len)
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
