Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211097;
	b=Spsp7XFot1LJIG1WcjiimOXzkwqPXqh4XZuJFexK6xG5j4VobNBACXGig29oeThihmx+
	 eSpKmb4cnfqe1awaxiHYOCQnncjxvMfNg0bzGTwy5d5k+ddtVxHBl8B89iWhNotcyL4I3
	 GgjGcnIDFJv5/Xya03SOtfGODnf9Sn+2TLi7hy+RABoQjLot3KV12PXJ/DLLIfQX2yeLl
	 k1UfqAgQqRho5NwJyoPB6+UAJNy2yfQwil4t1w2FANzAkeanzKc4jxd7qQIEhb9ioUyWD
	 iObhsLbJ7G27gBjiQtF4ndApP6fV2njO8LPMEJUg+YWjlAy/wi39jPUqgK8Wous5RQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5ZgN+IB9ZjUqCyGpL7fHujTV7iYkYHMRF09/Ih1FOS8=;
	b=Or2ZDac0hdA4KJeAjTB6SgNeRQ9yGdda58Pjilh8xegRYjrWJIojRr0j9f9OKGM5i2CZ
	 e39ZeAczk+/LKKBk6+VHCqdZMutT8YeLPxOOXgg5wbJ0EGE5jdo3Hw02QVU2L7uy+QWJZ
	 6ycLLi8WqrIPnnhWDVlXLV43+/Mt+KXudAp9uTloLrtO/0pTqgONRLatiGv35viWYCNlf
	 FWDcmqlDkxz8ZFRfY0xRBTQp9LClurGRdtfh6e+FHrdZ4kio1OEi7h33GwRT0lbMbv6Cv
	 iNJQU1EF0oIM0h+iFPaFdTwbKaxDZ+zinU9QpzMkX/YGWyH1mHq58OAh8gRvOvXGmEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V0+Y52v+;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34636606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 01:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34636606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V0+Y52v+
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso1795987a12.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 17:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211096; x=1797815896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ZgN+IB9ZjUqCyGpL7fHujTV7iYkYHMRF09/Ih1FOS8=;
        b=V0+Y52v+5TxQdPwv4kMYB2W3tDrwhoF/89WwB+edzA//ZXffyeopu1yoNtJVXQoeaB
         5DNrwnVvbEv5nibHPDZTvntUNqg2rPL9AlKZ87dWZ3ZDDxdIqEV6oVkhPrW7sj9ZcvPp
         crWBeTgLPSlqvGN8NV2owZCNHwk5PZ3byNJiJqxPOtvX2+f81ns/8cqw6ZvKXkFAwjBq
         LTqJbnERZBkNsQ23TdtCNx8t8zXyKG7w9Y4+oryb+pHj4Cm6f749VNLht7q8uT5+s926
         4jQ3yG2ZXgrEqbBnLn4wYlJ19TJo1sybf1693pxXXNeRqKS+IkyiWJK/1uOvyQnZSnoL
         yIkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211096; x=1797815896;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ZgN+IB9ZjUqCyGpL7fHujTV7iYkYHMRF09/Ih1FOS8=;
        b=ttmmDSVApBV1I7s1UnS733R1M8ggfRopZwoPPmvBSZt0dbgrFysrmHOtWUiI60cJdy
         wxEBRit8Ev30x8q8obmC2Tv6JswuK7W8Kuh/TmpOOEvqHbO6RHK7RSXXtex1MVXpUEux
         vqM+WU6s0YQ0+C2dOiR19m94tR3L5r8cYY1h0wDWrNt7V47JfjWwZen1hMiZOaCwpPzG
         VD6xU/mgA9yA7fZqkobun1+bI6tz/UBIa+VPOxoKyu8G/LH3IPuoYS4C9mEqBuRk8mHb
         tt3JPKouM7IBcxJx0nbjcz5J4urVN9ew74GNVJebHaCQ47TyA5gXpwUfQzDyWF3NH/uP
         Pq+A==
X-Forwarded-Encrypted: i=1; AL+hErEgwS27q1R569vJFodsKsFmGd1u6SwWlbWe/Qs4fgJxMJg+/UjD6P+Y5AtOq43etxtVJZ9uw1s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xqse46UjZ7lBTI4jVxCGL0/etHaCH+FQoHTDm5rDfS9bEDuw3
	DDg6ktj0TzV8tdGkNV3MORAVRBcykWd0ioQ/8N099roa7NSYcuKg771p
X-Gm-Gg: AZFdTZeZ4rXhWuzD5AhGG7Nl7Ir2FhqRdvwFuxrGPKTL1WTVoYrCbMD2krz/fUuanV9
	7LHHkTrbVRYfp1XQf7BR1lSi/4xVRWMlDXiTta9YGxmryrBfcEG6a9iTi7qcmKVQU22c7ggKad/
	P+wMagFNV0Gp6Vc6EqBfq+2179MeTh3X2moxTazg+uTt7CjTmhGDmowBxpWrLjPohv/XtZYky+q
	bQcXv1aS3aOo5XFHibrd2jTy7qRsFAYlrVv9UfYJkVnaqz5btrz3+9pzyK16nJrB+x63auOqBcZ
	lnedPrPMMZEKv+X5c60NdpKBuKC4dHd21M3gkc3qg75xy2O3bDuzThv3yeZk1bP21fDstcH1lxi
	hhRtVyuDQUOj/LR/FEs5hiQzwpiOkWUUkSS+Ass6xKXuhwyH5zotY06jVKSYt24KH9PemESMPx8
	sveH6d7no6UA4ZfE8h+eBhcTIjiv4fMu1KUwuiQ7gF4mD3IfaK9nU4ruwyPjiKL2DZegvEJKBtq
	wM0PHTrDnOJdqqLWxl5IyF450iU2vDE//qa+Bk7XUgug9tjHfNyThsPhbd17MlNbCpev/Mh0Sqs
	NHBOtKXjpSPxSou2KVjYr4+oJwevwf4ahcjI3ai1AA==
X-Received: by 2002:a05:6a21:4ea1:b0:41e:8ab5:9ae8 with SMTP id adf61e73a8af0-42341e11e42mr3924286637.57.1797211096225;
        Sun, 13 Dec 2026 17:18:16 -0800 (PST)
Received: from iris.. ([115.204.250.13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbf116bsm1851034a12.23.2026.12.13.17.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:18:15 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol.vincent@wanadoo.fr>
Cc: linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH can] can: slcan: use spin_lock_bh() in slcan_transmit_cmd()
Date: Mon, 14 Dec 2026 09:18:07 +0800
Message-Id: <20261214011807.1295292-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

slcan_netdev_xmit() takes sl->lock in NET_TX_SOFTIRQ context, so
process-context callers (slcan_transmit() and slcan_close()) use
spin_lock_bh(&sl->lock).

slcan_transmit_cmd() is called in process context from slcan_netdev_open()
and slcan_netdev_close(), before netif_stop_queue(), but uses plain
spin_lock(&sl->lock). If NET_TX_SOFTIRQ interrupts slcan_transmit_cmd() on
the same CPU and runs slcan_netdev_xmit(), it deadlocks on sl->lock:

  WARNING: possible irq lock inversion dependency detected
  ksoftirqd/0/14 just changed the state of lock:
  (_xmit_NONE#2){+.-.}-{3:3}, at: sch_direct_xmit+0x11a/0x2d0
  but this lock took another, SOFTIRQ-unsafe lock in the past:
   (&sl->lock){+.+.}-{3:3}

  Possible interrupt unsafe locking scenario:
        CPU0                    CPU1
        ----                    ----
   lock(&sl->lock);
                                local_irq_disable();
                                lock(_xmit_NONE#2);
                                lock(&sl->lock);
   <Interrupt>
     lock(_xmit_NONE#2);
   *** DEADLOCK ***

  -> (&sl->lock){+.+.}-{3:3} {
     SOFTIRQ-ON-W at:
       _raw_spin_lock+0x2b/0x40
       slcan_transmit_cmd+0x2e/0x1c0
       slcan_netdev_open+0xa2/0x1d0

Use spin_lock_bh()/spin_unlock_bh() in slcan_transmit_cmd() to match the
other process-context callers.

Fixes: 52f9ac85b876 ("can: slcan: allow to send commands to the adapter")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
--- a/drivers/net/can/slcan/slcan-core.c
+++ b/drivers/net/can/slcan/slcan-core.c
@@ -641,9 +641,9 @@
 {
 	int ret, actual, n;
 
-	spin_lock(&sl->lock);
+	spin_lock_bh(&sl->lock);
 	if (!sl->tty) {
-		spin_unlock(&sl->lock);
+		spin_unlock_bh(&sl->lock);
 		return -ENODEV;
 	}
 
@@ -653,7 +653,7 @@
 	sl->xleft = n - actual;
 	sl->xhead = sl->xbuff + actual;
 	set_bit(SLF_XCMD, &sl->flags);
-	spin_unlock(&sl->lock);
+	spin_unlock_bh(&sl->lock);
 	ret = wait_event_interruptible_timeout(sl->xcmd_wait,
 					       !test_bit(SLF_XCMD, &sl->flags),
 					       HZ);
