Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437993;
	b=ND/CEzhfgizMPRFcY2TIyaEDuTNj0uC1m6j0ZFGIsfCrm/m6jgm3FSetOReQyTGmHGFp
	 mNSPKxpxAbA43AD/F0jC3RpTBqRswYsG4k/x6z0AvGqRxG6Bw5g/7WRLEjY/AVAcVsiHO
	 lgetR7xMG5RiIVYfs5V3lcCUF0yq3+WhtJmi85Qvr27Xso7HEx9CaMFGN7lisnOtNPSpU
	 cwA7yDZMB15O0eJGEqsxUAmjKRaQtGnWkEDZeDJqMj4Zcgd8Ol9FMKke0hOb7pmCoAb+A
	 kH1/QVU8ADZgv/2CVmaNJRKbZT3mIRQnypv4V9yao4ddp6qrQOAnaZHbBY41rMBFeUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NpzDg6NCG7ol4MD2DQO4LzB8YDz2DreGMewvFD3xu6Y=;
	b=38+69RwxRtrhgDjqSNUnmW652Nz0GvucpfEds55gifj6rvJL982oTVaYM/G6oN3I5O5k
	 P6ESDoBTwOipDv74g5Kp3pHLJjPOGcjr/5QDOp7vNHSaEUd5tWmRjHbQIQYPPZtp6N+aS
	 jK0jGntndENYbui4yY/UDEAY7gc/qFAeLsXlXbsh4SLmWOl75aaNKQhUAahFFSNFfSbkP
	 qe5Fch7jzQOeMf3UnCnt2ryFNjIqfYUmorszGH+JVOeIByXO5kbBJxSrhONSNpSxJAIPr
	 ZxZJHLGjNYIN8VwKiHVJbOWNE+QxA07h3fi248LdQS8mXOFXgXin/ZBGVzwcWHO1hOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPRUnzWc;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B62606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 06:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B62606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPRUnzWc
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9264e81898bso56997466d6.3
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 22:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798437992; x=1799042792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NpzDg6NCG7ol4MD2DQO4LzB8YDz2DreGMewvFD3xu6Y=;
        b=UPRUnzWc/CKJqBqA66LxpWrsqaBFrDCYXfVgU0W7vgS25R6sl9Ethlv8B7oobbJr47
         3LIDiidvdwgkDkCxWlGpzdeY46fLQ35zCBySqeFPqavHqrlK4GKVFL+Cvkl2FRdyk3Vx
         z5POqEPvK9x5HLTKwPUhLDyHwcQIDqVP7/2yRdySljVAu879FU9fufd3vwSWRbs9rU8P
         luCdYJW5jyo3GokFF9fWHg7+d141pQAzUXk0YQtDRYVWH+pt7ZmJpkStmbBlSJ7JNVs8
         wmUIiMor1nK53paQm03RNBGU0s+2WsIPcHhaaN+65lL2Lr0gJ1pj45dpFVuGr2D+OChO
         kVkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437992; x=1799042792;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NpzDg6NCG7ol4MD2DQO4LzB8YDz2DreGMewvFD3xu6Y=;
        b=P8EEsOshGG26Lx/t+Oh3JsXe9n3sfEo4tBmSoeGjUo4HimrN1U12cxENW7q1umJtt9
         rImPWKJsinoTmmTP0T7BKgU6xO/l2/pslPzeFd+tdSO2ZJVea+bluNySdNB671CMifG7
         bepgP0R11ha0V6cMQttmElUrmacaHg1PaXblbo+Ikk4+52FRoWrY46GWAb6y0C4GLQw0
         rtHi71z6HLGxewLEcw/wAAngdWkyKXl1Ty6gdWD95sbJNrgJ9qa76faKbAtuntg0FX9n
         KKzGIFDKTziWCF4aWWII7ttsACCY9mk5qXn9vrMp8iUz5EBiDJns4tzzK6VMlvB9J71K
         ylBA==
X-Forwarded-Encrypted: i=1; AL+hErF27UCqsns9L2wXQ7Tf9lQa5L9We+rZFBz8f9s261Zm6r7AJWeRK/S5BY2fooU44+412UmJE5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdb/GL2lU8aR9T0EFvsLPejkYpvqhcsl7kOKSCwQSS9/C1YeXQ
	m3GADiB0oNIaluNr3EL5fn6CR92UHvPqgurxlObf7nJtxvHDqwOnxc8d
X-Gm-Gg: AZFdTZcVKOyIJpibkvKD1dBGnQmdR4NRChyoNFxCmEv94AOOFQgaxRSUEe9s0vEIgOo
	gNYfjXGUhNliuQvboODET3rdqUM7IlnUQA296WUMSFwOerR6/fiYHxgxVlc7THhoxbgFdFAdsfR
	yuI7VF5TTTl36VB3E3UHNq6LfTo1UycCk4jjR08gvbmQASPSr4HOEGLFymNPmLvBQtgwYrIGr6p
	bWvRUWNZJ/s/CfeUZA0tMhiTjiEYgxGxheKPaAkTQvAEe1fLtGCDnrMoLPigDfrNEkt2dJo2UU6
	TOTM330cURmSfKPzWc5xXOdWcnIc2jDNHkXDcxeRmirArPQYuMh5F3Jr9I5jKeJ5Ex0mvQbVi1B
	8fYPrWpfN/oPuic8jaZRBPQvDYWbq+TkfJo6tzv8uCiKQkhqvys6xNl4fETdPJd7Izi7K07fV+T
	lu0B5BY1Pjfg5UtZpyKZVJaGH0RI+/aT/73JrRxgToiqMmaSnGZ1Jv43WnlT2Lg7akZswXWhzJ2
	dhJkoIAAB/N9aArQdyontYl9bATtDvRzVCK1dw1nC45479FrSpdQKRMfj9upfgYV3DoijNtHCGm
	v5N3NpO/GTltEjZVqMiPmasvG72R2BwsuMfe+u9C9NDSERcwda/4T3suZrtx2ERYFRi4gHydfby
	kmQO+vFsSfMqJ0tNgfD3KtmY6
X-Received: by 2002:a05:6214:ccd:b0:924:9647:4894 with SMTP id 6a1803df08f44-9249fba1b77mr357066506d6.2.1798437991686;
        Sun, 27 Dec 2026 22:06:31 -0800 (PST)
Received: from WaitPleaseWait.home.arpa ([204.111.33.226])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92660890250sm89463336d6.7.2026.12.27.22.06.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:06:31 -0800 (PST)
From: Nicholas Gould <ng.contact.secure@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Nicholas Gould <ng.contact.secure@gmail.com>,
	Your Name <your.email@example.com>
Subject: [PATCH] ksmbd: always initialize struct msghdr completely
Date: Mon, 28 Dec 2026 01:01:30 -0500
Message-ID: <20261228060130.211528-1-ng.contact.secure@gmail.com>
X-Mailer: git-send-email 2.53.0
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
Signed-off-by: Your Name <your.email@example.com>
Cc: stable@vger.kernel.org
---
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
