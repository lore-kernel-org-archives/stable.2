Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928529;
	b=NZkFoF5+xetUpeNOZC4j8a9mwrkkJpIHRlC+THD09gNu58bFjNdN+4pJ7C1Pb/rqUaie
	 yGj2XRtDR9gHZa2GOD96DBTiePcSy3Q66r3PzMjSM2xo/qRskZrQ1TqCX3QobFg+sGErX
	 D1Mq5AWNtrkaO+NeqZAllFsGT4GtrL6nsVKygzpzwYnoETmJwuXT3vrDY69IgWGAEerHP
	 JFeuVerd56tKRwduI6jVHwnGTMkI8LSRZawrcO+8hiIEGdp6z5RQVfcp9fP6c/u88QUS9
	 1yuGKp9gPzGyWH0xB0lIVyjNN7NNH8f45Jq0zEeXw7v4+E0gJsh3a/+AtqGygA7Trsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4Lmo6Mk8skZXVCNmt6z3wk3y83XqLwwJv9Wp9EP3mx4=;
	b=Va7Xm4rhiFJRzeRHd6Nk4q6Gu6FEyx0VDKSyBX5XpEyiTZT1DM/ah3tNbBtIRUqai1mz
	 T7L4y/1zGhesTHnByiiio8+L7m4//Is9nTBuocSWYWj9TtnJi+jZNyvT43MQ4Y5KJunzx
	 bqJAGBaORaA4OaIRVWx961FK1n0wjDlL6a7IV7Hv72k+6bsctdgyuFPEp/21hxriw8Mb/
	 ucMyDPo+Ay+llcvYlpTu+Oi8Z5LEt2lOs396ryHftLBchAasR/H+0QhtqzarlQZeLLSDf
	 w4aju/pMfA7SkiESGgD4acRi/NiUt9CQP9jZ+kXBYwvsJiN2xPIpy8X7CBBnLrL5rHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b="gcRBOE/G";
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05CF606A68B
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B05CF606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=gcRBOE/G
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f02f04a426so278865ad.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796928528; x=1797533328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Lmo6Mk8skZXVCNmt6z3wk3y83XqLwwJv9Wp9EP3mx4=;
        b=gcRBOE/G5jL6DT18w0dN65QCrxTOLeQ9v8J0XtQ/cpN0kEjGDYxAqScxKxRBosAAZd
         IpHOGSSR7fAqa7MVprHxYA09AeQrX9Uww2I909o2mRR7KlNzE1SruHUkVR7CsZFrSzyY
         TG3gX/uXxL3T0hvHnHZ0zA8VItDjPQX7/0Jw8eqksmUlItj5AN/EfPv3L7JrSj1C2Z9p
         1ml0SfEKIdN4vU9wqebiO8bBLCDT5GKeA4LwpITvtbsLztMT1tH6Lo4Xk+SB4oUwyuMq
         HlL4wpvhtBJ95zcdRKp1Y61ItzqktNcY5oZsKt9GAiwb1JcDyQIDjrWm/MDy5gE+Y3mx
         dRSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928528; x=1797533328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Lmo6Mk8skZXVCNmt6z3wk3y83XqLwwJv9Wp9EP3mx4=;
        b=2qjQ3Xfk8bzEMP360JY/L6JzcB90Y3yJx8bto57V3WtxZAK3SDpJ8sZ/0fl5AalENU
         jhkAXXIlUSDy6pnbtwPJ6hzwJ4GeTwen7vsNRlqqWdbdmUdnyOT3Dg7HjZYXkrT+mKTR
         EQ8J9JHVRR/OdCyb8bS1OXtF0J/+Bfc3629RwSsmqhu+BTuHKhP1QucIqGn8lyrZQ2G0
         JTle+DvM9sOIvdNYRXkSW3DZt4hXSw9dTx69iciitcr6NiHRVX4ll6I7SWROc+zk7rvg
         s9+JtQ60pncPbBTPexItd4fyBF4RVKNtl7HUWJ/YEA4aJe1g2CzuzzxIcAXpWqxSdiW7
         tu5Q==
X-Forwarded-Encrypted: i=1; AL+hErFIXw8qcMGrgDfUfWQmmGZy19bO3Bl88+ikA9Ox/PBOHG8fmweZRU5XWcvi1ak7ucu9ccYovLs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGU6frVOW+MxLGVYiOh7qjZ2Nbzf3QxWoET9SSYRM9niNJkGgVM
	vC69droxSxGWcbmVoReq8jzcSYQrJ/tDWmfvdY6mmwNg5bORpbxVqcF/kPGzOb/LZlXDlrXbrLj
	zZU5GpNgDPF16j5CVEQZPbhM01j/DneFrON7D
X-Gm-Gg: AZFdTZeBjESMSlURT5CaNd4187EVX2BBvluCNAIvUxVX6n9UAhO//5z6PAcLw0bIeK3
	WFpX70Xt6PZU6y+I5vo4gW2KHbOKaRI6QuyisqJB4dFmoBb1+x4KzogIWcqTYIIUTo9Ym/0UWbC
	jkyz1jB/ZbsncRKVQnKqHa0Fdn6XgVs3a/w6mWfHSaB2PuCYpH/v2H+Sa7U91JmazYI0jYMHv0A
	3zMCxkBBWYhI8KzsZQNOuC9NTEx64HO3Mel60dYwHrh2JmEu4l3V/oPeKl0OStDZxarcn34Lia+
	jKuOClqYayOrS+DKOOW7wenNQWyAbkMy67eJSgjI1DFqPcnu1HiFCVaHSakoP36IrlDGkDV6e+3
	1JHwFpmnBNB9afyeEOEr1gUouOaUm4eP+wqk=
X-Received: by 2002:a17:903:1a4d:b0:2f0:96e5:1850 with SMTP id d9443c01a7336-2f47bc323d5mr2640305ad.58.1796928527818;
        Thu, 10 Dec 2026 10:48:47 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.128])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f42c3e0c58sm2189265ad.35.2026.12.10.10.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:48:47 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 2F358400B7;
	Thu, 10 Dec 2026 11:48:47 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 2BDE1DCE176; Thu, 10 Dec 2026 11:48:47 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	stable@vger.kernel.org,
	Chris Mason <mason@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Ilya Lesokhin <ilyal@mellanox.com>,
	Aviad Yehezkel <aviadye@mellanox.com>,
	Boris Pismenny <borisp@mellanox.com>
Subject: [PATCH net v5 1/8] tcp: don't add TLS offload data to an unmarked skb
Date: Thu, 10 Dec 2026 11:46:50 -0700
Message-ID: <20261210184843.1791918-2-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210184843.1791918-1-rjethwani@purestorage.com>
References: <20261210184843.1791918-1-rjethwani@purestorage.com>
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

A plaintext send() racing with TLS_TX setup can queue an unmarked skb
past the write-queue fence if it waits for the socket lock or drops it
to wait for memory. TCP can then append TLS records to that skb, even
midway through a TLS push, and the records may leave unencrypted.

Start a new skb when MSG_SENDPAGE_DECRYPTED and the tail skb's
decrypted mark disagree. Exempt PSP sockets: PSP sets the mark without
the flag.

Chris Mason's review bots reproduced the race with a module that made
veth advertise TLS offload. On two mlx5 hosts (TLS 1.2 AES-GCM-128),
22 of 30 individual send-race attempts failed without this fix; all
25 passed with the series.

Fixes: e8f69799810c ("net/tls: Add generic NIC offload infrastructure")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Closes: https://lore.kernel.org/netdev/1796814038.1.18709.0@kernel.org/#t
Suggested-by: Chris Mason <mason@kernel.org>
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 net/ipv4/tcp.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 80de376a9d2e..63b91b8403e4 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -1253,8 +1253,14 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
 
 		trace_tcp_sendmsg_locked(sk, msg, skb, size_goal);
 
+		/* TLS offload data needs an skb of its own. PSP marks its skbs
+		 * without the flag.
+		 */
 		if (copy <= 0 || !tcp_skb_can_collapse_to(skb) ||
-		    unlikely(skb_frags_readable(skb) != !binding)) {
+		    unlikely(skb_frags_readable(skb) != !binding) ||
+		    unlikely(skb_is_decrypted(skb) !=
+			     !!(flags & MSG_SENDPAGE_DECRYPTED) &&
+			     !psp_sk_assoc(sk))) {
 			bool first_skb;
 
 new_segment:
-- 
2.50.1

