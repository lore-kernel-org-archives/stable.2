Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072567;
	b=mDpuz2OyS2m6+efmeN/Jbk5n8Qs/kcpnYx2JBCp9BQushsq3AxaFlOSKEjbg0/IByZGs
	 9q16L0hwX6eYps197LDSAqK1cnNEHC1yc6YCh8tqedEvkpfJkW7DT2tUucmRyfNXyK4nL
	 1GzVUzD7z15r2tZB0IAycXLq62nbTLlX11xFNl136vXmTatlzbd2WkzYEIppjeS2uH3o8
	 F/nLtUQzv7n2kdwFNL5L2kYzXECVIN/pJPPnEYzziGPEAwF222fw6B3VzdZtsQtt71w4H
	 IAKWblf3qS5h8cFQHCxwebrv/OV0wOPvc8rENDEf6Y5ivihJUvY/itFUVHTnroS5KEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DkqZbQP6LkiY4mXp4/23Ez0GJs16OnjwkWDfzinlzSw=;
	b=zreBi8ncQWKiubLHufz2W8jDqpKXs0jS6fypRGuVx35pLcLTQQRMFHepnw17Ho/oL1xg
	 2LqDhtmAh9ECeZTi+Uwd2uDxmrQxcmOGAfGuRK4yNyNWZys6l+lnnKW8sxP+a30OzDK/H
	 HE+BgLPOe9D3/YfF5c6EovO4iTAllnmgnXMr9AZzsWxqTBoIDs0NiCJ8Qa3ldz6E3t/9U
	 wIpdNrmH1ttg/HkU5FgbGJW8Eb9iXmMQqBjXrYebJSn292uh3bxD40rTJZIS+sTc3M4m6
	 V9G+1LZfbo1AbodP9jr/jpflgmSUmxrUcbFB1eKACdzxw+MFBnC0R97AonaOBZv5/zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=Ant3S8h2;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50BB606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 00:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E50BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=Ant3S8h2
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab58f2d41so5496283eec.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 16:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798072566; x=1798677366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DkqZbQP6LkiY4mXp4/23Ez0GJs16OnjwkWDfzinlzSw=;
        b=Ant3S8h2aIGuHUMJGMRVFjxcBSnzM/pk1hOdl1OEhhl+l9jB7kJrQMeSwEPQSiQN7b
         1NnCJkpPGq0RymO5Yb5zR5B8A0d3CTGRwAVbUolMksnqWmLFx+RHnDYqo3CE1bgA9IWs
         9vscwe6NepXFjZ2+Li5XwPEji+qAdL251ryxLFR69UE/VmGTllwMdoVP66WMnSZd5S1p
         CYn5PM/80EfVbNKT/hhUHBBn0rqujtiSupI95XX+FNs/g4kZJwpFp1KsEF2MC/TC9lBS
         3u0wl0pj7K2hCSpRuML4Gk0yjr60bH9UZ2HIE5Ut4XR1K0Ex2S+wqgDduJg5L/Y7AfQO
         qrgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798072566; x=1798677366;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkqZbQP6LkiY4mXp4/23Ez0GJs16OnjwkWDfzinlzSw=;
        b=G5gTwpX+y/lLNk3o/04uAj/JC4DXwKwjdTAhfDEVritR5jf7b3MatVhpyLAp1drBzs
         bNODWFTkAuIjCf4gSLZ9qZ8xZhhAscenWtHFci5WXYTqyI41t/PlEYII1v/MZLPsj3km
         MjzOQDZ0UOBUX5aFbXY8GJDjKLwpzTGgLf9XHF42YNk7rTX7+0nbCLy7JRlO6Gab4bmO
         gEzNiCoaYX2BTBzdEobaLGgYNM+r83RSpegRgRCeW0QjzSPqpbj6o9r9rpPjSAx6z9hM
         ffCxSZymllj1r1ibsRaqInqjuGiEZW+t50x964C7AM9MAPZu5LSkbutGRyaAWkcP5axh
         p7wQ==
X-Forwarded-Encrypted: i=1; AL+hErHke3H3lV10JA3aVPrh+LJif6bcw2POdkOPqtFOsy1jmTshkiDO60JiJf9pF7SKPRk7bosWubw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXSYy/op1ezSXN6gJvCbd7AIPiZbBgp+EcabHeeJjyHzj26YXQ
	KsY6MGRJA/mUc+IjDb2aawxi7bqnrrzXTl2WxOgTPnGlrziUxLoQdh+N/jqBJU4Gfw==
X-Gm-Gg: AZFdTZeUZv3lihE8tLZqxVkXenADUSgUzIUSXBaBV8RsozNQ6kJaeqS82BJo3feogLc
	3vcu6Okfk7YHDO7ZjQ/CxQXvdQJwjq30dWBIK4VOO2d7p8xADLc5NmRb0TPxYCQdyn7ObA83RhU
	GVfnRxqjcYHF2wxg+0VAdXRHEuRXE0y/pUfMxgGYTfQqEfPRjHytJdztVZjC98wOriJD7+wxcTw
	3VvuWLGazA7W+sSyNzKL6MjtYUcgWl4bJKosl5oTrJS5ZELMh/aAlV9G2lZSoJAlFh2G7s8AgdL
	P85EHnwKMs+wDWZDFQNMyRtd6rILsxtaPoxIjwd3biVDGqap58pWrJgYuAG6YLhRWB52tyojac1
	qIzHI6vOkar0cxBF7ALzePu8uByO1ZK7k1XiVq5SgnbNrhsU24+LFafXJJcZKQFT+WaPpMSdBhU
	g1F19erkzTXBu11Q9/xAhohgdE96nezFXs4G2JHzdQeebKkESatA5IOnGWX+8KEnKKv3ASd9MFh
	l6cjJzfk3i2MCCjscqiLzVLsD7l9Snix3len4nTrsYUir+oqYiUO0TXZFgd/fuX3iqfl3cB3HTo
	uuZmehGyNLlN3e/KGAR1+9l5lpgNKwuJmZ3fDOvdCpGfNRA02DSUlEvDp2bMXyjBAk+e5yH0/6+
	1TLNUT9ijw4E=
X-Received: by 2002:a05:7301:9c81:b0:386:b5ce:4627 with SMTP id 5a478bee46e88-38b27970086mr9436319eec.30.1798072565829;
        Wed, 23 Dec 2026 16:36:05 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm46063383eec.10.2026.12.23.16.36.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 16:36:05 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	co+13e83f91cbf498cb@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] net: do not parse a link layer header that is not in the skb
Date: Wed, 23 Dec 2026 17:35:54 -0700
Message-ID: <20261224003554.3267917-1-xmei5@asu.edu>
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

dev_parse_header() calls header_ops->parse() without checking that a MAC
header is present.  eth_header_parse(), installed on every ether_setup()
device, copies six bytes from offset 6 of skb_mac_header(skb)
unconditionally, so on an skb with an empty MAC header it reads past the
frame into the neighbouring slab bytes.  packet_rcv() and tpacket_rcv()
put that in sockaddr_ll.sll_addr and packet_recvmsg() copies it to
userspace.

Callers used to be safe because dev->hard_header_len bytes sit in front
of skb->data, but that is only checked when a header enters the stack,
not where ->parse() reads it.  tc act_mirred pulls the MAC header off
when it redirects to a device that expects the network header, and
__dev_queue_xmit() on the target then does skb_reset_mac_header(),
leaving a tap with skb_mac_header_len(skb) == 0.

Only call ->parse() when the MAC header spans dev->hard_header_len;
callers already treat a 0 return as "no address".  hard_header_len is the
bound rather than min_header_len because ->parse() reads fixed offsets
sized for the whole header: ipgre leaves min_header_len at 0 but
ipgre_header_parse() reads offset 12..15.

A reproducer taps a gretap device fed by two mirred hops and reads
sockaddr_ll.sll_addr back out of recvfrom(2).  With a 96-byte frame
carrying frame[i] = i the disclosed bytes name their own offset, which
pins the read to skb_mac_header(skb) + 6 with mac_header == skb->data:

  step 1: geometry check with a 96-byte frame (frame[i]=i)
      g16 : sll_halen=6 sll_addr= 14 15 16 17 18 19
      g15 : sll_halen=6 sll_addr= 14 15 16 17 18 19

On a 16-byte frame the same six bytes land past the end of the frame, in
the slab object holding the skb head.  Freeing sprayed 700-byte AF_UNIX
skb heads into that slot returns their contents, including a struct page
pointer:

      round  38: sll_addr= ff ff c0 5b 45 00
                 == struct page * 0xffffea0000455bc0, a vmemmap address
                    for a page the reproducer owns

With the patch sll_halen is 0 and sll_addr stays zero on every device.

Cc: stable@vger.kernel.org
Fixes: 70cf3dc73132 ("net/sched: act_mirred: Pull mac prior redir to non mac_header_xmit device")
Reported-by: co+13e83f91cbf498cb@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
A PoC triggers the leak on a stock latest upstream kernel.

The missing check is much older, but before 70cf3dc73132 act_mirred only
pulled the MAC header when m_mac_header_xmit was set, so a redirect to an
ARPHRD_TUNNEL device could not empty it.  That is why Fixes: names the
mirred commit and not 1da177e4c3f4.  Happy to switch if you disagree.

 include/linux/netdevice.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index e7a91d3febc0..4c4e36d86d0f 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -3585,6 +3585,10 @@ static inline int dev_parse_header(const struct sk_buff *skb,
 
 	if (!dev->header_ops || !dev->header_ops->parse)
 		return 0;
+
+	if (skb_mac_header_len(skb) < dev->hard_header_len)
+		return 0;
+
 	return dev->header_ops->parse(skb, dev, haddr);
 }
 
-- 
2.43.0

