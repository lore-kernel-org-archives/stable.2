Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616806;
	b=LMN2pMW2uAmUWpz28tdWmWdbvcS7OmfTCWIEyMIO8GcJMScWoVvXKNPu1YqHquuMcfCp
	 Qjy1UDJBxCkAOpq6XUfESRxWLScb959AN1bIX+bfrMrEcpLVSAiS0d3F4YNuzktbek8Vu
	 tcROM94YPNDpHhyVm+mng1KPCvhiOCW4+Atc1ST7thbvNvP8KZ64lpRMQA9nL3xhxarDH
	 uG8I3dn3bFlzxTKWKrUGJ3TIz5RpXuhGGNiSkRRtNTPWSE/2snoicrdr2RG3S+s8Lo7+3
	 Lqeqov4mUS8YCSqRDYkbG08s4tHvuylMNgVGUeTdqkiIq4RMYF9qMadioc+L9HyliAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8IuEO7UE2YPsr6kQNPAUlV208dDrufnV7pr9TuunrwU=;
	b=btcnVmr0NtqiAElRBlp3DwKVmyc7MtLaPCd5zXFez5te+ECYgm/ZDPMyDeyFzdFQJzrT
	 4Ayt3A+fUY3Clqtr/L7qjw2Llly+fD2zIGnRly8ob5iVC5eTYfYVUj3timavxeieO916p
	 dfD/wRt/1wq7jadpHjLQu9ryFi4fjchRQY23fWtnd2iwHPuJyF5FIJ6DqWsGZd9HkaWdx
	 zqnQJFtiRCW+GxkagGN64ToEZhQNYvxncKolp2rwrP3GeO8wE5Tc4FOF0SONbaS235xYA
	 wwyALmwVlKp1E1cB0R0zcFDTsv7RM3DUyAKBOoMEAdu9pAtK5iAcIkAscnHnmR6JvJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=S8g+QNOq;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C46D606A333
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 18:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C46D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=S8g+QNOq
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so1314382a91.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797616805; x=1798221605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8IuEO7UE2YPsr6kQNPAUlV208dDrufnV7pr9TuunrwU=;
        b=S8g+QNOq6iu7IiJp6VMbN9GebUCBxpnFBfTZmgcYFB8JxNUUh85FmgUw6gjAUj4r72
         sPN3V6P1SEaD68FzXNKNfpc5lc/3cU4HtYyAo6y/bbWyFU65LW9hpD/ADwq3PU5uAdw/
         J5xMVYHpab9cA0l90RjeFDRyn46OrNogprlkiavJ6aO3SjRHsBUMdWzu/ex+zsL96Txy
         SvoZkjHc7/UyCCiJxYQN/k1Ow5R0uHnunWe010apBDQLOUcDLLdQp2qXq6qSNUr6HTnY
         bODmX2QkLP07xzMhSLs7pZEBZz40LnzfMQK5IhPhL/KpuXuyuSp+XbLYzDkwNWIqnkgZ
         m9mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616805; x=1798221605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8IuEO7UE2YPsr6kQNPAUlV208dDrufnV7pr9TuunrwU=;
        b=sERW+OsVGS+hfip7tnU3guqxDIb+yzrDZy00EwebXHqNrerssd5qeHbW/l8zozK/ni
         q9TGa3Al0uptkteW+hqX9iYPLLfcZw35UnMyqLR+695Szpea/GHTOhGOEV27JRMnCRhE
         6xvYv8RUks58WT9DP1F5QwheBQFIbGv7ai1KKSVG5RkTF6cLwZBcZaUswJwwujYft5Fg
         DN1WHjSV4NU1zv4NHn1Ga/XLFknQTT0s16pH7Mzr5vMf0ASTiCMfmg5XIvKgoSbKsTAb
         FjnJE6BUHSy9yKB1glFgZIsw8gm4+OHRzFitO7dFuKuovVtwb1I0esLi7NqGch1j7zUN
         4L6w==
X-Forwarded-Encrypted: i=1; AL+hErE8K8zRUqhNKV6wkCWtP34syhn8IC0UHe/2L0fqIX+V2dbDnCbMTsPWcRGw6GCL+NxRh2sGEdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWFuf4g0wHj94r0ETNumJ6M91b0xckp2EFRlUIK0OdU6S9MZ4C
	fo+Fvg9hqtFvigF1Bj+uINp/4LIFDkqDqucTK17mqQ+S7aLys0yG17O4xa6qrTp9nZQTVFFHmvc
	n2PLaSSuLsmQ4HYtptcYLMzoIvX0bEUNlue7cUSc09meJfJ1QBjZo
X-Gm-Gg: AZFdTZetutIH21ZXOyIaH9+ug+a6+OWblCsBqKCzZdvvhzFGlKjqvke7P2V9YmzYgud
	E6MGpSVXGZOpTImKGJgHE9Yr6SNPCZdSh623L1SAvfOBQPPwtPnmdpclwgQ9E3xscnTzklvQ1Ki
	LUdoXUo+dIIx3e3+b6zdmCEW4prFbTtHQcE2lzMCNzWXi4d7Pb3T0JFV3iHKCdbn1Fc5c3XUFp5
	v/lTn0FiqpeXK+bK2/AQ/xINqCFsUvBZ7Uy2XoPIBRyXyOHM/sYMAOyTwhd7gRFraKeZbtQpsun
	YxBo0CupL27f4pCh+d4prPHJ2u8/SobM//CFWAvSs1l3HTjtY2AP2MNDUcYL/psEzLZ6wt6+PQc
	7AWuxBLwRttll61pc1aQbvhaTaGXJlQ==
X-Received: by 2002:a17:90b:4b:b0:3b5:c67f:1aad with SMTP id 98e67ed59e1d1-3b96fe3ad1dmr4861280a91.21.1797616804626;
        Fri, 18 Dec 2026 10:00:04 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9a69f9de9sm198509a91.2.2026.12.18.10.00.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:00:04 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [10.17.2.234])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id E2D5A401C2;
	Fri, 18 Dec 2026 11:00:03 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id DFD69DCE155; Fri, 18 Dec 2026 11:00:03 -0700 (MST)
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
Subject: [PATCH net v8 1/3] tls: fix socket use-after-free during device-down
Date: Fri, 18 Dec 2026 10:59:59 -0700
Message-ID: <20261218180001.50146-2-rjethwani@purestorage.com>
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

tls_device_down() takes a reference on each TLS context, then drops
tls_device_lock before setting ctx->sk->sk_validate_xmit_skb to
tls_validate_xmit_skb_sw(). The socket can be freed in between:
tls_device_sk_destruct() calls tls_device_queue_ctx_destruction(),
which drops the socket's context reference but does not free the
context because device-down still holds one, and __sk_destruct() then
frees the socket.

Set sk_validate_xmit_skb while walking tls_device_list under
tls_device_lock. tls_device_queue_ctx_destruction() takes the same lock
to drop its reference and remove the context from the list, so the
socket cannot be freed before the store completes.

Checking sk_refcnt instead would not work: it can already be zero while
queued SKBs still hold sk_wmem_alloc and need the software fallback.

Found by code inspection. An ASan harness running the extracted teardown
functions with userspace shims reproduces the UAF before this fix and
passes afterward. Tested on Mellanox ConnectX-6 Dx (Crypto Enabled).

Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")
Cc: stable@vger.kernel.org # needs commit f08d8c1bb97c ("net/tls: Fix race in TLS device down flow")
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 net/tls/tls_device.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/net/tls/tls_device.c b/net/tls/tls_device.c
index fa7170cd4fd1..3ea764bdc949 100644
--- a/net/tls/tls_device.c
+++ b/net/tls/tls_device.c
@@ -1345,6 +1345,11 @@ static int tls_device_down(struct net_device *netdev)
 		    !refcount_inc_not_zero(&ctx->refcount))
 			continue;
 
+		/* Stop offloaded TX and switch to the fallback.
+		 * tls_is_skb_tx_device_offloaded will return false.
+		 */
+		WRITE_ONCE(ctx->sk->sk_validate_xmit_skb, tls_validate_xmit_skb_sw);
+
 		list_move(&ctx->list, &list);
 	}
 	spin_unlock_irqrestore(&tls_device_lock, flags);
@@ -1352,11 +1357,6 @@ static int tls_device_down(struct net_device *netdev)
 	list_for_each_entry_safe(ctx, tmp, &list, list)	{
 		bool free_ctx;
 
-		/* Stop offloaded TX and switch to the fallback.
-		 * tls_is_skb_tx_device_offloaded will return false.
-		 */
-		WRITE_ONCE(ctx->sk->sk_validate_xmit_skb, tls_validate_xmit_skb_sw);
-
 		/* Stop the RX and TX resync.
 		 * tls_dev_resync must not be called after tls_dev_del.
 		 */
-- 
2.50.1

