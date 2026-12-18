Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616806;
	b=PKz4fUOy6M0QEUuSjLUEbaSn6xwkFNEdbsP/p92vqaqFOZJdq7w0BbOSbksYtjBu3x9t
	 WdXcBZsXRGfPV+s8obLb2ffKFR3z/nwf6eH41SOFeW0Da3m0gep93uIeL98PVZupp/RxE
	 m3yyCV0N6VmotEKGK6+HlDoEqqIghJOFrqJKq9+NJcnbQvm2KaxL87xDScM7U244uOOqR
	 Ikg6Vto1buDHT92RksbLUR0O8l1Mt5PtDAldQqPFymBcbZoeS/6Zip75O7bC33xNwcef6
	 srEYVFl+rPmGxqxIlA9Uc3IAPxaKPZk4u/10/kiNipNVbqPBm/oelYVEvTBlPUQnj3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fwQxHjW1tB/URqAbLH02/TaEG23Ukky41eUBrxOnHoU=;
	b=gghRuyYSqXj2BTPDj9MrnojAC9D1Uk30W3jB4Hmmn6knCyoLaD2a27z/NWX3Ycd+zFbr
	 TJuWAlmRrZJycgEadKbPfWF1QZzkuw0VeFPQKKh0eHnwtF79ZhteOACkssNEq/93fn4ks
	 X9VZDBDsLORcD0FUV+O5b2V6bWg59F68UGBzHQ3aR+ZLu3PJSWxnzAoA9JYL8VuAVW94A
	 6bxZvJcTfOHJHWAwcW6dudxrblH0kICsE8XQKTAX2PiXwngwBHKG45GKQY9dihwUYog6m
	 RE/Lu4vb4WuBt69r0nCBpIpjmNKlAvcOIovyjlFW8U3lzSElYO4ZDaN70Xyq2pRwrxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=GB56ZVk+;
	arc=none smtp.remote-ip=209.85.161.100
Received: from mail-oo1-f100.google.com (mail-oo1-f100.google.com [209.85.161.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58378606A332
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 18:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58378606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=GB56ZVk+
Received: by mail-oo1-f100.google.com with SMTP id 006d021491bc7-720bbdbdbfbso1382068eaf.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797616805; x=1798221605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fwQxHjW1tB/URqAbLH02/TaEG23Ukky41eUBrxOnHoU=;
        b=GB56ZVk+8FW/XTcsqQHagJMdZskpEp5x1M7+5alIOrwlqaCC21M3ILME/CoOcb8yW7
         EsqSGzeDqRbK2xOOwyA20y7MhlPc4wKLSz7fSzZeueQpCudEmNQRXJ0DSqOVVz/Jw2vC
         STgFx4ZS4WhhHDV95r0iNg7B/wornzAm5o5IOgvDsT6i4GMAuIonvDXTypXiu1u78vAX
         EJ++bWODxgXrf08ntpWLQpnOkKJC6uk7WkLN5WbVFmzEGHq2njonzJUPnKf8sAFXMmXj
         jtXEv2a8s393CL6juACUCiMOzOdiieZdq0NJ4MKyQpoI/DVYbSTwWda2ZtYOieOQpM2T
         Aojg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616805; x=1798221605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fwQxHjW1tB/URqAbLH02/TaEG23Ukky41eUBrxOnHoU=;
        b=09XEGSKZTBnvay5dGYjqRewZdGEjDIRQz1RnhdHNW4VemFy6ET+GjxRTDDSM419g6A
         0izTDD+c2tShugFw7l93URdgN/oOHu6TWkaHVgVQWS8sP8IZiQ8H3xpn24M9y82ELV+e
         2bsvKBDC2yvXLfUSeC0xHN0+BYp8B353/1ynjWzwa2Z0LfloWutoO5vImYaGoj3o+oGp
         lqI4r9OPsyImhe8W1rPcWj3aXLelT75nNolr5gMXLJYWQSUEa09YeUHLip0iAYxtc3hE
         psMt2WuK74tqcvp6EnStZfacJQhfiovoU+8HKgcM4X6AAm64Bck02QcmkoQ76xI6pYAP
         7r8A==
X-Forwarded-Encrypted: i=1; AL+hErGHfjCEKTVrOtSMrunPHPUqzxmCkZasFTq22X5RkwP22BRc4PsLkkwxYgSF1R5Aa0K5fkfFX1M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBAyc0dyui07Lz6GR7iVOn3okI1G7QvY00AQBwGJvzunZ2inIE
	vrgiboDHUsT5pGLuQ9xb8VxP40slvEDCxWUXz6xU9UtIh7VePsDjvp2UyKA4M4JEw5PQolk8uV8
	vRBgIyyKS16ubqMfBVHk7y4rtCwH9ztAnqEFc5vHlybD/oWMQ1abd
X-Gm-Gg: AZFdTZfjU6iMd1x7uQ3fOJhzCCaasSBwb6A03nMmKCVbX014PR5uTSPZ0VU1RAQxKSj
	QwqLlhXWbQbIlgY3u1/ljl4BbE6e/RwIVt9lS47k/oaN/eDSHUYuH4R6BeY1t+5hNv5jTak6HX2
	MhwmjA8heV0BNLmmA9nE6awhp3idEtrmkY3ShF3R2mIukJWvPz8ZXrm7NkdhObjLDnyT+C99S73
	BhyiBw11XqdUg6UZS/t1ACIx+WJkrtSVVl20nZvPwKiD5pd6h8UYA8uA/Q8N/P84zwtf+zOEh1J
	FiyCIHjjzawf+ZYQWT+bRj0InEUu8BXGFSMM+y8iFSUZKwYAlfRLe3sGtlI85VwQt3bGsQG+GA=
	=
X-Received: by 2002:a4a:ee0f:0:b0:71a:f121:3f7b with SMTP id 006d021491bc7-72a2a7930c5mr1962519eaf.68.1797616805329;
        Fri, 18 Dec 2026 10:00:05 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 006d021491bc7-71dfa286c25sm403598eaf.13.2026.12.18.10.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:00:05 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 8841540A11;
	Fri, 18 Dec 2026 11:00:04 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 859E7DCE155; Fri, 18 Dec 2026 11:00:04 -0700 (MST)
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
Subject: [PATCH net v8 2/3] tls: restrict device-down TX fallback to hardware TX sockets
Date: Fri, 18 Dec 2026 11:00:00 -0700
Message-ID: <20261218180001.50146-3-rjethwani@purestorage.com>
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

tls_device_down() sets sk_validate_xmit_skb to tls_validate_xmit_skb_sw()
on every offloaded TLS socket on the device, including hardware-RX
sockets without TX offload (RX-only, or software TLS TX).
tls_validate_xmit_skb_sw() passes the skb to tls_sw_fallback(), which
expects a tls_offload_context_tx in priv_ctx_tx, so such a socket can
crash when transmitting a payload skb. In the oops below, a payload skb
queued on the neighbour entry during the down/up cycle was flushed on
ARP reply:

  BUG: kernel NULL pointer dereference, address: 0000000000000008
  tls_sw_fallback+0x11b/0x450
  validate_xmit_skb.isra.0+0x14f/0x420
  __dev_queue_xmit+0x5e8/0xf30

Switch sk_validate_xmit_skb to tls_validate_xmit_skb_sw() only if it is
currently tls_validate_xmit_skb(). Record the switch in the new
TLS_TX_DEV_DOWN flag and call the TX tls_dev_del only when it is set,
instead of checking tx_conf. do_tls_setsockopt_conf() sets tx_conf after
tls_set_device_offload() has released device_offload_lock, so
tls_device_down() can see a context whose tls_dev_add() succeeded with
tx_conf not yet TLS_HW, skip the TX tls_dev_del and leak the driver
state.

For the same reason, set sk_validate_xmit_skb in
tls_set_device_offload() before releasing device_offload_lock.
Otherwise tls_device_down() could run between tls_device_attach() and
the store, skip the switch and the TX tls_dev_del, and setup would then
set tls_validate_xmit_skb() on a context already detached from the
device.

Contexts never return to tls_device_list, so TLS_TX_DEV_DOWN is never
cleared.

Tested on Mellanox ConnectX-6 Dx (Crypto Enabled): the crash reproduces
without this patch; with it, an RX-only socket survives interface
down/up and keeps receiving TLS records.

Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")
Fixes: 4799ac81e52a ("tls: Add rx inline crypto offload")
Cc: stable@vger.kernel.org
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 include/net/tls.h    |  2 ++
 net/tls/tls_device.c | 11 ++++++++---
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/include/net/tls.h b/include/net/tls.h
index 0b001b8ab1c3..f9540910b2e3 100644
--- a/include/net/tls.h
+++ b/include/net/tls.h
@@ -194,6 +194,8 @@ enum tls_context_flags {
 	 * tls_dev_del call in tls_device_down if it happens simultaneously.
 	 */
 	TLS_RX_DEV_CLOSED = 2,
+	/* tls_device_down() replaced tls_validate_xmit_skb(). */
+	TLS_TX_DEV_DOWN = 3,
 };
 
 struct cipher_context {
diff --git a/net/tls/tls_device.c b/net/tls/tls_device.c
index 3ea764bdc949..3473299b16de 100644
--- a/net/tls/tls_device.c
+++ b/net/tls/tls_device.c
@@ -1195,13 +1195,13 @@ int tls_set_device_offload(struct sock *sk)
 		goto release_lock;
 
 	tls_device_attach(ctx, sk, netdev);
-	up_read(&device_offload_lock);
 
 	/* following this assignment tls_is_skb_tx_device_offloaded
 	 * will return true and the context might be accessed
 	 * by the netdev's xmit function.
 	 */
 	smp_store_release(&sk->sk_validate_xmit_skb, tls_validate_xmit_skb);
+	up_read(&device_offload_lock);
 	dev_put(netdev);
 
 	return 0;
@@ -1348,7 +1348,12 @@ static int tls_device_down(struct net_device *netdev)
 		/* Stop offloaded TX and switch to the fallback.
 		 * tls_is_skb_tx_device_offloaded will return false.
 		 */
-		WRITE_ONCE(ctx->sk->sk_validate_xmit_skb, tls_validate_xmit_skb_sw);
+		if (READ_ONCE(ctx->sk->sk_validate_xmit_skb) ==
+		    tls_validate_xmit_skb) {
+			WRITE_ONCE(ctx->sk->sk_validate_xmit_skb,
+				   tls_validate_xmit_skb_sw);
+			set_bit(TLS_TX_DEV_DOWN, &ctx->flags);
+		}
 
 		list_move(&ctx->list, &list);
 	}
@@ -1372,7 +1377,7 @@ static int tls_device_down(struct net_device *netdev)
 		synchronize_net();
 
 		/* Release the offload context on the driver side. */
-		if (ctx->tx_conf == TLS_HW)
+		if (test_bit(TLS_TX_DEV_DOWN, &ctx->flags))
 			netdev->tlsdev_ops->tls_dev_del(netdev, ctx,
 							TLS_OFFLOAD_CTX_DIR_TX);
 		if (ctx->rx_conf == TLS_HW &&
-- 
2.50.1

