Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.68.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648550;
	b=p6CoT6b84YLhWpwKn9NwrDtNJmv+Qd0/F1cJH/OpNDrrpOo7nN8mPEEmXriJE4NodBIk
	 Jc2JrgYJr2GlgVYTmyPkRdqxZ3XM0Z0lXC9mIgWhAwSEV29y8Ba+15qt8AF7SRHi7LGk1
	 jXOnoY3kvoe1sWSiT/EOKGfla1AANNi+Sr8IMCsQ7G+v7xrAPF+9VRfEOk+anvwfacPJb
	 AX8GMpgWxrVU4M3EfAB9EmpQIKKKIoSXIEfRHC4aXwvU5Em2KbVLDT5qljyZxEUDKyC8d
	 KNQtMI+WOpTwIYGLzA22PEmXAD8rMNGZ8HEkZB9BCipHj0ArHz3owA/O749UNPLDojQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648550;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=OyYw4oOAgo+mO7FJoJEWadVj5LnJ/Egc4ODbNpyWNAw=;
	b=kmsdtEbDlrjE6lW4f6opGMl1CIvtUNrWLzvvb6zZCzf0zr4TKBw6OJWNwTmwKhunQXfV
	 4n43qaercSY0ql/GeM6UH3YGxQpS3rFRCSYJ9lnXcFpGlW4nGo2H8Z4tyVIdgxbKMtphG
	 lyI8Etxn9xy8diaf1Said6FlqLCA1MySEJ3CNBjzkJCAwoW9kSjm8k2Gm5K52TPTcCSLz
	 165Lui3WxZJOydIb/TCFedPF2VKslOHqjHo9YwestEP2cFCtTkGhv3BEYWPZPOWgEhzK6
	 1fUBiW1UHcAARtuTTrBruvrSaweoVd5w2nZT0Lw1xtpgRWW60akmOhLLbu6WrMSrhNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=S5+XXQ9y;
	arc=none smtp.remote-ip=44.246.68.102
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F5F0606A684
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 16:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F5F0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=S5+XXQ9y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798648550; x=1830184550;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=OyYw4oOAgo+mO7FJoJEWadVj5LnJ/Egc4ODbNpyWNAw=;
  b=S5+XXQ9yz02iSua/Q1kD9ucnnjekVl3DEj58iZ/qREEyXDj+2gMQ4Iq3
   VgezmAXAUgMymX/5/S5SQQHYIEZ3gU5K4+JNov2RjG+f2gAwAzpAilKPt
   WX48v3RQEFziqQVi8JR/3HyzkS4X35UYHZKhuGwJi1KQCMDf6Qu0cHZ3m
   UDI7pxv2cCD7L/lRAzyQvCgv5WzNuFKam1IDEJSR9OpLb3LtJG2EZaADi
   awz9um0PhSIpO7MOfREgfGKHj+5AwfDAjolfW8kNwPOArmLvenjihNrKn
   PWRZDeVTrKkojhO5asEN5F/Pw6QsWEa/P1z8sL51GK+DaXxT5/oH8V1zb
   A==;
X-CSE-ConnectionGUID: U+st4prSRaert7Dh3nVVzw==
X-CSE-MsgGUID: EYYgITc8S7C8bARxHAiNaQ==
X-IronPort-AV: E=Sophos;i="6.29,136,1794873600"; 
   d="scan'208";a="38362308"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 16:35:49 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:11780]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.33.24:2525] with esmtp (Farcaster)
 id 0dfe4875-abf5-4df8-8e09-f71f6e5a14f1; Wed, 30 Dec 2026 16:35:49 +0000 (UTC)
X-Farcaster-Flow-ID: 0dfe4875-abf5-4df8-8e09-f71f6e5a14f1
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 16:35:49 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 16:35:49 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Jeremy Harris <jgh@exim.org>, Eric Dumazet <edumazet@google.com>, "Neal
 Cardwell" <ncardwell@google.com>, Jakub Kicinski <kuba@kernel.org>, "Mark
 Bundschuh" <mkbund@amazon.com>
Subject: [PATCH 6.6.y 1/2] tcp: fastopen: note that a child socket was created
Date: Wed, 30 Dec 2026 16:35:43 +0000
Message-ID: <20261230163426.644252-2-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Jeremy Harris <jgh@exim.org>

[ Upstream commit bc2550b4e195754fbb24aac1f012d3dd9e3b4edc ]

tcp: fastopen: note that a child socket was created

This uses up the last bit in a field of tcp_sock.

Signed-off-by: Jeremy Harris <jgh@exim.org>
Reviewed-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Neal Cardwell <ncardwell@google.com>
Link: https://patch.msgid.link/20250423124334.4916-2-jgh@exim.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 62754aad50d0 ("tcp: fix request_sock use-after-free during Fast Open accept()")
[ d5fed5addb2b ("tcp: reorganize tcp_sock fast path variables") is not
  backported because it regroups every tcp_sock field into cacheline
  groups, so the bit takes one of the spare 'unused' bits after
  tlp_retrans. ]
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
---
 include/linux/tcp.h     | 3 ++-
 net/ipv4/tcp.c          | 1 +
 net/ipv4/tcp_fastopen.c | 1 +
 3 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/include/linux/tcp.h b/include/linux/tcp.h
index dc0aa1cce6c3..09d54a641ac3 100644
--- a/include/linux/tcp.h
+++ b/include/linux/tcp.h
@@ -260,7 +260,8 @@ struct tcp_sock {
 	u8	compressed_ack;
 	u8	dup_ack_counter:2,
 		tlp_retrans:1,	/* TLP is a retransmission */
-		unused:5;
+		syn_fastopen_child:1, /* created TFO passive child socket */
+		unused:4;
 	u32	chrono_start;	/* Start time in jiffies of a TCP chrono */
 	u32	chrono_stat[3];	/* Time in jiffies for chrono_stat stats */
 	u8	chrono_type:2,	/* current chronograph type */
diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 66722a76290c..69c0c6997943 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -3128,6 +3128,7 @@ int tcp_disconnect(struct sock *sk, int flags)
 	tp->rack.reo_wnd_persist = 0;
 	tp->rack.dsack_seen = 0;
 	tp->syn_data_acked = 0;
+	tp->syn_fastopen_child = 0;
 	tp->rx_opt.saw_tstamp = 0;
 	tp->rx_opt.dsack = 0;
 	tp->rx_opt.num_sacks = 0;
diff --git a/net/ipv4/tcp_fastopen.c b/net/ipv4/tcp_fastopen.c
index 5a5087c016f6..36431776658b 100644
--- a/net/ipv4/tcp_fastopen.c
+++ b/net/ipv4/tcp_fastopen.c
@@ -404,6 +404,7 @@ struct sock *tcp_try_fastopen(struct sock *sk, struct sk_buff *skb,
 				}
 				NET_INC_STATS(sock_net(sk),
 					      LINUX_MIB_TCPFASTOPENPASSIVE);
+				tcp_sk(child)->syn_fastopen_child = 1;
 				return child;
 			}
 			NET_INC_STATS(sock_net(sk),

base-commit: 92d8838b168bf8ed26c1ac4cc2704287f121cb75
-- 
2.39.5

