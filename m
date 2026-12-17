Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518588;
	b=ka5AOu++mJ/sea4m4EIC+yRG+Ic2T/wUfQhK+teEMdOBsD4dBbMriVmS9neQL20gJBWC
	 9clIG8OItvkrupwh0r8LgLxKzcdYiptvWeO0ClAehBmWkhq5w7fw+fD0K67Gt59I4pJBw
	 fIZg/597+ZNeveaT3b+HF+e+gxjOI8dqhSCpkId+Hna1w2PZvlQrNjweOC0kko1voZ6A7
	 UqGRmqR/VOplHAuGNWh9+ct2PYQ9OAptqdfKvhH9eGER9sdw4wLqKZ/NqqVnwk3I80hdU
	 JRhnPIdw/QxqZpE1m4scR28DqfzEchdFjaB7WHw0mq3M1h6RdeQ4B06A93eR47RfVOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NNbAEK5mzpK8Tk+ghZnqO9AAd8t/52kYTIGUtN5N/lI=;
	b=vvcrArt0+/ROtEjwZdGC64UVjdjXFm5lZQ/ll5WlR0E4kYt4Mz/3B2rw+g6+Y5Xx2Tpg
	 jhazpZQxdQa7uiXg68lZQzEwBf7xTO1mRyX+6N1aBVWscw9AKFOAOZ2C/Unqh4iHLMwN9
	 6GEtMf0vdalHpqm9u7bYJq7HldjnAIz5LHxYQyaPJf+cGVwBeXcs5xS6hOL4UP+kUkBup
	 kpUGePyosnzhUZEywlUJBDYXxhsT0RH0N93bLw3TiIIlgtT8Tm26XMVvHMAJBEXCQzXUn
	 qu50LaU/zOsmeCieTHRzF1QAZgpNeprOXwZMJYhyu1xIeCcbDTbYsTClVLcOR4HHO+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=gRfMklTL;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D50606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D50606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=gRfMklTL
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94965745d92so87451485a.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797518587; x=1798123387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NNbAEK5mzpK8Tk+ghZnqO9AAd8t/52kYTIGUtN5N/lI=;
        b=gRfMklTLX8uI347Y865gZHh2c4AfQwO4BeSkKf7adMFGa09h7o39ArjG9Atb3/ota/
         u+kX1EOqTbmx2kCfxC+cqn4vsabiD8w3w4TDNm+cf86jU9bP30Y0KxpkcGLcHAVYdvM5
         lT4fas+y6K1nJRsCPGlk1FOKKHvV7T4V9SRHI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518587; x=1798123387;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NNbAEK5mzpK8Tk+ghZnqO9AAd8t/52kYTIGUtN5N/lI=;
        b=gZOs9wdCS97FJJgKI/giCawfufyy/9SAM0ZbVwh05yHZ5vJsBavzj4HCufuwBSOk7h
         iZBsdFnvT1tvh91yvImoOK/FTXYxYK/flNsvXFUhcoyx6utiLeEiAiPt5XB8Lejj21l8
         8eJvK71ItNWoLbxVwLl7yZq4CJKc1Z9O+aYzY67UyQN5VaaUjE98JpNpZuxiuiQgnIQh
         68sVf6+gxallK4HaKV4Unm9uRFwaFyRgOCILkX4aTNhPKNtrDDllGEe28rpn50EUQ++a
         q2pp2z/mBXoo23rSTDwgZZ+63XQaQuCyiHi9i1rkEJYV3uLlicAORipyemLkc7oSuVaL
         lvJg==
X-Forwarded-Encrypted: i=1; AL+hErFb5BXxUJv6l3Nksfh1DyqMps6f4BMlp3VxY4/Y9ivt9g7/AN49Qz+27RRLj1awi8X9+x8iKtQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3JYnHvZMkX17G2fPngSpkVA1VcF+y5oeVQJlDRz+MkKtWb3WX
	9wgbMhoQvKz8JrNOoGnkNBCImNIC9arfoqyJW8EYedjOXBiZ6fQPoIrmw8xrE65LzQ==
X-Gm-Gg: AZFdTZf/5sNXYhhhVChLzz7qPrmWxbtm592DTjQLzU1tSK+wLHaDbYTjARJpNHezP2U
	fxkWoExePVnMIJT7F2YF2jtYGEqr/m764wK1MJIijVkhMrd2fMjPaku3IY8kYZIGfq9yRf0blpg
	R+SmWRYtNnwx0O62PgV2kGA33En51QKRA5NVnkEyjPS6EsKnkNFbmtJhgzc8OW55NMTYfVLz859
	v1N29VDTRetOHRzC630TIfIpHsrJVUZHa2397uOEODdWLG9KUfA89iuYrVHrT4cZhhCtBPkf+fv
	idtqZc6sWHPALoX9xh7vetxfW5CEz88FyFlkNyyD+uu0mnFhoVUwAgH5So2mhcwdubLDyKSaK4M
	dPYhTCfqcZ5MwbHPDxJOP6dh4h9SaVntfXlv2uFTHi74ILbEebgpRlm+Mc0ZVZZ3gkt/w820eHC
	fNoFPXGn9P/Is3jGMzYRVLIKPU5dWZY6ue8g5n2xrizX9ywNUq45pqsIigLCk4Sw2+DyC5oAVvC
	LpHJy/KeXBsZT69EDUW44Z4+AKvfdPLCVHUzOayv17g3ikaCHoYHzny5P6SWmMcsmzj6et4Les5
	AoNpGbNS4JNNFjD6mFmnSO8Vs8Q6W6GMD9AzAZvDqTmg4hW4621mhMBSQGrCrUWRZ2xW14oVpxO
	pDE0C0HtNvRhLtgk/q6CSJFsu2l7hN5mkgrza7/Eqk+EN591P/OO0yfT63sd2B+cCP2Pv3LOCkO
	ZPUlp9DjPHGT/L5A1BNULA
X-Received: by 2002:a05:620a:a188:20b0:949:733e:ddd8 with SMTP id af79cd13be357-94f126c99e0mr246942785a.54.1797518587210;
        Thu, 17 Dec 2026 06:43:07 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e49f3b6b3sm271956785a.6.2026.12.17.06.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:43:06 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Eran Ben Elisha <eranbe@nvidia.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Adriano Cordova <adrianox@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v3] net: re-notify tx_queue_len when a qdisc resize is rolled back
Date: Thu, 17 Dec 2026 09:42:27 -0500
Message-ID: <CORE-ATNO.v3.r0.20261217093255-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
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

The issue:
netif_change_tx_queue_len() notifies NETDEV_CHANGE_TX_QUEUE_LEN with the
requested length, then calls dev_qdisc_change_tx_queue_len(). When the
per-queue resize fails, err_rollback() restores dev->tx_queue_len but
does not notify again, so listeners keep the rejected length while the
device reports the original one.

tun, macvtap and ipvtap resize their rings to the rejected value, and the
rtnetlink NEWLINK reports it too.

The Fix:
Re-fire NETDEV_CHANGE_TX_QUEUE_LEN on both rollback paths after restoring
the original length, as netif_set_mtu_ext() already does for MTU rollbacks.
If the rollback notification is rejected, emit a warning: the rollback
cannot be undone, and listening notifiers may still hold the rejected
length.

Some context:
This regression was found while analyzing the per-queue partial-resize
rollback report (Link below); that per-queue rollback is a separate
net-next fix.

Conditions to recreate the bug:
- a multi-queue device whose per-queue qdisc is pfifo_fast (netdevsim
  with four queues works) brought up, and a process subscribed to
  RTNLGRP_LINK.
- a fault-injection kernel with CONFIG_FAILSLAB, CONFIG_FAULT_INJECTION,
  CONFIG_FAULT_INJECTION_DEBUG_FS and
  CONFIG_FAULT_INJECTION_STACKTRACE_FILTER; arm failslab over
  pfifo_fast_change_tx_queue_len() with ignore-gfp-wait=0.
- change txqueuelen: the resize fails with -ENOMEM, the listener sees
  one NEWLINK carrying the rejected value, and the device falls back to
  the original value without a second NEWLINK.
- CAP_NET_ADMIN in the device's network namespace (unshare -Urn).

Fixes: 7effaf06c3cd ("net: rollback orig value on failure of dev_qdisc_change_tx_queue_len")
Reported-by: Adriano Cordova <adrianox@gmail.com>
Link: https://lore.kernel.org/netdev/20260928142233.1131459-1-adrianox@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
Changes in v3:
- Check the return of the rollback notification and emit a warning on
  failure.
- State in the commit log that both rollback paths re-notify.
- Considered comments from Sashiko nipa:
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/CORE-ATNO.v2.r0.20261209023921-1%40mojatatu.com

 net/core/dev.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index c39a588d9c0a..14b792c7906e 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10211,7 +10211,7 @@ EXPORT_SYMBOL(netif_set_mtu);
 int netif_change_tx_queue_len(struct net_device *dev, unsigned long new_len)
 {
 	unsigned int orig_len = dev->tx_queue_len;
-	int res;
+	int err, res;
 
 	if (new_len > S16_MAX)
 		return -ERANGE;
@@ -10232,6 +10232,11 @@ int netif_change_tx_queue_len(struct net_device *dev, unsigned long new_len)
 err_rollback:
 	netdev_err(dev, "refused to change device tx_queue_len\n");
 	WRITE_ONCE(dev->tx_queue_len, orig_len);
+	err = notifier_to_errno(call_netdevice_notifiers(NETDEV_CHANGE_TX_QUEUE_LEN,
+							 dev));
+	if (err)
+		netdev_warn(dev, "tx_queue_len rollback notification failed: %d\n",
+			    err);
 	return res;
 }
 
-- 
2.43.0

