Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900472;
	b=TLuqngKoAf7JWgpQchF9QKBGalEidzRPDl1+Mpg2Z98cwhZfxbDOKLmZCvWAmmvddhzr
	 GkuWcxQZRGglYikY873k0NFRndXE7MIb3NC0KcqUTzQiixkbw+I0xq8mGxn7HDDDeifHf
	 0PZ1anjTqSVsqI2j/D0ci//L5j5pCqhVkJGwUyqgqiRyDGghuEJrcyoympAEe0xYRLhfG
	 tCvs39vxO4t7TAgcs3iY78iE2NZpE5cdPxkbmP3cRSz1dAfRt774k1qXY0fc/We9sGEh6
	 /xzUeJgZAXIlCmTAleSPcuwHPN0DQvoLYshues96jrOrHzzyuo3/Em38eNw+sd5zWXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A2IHNGX6aLuy2ZnjChB9fIwnjj3DDCyZWsNBTwkohdY=;
	b=sfuYamopgSOSUic5t3Pkhc/kN2p6Q2/fzzFewsr1OXwuIwtKmN9vHEKlKfQSXoDyiCzT
	 2xrmtR5S2+UQk5nw4O0S853C7GNcRRyJ4d8j7Mo0JdRsmPsXk7jyLlP2duyhVoJQq8As+
	 aDEbAarUjZzXHiM976KWsExZjgZkZnh0dIE3geklUFMUVwCehT1U05V7R9OAq9t1NoCrF
	 +HAVRRgrV01rGMEpOhJ3xDzkTcp6u23M2DMasE6ZpP4XBXSz5Y4UYebwCrRPNdHmNLawI
	 +ik2b1e2GxzYFvrqWrS2skOom5wmUy2vrED7wEoE/zCoIjITIV9JRzbswMswAsKa+vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=vzaAOnKF;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00859606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 00:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00859606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=vzaAOnKF
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-92485961ff3so1862686d6.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797900470; x=1798505270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A2IHNGX6aLuy2ZnjChB9fIwnjj3DDCyZWsNBTwkohdY=;
        b=vzaAOnKFHEuIkmHtu06Sli6AavJCfkrINHh3xkNvOAvfCOXu+AhxWfwmdkQ3GQw773
         MImm9Z0F0tk0AJJbiPGCSSrfAYjYBovPtVkL6JtJDt17mMftLqpvJtBFMdBgCTIynR8Y
         +4pOdySRh9cA7O53ZMA6wKx3f5+HZu7C9DBNY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797900470; x=1798505270;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A2IHNGX6aLuy2ZnjChB9fIwnjj3DDCyZWsNBTwkohdY=;
        b=MoIyo5jBu5hmXcEc2dMQ4LoiI50upU4ETyblulMVB8bC6BUYat3j5FGVtiG108Isda
         ojsBa0QgnOvpLviiFkUAWvomKuvIACGTHuCwZpuoCufNYP+/uH3oFgqwqZwmxu5hJF6g
         pVTIBb6WXW5tk7+GPk947VdN/YPv2f8MUUWiYJqfYaPeHEpVY/RvSRPDRq4/gNjU4pnR
         YmnZzgSPhQ+vJd8tLOpRDrlKiHYos0pv/5VHWa9uSi3HPRqD+RAH2oynuUvbTwQpo6kN
         cmF0EKwa4vt378Uvei2a7ygM3JhuLMVUFD/AzYt8MRUjKVHyFF+1bOLxuLQ7G4VRBodM
         bGAg==
X-Forwarded-Encrypted: i=1; AL+hErF5EKYt8wVXAXhtqWdbaXl2LnZIVeb0oqLCKzn/nr/mlBLLXTRjXOatW8kxQ8LpsSPI0V89Uq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3maga0XpOUYcR2ofQhf9TAh/0tU8iZKlz3SHztzFl8GXKEPgX
	beieU27zqG3+PC6R0BmjuTwprNigvJIwDy4QThA+IZvN96ExAt+vn1X0+ltUaGMUGnGGmECl5QI
	ZB5TTlQ==
X-Gm-Gg: AZFdTZe0HqQrOcsMdou1Bu1LDQmYf6dmZ/eFli1L1y6MenQbIeqHs70bYZahN2BuzI8
	/1SxgoCnlWjF603BMBj0xEyEAFyPfLLacz/xHr6cG/pBecAINYNIxFBEazb4rzxScGrD3kvCzPg
	g+u7MlfJVpnAlcEp7iHny6dn0L1pTPqXS1WGBp4zojoOOAZmfUPGtr29+/pyUXe+K+JKtKk7Zfw
	DmJGdKnf2IhDf6IGfmdJG7z3+5bUOmcTXZIRm/RCGxotG/p8z7m1LkytCi1hohi8RBiNHmCqved
	XDvpQumk9v0cmrxink5F1QfCzaODduGVLqdU504kSI1BKoyeeR4WpHhouVZgcqPWhAJTMDzjyty
	HzM9QLh64iGKwSnBYxWYEeqFwpGMYmAz+jdc78R3CivyH3D12AbC39wWsTA02N6K2jnk8DWuzD3
	TyyfMwt8JEkGfzIN4WyNVCYLaDqtvdPfyd/xy4H+HYPl38t0abOcmfUwSvg31BVCvp0hxXf/kf7
	4quV8+908X2JyAM0bq6te8AN/yoY4Vxz6eK6cZdOM7AZXc9RydK9hOb0fwyTqu+nW0ochBV4+R5
	IkZgpN+YJsvU/WLCwXWXIk5JrcB0vL5uKqYaRUzz86k4OYHPHqemJWUGtI85BNUiOrg9pKVLdC1
	b9PSjmZsPBEP7Sg9ysVhQqKBAAk1yNf+qxZgGN5oDcRMg9WH52NLv/DlRW6DQ1kihiNHvd/aZia
	G3o0h0OKt3kooa7IfsUSQvgw==
X-Received: by 2002:a05:6214:3215:b0:924:6951:1013 with SMTP id 6a1803df08f44-9249fc8309bmr11593656d6.26.1797900469761;
        Mon, 21 Dec 2026 16:47:49 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2ff30sm65590556d6.31.2026.12.21.16.47.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:47:48 -0800 (PST)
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
Subject: [PATCH net v4] net: re-notify tx_queue_len when a qdisc resize is rolled back
Date: Mon, 21 Dec 2026 19:47:16 -0500
Message-ID: <CORE-ATNO.v4.r0.20261221191004-1@mojatatu.com>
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
Re-fire NETDEV_CHANGE_TX_QUEUE_LEN on the qdisc-resize rollback path after
restoring the original length, as netif_set_mtu_ext() already does for MTU
rollbacks. Unlike the MTU path, NETDEV_CHANGE_TX_QUEUE_LEN has no
pre-change veto, so a rejection can arrive after listeners have been told
the new length. If the rollback notification is rejected, emit a warning:
the rollback cannot be undone, and listening notifiers may still hold the
rejected length.

A notification rejected by a listener only restores dev->tx_queue_len and
does not notify again. No tap ring has moved at that point -- the ring
resizes are all-or-nothing -- and a second notification would repeat the
allocation under the same memory pressure that caused the rejection, and
on success wake subqueues marked with IFF_BACKPRESSURE. The rtnetlink
NEWLINK broadcast of the rejected length on that path is pre-existing and
is left as it is.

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
Suggested-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
Changes in v4:
- Do not re-notify NETDEV_CHANGE_TX_QUEUE_LEN when the first notification
  was rejected: gate the rollback notification with a notified flag so only
  the qdisc-resize failure path re-notifies and warns (the notifier-rejection
  path restores dev->tx_queue_len without a second notification, matching the
  behavior before this patch).
- Drop the errno from the rollback notification warning: the only listeners
  that can fail return NOTIFY_BAD, so notifier_to_errno() always yields -1
  and printing it looked like the underlying error (Sashiko nipa Low:
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/CORE-ATNO.v3.r0.20261217093255-1%40mojatatu.com).
- Considered comments from Paolo Abeni:
  https://lore.kernel.org/netdev/ba35ff52-1fb5-472c-99ca-d91f2e029a49@redhat.com/
- Considered comments from Sashiko gemini:
  https://sashiko.dev/#/patchset/CORE-ATNO.v3.r0.20261217093255-1%40mojatatu.com
 net/core/dev.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index fc8b79d604ce..a5270477aba1 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10215,7 +10215,8 @@ EXPORT_SYMBOL(netif_set_mtu);
 int netif_change_tx_queue_len(struct net_device *dev, unsigned long new_len)
 {
 	unsigned int orig_len = dev->tx_queue_len;
-	int res;
+	bool notified = false;
+	int err, res;
 
 	if (new_len > S16_MAX)
 		return -ERANGE;
@@ -10226,6 +10227,7 @@ int netif_change_tx_queue_len(struct net_device *dev, unsigned long new_len)
 		res = notifier_to_errno(res);
 		if (res)
 			goto err_rollback;
+		notified = true;
 		res = dev_qdisc_change_tx_queue_len(dev);
 		if (res)
 			goto err_rollback;
@@ -10236,6 +10238,12 @@ int netif_change_tx_queue_len(struct net_device *dev, unsigned long new_len)
 err_rollback:
 	netdev_err(dev, "refused to change device tx_queue_len\n");
 	WRITE_ONCE(dev->tx_queue_len, orig_len);
+	if (!notified)
+		return res;
+	err = call_netdevice_notifiers(NETDEV_CHANGE_TX_QUEUE_LEN, dev);
+	err = notifier_to_errno(err);
+	if (err)
+		netdev_warn(dev, "tx_queue_len rollback notification failed\n");
 	return res;
 }
 
-- 
2.43.0

