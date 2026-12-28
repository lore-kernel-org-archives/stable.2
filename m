Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438412;
	b=5ddB/oK/JoaVz5AboRix2hNxi5OFLh2gWKfPK3YweM3sZPCl1vVdEh6HpiToBg4dJqNp
	 Goz1heGF2v6KcIcQ8Ohmqjm2B6Kp/+RU5my7Uue4rNiS8Fl4h4stGtRrOmV43Ap7WPX6z
	 OHOTiBw3qjEJPYzD/j5EuGtQBZR9TTwp6kPbiFbOxH/q5iiE9sh2p1PhdxhEZc0kY4lKU
	 kzH9pOz2n2ZuQKwPghOzDmJU95n3d+0PsSL+F2ZuUdkm7n/ZbpaIs5P5mKqU7UwXkUCkg
	 n0pIkF6JfxLanKNSWJRwmJXvLMX7RsIAUNVwauWGnwfsOfAuu0SyJ3na13BYDlPkV1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FVQfgf4k8fMuqcMPSa0GvkBVIF5DFPvosiv/Fk4rWdU=;
	b=dQlFK9Quzts4g9m+EG0SsuvwF+L8H/1P+/CgyQh8tDAizmZxUgAcvA2ORjsxFwOeHEO8
	 Qpa/e4ixfN5okp5lww2nIlQInl4937YijwZ5g4E9Ydk9PobXOgOdOio0v2ndmoHFblstv
	 V14x49AJS83Hnoml9BiC+dtXb2Q7r/gjEVNhlbutDjFnKA6uzUAy/sNUpcLQTKRcaUE1N
	 25a18xCXSEfwxpQtgxZ+lKVES3ws7HreVVB/Rzo62bk1mst+otav5s0Rm59FIWMeCwRed
	 JYmuJdz0GF3Uaw6hXT5bR0ncpsY5IracZO/YeZ3ZRoAetMorGu1yrJMPQ/CYAdJUlOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OL4QInBo;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14C1606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 06:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A14C1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OL4QInBo
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94c649bfee7so372710585a.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 22:13:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798438410; x=1799043210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FVQfgf4k8fMuqcMPSa0GvkBVIF5DFPvosiv/Fk4rWdU=;
        b=OL4QInBo319vkqdrSwG/q7wH232snTTi8AeyEy1qxqi2jd8eEiFSKxz161iTyF+rIR
         3TAt8gyFfPPVQHAQYtiZTPBxSb/nOgMnN7v4eqP4D8juXYNv0Lougo8uYaDQXhjIGoFf
         TwGZ6x0eMUBnrtOZ4gd1AGGysTgMvQfqLmfkjaLHN1OPCplWr0S/dakDXs35PTADfTCE
         f7XHrjNFS6BzAAuztAvpam0NTtQDQv675LaziJobdQ7BHGF0xdZc0wmG9HQzF4t0vRK6
         J1y9AHKphPYbwGA96dwd/gXk9gixG8f7COAFlsab0A1rpsJK1Svs0DVEYeeDV3tXYv/s
         A+Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798438410; x=1799043210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FVQfgf4k8fMuqcMPSa0GvkBVIF5DFPvosiv/Fk4rWdU=;
        b=j2BJjv5J2AAjVLUAE4OHn38YIrCtD4SRuGQ5NPv7hfEWSYw/6SpkVuGqjat90wLZrT
         tFRd4ScUlmvNbvNajbM0pSwBbbtTKpT0M9WNUXbmkiNFIbFfRlX0Bwz7O1anSGtGmqHB
         VBRyBIjc9tcIEpTdbbkHILuTM5IHaNj5yxvLmS1YO8iQAMO6mSfKPghCfyyxJ013Rawj
         qXbVifatVt6D0YoehGnCOHRl1Oxp8Zqk0hX047Sl7/g887loc0rOYUOjbEUuqgUcXfyz
         qMv05gehtzXEtcwojDCk11s7jJBnUk+anPzmxK5QOryJI/saGADXDI0IrEyCZiq43meW
         G+QA==
X-Forwarded-Encrypted: i=1; AL+hErEKz4hB47vZdxgHjFteh+420AGI8LXW9CQhTyo1kT8NRT18MJs/Ih6YLZBJYNpT9l5sfcHhJvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDIaGaIpsJodBTCam2xwvTW4EK1+ELe8gi7HZ6PACw3X8+pc92
	s/Lb3OyFNqremzm44qFD6B4DFrAdY2zKMQQ16r7skevup7bpyArRNKFd
X-Gm-Gg: AZFdTZexhAJGTddUZ1j/RlQ3bdxeeSjdZAwSNXK9o84sYe8rjZSVflyFjVAiHPsZBnl
	eDU2NFF+32SQsY9RkbboswlIG15bCgcC5c4/SH0YGabjF2uXcsAEkRPo635P/xhm5WxudRFmUg7
	hVi6gF2aJ8RTIxqNIzTVua1w/q6Bu9tnvfFqdw/hEuksRX/p8kXduK1v1qKZMCFEdgfSzRNWaSt
	DBsnnheN5T3gaFAKGKuCUNN8ADP7JqM2zGudzCgKbO+HEFw1NHJFclOXmPigYinUEvSe8hoON9Z
	mkSq6fySQEdYUN8gmjfP34zhCprsR5YyICi705+anDJUFpbj/oOm2kuq7YQnhu4ux1lbBUbJrwA
	7cTvLwkWnO4IAyRhEIKdBBnVTVKcnqyUKPoKzc1fD0O/wsbpSKlnHGIe5JMr713ukSO2PXB0X+m
	6AdolXpDa625rYSqm8DVyUzP2or5APlfsojfv+VPlb96J3wA6oWt1h14thv4fVUXr1hNFQ9D29n
	ABa5DefJ5EDlBzCLn7gbGk+DHwkz5cekWSglgeyUqrKDmcql6lg4g0Hv2rfwKz6lThz24GK9HDI
	2LBqd3XQUqXiex39MbjfGQzC6jtXezP1lIHhGXHDLSM1/G2xWvKCln/FMqv57RybRxcy1i9a227
	a9H4=
X-Received: by 2002:a05:620a:198a:b0:94e:4830:40c1 with SMTP id af79cd13be357-9562e5cf656mr3398627485a.68.1798438410536;
        Sun, 27 Dec 2026 22:13:30 -0800 (PST)
Received: from WaitPleaseWait.home.arpa ([204.111.33.226])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952f9580240sm1961958685a.40.2026.12.27.22.13.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:13:30 -0800 (PST)
From: Nicholas Gould <ng.contact.secure@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Nicholas Gould <ng.contact.secure@gmail.com>
Subject: [PATCH v2] ksmbd: always initialize struct msghdr completely
Date: Mon, 28 Dec 2026 01:13:27 -0500
Message-ID: <20261228061327.219738-1-ng.contact.secure@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <V1-MESSAGE-ID>
References: <V1-MESSAGE-ID>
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

ksmbd_tcp_readv() initializes only msg_control and msg_controllen of its
on-stack struct msghdr and hands it to kernel_recvmsg(). tcp_recvmsg()
then reads msg->msg_get_inq, which was never initialized, so KMSAN reports
an uninit-value in tcp_recvmsg. The ksmbd receive loop runs for every
incoming SMB request, so the report fires on essentially every connection:

  BUG: KMSAN: uninit-value in tcp_recvmsg net/ipv4/tcp.c:2968
   tcp_recvmsg net/ipv4/tcp.c:2968
   inet6_recvmsg net/ipv6/af_inet6.c:652
   sock_recvmsg_nosec net/socket.c:1152 [inline]
   sock_recvmsg net/socket.c:1174
   kernel_recvmsg net/socket.c:1199
   ksmbd_tcp_readv fs/smb/server/transport_tcp.c:424 [inline]
   ksmbd_tcp_read fs/smb/server/transport_tcp.c:474
   ksmbd_conn_handler_loop fs/smb/server/connection.c
   kthread kernel/kthread.c:436

  Local variable ksmbd_msg created at:
   ksmbd_tcp_readv fs/smb/server/transport_tcp.c:404 [inline]
   ksmbd_tcp_read fs/smb/server/transport_tcp.c:474

struct msghdr has gained several fields that in-kernel callers must zero;
initialize the whole structure, as commit 78fbb92af27d ("nbd: always
initialize struct msghdr completely") did for the nbd driver.

Fixes: f94fd25cb0aa ("tcp: pass back data left in socket after receive")
Signed-off-by: Nicholas Gould <ng.contact.secure@gmail.com>
Cc: stable@vger.kernel.org
---
v2: fix Signed-off-by (v1 went out with a placeholder)

 fs/smb/server/transport_tcp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/smb/server/transport_tcp.c b/fs/smb/server/transport_tcp.c
--- a/fs/smb/server/transport_tcp.c
+++ b/fs/smb/server/transport_tcp.c
@@ -413,7 +413,7 @@ static int ksmbd_tcp_readv(struct tcp_transport *t, struct kvec *iov_orig,
 	int length = 0;
 	int total_read;
 	unsigned int segs;
-	struct msghdr ksmbd_msg;
+	struct msghdr ksmbd_msg = {};
 	struct kvec *iov;
 	struct ksmbd_conn *conn = KSMBD_TRANS(t)->conn;
 
--
2.43.0
