Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002683;
	b=NdgrQ1vO76ZSTAuBKKFO7Sl546vh1RD5Dpqh7Sj2WXAFdBrskuXU/JsClSix1izKr78H
	 TeZQjEZ4WrhlsHZNPkOetATKuIytKnuJtiTJZCknIvfV001qpKpwEdebWRK91ztRxvAdG
	 CdgEolZc4iW/MO+fp+z5EA+AsSi60PN2TlhUjbwu3CHMqWMSishLSzBEyrOyntyFkO+9l
	 LI04sqpumcKb2yirKgyhHlJ2V94E/3VH9dhBeIWgj2yPTq/1x+aNjvWKU6NXho3DkQz/q
	 tyen2qYuLQO0vxBe0OoBdHaVarSv8kKLS/MMnnLpFwvNf2ivW9ZwjeAMCT563cxu1jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002683;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=+HXSx9g0dT52R17NrKoese75B5r0VBIMeDwp1D+fuWY=;
	b=3UKvI3YOajHi3U+4qJDignUjMJkSFJFW4hj/XK3wgIAviEqf6AB99e+/nZv5wDEz/U4j
	 V2k0jBGE7igie3p4JSFgTDKquQPXQRq1fOYYM8LClBKf0M01Z3Dw2pulOr+05M4/20DKf
	 rSbuRifOQqOKte6fph1XN+4Duz4nfiJs7VxsH+IJtb6BhTgcnXyOneeRFsiVusmKymm0s
	 A+xrWYQp8+twVr049g57dSMBLXPDAJXUQSTj/BJfPunW7jOf4tbOMqdTOvwysjV0wrkuM
	 SPcyh1aHoiA0qQEbV8LG4TqANJuAEOWra5ERVNq3KKDbOwrqUdtrXyJP8o+KBOgpIzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=QriFM0cO;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E84606A31A;
	Fri, 11 Dec 2026 15:24:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E84606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=QriFM0cO
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709f257d6;
	Fri, 11 Dec 2026 23:24:38 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jakub Kicinski <kuba@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: fealnx: initialize the timers before requesting the interrupt
Date: Fri, 11 Dec 2026 23:24:33 +0800
Message-ID: <20261211152435.1719044-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa265b4cf1003a1kunm81554f7be3e53
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGEsaVk9NGkseGR5CSB1DQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=QriFM0cOxLXLcQjixH1/tNCTz2ZTgzNIl2sq7NcUMziUz+Cwv4sIXBsM81w6OiwjICXOcJwBHNwNnHjs4SsfqDviPnqEtf1/12nXF2d0Wj9D70ij2qU/ev2KOwaeCtpuXNT6HKvNPAcnqrr/BXMPw3uQ1vP5JQi0zcZmAvl/z5M=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=+HXSx9g0dT52R17NrKoese75B5r0VBIMeDwp1D+fuWY=;
	h=date:mime-version:subject:message-id:from;

netdev_open() installs the shared interrupt handler with request_irq()
and enables the chip interrupts (iowrite32(np->imrvalue, IMR)) long
before timer_setup(&np->reset_timer, ...) runs at the end of the
function.

The handler must be ready from the moment request_irq() returns: on a
shared line another device can raise an interrupt immediately.  If
intr_handler() then exhausts its work budget, it calls
add_timer(&np->reset_timer) on the zero-initialized timer.  With
CONFIG_DEBUG_OBJECTS_TIMERS the untracked timer triggers the ODEBUG
assert_init warning and is faked up with stub_timer; without it,
__mod_timer() silently drops the timer, so the "too much work" recovery
never restarts the queue.

Move both timer_setup() calls and reset_timer_armed = 0 before
request_irq().

Found by a static analysis of initialization order in network drivers.

Trace (v7.3, handler invoked in the getlinkstatus() window):

 ODEBUG: assert_init not available (active state 0) object type: timer_list
 WARNING: lib/debugobjects.c:629 at debug_print_object+0xd1/0x120
 Call Trace:
  <TASK>
  debug_object_assert_init
  __mod_timer
  intr_handler
  </TASK>

Fixes: 8f1482080104 ("eth: fealnx: bring back this old driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/ethernet/fealnx.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)
Tested on Linux v7.3 (KASAN+LOCKDEP+DEBUG_OBJECTS debug build) with a kick
module that calls the unmodified netdev_open() and invokes its registered
handler inside the getlinkstatus() window: before this change the log shows
ODEBUG assert_init + WARNING with intr_handler in the stack (3/3); after it
the same sequence arms and runs reset_timer() normally with no report.
Builds with zero new warnings (default and W=1); checkpatch --strict is clean.


diff --git a/drivers/net/ethernet/fealnx.c b/drivers/net/ethernet/fealnx.c
index bdc38aac5850..7efff6b5c9b6 100644
--- a/drivers/net/ethernet/fealnx.c
+++ b/drivers/net/ethernet/fealnx.c
@@ -824,6 +824,10 @@ static int netdev_open(struct net_device *dev)
 
 	iowrite32(0x00000001, ioaddr + BCR);	/* Reset */
 
+	timer_setup(&np->timer, netdev_timer, 0);
+	timer_setup(&np->reset_timer, reset_timer, 0);
+	np->reset_timer_armed = 0;
+
 	rc = request_irq(irq, intr_handler, IRQF_SHARED, dev->name, dev);
 	if (rc)
 		return -EAGAIN;
@@ -901,14 +905,11 @@ static int netdev_open(struct net_device *dev)
 		printk(KERN_DEBUG "%s: Done netdev_open().\n", dev->name);
 
 	/* Set the timer to check for link beat. */
-	timer_setup(&np->timer, netdev_timer, 0);
 	np->timer.expires = RUN_AT(3 * HZ);
 
 	/* timer handler */
 	add_timer(&np->timer);
 
-	timer_setup(&np->reset_timer, reset_timer, 0);
-	np->reset_timer_armed = 0;
 	return rc;
 }
 
-- 
2.43.0

