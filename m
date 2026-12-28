Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439410;
	b=qqU5IvnBB63j57JSQPZo9ECWLjztoqtxi12yXztDW+z96scBZHFVJ2+RSVNeajzvuevY
	 GrNWpwa8ZPKfCnvaHop1KZJpeHvTUS3xIDLXukcP0F3qlCX/4r4L4/wY4Kji7B2SytvsZ
	 fZn6RYMqWaAL60kO08Eq6teyGZhR0IyOiGAfZn7dWf0wNvvroEw5aiDFjn/Y+Jbsl8hSd
	 jhXEFqlx+oUfG8aYj4ReFIsnrJe/wrnGhUe0zZ6wEmNoKxicU+dhBCJFeDxmHd2rOBmTr
	 rlkGjNqxFBHPcItLTutV3hKUdam9G+F8ksmCetsfcqudQc8i0gP0E5I5a3ax7u75gEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uhbY1EycGf8DyFBXJwmbK6h6K+ITMQlr7vIg1RYAuJQ=;
	b=Pdim/wpEhi0m/PzTJiJODncoy0+MwOTVDpXEjb/41dcn5wf1pQWxUqrKxHDn/mB0g8pI
	 hkRQMHBNnDjHRw7ShaVpUpTupsHt5PBaE2sIJ/+kpYYbhoJpUqmLZZCcKvo/uiFY+pFGD
	 ADbZaeYOA4UqjyTcqasgIXo6Ga0sBXOueU/mq5zJCzJcE/1blQqc90D5Pekyiho9iIpRP
	 4XQr/kuLiZwDHL1aPHpQx69nD4+ktqdcfnTeW5HyDdepARLWvJ+oLRthg2eY1I+XTSp7W
	 kINy2/cb/Nd821TZvoTlAJp51B0XctwS0O82A+MbMWQ/JQDU1s4Ta+ztIAJOT+wP90g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JigKZlxJ;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2DE2606A684
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 06:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2DE2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JigKZlxJ
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b7d5547177so40183727b3.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 22:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798439409; x=1799044209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uhbY1EycGf8DyFBXJwmbK6h6K+ITMQlr7vIg1RYAuJQ=;
        b=JigKZlxJxLIotJJ1I8yPvqPkgUpe3h6RSIiuafENSOsoTS1mJzhpDCh+0M2PFCMfPm
         Lh3LD4MXw4mpftNS/oHKXGwQ68OAhGz8PxxMCq6lqZ6mYrtJVc7OfbnTchcjizb+yt/4
         9rKtoGfUgT0G3en3+hVenqRO0wL+DAc56v9O+bXspn8Y0Iht8P5AGNeXSSBV82oxA28i
         HGVqOpmHqRMDHcltT7WKVTUcl5V9YD/K2slvyS8jhOciZZzySEZFJ/Kp+n/HOiQ+acZa
         5m/lfxBmzn+94LeVoou48lG5sSwEZQF9F5gM2KHniErZ9KfuU3dXuXIrdfKOPtC3Ut2P
         vJww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798439409; x=1799044209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uhbY1EycGf8DyFBXJwmbK6h6K+ITMQlr7vIg1RYAuJQ=;
        b=F4+SOZ3e2QBZlB0H7E3fUz7/ukXoEdu+yOW0q9pdvjIHqh9EZ+mGqB14r5iYZwdlxo
         k8kUY7bevBt7dRm25QF297lHFqt3vi+OlMmrBLRsCdccMbQZCFU5qI2/dLH7ALE+na9w
         winhRAGI9jBUIPnvwnKSMrK1vEWxehgmx0ezjGMCuiIpensF+voBUHUMe964BkiJzU5S
         xyH8mTz5SAbtfjYvmVJ7/H+FHIRaEbcvHu83io++k32XR8iayDTp4hS4CU/XrNm6sz3W
         cfgocDGdNzSN8pZ+yGdClECDFBeLgRhS5lzIdXkYfq3ZjgtSaKlkeGLxcFS9KDC3YFZm
         4NKQ==
X-Forwarded-Encrypted: i=1; AL+hErGcnJh2CoAb5w8kx3tNXSMqCxZgmcXp6C+b9kbE7IMd5IbjHBcG8xj4VEwyjpMIbJs/uxCHaPM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2DUf+UJkvQwjMpPI+Tt50mJw6sgjxzh3TY26VqRCi7fj4o+vl
	y3VSxM6EBwaUe3NRklOI9I5NGvLTk0JDKkq/hl/eTd++ALbKtoIVqIM+
X-Gm-Gg: AZFdTZe6Lx8oUeACVQkTBrlGf8H+pSU3IxKYGBRfKy3t1pbMWyOF6gbwdDf5r7o0rWv
	Y60JemunNHGEFTYIuIFnNISY4wvgoYnKRPiyufoWGbDz1mjj44PPgoSAhnXzRXtHQNgtutUTUzk
	wuSLEMmwcF+f4bYBRhNAA5ugavvTkLEILVeIY5TWZlqJDlsognWRaCTV82T5LKboQYElVCEpXuU
	brxF+UjSjZL6J13VZY97LT8jLeosZH8bbS8W2VHQ/cTN6LbfLQrdeCvndv3cbEyKm9GweFSmPi/
	+bmuNYBmGz2grsJJ0O3IgJ5hJkwDkg0eJnE4D2AWTYmjWTZE4YkROQtxPREfnoecHFSbIbLsh6F
	cn6rNk7zbsaSY8JnxLvWyehkscChBfBHXIxioqO8WTospWPG8T4NoLv3YqV45I9+7vaVjJmxhBI
	H47MWOUYmIsa2FdpzJjZokciEK+5K14F4oos9CfPjnW2CH2LJVjny95iW5Of+6FEOIuE4CPDzzF
	EQVoawOhWznrMtTswWI0OAD25pdf7gM3sUOTQloxlqPMMtww1oZ2Bn62LEtVO4mOSoNxHe5pf2V
	7jyNAzLD+jQwYkPtcU/AT4eRA+nJIZuhIVe2Qd23/vGvrhbkvZVosO5q4HN0y/0YqAMvv+ktwtb
	gg0Y=
X-Received: by 2002:a05:690c:441:b0:8b5:f6a2:3b9a with SMTP id 00721157ae682-8b91913e8demr46909237b3.15.1798439409022;
        Sun, 27 Dec 2026 22:30:09 -0800 (PST)
Received: from WaitPleaseWait.home.arpa ([204.111.33.226])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b9615e8626sm22068677b3.6.2026.12.27.22.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:30:07 -0800 (PST)
From: Nicholas Gould <ng.contact.secure@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Nicholas Gould <ng.contact.secure@gmail.com>
Subject: [PATCH v3] ksmbd: always initialize struct msghdr completely
Date: Mon, 28 Dec 2026 01:30:04 -0500
Message-ID: <20261228063004.236756-1-ng.contact.secure@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228061625.227764-1-ng.contact.secure@gmail.com>
References: <20261228061625.227764-1-ng.contact.secure@gmail.com>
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
v3: drop now-redundant msg_control/msg_controllen init (per review)
v2: fix Signed-off-by (v1 went out with a placeholder)

 fs/smb/server/transport_tcp.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/fs/smb/server/transport_tcp.c b/fs/smb/server/transport_tcp.c
index 870f3cf0c..42734c486 100644
--- a/fs/smb/server/transport_tcp.c
+++ b/fs/smb/server/transport_tcp.c
@@ -401,7 +401,7 @@ static int ksmbd_tcp_readv(struct tcp_transport *t, struct kvec *iov_orig,
 	int length = 0;
 	int total_read;
 	unsigned int segs;
-	struct msghdr ksmbd_msg;
+	struct msghdr ksmbd_msg = {};
 	struct kvec *iov;
 	struct ksmbd_conn *conn = KSMBD_TRANS(t)->conn;
 
@@ -409,9 +409,6 @@ static int ksmbd_tcp_readv(struct tcp_transport *t, struct kvec *iov_orig,
 	if (!iov)
 		return -ENOMEM;
 
-	ksmbd_msg.msg_control = NULL;
-	ksmbd_msg.msg_controllen = 0;
-
 	for (total_read = 0; to_read; total_read += length, to_read -= length) {
 		try_to_freeze();
 
-- 
2.43.0
