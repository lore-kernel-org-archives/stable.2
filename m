Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821361;
	b=lqNoj5HVdoOqogv8ARPqzXuEBMcn67kFJXRP2IuOYtDQdq9UhhO8poE3YNmqnUN01khv
	 cY+Z9iAvZtwm9XAgWb/dQVd1V6mTuMSEi3559IMsKM0e2LnQ1dnYYGu/8irxaYGb2FX9g
	 LikW+LAIDYYXKJNejXSN+nuvnieRi7/r7MrpNQaiYqZiF6DMDA57B+bl9lrlEkWBFpzQc
	 9RW9YBdh0Ud3RMBhWa9gpTwxiNvaHgkDppbb69FzCnrGLE+ls5a33O9+HZqn1HO4KuzDy
	 j1nYFtYkcgH9wUwPAp7PGASdKm5Ea/RFZwdcgkqwXwG6ccW6MHMobS/ksV9hSbCOpwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EWwBsJm/jDmm3q5cStr9f7XB1YQIyVvJ2k+K+iGSA8M=;
	b=izsnKSFkSUkYtxdjuXhoqSQMFtNCGXvHA49yXUzfmuq8dswFKex5Bw1QgbcPwm/DobOS
	 pbDPxk/8oKACRirAQOQxPi8bzK+LuO29XNJ4SDCVVlfp+tUBOGVodXLTwXgA3Z0ewEiXD
	 y0CtK0gYqQlvwne469tFcoGN9ioDIgHWFakW9Hgd24v83OjcUjXWyeAAgcrrXPHuSzW0V
	 +C9r9ny8HbWE10Eum90g+iND28NFPbfNMp9zAtMKaIO6NdHoJKRNtE2dZrMqA3hik74+g
	 v4Gqt7gKw/HV5G95tbJS4Ce/zHvXKboNqK5AANEODJA6kU0AZ8PwFRT4aqmO+Lt1CZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgeC2SOd;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D5C606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 16:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D5C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgeC2SOd
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso6490714f8f.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 08:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821359; x=1799426159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EWwBsJm/jDmm3q5cStr9f7XB1YQIyVvJ2k+K+iGSA8M=;
        b=GgeC2SOd+Hamm71OIZkRmyAzHyjyAaQC5jo6VEh8dP5BqmQRtbQ7xNeOh0qPZAip61
         zSUw9fNs/gJnj97/PqnwWkAu1xz7aSvYCmZc52GX9e9+zQ3qB5gxf1qa1Fu9FJD0A+bQ
         K0FRwqVW6fZUD9NWNwcvuKxJnbDKXBupnw4xYm6WYT/9XYU/LwZAucZm+zSuZcwaFr9t
         2FbotaBPzgSMmTLvolxwKFlcdLGQ+aLg9/j0UaHDl09jAhg9+jYrv0lkYK3veyGi8kyK
         RCK+KMH1PV5moMNFkAYZdusFan3CxmF1W+p0m0CU6z2Ogbg4M9JA05aDKLAdU3R7PMr9
         4WAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821359; x=1799426159;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EWwBsJm/jDmm3q5cStr9f7XB1YQIyVvJ2k+K+iGSA8M=;
        b=BTVaCHwB+irMmVOTzsBW+iyiXp9v1p6xLe5KZSuseyxrij1G9HETnGYGwC3z5Xv6dN
         K/t7h2A3VSzJicKUnTnELjNpr2WKg+gg9jLIGn3yaT6DkzHwet3MP9EW3hgadklWiyRG
         n3QqCeFIa9sEmgMwr5b/Eu3G3AMdwSyAXkwPkeLk1AEIMIRx2PSRIq9Hkw3TH2Zeu4OW
         g1qUWHYFeFUzAfjpJw4lN8oA5VaOWOjvMPZuWGRMRCJ8NmPhUTYEyGro8vMlbkHLllk5
         KscPBlVn5P340UpT0uksQO9GvxGLIX41nhhNu2HK1cTPuK1XKJJlcJKdJTDhF2nTONVH
         IllA==
X-Forwarded-Encrypted: i=1; AL+hErHvqJMtZIsCXpomqYE5vvL77yItR0HeMPNoKevPXG1L6BHOit+jAyrNHPj8IMVXBcnLKgUxSDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT5ZhsEC9OIhH2RZ2iSeFwGVYJzri29BTyV16GGobihqW1dvtK
	LbNj6Jc6vJULudvbJgjsQnh04srJmUr+yh2DRufLQV2X+ezqBjzB0uaZ
X-Gm-Gg: AZFdTZfNJDNrlcpjNFRbI+BNrSUtlDoT9dIrCZGmLTudZRq1UYrf2wCi85VDiNmSMql
	7DM1BdFcnQ+17J/hIOvPrw1a4PuS1yhBowuzDp8tqNfRtDSDeR04AsZo7gS53GXVMkItQV4CEsq
	17O7QTwjJed56CRqfSIpCQXzA2B/7pP/nwc/VJ1J+4aWMlqfNbrwsSnD9QyC7AtV9+DalN42Vrf
	xea6HZX96Q1jc4RlRBxRbxOhz7z+34jz194EBwHn7+8rwaqBsE+DJ6yb1oA1Eu+7dIr48uOVcTl
	GzM4dJdqjh3w2F2cUVdB2QagfUyKHP5naiLQWQ9fF/5iDGOxGtMrGOzvW8InAF96NoUfFR2daGb
	Za/ekfuFH/Rs6HXkUm/WC/ds5xXLy7HRQwY8k67Z/bBa6VlmUBeHUbjlPVJYjsyrvh91wHZHaHn
	t43GfMEYQ/xV3z9qHhqQ97qrGZiBmDiQ+I7/xbQ3fn+YzGembKSDfmqovB5zo1dmucWzsvZ9oKg
	J+cM9mxQUzpoQxeXn/zPqbpnfTFhQZTQp7tJwty6mlEODqypFnj79mEX5i7Rkz4YmuIsx+nFhP8
	003Ez5/i8XOTi/mEU331Mam82Gm1NgAMPaSolvZgh/6lIUDeq4LJKl8kHyIIoUygrxI9xGO5lCJ
	wRl31nCcHHaLt8WE=
X-Received: by 2002:a05:6000:290a:b0:4e4:7bb0:8ffe with SMTP id ffacd0b85a97d-4effee7c909mr53492303f8f.12.1798821359334;
        Fri, 01 Jan 2027 08:35:59 -0800 (PST)
Received: from omen ([196.189.157.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm75413551f8f.25.2027.01.01.08.35.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:35:59 -0800 (PST)
From: Kirubel Yonas <picasothedealer.com@gmail.com>
To: Jon Maloy <jmaloy@redhat.com>,
	Tung Quang Nguyen <tung.quang.nguyen@est.tech>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net,
	syzbot+297acaecb19717d7cc1b@syzkaller.appspotmail.com,
	Kirubel Yonas <picasothedealer.com@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] tipc: reject discovery messages that lack the node identity
Date: Fri,  1 Jan 2027 19:35:46 +0300
Message-ID: <20270101163546.145210-1-picasothedealer.com@gmail.com>
X-Mailer: git-send-email 2.56.1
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

tipc_disc_rcv() copies a 16-byte node identity out of an incoming
LINK_CONFIG discovery message when the TIPC_NODE_ID128 capability bit is
set:

	if (caps & TIPC_NODE_ID128)
		memcpy(peer_id, msg_node_id(hdr), NODE_ID_LEN);

tipc_msg_validate() only guarantees that the message header is present;
it does not guarantee that the NODE_ID_LEN (16) bytes of node identity
following the header are there. A peer on the bearer media can send a
discovery message that sets TIPC_NODE_ID128 but declares a total size
equal to the header size, so msg_data_sz(hdr) is 0. The memcpy() then
reads 16 bytes past the end of the message data. The uninitialised bytes
are stored into the new node's peer_id and later consumed by
tipc_nodeid2string(), which syzbot flagged with KMSAN.

A conforming peer advertising a 128-bit identity sets the size to
MAX_H_SIZE + NODE_ID_LEN, so msg_data_sz(hdr) is NODE_ID_LEN, and
tipc_msg_validate() has already dropped any message shorter than its
declared size. Drop a message that advertises the node identity but does
not carry it. Peers that do not use 128-bit identities leave the
capability bit clear and take the other branch, so they are unaffected.

Reported by syzbot. I prepared this fix with help from an AI assistant
(Claude) and reviewed it myself. I tested it on v7.4 with the syzbot
reproducer: without the patch the copy runs with msg_data_sz() == 0,
and with the patch the message is dropped before the copy. I could not
build a KMSAN kernel locally, so I did not reproduce the original KMSAN
splat.

Fixes: 25b0b9c4e835 ("tipc: handle collisions of 32-bit node address hash values")
Reported-by: syzbot+297acaecb19717d7cc1b@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=297acaecb19717d7cc1b
Cc: stable@vger.kernel.org
Signed-off-by: Kirubel Yonas <picasothedealer.com@gmail.com>
---
 net/tipc/discover.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/net/tipc/discover.c b/net/tipc/discover.c
index b9d06595b067..693430c05d6e 100644
--- a/net/tipc/discover.c
+++ b/net/tipc/discover.c
@@ -219,10 +219,15 @@ void tipc_disc_rcv(struct net *net, struct sk_buff *skb,
 	}
 	hdr = buf_msg(skb);
 
-	if (caps & TIPC_NODE_ID128)
+	if (caps & TIPC_NODE_ID128) {
+		if (unlikely(msg_data_sz(hdr) < NODE_ID_LEN)) {
+			kfree_skb(skb);
+			return;
+		}
 		memcpy(peer_id, msg_node_id(hdr), NODE_ID_LEN);
-	else
+	} else {
 		sprintf(peer_id, "%x", src);
+	}
 
 	err = b->media->msg2addr(b, &maddr, msg_media_addr(hdr));
 	kfree_skb(skb);
-- 
2.56.1

