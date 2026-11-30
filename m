Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061115;
	b=z3SrGQV6+MtTnumW+4KfYT8NFAaqHb7CwNcIzImvJ0U9M4ZJ+Cr7VDFsGqiL//mg22Zt
	 GD/DyK2hYH7O9cKdxhbEn6u+5Uo4rFDX/2Jf8iqcqfMwybwVC9SbS7qQHPXf8L6G7rUAU
	 394I+3LDtlUadYOypiXa8gqmDjUgoCPycUx9gSoJ9ofggmVmYhIBYeK4d2kRfiooAIabo
	 UcDd50Ld/1eGGtU6zKzqa9uCqj8ySEpa6aMYsS8nN1tXqGRNTpFqYZKtrx8xxDcgdJym3
	 KcpVy2AjteoumzbnwW7zZen6FbuxAdE7Tf/fTBvH06sozgedL55opNR7/gvC8IUkN/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4Cbp1fur11PrrzQ1OFD3XU48yX2sIKLIDnA7P5SonAA=;
	b=G8p6Cnp8w7EebXdB+LmrTufpW5JuFZDYzU4OlsYcFu6lPMlPLwRe8C7BURvY595ZZWGW
	 b2BUq16/dfrgL3AdzRiZceCKjA8gJSrp5Nyq9tSv+gp5/xKONfaJ+lFyVIYJ3aQ+hVQ9J
	 xzp1Ci3OrYslb76eS7udqkfwVbimPRNc3U2EB9Y6wYde2MLfHBo+6m6fR8ps3sF70hj17
	 7onUwQXX6eg4+UO9AdHmQLFvAWFvtnUH/FQz6ZhU9xGvWVr3U0gx3MobEOfvW632yugIS
	 Pb6ai2jXylqGHXsgIFvpxZntkXa4EYvBm13RZtHuVqlZe81Nil4C+7PlIJlZH7JOSSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwxcmBiT;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D91F606A325
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 17:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D91F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwxcmBiT
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a358881793so5742304f8f.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 09:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796061113; x=1796665913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Cbp1fur11PrrzQ1OFD3XU48yX2sIKLIDnA7P5SonAA=;
        b=vwxcmBiTPm6Ww5kSaURF+RrXP89a50hAKZt5evUpvSmYjyyWUCWq588MsAdsjwpeSM
         SjQVyf30MymOz91bMyhIMG5exL8bG8gi8T8CqrY+yenaois2XkZtQJvlW+mbJ3fZClH1
         IvYza7UygTYD41jenqBXElnCuFUn0oHVWqBoDnTJUjochox5fHX4Pm360mn/WQ6Ng17K
         o2LTfLNOyafFq9Ba4YMvaUxxkRgtVAM6uo1xeO3uwKRPtqmMg97QRlROPRMWqSyxcYMl
         4A2Ia03qu7tzKv5G+1UJS8UrRrujoJX1IRQ4y1Ug+qbcSHygu/ftT1Q8kXOl+f17VqD2
         eLtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061113; x=1796665913;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Cbp1fur11PrrzQ1OFD3XU48yX2sIKLIDnA7P5SonAA=;
        b=jJMndIQZK7zcd1WeLAkh+SjXuwUqtTICDLPjHCJNfoIZ0vyLeEERj0T9rk+LFdomCd
         73V37Hof78yxlT66CZz6SD8r+e34LcgbcliUqjxs073+h/2p0Z5kEHoFhRg1oR30TQOW
         VLwutPlPixx0b3ig24MybGrDKNdz7GkFG+Jd1dCYUEOnwZAcQ+miDJ2BOWZPjRVFy6jU
         sFweW7b9AvXDwExExyC/9jf/82GK2pL+y2Bwe+kjnT3xcPP5ByaZl79I8oIESV2GwEn5
         usJBL71Ha6CYAfFKANzRadxCJIE6PfSJr9L3CybhoC6vptRdeUiNSnt8DcJFJb6n9rVB
         JF9w==
X-Forwarded-Encrypted: i=1; AL+hErEiSR4Cb0EUYBZa8Ta6Eze30HQkHNjLQHKtATdwNzonhbBXZ+btTcD8RK1x97jJQ1aH91sTC8M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LtvT3dh1twuKC66LtghkhDdhXiwBhdeVsz7UmwQWhs/pGhJYf
	Mm/cKHTCoB5p/i3rJ95YMZgN5S8emIzknYExOu9/aH3OUO0YscguW4vr
X-Gm-Gg: AZFdTZeV+FoWJgubG7UwuWq+9OQfDlWlbXaV/TpMgA+NFMiqnEYyjMJVoIlj+omarMp
	zfCB0P7STjKdBEdQy2g6ptLy0xdhf+DJOU002T6YLYxnXpZ/Jngx+Jk9L1pT0QgwUKR7vJaHZur
	yRLYZ/04rnTJuW4N4IEFha08lbAaRaYUIVne3yGIVHcu6YbUllA1HNmjpfe4TAJ+ayCP6Ush6Tz
	FzpzRj/Y72DEUJ9qmfd1PWBf6NnoAQ+v6WlN06lJrvfAF97sZirD07FubwlCsAPHsjDgwKWQsKY
	BqBqhvF1ffdxDe4lXU89OlFZU6ZKc0SnXndF42ogvANwli5JMgsKSnvX+WaOD6qLdWmIC00FqA4
	sSnzghIczP66vfaRl6ARzWf0mKZDxWdprZX5RJqCp263QGBGvAMq1amAkzIQBWb+Q18LGv6i2fT
	DWLHg80+ANTik1Ur1C8AA/K4AOOJbUQuwzLIVNMstKMm9BLLg62CW0SRbH723pi+YE7olQ/ouvU
	VG6QfKBzV4TA1LsNCgmJRpVX4nAkcDLP1Qt6uOG5oVUZZp4oI2yt1bmtINq57gJ0IF4Q8iJkhwN
	8YV+u5e0z1RSEy5vxGTtvw==
X-Received: by 2002:a05:6000:4904:b0:4a6:60b2:afed with SMTP id ffacd0b85a97d-4abb3c37a2dmr64871061f8f.11.1796061113302;
        Mon, 30 Nov 2026 09:51:53 -0800 (PST)
Received: from fedora ([5.131.7.59])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b8e564e39asm30030387f8f.57.2026.11.30.09.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:51:52 -0800 (PST)
From: Petr Vaganov <petrvaganoff@gmail.com>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	selinux@vger.kernel.org
Cc: Petr Vaganov <petrvaganoff@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	James Morris <jmorris@namei.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] selinux: fix uninit-value in selinux_socket_connect_helper()
Date: Tue,  1 Dec 2026 00:51:09 +0700
Message-ID: <20261130175134.88024-1-petrvaganoff@gmail.com>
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

During fuzz testing, the following issue was discovered:

BUG: KMSAN: uninit-value in netlbl_conn_setattr+0x3cc/0x5d0
 net/netlabel/netlabel_kapi.c:1144
 netlbl_conn_setattr+0x3cc/0x5d0 net/netlabel/netlabel_kapi.c:1144
 selinux_netlbl_socket_connect_helper security/selinux/netlabel.c:569 [inline]
 selinux_netlbl_socket_connect_locked security/selinux/netlabel.c:597 [inline]
 selinux_netlbl_socket_connect+0x23b/0x320 security/selinux/netlabel.c:615
 selinux_socket_connect+0xe8/0x140 security/selinux/hooks.c:5052
 security_socket_connect+0x83/0x130 security/security.c:4708
 __sys_connect_file net/socket.c:2049 [inline]
 __sys_connect+0x19f/0x270 net/socket.c:2066
 __x64_sys_connect+0x3e/0x50 net/socket.c:2072

Local variable address created at:
 __sys_connect+0x94/0x270 net/socket.c:2061

selinux_socket_connect_helper() does not validate addrlen against
sizeof(struct sockaddr_in) for UDP and RAW sockets, unlike TCP/SCTP.
A short connect(2) with addrlen=2 causes netlbl_conn_setattr() to read
uninitialized sin_addr from the kernel stack.

Add addrlen validation for AF_INET and AF_INET6 before the TCP/SCTP
block, folding in the existing AF_UNSPEC early return. Drop the
now-redundant checks from inside the TCP/SCTP block.

Found by Linux Verification Center (linuxtesting.org) with Syzkaller.

Fixes: 014ab19a69c3 ("selinux: Set socket NetLabel based on connection endpoint")
Cc: stable@vger.kernel.org
Signed-off-by: Petr Vaganov <petrvaganoff@gmail.com>
---
v2: remove redundant addrlen checks from the TCP/SCTP block (now dead
    code after the unconditional check above); consolidate AF_UNSPEC
    early return into the new switch. Suggested by Sashiko AI review.

Link to v1: https://lore.kernel.org/all/20261130165425.79011-1-petrvaganoff@gmail.com/

 security/selinux/hooks.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 6c4c64d6e904..9affbbdf557c 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -5284,11 +5284,21 @@ static int selinux_socket_connect_helper(struct sock *sk,
 	if (addrlen < offsetofend(struct sockaddr, sa_family))
 		return -EINVAL;
 
-	/* connect(AF_UNSPEC) has special handling, as it is a documented
-	 * way to disconnect the socket
-	 */
-	if (address->sa_family == AF_UNSPEC)
+	switch (address->sa_family) {
+	case AF_UNSPEC:
+		/* connect(AF_UNSPEC) has special handling, as it is a documented
+		 * way to disconnect the socket
+		 */
 		return 0;
+	case AF_INET:
+		if (addrlen < sizeof(struct sockaddr_in))
+			return -EINVAL;
+		break;
+	case AF_INET6:
+		if (addrlen < SIN6_LEN_RFC2133)
+			return -EINVAL;
+		break;
+	}
 
 	/*
 	 * If a TCP or SCTP socket, check name_connect permission
@@ -5311,14 +5321,10 @@ static int selinux_socket_connect_helper(struct sock *sk,
 		switch (address->sa_family) {
 		case AF_INET:
 			addr4 = (struct sockaddr_in *)address;
-			if (addrlen < sizeof(struct sockaddr_in))
-				return -EINVAL;
 			snum = ntohs(addr4->sin_port);
 			break;
 		case AF_INET6:
 			addr6 = (struct sockaddr_in6 *)address;
-			if (addrlen < SIN6_LEN_RFC2133)
-				return -EINVAL;
 			snum = ntohs(addr6->sin6_port);
 			break;
 		default:
-- 
2.56.1
