Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.162.73.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648591;
	b=gGIfm4yo40wU1FaJSMsCv/pm0R+3wB5pV6NALngHUwx+AYvzoRu1GQ18ut5TjxtGThCQ
	 1HWqwibRHDGZQj5VtFf3o2T7j9mGt3GfTtqA57ZgjXGOxlxprk6g4u6PWwBHx/LGWTwwK
	 l2qwcYn9lcd5Fvalg1xyseGPKFR/MSCB1+20ExjhI98BfAancJJ8+4VmSZbQNwE+JnT3o
	 tP9O7qMtO2MDyy6r9Pf0PSUd028veqizBY8N08M2VrwDJiKxUzthjsai10hsWZYcePbDn
	 +BtKOV6XrTHh/S+bbAUifSk5Rz+u53RYah9bjjf3XlfE2D65fu8FIDdhk0z/fCKdJcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648591;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=s1g9nCJlvAbwOLESHrUDIZrRbCtm7ny77+k/5si/l8s=;
	b=oiRpBw4HYdAKd2N9KA7G6l3tiQ4odizyTJS8ABa9KT7X/u7skf5HF3pikeAN19BG5bxe
	 TSke/4AACd93ZxPm5cVwWRt3P98R7qOoOdVJSgkPQOsVbq4CeSlllOw+jjznwb8bI19wJ
	 Au6kCkwJPt4X36mfOcyVv3xNSjicIhCCub4q2OpBrQFkP9pHvxka69IkmxIwMGT9Q6piF
	 6kmwQ3HEaPz7p2fMI5DpNfdwUU5Lr+6ropN/MKKzQPivu/rkOw+2lMw2cU3PNM53t9RM+
	 GdRAVw6mZyQdrazc+OOP6+8S9sqPa0/x1veKH7zoAn5C2LtgAufAFnr/FNIzLEhiQNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=jOGyhK8H;
	arc=none smtp.remote-ip=35.162.73.231
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.162.73.231])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D34606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 16:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52D34606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=jOGyhK8H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798648591; x=1830184591;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=s1g9nCJlvAbwOLESHrUDIZrRbCtm7ny77+k/5si/l8s=;
  b=jOGyhK8HN3vCdHk6TxKFnBE9FKxPAXc/z7+wbd1vOTXQfRaaSRACa/i2
   TXmlzrt48B/RjLxDGD+/R7Sqn0Qe/TGE0YTH6ikAx6pAP7xUayB6wX89m
   nJ3BufkQp6jMf/c5bIkugnOcu5ojPaywrlaGLZ3VcHdMzb7swn6F5dr2X
   ZMrPZb+CN4YBWo6gimtMn9/m8AXpgGLz/E9i6vLwjgOvrrZOop8IYfxEo
   waU+RI7/5d74+cnYkAbYzPiA5STLvxbgT3Ym2gK43WGAyWdAYJ3HaDp2g
   j48ODv0zq7mInXDWfo1tHGbXCs7RXRqRNaNmW8KAHcLAKvLNUHm6+sJuM
   A==;
X-CSE-ConnectionGUID: Y4Ud/HptRsCkEuVk5Ad8Og==
X-CSE-MsgGUID: n3BToLoITBu++jkAubmh8w==
X-IronPort-AV: E=Sophos;i="6.29,136,1794873600"; 
   d="scan'208";a="38318396"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 16:36:30 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:14092]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.5.24:2525] with esmtp (Farcaster)
 id fb15fa27-e1bb-4d0e-92de-7843aa50e2b9; Wed, 30 Dec 2026 16:36:30 +0000 (UTC)
X-Farcaster-Flow-ID: fb15fa27-e1bb-4d0e-92de-7843aa50e2b9
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 16:36:30 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 16:36:30 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Hyunwoo Kim <imv4bel@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.1.y 2/2] tcp: fix request_sock use-after-free during Fast Open accept()
Date: Wed, 30 Dec 2026 16:36:24 +0000
Message-ID: <20261230163612.218173-3-mkbund@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230163612.218173-1-mkbund@amazon.com>
References: <20261230163612.218173-1-mkbund@amazon.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Hyunwoo Kim <imv4bel@gmail.com>

[ Upstream commit 62754aad50d0b30938bd8ce30b43474ce502a2af ]

Commit e3d95ad7da4f ("inet: avoid fastopen lock for regular accept()")
made inet_csk_accept() check tfo_listener before taking fastopenq.lock
to avoid taking the lock for connections that did not use Fast Open.

reqsk_fastopen_remove() clears tfo_listener while holding fastopenq.lock,
then reads req->sk. If inet_csk_accept() concurrently observes
tfo_listener after it has been cleared, it skips fastopenq.lock and
drops the last reference to the request_sock. This can free the
request_sock while reqsk_fastopen_remove() is still using it.

If the freed memory is reused for a new request_sock with req->sk ==
NULL, the reset path in reqsk_fastopen_remove() can append the new
request_sock to the original listener's list of requests that caused an
RST. After the new request_sock is freed, the next append writes through
the stale rskq_rst_tail into freed memory.

KASAN reported the following use-after-free when writing
fastopenq->rskq_rst_tail->dl_next = req:

  BUG: KASAN: slab-use-after-free in reqsk_fastopen_remove+0x142/0x210
  Write of size 8 at addr ffff888108230688 by task swapper/5/0
  ...
  Call Trace:
   <IRQ>
   ...
   reqsk_fastopen_remove+0x142/0x210
   tcp_check_req+0x96f/0xdd0
   ...
   tcp_rcv_state_process+0x19c/0x26b0
   ...
   tcp_v4_do_rcv+0x16e/0x490
   tcp_v4_rcv+0x14a0/0x1af0
   ...
   ip_protocol_deliver_rcu+0x39/0x1e0
   ip_local_deliver_finish+0x124/0x1e0
   ip_local_deliver+0xfb/0x1e0
   ...
   </IRQ>

To widen the race windows, mdelay(5) was added after newsk = req->sk,
mdelay(20) after the if (req) reqsk_put(req) block, and mdelay(100)
after tcp_rsk(req)->tfo_listener = false. The KASAN report above was
reproduced with this kernel.

For the lockless check, use tcp_sk(newsk)->syn_fastopen_child instead of
tfo_listener, which reqsk_fastopen_remove() clears.

syn_fastopen_child is a field of the Fast Open child TCP socket
referenced by newsk, not of the request_sock. It is set before the child
socket is added to the accept queue. The paths that call
reqsk_fastopen_remove() in response to a remote ACK or RST do not clear
this field.

inet_csk_accept() uses this field to take fastopenq.lock only for Fast
Open child sockets and rechecks tfo_listener while holding the lock.
Connections that did not use Fast Open continue to avoid the lock.

Fixes: e3d95ad7da4f ("inet: avoid fastopen lock for regular accept()")
Cc: stable@vger.kernel.org
Signed-off-by: Hyunwoo Kim <imv4bel@gmail.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/avQKA_YTAThtbsYU@v4bel
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
---
 net/ipv4/inet_connection_sock.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
index f236e5d2251d..8ec9bba00614 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -693,7 +693,7 @@ struct sock *inet_csk_accept(struct sock *sk, int flags, int *err, bool kern)
 	newsk = req->sk;
 
 	if (sk->sk_protocol == IPPROTO_TCP &&
-	    tcp_rsk(req)->tfo_listener) {
+	    tcp_sk(newsk)->syn_fastopen_child) {
 		spin_lock_bh(&queue->fastopenq.lock);
 		if (tcp_rsk(req)->tfo_listener) {
 			/* We are still waiting for the final ACK from 3WHS
-- 
2.39.5

