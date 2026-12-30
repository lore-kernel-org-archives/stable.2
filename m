Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644292;
	b=LuqHAUnVPMn3xzHR7f/K0SkswIkF7P1AN5d7HxKCZ5738WW3gg8La2BRYurj+WDUaP2c
	 wszlSv3+0cRAEXMQXZ9x9lX8Wo41SlkATnjV9y5itD26aJ9VHdlarjBezJzJdLUY+CR5D
	 pnoC2ghhQkYR3Xs4Ujd0lOt4ffvl51+owhV8XXiD5qo19cT4T0nKn4/FyOG/A4S01FVtR
	 vSonR8ApWSb3lduDAxXeejudtTXOly4gKiPinux3wKwHF3SpCxHAdu/LIHlx3+h9+Q+1e
	 5OzAk4GdzciDnD7kuE3/TXM2oKhFstGoE7dr6yb4EYFB/wm6ok9BiK/5sRKDKaaEl9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yfcS2tlsNk7l2lV+9rhhROFPqpkvN5b+KNjB1qrgFgE=;
	b=1xtQ0dvP+wL3oowV+QG3agwHfZzlZOPbb/wFORvqUdTPiarBgWLLA2gWWfb31OTEsr5o
	 AHhDREipZbAiaPA2m+OBKRhVbBfpH0stA0rkvUXNR5r/DC2cqaGAGT9BlXE3YtEtda+NM
	 rfWNdCwCx0/Ts3zEkJmMoS24N3qhuicdJRaJygo2RkABvBNgif1EQN0prthnkcdP/i0QO
	 gwomNQwykwfb1lCFJWqfCq4cN18dHHqW75A/ZQCx7mJmU2SJi6xq26DT8cqJvewW1S2u9
	 +FDinAaZKR/7cv6V55RU5GsZsGiBrt4qAGHLc0T7QSIGPfvCT24s5iqDJ1qPkgwOjEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhI205dS;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92488606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 15:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92488606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhI205dS
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso45336855e9.2
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644290; x=1799249090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yfcS2tlsNk7l2lV+9rhhROFPqpkvN5b+KNjB1qrgFgE=;
        b=GhI205dS09Iwz9xfUcNu2FotjzQ1juEQ2iAC0jE/7u9svG+j4bHZx3J3eLc8e8vCLV
         CQMmXWw6xfHNGbjaxeVPyc5MVN4yCugqIh4evjuq5rqzj+xkwg3chFjUVPXZFSCI/Grg
         s2KFpGBM6LZUA4/hhB7sLeWuJB/XJq7CdFGREpWxw3Aqfrk1jriFSeawHfsP0Kgzy2jW
         ySN7lBz5LdiCnOWEALf3iUvMyVSaGvNtPk2XEexFT8TaNZjMWwOK/5K/4psI4dTEeHb6
         3qXN23XU+M7krZLa0kCPu9YrMDIqeJfPcrbg6PAH+jX9WM6xl8OPe05xbX/WS8gI62iz
         pxMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644290; x=1799249090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yfcS2tlsNk7l2lV+9rhhROFPqpkvN5b+KNjB1qrgFgE=;
        b=wbomO++nYOp8HpoKddU829yTRVVoLdOszgNRDivyFt+Buqf2AL37AbNioxGqW6YYgK
         03juCLYSKwvvN5qWt33ayvJLdl052Syu87TJ3M6rhp0aQyJr/MyZcRaG4PevgvQ7L0yg
         CMj3aBj25ODkdqDHxHcn6fDrqTQiJSh1QgVZ1EyKvjGkCShqcUQWvj3B62k3Y+OiwZu6
         TqUCU9XPKyqWXi4v31TRW2BC3y5A992L4ct5fxQ9OVg3FNsXee1jsLdTIZBUB8Xs+Bkn
         XU2oKmsOrDsQOuLkzm3O7Qui1w9UoUfiaj5YsXvdSakuBOZI/eJ0rjqYjk71zecwRebQ
         Q8XA==
X-Forwarded-Encrypted: i=1; AL+hErGRclRj0jMx2t9yCysuy7ew/sSiGR1WYVHveDjDc6A0712u5N0NGd/v+B9om7+VZqBU1qVuQgc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDeeh5OigeA3QcX/ZKRTeVAfK3ug2T9qDGXi4XXh/QxlOqz8uk
	JP9oza1lYBlw3a4BhnK0J4fkhGD6dIAUKD9kmCrSOzOsSIyLstcmh8Og
X-Gm-Gg: AZFdTZddK05L0IDuRYCCKMTXsHH7VaoIqLw1zWs6i+RPwR1nvgmMgRy46omNp4Y3Dqp
	LplWmwj4qlO2is6E/CRDYRke9wuNW1TPOpUucHVTpTMkifRi2toVnlQcQd93gMJm1eDnOYRZVXY
	grhxhYOBJEwvrJbnC9Ech6WOh+edB36BrI02e2Vy51dorsGhDkU7LdhyAcHgd6IRtJHORhe3eho
	7fjTotkAsIe30DBTO29bp6PKTP5Ec5LwV0i1IkUTOra6z7182jw5gG0n4lIG4km3wMZKfbKuUbb
	+hy1rx6vfF8LqTXjARir1AG2QgZxDh0ekIUUjHIsmtaEyaY2D7AqGuetG66S3r39S4RxOO6Uqij
	9iZru9JH5U19TANIYmJ3Okd+BzEQQJioySm1EaO5HNWYqGO2mMjT7mjgH+leTMKqohU5Z8zZg4c
	2T+xBs1fIDMjrZ4wdJ3/rOznUDtKUUbQFnWLj6m+CRYu3mcFYkHnw5yqGU104j25VNyiAKgk66J
	YBOhmdV5ThAj4C1I4qodQ2yW3DJlvttGxsSXiDCr6JpBOXuRt7uD6Tr0qyEsJ9J8c3kwJCgYnU9
	738BFGcWM4/9lxjqw2RmDewe8kMHltHHXFILtbEGs99DbI0hwUQmadTCPKl4yZwJLKqOImEsuRy
	nbFKu5NzQUMnswPzHjwCu9Jtv/gCLzg==
X-Received: by 2002:a05:600c:3e87:b0:4bd:b783:56e1 with SMTP id 5b1f17b1804b1-4bdcf85bc2emr400562745e9.4.1798644289806;
        Wed, 30 Dec 2026 07:24:49 -0800 (PST)
Received: from pop-os.. ([51.39.17.161])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm600830945e9.4.2026.12.30.07.24.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:24:49 -0800 (PST)
From: Ahmad AG <ahmadag1001@gmail.com>
To: Antonio Quartulli <antonio@openvpn.net>
Cc: Ralf Lici <ralf@mandelbit.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	openvpn-devel@lists.sourceforge.net,
	stable@vger.kernel.org,
	Ahmad AG <ahmadag1001@gmail.com>
Subject: [PATCH net] ovpn: don't send SIGPIPE to a random task on TCP transport errors
Date: Wed, 30 Dec 2026 18:24:32 +0300
Message-ID: <20261230152433.1014367-1-ahmadag1001@gmail.com>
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

When a write to a TCP socket fails with -EPIPE, sk_stream_error() sends
SIGPIPE to current, unless MSG_NOSIGNAL is passed.

ovpn passes the flag only when the owner of the socket asked for it in
sendmsg(). A packet sent through the tunnel has a zeroed control block, so
it goes out without MSG_NOSIGNAL, although current is then whatever task
runs ovpn_net_xmit(): a process that sent a packet to a VPN address, or,
for forwarded traffic, the task that the softirq interrupted. SIGPIPE
kills it by default. A FIN followed by a RST from the VPN client is
enough, as the RST sets sk_err to EPIPE in CLOSE_WAIT.

Set nosignal in ovpn_tcp_send_skb(), which every tunnel packet and
keepalive goes through. Set it as well for a message of the socket owner
that could not be sent in full: the rest is sent later from the TX worker,
from release_cb() or in front of the next tunnel packet.

Do not pass MSG_NOSIGNAL always: since commit 36bb1d713a15 ("ovpn: add
support for MSG_NOSIGNAL in tcp_sendmsg") the owner of the socket chooses
the flag for its own sendmsg(), and that does not change.

Found by code inspection with the help of an LLM and confirmed on an
unmodified kernel in a VM, without error injection: a TCP client sends
FIN and RST, while an unprivileged process sends UDP packets to the VPN
address of the client, or an unprivileged process with no socket runs on
the CPU that forwards packets to it.

Tested with the same program: while the peer was not yet removed,
SIGPIPE killed the process in 20 of 20 runs in both setups before the
change, and in none after it. A second program leaves an unsent rest of
an owner's message in front: 12 of 12 before and none after. The ovpn
selftests pass before and after the change, run with a small TCP sender
in place of iperf3.

Fixes: 11851cbd60ea ("ovpn: implement TCP transport")
Cc: stable@vger.kernel.org
Signed-off-by: Ahmad AG <ahmadag1001@gmail.com>
---
Tool use: an LLM coding assistant (Claude Code) found the missing flag
by code inspection, drafted the patch, the test programs and this
message, and ran the tests in QEMU guests; I reviewed every hunk, the
results and this message before sending.

 drivers/net/ovpn/tcp.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ovpn/tcp.c b/drivers/net/ovpn/tcp.c
index f6a64e04d9af..8aaa058e7ef5 100644
--- a/drivers/net/ovpn/tcp.c
+++ b/drivers/net/ovpn/tcp.c
@@ -264,8 +264,11 @@ static void ovpn_tcp_send_sock(struct ovpn_peer *peer, struct sock *sk)
 						      peer->tcp.out_msg.len,
 						      flags);
 		if (unlikely(ret < 0)) {
-			if (ret == -EAGAIN)
+			if (ret == -EAGAIN) {
+				/* the rest may be sent by another task */
+				ovpn_skb_cb(skb)->nosignal = true;
 				goto out;
+			}
 
 			net_warn_ratelimited("%s: TCP error to peer %u: %d\n",
 					     netdev_name(peer->ovpn->dev),
@@ -388,6 +391,9 @@ void ovpn_tcp_send_skb(struct ovpn_peer *peer, struct ovpn_socket *sock,
 
 	*(__be16 *)__skb_push(skb, sizeof(u16)) = htons(len);
 
+	/* current is not the owner of the transport socket */
+	ovpn_skb_cb(skb)->nosignal = true;
+
 	/* we may be called while a transport socket spinlock is held (even
 	 * this same one): never spin, defer to the worker instead
 	 */
-- 
2.43.0

