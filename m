Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616807;
	b=mpeQj1EpI1M+DFP5mBU71NVIvA1XwTfMOoyeMU10IRuw0w5clvJSK+6koe/ePv9b4q3l
	 C+ESWSD28EQKwJk8MK2rHjkv1UDA6IM/IHoi5/5f1jU9AghFA0RKC+HtI8q+9T4cH1WMv
	 mQbfFZuqmB4n1ryuV8SNJcUoyIEWy5vmL8E32v9Yvv2WSiKoPzdEZTFuwu68vi1sWXAwK
	 MBGcPyKAbradZ1FOH2OkMbYFKz0qLtFvq/owSzVZEW3oOAsUdV1iTgEctu5sTW6l9i8jY
	 yLbrCagBaUdLSsbpI0Al2p4q/ol0cI4bOPexq/byNLZd73uZQEyNUQCNQMQ1RxRu2XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ebT+33PPlb+562zco2z3E8bqNWTcEz6A2WxKfVlOR4M=;
	b=WvWSheq43RbDCy7FRDFm4gB3G4nnB883Vtrxnj67PoTPpnsWlZs5tfP6s8c9nW8gLDPV
	 JdLUVhNQXDiRIs2Z9ayBZd2tNWO1rjm9aiygpIme3vs+RmIOFAUGNUlbnOZSKSNMJ5/Bg
	 JiXyZt4Yts4nj752L+lMnUL/OhxIDgc5mMVOf77WCSuZS0Hr6JGyIILhO9awNRfiA7V7a
	 b3vBlTjqA7eJl6qRQh3tUBBFmH4kdJKbYdf85k20yx97Go9bB1+F1DTHzbIH5Mc4I6z29
	 VbBhVxCudFEkTMrTMkRyvXX12Rdxi73y+6Nld5avjbi2sbFmY1SdBIsDgQCfpkoL4AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=ZEWOZhE9;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9969C606A684
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 18:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9969C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=ZEWOZhE9
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso1088800b3a.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797616806; x=1798221606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ebT+33PPlb+562zco2z3E8bqNWTcEz6A2WxKfVlOR4M=;
        b=ZEWOZhE969lEZlLOW2I616qtJzItVt+ZjptOVYWSj1Ok5/RSYPNBczI0zlF/I1rh9m
         /B51Vm1uBWnB75dKvBtmOq1j/Q/rDPQB3GKak54924hkmZY3ssUTcjITW/WUSdmfMW/E
         hMTbphliEPXXQqVFwELHIRFYVmkJIgCY12GukBgjRCQL4uETuvPdqds1R35IRN6VRSxs
         TOh4amQAfv9+6wwO/01bDyraILde9O0ac+vSZPWmpZHSw+YKoDQAVt1FvFBkyCJMjTXi
         ofNh4gCZkBZ00x8hQqO5TRqVbzwrv8A61xKZJJkNxOifK03YTBPwi+7WQwJzVu6YeQug
         HHYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616806; x=1798221606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ebT+33PPlb+562zco2z3E8bqNWTcEz6A2WxKfVlOR4M=;
        b=EpComuE/xV/pYMwZr41ItJYzExPHsvqmQJw9EhVL+s1nOeJfItR1eR0IrQfa9hSiPy
         1afi4xBDHLlIn316KnwBr5KrWVZREhb/gv39u0K5Z1BT0pakhY/wJPnU0QCy6C0K7oaS
         Ug5Ki5xukDCE5bBR3YTOJpXqBGMDxPU7jbBN+jQwzMgsY1aUHZx0stDfunMXZnaCjFSZ
         NJtoCUHr4fIKMZCP4qYSLVNLlqBWAXQoRsYziz2PckGLur4woAmzp2ZXyJ7RxoGXZozY
         YpNNqAl9mbRaXAH6q2vHBZX601gEqSCCHvgOKLMqvCgy1H5ue9Bq5nSJ6wUOPX69qKdD
         LJrg==
X-Forwarded-Encrypted: i=1; AL+hErFmdUg3/5hRmvUWE/Ot6MTjrYSbowaLJXodiF3mUKoQrIACc2D/82WFGxvITxaev3GVZPt9WnI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj2asVwOKmkWF7CASNAf0roviVY8WfKuXsXN/vMXBwCdjlpefn
	Te35spuD3c0bx+zLmRaSq4Yd7CZWZ+vVm0NoxB/a2BYzRjAy/paVAeNeDhle62TXsPo1+PEys1l
	wsDMXW56yoTqwhFVFghwfmZmQTTpboQFHPO1L
X-Gm-Gg: AZFdTZcY14RlIaafPEBTKq5rF3R07qfSaJ1CJ2rtpFr34FBTv0NtvNxIBnQjoAtwMX4
	mT/AOdiRqd4AabC2Ih8mN9y2aFUHkoE/9t/+pvuIvAcrrwMNDbO9hu9UXcoMz+/4/h5Tfu7OVrd
	llsYOWMvPQPdolHFGiC+oX3WJNliVLfSDU+Jy/A9CvwwknJaULk4mUvwFU1qDyiuVBje3df6/gT
	eUuxJdrIlKzSgP4tUUR6ViDkRqvb3D+Rp7q0UerphS4o6LBfjp+GxocsH48VASzqHjrTkOO0y18
	lANUXA0KZrqpoXp3IW449qxzvI/+e9bbusQFxQphU80oHmZtkDijo0k057AUR5yJN0NN5FlKl1o
	oded5IEhwc2xXxrrPWxNcfPPMGKuGHwWBrJeeBtWoecl9sA==
X-Received: by 2002:a17:90b:570f:b0:3b9:59e3:55ad with SMTP id 98e67ed59e1d1-3b97020ae80mr5627076a91.63.1797616805953;
        Fri, 18 Dec 2026 10:00:05 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9a6b2f89bsm171974a91.7.2026.12.18.10.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:00:05 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [10.17.2.234])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 316D9401C2;
	Fri, 18 Dec 2026 11:00:05 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 2E789DCE155; Fri, 18 Dec 2026 11:00:05 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: kuba@kernel.org,
	sd@queasysnail.net,
	john.fastabend@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	tariqt@nvidia.com,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	stable@vger.kernel.org
Subject: [PATCH net v8 3/3] tls: use TLS_RX_DEV_CLOSED to skip RX tls_dev_del in device-down
Date: Fri, 18 Dec 2026 11:00:01 -0700
Message-ID: <20261218180001.50146-4-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218180001.50146-1-rjethwani@purestorage.com>
References: <20261218180001.50146-1-rjethwani@purestorage.com>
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

tls_device_down() calls the RX tls_dev_del only if rx_conf is TLS_HW and
TLS_RX_DEV_CLOSED is clear. do_tls_setsockopt_conf() sets rx_conf after
tls_set_device_offload_rx() has released device_offload_lock, so
tls_device_down() can see a context whose RX tls_dev_add() succeeded
with rx_conf not yet TLS_HW, skip the RX tls_dev_del and leak the driver
state. rx_conf also shares a byte with tx_conf, which is written without
device_offload_lock.

TLS_RX_DEV_CLOSED currently means that tls_device_offload_cleanup_rx()
has already released the RX driver state. Extend it to also cover RX
state that was never installed: set it in tls_ctx_create(), clear it in
tls_set_device_offload_rx() after a successful tls_device_attach(), while
still holding device_offload_lock, and set it after every RX
tls_dev_del, including in tls_device_down() and when
tls_device_offload_cleanup_rx() also drops the netdev. tls_device_down()
then checks only this bit and no longer reads rx_conf.

Fixes: 4799ac81e52a ("tls: Add rx inline crypto offload")
Cc: stable@vger.kernel.org
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 include/net/tls.h    | 8 ++++----
 net/tls/tls_device.c | 9 +++++----
 net/tls/tls_main.c   | 1 +
 3 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/include/net/tls.h b/include/net/tls.h
index f9540910b2e3..53768fe11917 100644
--- a/include/net/tls.h
+++ b/include/net/tls.h
@@ -188,10 +188,10 @@ enum tls_context_flags {
 	 * to be atomic.
 	 */
 	TLS_TX_SYNC_SCHED = 1,
-	/* tls_dev_del was called for the RX side, device state was released,
-	 * but tls_ctx->netdev might still be kept, because TX-side driver
-	 * resources might not be released yet. Used to prevent the second
-	 * tls_dev_del call in tls_device_down if it happens simultaneously.
+	/* No RX device state is installed. Set at context creation and after
+	 * RX tls_dev_del, cleared after a successful RX tls_dev_add. Prevents
+	 * deleting absent or already released RX state while ctx->netdev may
+	 * still be kept for TX.
 	 */
 	TLS_RX_DEV_CLOSED = 2,
 	/* tls_device_down() replaced tls_validate_xmit_skb(). */
diff --git a/net/tls/tls_device.c b/net/tls/tls_device.c
index 3473299b16de..3aac6a45188b 100644
--- a/net/tls/tls_device.c
+++ b/net/tls/tls_device.c
@@ -1282,6 +1282,7 @@ int tls_set_device_offload_rx(struct sock *sk, struct tls_context *ctx)
 		goto free_sw_resources;
 
 	tls_device_attach(ctx, sk, netdev);
+	clear_bit(TLS_RX_DEV_CLOSED, &ctx->flags);
 	up_read(&device_offload_lock);
 
 	dev_put(netdev);
@@ -1314,12 +1315,11 @@ void tls_device_offload_cleanup_rx(struct sock *sk)
 
 	netdev->tlsdev_ops->tls_dev_del(netdev, tls_ctx,
 					TLS_OFFLOAD_CTX_DIR_RX);
+	set_bit(TLS_RX_DEV_CLOSED, &tls_ctx->flags);
 
 	if (tls_ctx->tx_conf != TLS_HW) {
 		dev_put(netdev);
 		rcu_assign_pointer(tls_ctx->netdev, NULL);
-	} else {
-		set_bit(TLS_RX_DEV_CLOSED, &tls_ctx->flags);
 	}
 out:
 	up_read(&device_offload_lock);
@@ -1380,10 +1380,11 @@ static int tls_device_down(struct net_device *netdev)
 		if (test_bit(TLS_TX_DEV_DOWN, &ctx->flags))
 			netdev->tlsdev_ops->tls_dev_del(netdev, ctx,
 							TLS_OFFLOAD_CTX_DIR_TX);
-		if (ctx->rx_conf == TLS_HW &&
-		    !test_bit(TLS_RX_DEV_CLOSED, &ctx->flags))
+		if (!test_bit(TLS_RX_DEV_CLOSED, &ctx->flags)) {
 			netdev->tlsdev_ops->tls_dev_del(netdev, ctx,
 							TLS_OFFLOAD_CTX_DIR_RX);
+			set_bit(TLS_RX_DEV_CLOSED, &ctx->flags);
+		}
 
 		dev_put(netdev);
 
diff --git a/net/tls/tls_main.c b/net/tls/tls_main.c
index d24e86e7f42d..d0b1b6ef59d3 100644
--- a/net/tls/tls_main.c
+++ b/net/tls/tls_main.c
@@ -935,6 +935,7 @@ struct tls_context *tls_ctx_create(struct sock *sk)
 		return NULL;
 
 	mutex_init(&ctx->tx_lock);
+	set_bit(TLS_RX_DEV_CLOSED, &ctx->flags);
 	ctx->sk_proto = READ_ONCE(sk->sk_prot);
 	ctx->sk = sk;
 	/* Release semantic of rcu_assign_pointer() ensures that
-- 
2.50.1

