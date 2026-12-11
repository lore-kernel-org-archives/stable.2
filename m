Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002709;
	b=gS5L2LrGxOtC6SrpBwNuKCaFm5wF1amHgFCN8wz1LzE4vK+Z+KhNQmgdkhTOvEqOw12l
	 A8nSG+pV6fEKBZWbn0xJ2kBh90VKAnzDI5AEBHNPbzJ+u+pAPkp02vAts+4Ini2JmSHmR
	 5UYidawEwKo931MUlT1iJ3iGHDWzYNJvuREHoKQFvjJ5C3935NMFbC7qOu1j11JfBmS/u
	 S0MVLSlQM527LMwc3oAPNF8HUc9aG+18K5HvUcXop0KtIE0V0EZVZPWQAVMRPMKHAefOV
	 7SWsqaQ53vIp3GSR2/webaf1LBGlEZC5XrvWU6saaxKYtA7MWzFr3fFnBn0T7Pa581A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002709;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=XG+6WQO73zkPwEok96z+YgBO167j14A5phAy5BZbJ8E=;
	b=nBLpLHrlQtbDnPC5jFB+f5O2Yqy05rb9KN6ah4rqoeO3x9lqydsGXPhUWiIGSqsgYCau
	 e2C346m3h/s1yoYLAfCR/MN87vsQp1pbxQjTy1CKh/zmAgiYh8SGXGshetKC1HUaaPQ38
	 o6SsOWPFLCOXJ9dSNBdyXyUpkGAvKPlOItUMGGTw+bOrFHr/G0Sode9bvVJiPE491UexN
	 n2Y8EMEbrFHJ3YBVXV3+e2ti0Z2e66UvewaabRGzx5sAh+N2J5ygPTtJTqmWytyG0gFTH
	 ra2lVdGJii5a7C4olScpwhWLQJNvHINcET07bHaBkUI4DWU3jZgAStHrQFaR5tkbT+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=cfjh6I9W;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189AA606A31A;
	Fri, 11 Dec 2026 15:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 189AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=cfjh6I9W
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709f272fd;
	Fri, 11 Dec 2026 23:25:04 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jakub Kicinski <kuba@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: 7990: initialize devlock before requesting the interrupt
Date: Fri, 11 Dec 2026 23:25:01 +0800
Message-ID: <20261211152502.1720141-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa265b534d503a1kunmdce070dbe3eb4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGkpKVkxKTUhNGR5CTklLGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=cfjh6I9W/qWi8It+xW7NcmLlcA4k5i/5SXG1+2knzrpYI9orDABYGanYx7oQqwTUk8PuAW2HzizCJM6IZicWzRCwe9HdJ8103cmzgvDtqK8Zx3Oy3oQH+mVOHYmAShMTxmb9os5JrZ2Kij/MBBMqdHYa5sQSyIFVkqCuhMw0n10=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=XG+6WQO73zkPwEok96z+YgBO167j14A5phAy5BZbJ8E=;
	h=date:mime-version:subject:message-id:from;

lance_open() registers lance_interrupt() as a shared interrupt handler
and only then initializes lp->devlock, while lance_interrupt() locks
lp->devlock as its very first action.

A shared interrupt line can deliver an interrupt as soon as
request_irq() returns.  lockdep then reports "trying to register
non-static key" for the zero-initialized lock (DEBUG_SPINLOCK reports
bad magic when lockdep is not enabled); on a production kernel the
zeroed lock is silently used and can be re-initialized by
spin_lock_init() while the handler holds it.

Move spin_lock_init(&lp->devlock) before request_irq().

Found by a static analysis of initialization order in network drivers.

Trace (v7.3, handler invoked after request_irq() returned):

 INFO: trying to register non-static key.
 The code is fine but needs lockdep annotation, or maybe
 you didn't initialize this object before use?
 Call Trace:
  <TASK>
  register_lock_class
  __lock_acquire
  lock_acquire
  _raw_spin_lock
  lance_interrupt
  </TASK>

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/ethernet/amd/7990.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
Tested on Linux v7.3 (KASAN+LOCKDEP+DEBUG_SPINLOCK debug build) with a kick
module that calls the unmodified lance_open() on a synthetic net_device and
invokes the registered interrupt handler after request_irq() returned: before
this change lockdep reports "trying to register non-static key" with
lance_interrupt in the stack (3/3); after it the same handler call is clean.
Builds with no new warnings vs the unpatched build; checkpatch is clean.


diff --git a/drivers/net/ethernet/amd/7990.c b/drivers/net/ethernet/amd/7990.c
index 27792a52b6cf..902e53274334 100644
--- a/drivers/net/ethernet/amd/7990.c
+++ b/drivers/net/ethernet/amd/7990.c
@@ -499,12 +499,13 @@ int lance_open(struct net_device *dev)
 	struct lance_private *lp = netdev_priv(dev);
 	int res;
 
+	spin_lock_init(&lp->devlock);
+
 	/* Install the Interrupt handler. Or we could shunt this out to specific drivers? */
 	if (request_irq(lp->irq, lance_interrupt, IRQF_SHARED, lp->name, dev))
 		return -EAGAIN;
 
 	res = lance_reset(dev);
-	spin_lock_init(&lp->devlock);
 	netif_start_queue(dev);
 
 	return res;
-- 
2.43.0

