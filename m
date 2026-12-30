Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.83.148.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648556;
	b=4jhvcPqae7eT4XzVeiPQ+exTZSdlmcSGrvxxIgt6ywmTAAh06DOWzVLxiFjXoRNP48a1
	 0ipHzh3PC+TBlQFzan0vgkUirG3buKVDX5lykYlqHk+ggOmKuY6sHa45vtitO6kazLHbl
	 mMqfIaruiQJRM1jNKELxukX/gi7uthiMnxVp+IEQZrIJAXwuDln5vxYt4NQ7prbgu4Hma
	 hpzHYYn2qeab3Yd4/rNa9dPPg5/8OW3q/mLfWT1GDzew+qFoxpmVZvX2z0RSU5a8NujaL
	 iaKHySksd019iWzCIAQGJMzs0umi/Jfmf9kxilypeJFnPc1yfKBvuEUxOYHXIt25MOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648556;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=m1YNXD+JZLCnXsu1lEUNi3i/MEUuZt7MqudATHWv654=;
	b=fvhsSOErZ9V8tRCemRqxjRso9xUSfdJcXtt0DQGVpBji+g1ufN5l9bMCUnbY2lNvsjGh
	 YiSvkUyZNySm3+j8K8I+rMyzmgF/hl17FzDnDbC4aSwyLPjlqhbItF58GJCRoKr9P+LTq
	 4ZdI4KgnSnCLL6RtgJKvH5+J2pS3iDSd0fVu0+lba19Q/YKLWSSjFnLxS13AIRqIanrjX
	 0mJIrfbf9OrpJQOTuqnqY+1qfVj+j02bVYNxw7V64hwbEN79GdCIzw/5yMwHx/Qhu2T5D
	 VRTk8d/aof+4GXPXPt/iRyW5p1/noFlQ3oFAPsdq5unwwaqG3leN5tjUIvDs6u+AxqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=M+1E6c9L;
	arc=none smtp.remote-ip=35.83.148.184
Received: from pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.83.148.184])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0EF3606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 16:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0EF3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=M+1E6c9L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798648555; x=1830184555;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=m1YNXD+JZLCnXsu1lEUNi3i/MEUuZt7MqudATHWv654=;
  b=M+1E6c9L/WZQtFJq8O3y8s60od62DDxqZ1VKl1EE5mrHRNDKKyckN7K9
   Z4uVl3jB7zU8VeQc9bA/n/g/4q7V7nT7iCFcin4WT3ejOX05lyJ9qVkeP
   /H9EQyyEI2bWNSGF0PkJfwmziwX6eXOphmDl9xUGhGODIYT46nmwFVQae
   BwHLz2top5KBpWOp324NdudZocgytljWOXD3PwwnpkQ+lau4F/LMKTe3B
   lti991GGFSH6MIWS0YaA+livddu/zE0LaUeG5WHEoEWoz5n1h1rkDRl3b
   3N28inQzxcEA4CRiLJoYvV56wZ54EF23S2m16EM7mTWzk3vX+0jHFkW26
   g==;
X-CSE-ConnectionGUID: gXsq9P8UTpOjxbiy1wYABQ==
X-CSE-MsgGUID: mGcT+bJJRj+nFDqamFASrQ==
X-IronPort-AV: E=Sophos;i="6.29,136,1794873600"; 
   d="scan'208";a="38236428"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 16:35:55 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:1893]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.31.200:2525] with esmtp (Farcaster)
 id 1af25ef8-5f24-4a74-92d2-f6b72757184c; Wed, 30 Dec 2026 16:35:55 +0000 (UTC)
X-Farcaster-Flow-ID: 1af25ef8-5f24-4a74-92d2-f6b72757184c
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 16:35:54 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 16:35:54 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Hyunwoo Kim <imv4bel@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.6.y 2/2] tcp: fix request_sock use-after-free during Fast Open accept()
Date: Wed, 30 Dec 2026 16:35:49 +0000
Message-ID: <20261230163426.644252-3-mkbund@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230163426.644252-1-mkbund@amazon.com>
References: <20261230163426.644252-1-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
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
index 6797c8bca54f..706dd2389e1d 100644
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

