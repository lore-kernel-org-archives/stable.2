Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057700;
	b=OZspkmiNT/56Hc99TeuWofMTOkgaehJWGgk/6Ys1D09y9OP3nZbdCLGuIQvWWeX6Y9wg
	 IgjX+2Ha34PBLUk6zQ6zDUMOjHp5zs9SKo5ImtbU3JenbtQyn2KIlBU1GGeM5Mx1jiRj+
	 gCgT1BFiCLUqnNfWtbp7+AscivFH/tD1QT746F0ARZERs3xr5+S/whVQbKVIMzN5Yevm3
	 lbWBrQFnCvCP/PPm+aelRpvRyEAewl1xSKpjIcjh4JL6HKFVm51MwvsrQC44iiX/VymC4
	 TblJpDQLUcmnEoDznoDs1asdudB1anOXwBw84rM7Jp987EYssey5rW3K+5acQbPtb1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uwxjCfXAvqHW2MA4RDiXNFkO6W5fXg68t9vh6IV+ZYs=;
	b=IRhMCvJgp8DMQDIY2u8D+R7NJ3Q2/Q2dpMDr3TLU4Ssf75QiO6VxbRpg+63MKNNLxRkk
	 imaykbBtwSn9F/E1eTx0kfGcpbKZZTfkBggyLZZcCKVY1J8E0/flnpmO3SsmA60TwrEQB
	 GTBmJoHG1m3tU9uGBrOSJ7JskG2SUES8Sc4/BvIKnC8yq660U74+MNx4WsFc65TEhj7+9
	 0zcQgHYfSyAWRxn91wNmKfdD8boEC00SMaqlpP00Blkue94DF+O48SKph6h8urFllWZjX
	 g5PkVW+scRkF+OK0LcKH9734Yz+zzlkiJ5p9tZJHie1V0UWMmva4gRNW3EoGUH7aS3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r3PYRzqS;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66AE8606A327
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66AE8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r3PYRzqS
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so6845078f8f.2
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057699; x=1796662499; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uwxjCfXAvqHW2MA4RDiXNFkO6W5fXg68t9vh6IV+ZYs=;
        b=r3PYRzqS2MsX3e6Q4vm/qX3qeRmVKg1e4MP1QjhJE05MHIZ3ZE+MKW6CZ0I2rY2vHi
         sSgpdyiShbOIP1gKctLFaKMdpBKdcuNTLXM2sdj5x1mTpEqLOgdmW57tEoBNR7aLTvII
         KiWobS59tEohPi0tG0QzN6p24cRTioyUYYcCytn2RrhR7KFPbryNuBmhsh+2kmrokZCQ
         mH1Qnjeyl4FfPbfizjaT2JyfkA5jrISiEuLPLqQCSjmYluGhLUZj7OrbiL/oYromtezL
         5D7qNfCr5pGYkMOT6wVSGF8Re/MqpIRupvJdX18M0b+R3C2FIxMXrboAFc0NZwvDIuOQ
         5bDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057699; x=1796662499;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uwxjCfXAvqHW2MA4RDiXNFkO6W5fXg68t9vh6IV+ZYs=;
        b=v3dY5QCOL0tJ3P0adB243aVbSPGgzFmcmFKm7FWwx5D+3qztiuP5+UF0E1uDQs2FEn
         R6LxJ55Y6tbEs3x3ewobLVYA/XDZyhWwtNmPs+nb5FEIv657ovnKsg6H++fBVzZBleOT
         Bs7ZU0LVIy9kefKILHrVbRXXovnJPV2jRyX9EbjGEhqYAU2PuWYINwmm4ZF7rpMFrdRc
         KCxTFmr4jzjzF9FVxfib7+xp9/49je9g4yckTxJ6y3ww1kQSG4Zp2ISXohLB3NyxpfMs
         fPE33sd4JB/5NeaFsCP8GzDWkOplEZ/z89DeCdmwk9U3ozsRzN7RNUsqDDrkqO/y6NZl
         Ml7g==
X-Forwarded-Encrypted: i=1; AL+hErERUvoOM3u8L3mLQp455hCtk3HCa3RN5YJ8Hj2gunKrS/EOW6QVQu/bQHTftFG4Mb8U+Uia8dA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BPTBrZ+p/I8zl38OPFSW0QdCu4OvhwSfZzJFP2f5RbHS1SLVg
	neXmLAvbQFFyyTPvnwasUUlCu/cvZTBn/SuA7vs9eIXmGUzUDd7zuLcT
X-Gm-Gg: AZFdTZcMRluH6+wUX/kCq9vsCQDE5lzwO5pWKQnOVOvJbQ9MBdKf1b2VLvCZG0fPeEj
	sEh9Vc+9u6O8mRNy5qIwrQLj0NSB7XjrekDxRLMb2LV6K0qIaIWhSoS8rbuVeaMGX3De6RyfGaP
	dH7fQ5K4CrAT4gBoKHVotlE60KShvwb+vjuG0yK70EkaCZ+pWVRvfy0iuzJqOYiz8xsNPdVNWq6
	kVOckmdQL9NmF1PhTlryKbYohXs3UsXIFeY4tAtgGg8hkP1LA4FnlHtiMgV/KSJQ7WhnhOnUKBd
	KSch4h+frIVwjGmcvGhPD7wCFnuA8Hyd9n9TvQZEQYHdVbs1nQdPO3/b4TBST9qnn1ndjjV3NJO
	MM7RmQo65MjT+kvviYZ3axZLqV27or7xPlqY7rjtGudxR/fsX7akSxAOvkVgfNMtIvpCQZ6Aoxz
	BTUuqrN+SPIAHU0H2wEttYLif6ltlkUiTSQfJE0Zj5BbcAyWm1u0MDZRKdrn5NPRc2DDaoGaK+V
	M5PLw6DJbNCfQ//QWXauTlXyCBsEph5HEu6f/uvN9a7G6LRVQVJjQkiD5o/Ksrm9YchpDuD8itr
	pjQaeQyQAO7oJiEL24uEPG9HiWDszr4aHF1s5MLos1I=
X-Received: by 2002:a05:6000:47d4:b0:493:8c32:94 with SMTP id ffacd0b85a97d-4abb400ae31mr43472459f8f.38.1796057698409;
        Mon, 30 Nov 2026 08:54:58 -0800 (PST)
Received: from fedora ([5.131.7.59])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm66190095f8f.44.2026.11.30.08.54.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:54:57 -0800 (PST)
From: Petr Vaganov <petrvaganoff@gmail.com>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	selinux@vger.kernel.org
Cc: Petr Vaganov <petrvaganoff@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	James Morris <jmorris@namei.org>,
	linux-kernel@vger.kernel.org,
	lvc-project@linuxtesting.org,
	stable@vger.kernel.org
Subject: [PATCH] selinux: fix uninit-value in selinux_socket_connect_helper()
Date: Mon, 30 Nov 2026 23:54:22 +0700
Message-ID: <20261130165425.79011-1-petrvaganoff@gmail.com>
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

Add an addrlen validation switch before the TCP/SCTP block to ensure
sin_addr and sin6_addr are reachable before netlbl accesses them.

Found by Linux Verification Center (linuxtesting.org) with Syzkaller.

Fixes: 014ab19a69c3 ("selinux: Set socket NetLabel based on connection endpoint")
Cc: stable@vger.kernel.org
Signed-off-by: Petr Vaganov <petrvaganoff@gmail.com>
---
 security/selinux/hooks.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 6c4c64d6e904..f8854bfa62ce 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -5290,6 +5290,17 @@ static int selinux_socket_connect_helper(struct sock *sk,
 	if (address->sa_family == AF_UNSPEC)
 		return 0;
 
+	switch (address->sa_family) {
+	case AF_INET:
+		if (addrlen < sizeof(struct sockaddr_in))
+			return -EINVAL;
+		break;
+	case AF_INET6:
+		if (addrlen < SIN6_LEN_RFC2133)
+			return -EINVAL;
+		break;
+	}
+
 	/*
 	 * If a TCP or SCTP socket, check name_connect permission
 	 * for the port.
-- 
2.56.1
