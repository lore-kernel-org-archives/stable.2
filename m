Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.12.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648586;
	b=dtAlkBkBv1IL0q8ex+U46KgTgelRgaJz9DrdvAgdd5kFmfyeQ3qwURzcJJqrhTYhO3Iu
	 bAw+WqXqjFyAYMoybQKOqnTsb8thCoP4n/lRlXD2B8HtmY9RGVRcxjS2AbWLnF/AmAJw0
	 1oPbN6Rsh9xWUi4Fehgd9yeU7Z22beWjQU/LjGliSlSmmL4EQetmZzKnOb2sxNkNEooQE
	 V/ug7oC5f34P7FqoX1zlI8n9yyXx6jfhegpDS26I0LFbVJfa9gxI7DJGE9jMmJksgTk6Y
	 cCAWwerjn9JCHxOlzHf0skeOcaaFIB7CgyVOwLXp6/ZkDTgWjUKTzn6SP+iApJ2Vhvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648586;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=VnFsVzvjOKQJUqQVpXQXRuNHk2cH59wzBupvaFMYpgs=;
	b=qmMGNMiJK7Q9ndNXLxG+b/AGPviQFnd9DbGm00p2PqBoLPaA+HzV/n5jGteI3gdNkh5P
	 GGuiVMiFUBCiIshDqIhFqbC58DVxHcG2rVatRZBBEic6IUEqpTJtZ66KjdqVJdMhOVrmn
	 Qu4PBC3dsiaISmxy6O+4fr9mw7TPlG64rWU3IW1T/bNNUyLrOpyGl6Cgr+G7dWB63OOfU
	 wlx5WFn4NX3e8t8REURgfPQgJc5gHe/5TZ5ilL6ayxvFfCn+xXQmr030/f0A26WCSpkDP
	 yED6M4eaTEfSeJCfvI8jHwL9EwflBUUeJgEoLV1ZFz1yQ0dtVsHEIoEIGSgdm4E5kCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=ILND6l9K;
	arc=none smtp.remote-ip=52.12.53.23
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C92B9606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 16:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C92B9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=ILND6l9K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798648585; x=1830184585;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=VnFsVzvjOKQJUqQVpXQXRuNHk2cH59wzBupvaFMYpgs=;
  b=ILND6l9Kx/nH1OunDyYSYfZaE2Zyaw28Tho5uS+58mT/pzJGdY3qtezf
   H1tquR0k5Hqut1IJL/HLPOuEMgnUEdRZdmi9m1xUzRzTgDd6BvAp9b7yL
   SAW0TKoIzDSuC4/BtNxfekEzdk65pQPji/ZDZLkQ8+Zw/QfKQKBrV5DRp
   uYsxQ0BNIcE+2WdsWPwvaYhMqHtnwN8jG3xm/sq3nOy67NGKHwMyL2wda
   QfOd91Tvptl4DxqxsABGkSQyB2dazQNWydqOn13j+ZxkL9ksIoqQatlxW
   8qruCOnlD1RAzFPpjV7s+IxtTanaBa4R0F1jdDimCuYrZhZKZghfpBu42
   Q==;
X-CSE-ConnectionGUID: 8fLOfjdATMSVADdZaLgHLA==
X-CSE-MsgGUID: k44WFblmRGaNsHiqX77bWg==
X-IronPort-AV: E=Sophos;i="6.29,136,1794873600"; 
   d="scan'208";a="38237033"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 16:36:25 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:29071]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.1.42:2525] with esmtp (Farcaster)
 id fd516401-f086-4560-8f13-a6fc799982c0; Wed, 30 Dec 2026 16:36:25 +0000 (UTC)
X-Farcaster-Flow-ID: fd516401-f086-4560-8f13-a6fc799982c0
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 16:36:24 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 16:36:24 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Jeremy Harris <jgh@exim.org>, Eric Dumazet <edumazet@google.com>, "Neal
 Cardwell" <ncardwell@google.com>, Jakub Kicinski <kuba@kernel.org>, "Mark
 Bundschuh" <mkbund@amazon.com>
Subject: [PATCH 6.1.y 1/2] tcp: fastopen: note that a child socket was created
Date: Wed, 30 Dec 2026 16:36:19 +0000
Message-ID: <20261230163612.218173-2-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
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
index 0b38bd8cc400..fbe56a372922 100644
--- a/include/linux/tcp.h
+++ b/include/linux/tcp.h
@@ -258,7 +258,8 @@ struct tcp_sock {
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
index 64fbe7673428..039cdcaf2566 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -3243,6 +3243,7 @@ int tcp_disconnect(struct sock *sk, int flags)
 	tp->rack.reo_wnd_persist = 0;
 	tp->rack.dsack_seen = 0;
 	tp->syn_data_acked = 0;
+	tp->syn_fastopen_child = 0;
 	tp->rx_opt.saw_tstamp = 0;
 	tp->rx_opt.dsack = 0;
 	tp->rx_opt.num_sacks = 0;
diff --git a/net/ipv4/tcp_fastopen.c b/net/ipv4/tcp_fastopen.c
index b68db854167a..4d62eb36935a 100644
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

base-commit: bba45698ca6fbf59c8640ade52f99d6085ef2b71
-- 
2.39.5

