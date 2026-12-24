Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798141382;
	b=uSCU26Ad0swFteZRR0Yrxe0lDasou0GozXIZWHGUXEOPg7KLKQUBZ30VLmmMvvFFesPy
	 x3OVjZYL0RUe9ddcgfV3182WzK8Kwfs/Y6MUQCI9oGxswW0E/nlej7obRI+WhiL6+WWot
	 MdjecX6sYcy5YmmixWcvGFAoEuow3LbqjTgvur/lrs2eNQ6tuCoCNiME1dp4Ro23fZhLk
	 //EgcOLuyMTrapG+LwfvZEguHXznDHxef2A7jLUrjiSGMmoNbZPphGyCHWSSx/qQA+aLO
	 yeEXlqQ48sZVNKttYJ4v80pKSUgKM6GYOaCqU9EM7yaCoZXUWra3+z4xqqIv7ZBAZfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798141382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N449WyJh7qs1OO/voRi/iJO5ft4+0MYmJ8z2rI9gFgQ=;
	b=2TptVdWUT3EPUyw6QoXfAO3QEMDXT9yh82b5g5w14/pqKlwp4vmIcU/t0EKZ3vaXlkcs
	 BvbX4SuUjrEOSqYnyNcEPqXwKWvJp2sA927hOErPhJvug1BAFKQ1zpOlNKx1bKvS4iMWY
	 +S8EyTVPFWRsq8Uz1rSQNc8qTHJsRLQWA9oVqwza8UVI85akQHhp04KfA6d+qsvkvyCpF
	 esco3/xaX3m/M5NEioub0rGfnc7mKr8xuFis9vFxx1o9/1zMQZngXeV1DpTDCWMAZbqBn
	 uCDpd0fx/ffRRY/YNOawk0DmbyQrmIhbXm6qdaTEPRmLkXCB2ZvwXlnCmrAVInmMaLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=nRErkFkd;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B4F606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 19:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B4F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=nRErkFkd
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a456f1491so1359811eec.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 11:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798141381; x=1798746181; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N449WyJh7qs1OO/voRi/iJO5ft4+0MYmJ8z2rI9gFgQ=;
        b=nRErkFkdeft6iV5P9E+kNAU7FrKSZ6hu22hSwEL53FnMv730YXfumuGkl0o4nEkn0N
         ev60rg+8wBYtmbCh8fivw3sKZkbE+foYpTluiZZHBFhfW1BJNa+toovH9HTboT3/mKSS
         sugSu7HJM0OjZ5AUyqBUqtYmfNIkWNzHZRdddFV0Sie/d1k8Ylq6tn+9joI9tJy+67Jx
         aOCMyhqIGMv/JAlnxLEDA7RJyN1Zj3WLjvq32Evw/VujptpEcA4Jng5BWHFuUpJUIkDQ
         4dkSRux9xXrWoh1vMxOCNsTS0wFaFMJbjpoSncMMp19gsHyejRW2tK8zofu3qzHwDEzV
         /0mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798141381; x=1798746181;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N449WyJh7qs1OO/voRi/iJO5ft4+0MYmJ8z2rI9gFgQ=;
        b=HvGPKLAGITUOIpQfBfHaEVVVQo/i+cZv1hsi0XM5KUaE67E1JRNKVt7lQ+BpNlaG67
         hTDpOB73otY7UFxCo5chNmxAPj/eBvpiMQV9e9Py+AYGBAJmIu1UFzHYlkz4WjOs/g1R
         lhcz5gIl7fuBIcLULstTfXS/l+valkeS5hzK7rAVV+JlueGgEV/jsmSHz/avyzP0ADTc
         TR2WPU/l4TlJC041p4dppCVfi7VVOWhX9jNeHVtNWX5d+VUSaA66eDv/WraZuqwWs67N
         mrJZYmPZ+LoktSiUY2+pV6TMR8xRUz0ajy8IrSNjgmPgjkk3/uxfDnmL3zaiHUe2l0qP
         3klg==
X-Forwarded-Encrypted: i=1; AL+hErG8Xs+XB2f3TGsgPrJt2SIEIDMWxaybWmETbMSfqZRsYW8yKhMDkDUJbfnEg1Mm3Y9fZ09iFm4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPeEJZMXsP/Yqh3WjTMAhC4w9x3jduwNHFRyqhooHYEQ8s1LQY
	Urv0Nqz83dGNOOiwAf0YWMrWRTRYrCKgtRGrmF19ufy4MeFRUVTa4msBJqqtek3URA==
X-Gm-Gg: AZFdTZdKYN07IiDv9K3aJMXXp7MRzH2DWm6PnpxB360+chQhEnCTJHN+vZAIstf8qZk
	qCkNRpaxjVZ/5WJtOP2PskcL+cGjgOM+AkIY0ELCA6g+FuxFC97XCfiK+4+0APmt6jeWLXDBSjt
	kQ4mxzev46bri5CHPv2l3GmZPPVU9IgDZ/abUmUZWTH3R5R47nrfasV+RDu0i7f0UCfS5qczdRm
	LXtsv5NVao5DzoS+8qSuR77fmSexmJhJys/KRYACuDlZt4tEltHjsYwgnWmjhEHmYQ3dgPsMNtD
	d1QpTwu0C3/PhVppApACUke3/+9DdwF5WrnmPpiGCiidponQtzFz3qDy3gAmHNxayudrF8PIAOd
	Cok2HGHmFreT2qsuckwCEYpqcBWj8KMGmDAvoxqO3pq7YZi5039uKgyXW3g253l9ihbk2z15db7
	saxn6X0n1h3yLx6UvRht3hXIDZiCbAngIZdVdjpFSUjijD8mwpMEfklhLhwAH87NGL7+L7/TNkJ
	WdOr6yquVGbN7Rb08WIMU62lcxjSoIaLgtuHdkLE7ckbmUcWXUiG7lVFYD/NpFIr3Umr3bzyZNO
	h3+wL79rbjzlnuY/P76dZBOLqzDb42BtugGV8hgrLSM3Ana2HDVqrDmaRFKdIXZSERNXUt6ocz1
	BMWJ64fNYlSI=
X-Received: by 2002:a05:7300:5383:b0:38a:cbdb:36a2 with SMTP id 5a478bee46e88-38b277cf0c5mr14000502eec.24.1798141381286;
        Thu, 24 Dec 2026 11:43:01 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm13115931eec.5.2026.12.24.11.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:43:01 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	co+300a988eece0cda0@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] xfrm: do not let xfrm4_transport_finish() return -EINVAL
Date: Thu, 24 Dec 2026 12:42:59 -0700
Message-ID: <20261224194259.3815118-1-xmei5@asu.edu>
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

On !CONFIG_NETFILTER builds xfrm4_transport_finish() returns
-iph->protocol to ask its caller to resubmit the decapsulated skb as that
protocol.  The IPsec protocol multiplexers in net/ipv4/xfrm4_protocol.c
read a handler return of -EINVAL as "this handler did not take the
packet", and EINVAL is 22, so an inner protocol of 22 makes the resubmit
directive indistinguishable from a decline.  The loop then passes an skb
that xfrm_input() has already consumed to the next handler, which reads a
stale XFRM_SPI_SKB_CB() and dereferences an attacker-controlled offset in
xfrm_input_state_lookup().

xfrm_input() always consumes the skb, so it must never return a value that
means "declined".  Skip the shortcut for that one protocol number; the
packet is still delivered, via the xfrm4_rcv_encap_finish() path below.

  BUG: unable to handle page fault for address: ffffed102419c754
  #PF: supervisor read access in kernel mode
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  CPU: 1 UID: 1000 PID: 199 Comm: exploit Not tainted 7.4.0+ #32
  RIP: 0010:xfrm_input_state_lookup (./include/net/xfrm.h:2008 net/xfrm/xfrm_state.c:1258)
  Call Trace:
   <IRQ>
   xfrm_input (net/xfrm/xfrm_input.c:595)
   xfrm4_rcv_encap (net/ipv4/xfrm4_protocol.c:84)
   xfrm4_udp_encap_rcv (net/ipv4/xfrm4_input.c:168)
   udp_queue_rcv_one_skb (net/ipv4/udp.c:2461)
   udp_queue_rcv_skb (net/ipv4/udp.c:2501)
   udp_unicast_rcv_skb (net/ipv4/udp.c:2650)
   udp_rcv (net/ipv4/udp.c:2727)
   ip_protocol_deliver_rcu (net/ipv4/ip_input.c:207)
   ip_local_deliver (net/ipv4/ip_input.c:268)
   ip_rcv (net/ipv4/ip_input.c:623)
   __netif_receive_skb_one_core (net/core/dev.c:6504)
   ...
   process_backlog
   __napi_poll
   net_rx_action
   handle_softirqs
   </IRQ>
  Kernel panic - not syncing: Fatal exception in interrupt

Cc: stable@vger.kernel.org
Fixes: 3328715e6c1f ("xfrm4: Add IPsec protocol multiplexer")
Reported-by: co+300a988eece0cda0@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
A PoC triggers the crash on a stock latest upstream kernel.

 net/ipv4/xfrm4_input.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/ipv4/xfrm4_input.c b/net/ipv4/xfrm4_input.c
index f6f2a8ef3f88..eea188b74e18 100644
--- a/net/ipv4/xfrm4_input.c
+++ b/net/ipv4/xfrm4_input.c
@@ -55,7 +55,7 @@ int xfrm4_transport_finish(struct sk_buff *skb, int async)
 	iph->protocol = XFRM_MODE_SKB_CB(skb)->protocol;
 
 #ifndef CONFIG_NETFILTER
-	if (!async)
+	if (!async && -iph->protocol != -EINVAL)
 		return -iph->protocol;
 #endif
 
-- 
2.43.0

