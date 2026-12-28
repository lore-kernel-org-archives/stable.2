Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438590;
	b=paiao2dEvXP0qafPso9ICR0ATpmKbm0LtwMMlu6Q8JObCDUICC0F7H1xCTT/tBNX4Tqf
	 1GdKXePUt3+DNvvtdHafQkrW9wgiMF2mT8kYWJZOQ4UOgq9hGY9T38TKXAWwlRcaawHul
	 ONzRZwcvNYUzwy41ePJRtz8+ueHm/eCnBcnjIYLq906WQKr/MapsUjIgJqHx9WuFeoeDv
	 OwRGrAfor0FkgIrwELnrQdI6klxnTqUXKvOunGYxDd4oGeyKKCl3C5vpCllNQAG7LgBYf
	 CIdsQ4kpKTEMKjI6ILhZHIh7iW8xgVTEqcHVjkdmIZ3xTa7ewbqeAasgGs2P8ksKohQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FVQfgf4k8fMuqcMPSa0GvkBVIF5DFPvosiv/Fk4rWdU=;
	b=U4SF32jWI8GISrbBKMXj/7AzXWRhahX7EmXCSU2POYBLfmEHf8SGrVo7tnH0AgCQFcch
	 /QO6SybZMReABMfccKK93Oyd1xy9jp1779FihKZ/SgimQn5zrZle8nVwN4TqpwAUn9fYG
	 bvAVKAf4KjXal5jhyEm2tf8w5iByA+AAEvCScysVLU1dsw9K0pU8lo4UE6lyFvZlzqdh2
	 6N+NuzDZK2roB7QL8K7ZweF7nrJXet7SgOPsAXih5xs51IBV9+AAscO9RRchZBWBPCjaC
	 2GozDxtwUZrZ2N7GG2dyijc6q0zOy98uKtuzhXvgwT/uxe8dr01lkYdFGy1rr5CJwmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M97tHzE4;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCAC606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 06:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBCAC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M97tHzE4
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-95270c9b52eso568858985a.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 22:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798438589; x=1799043389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FVQfgf4k8fMuqcMPSa0GvkBVIF5DFPvosiv/Fk4rWdU=;
        b=M97tHzE4IjsxqT/e8/WByjtQYpZioIcxa6FNMrB6GeM9kP5AULvTJBIz8PVCnw20uJ
         qASrlwGOuVfzvCf5XdO3QEDH/vw7b15TMWWjbU6U4ZwteVZtJM0cTq3ePxaIQdCE2t2O
         +uhA2Odsl2RrGkw5KqXQIKy+8mzE1sB0gK2mbuaX1hpMags3gfpWJwHIfxXApO1TbFFs
         QclSojRPu0DEJqSvb4K5T5yrBDV+lkaZC07Juh+DeEKdcc+oxV6DTgjyoBpeou8fHBNW
         fNoA4CyWEG9m68S7H+hEy87nqByj9T1Mn60o1alldfgfnmjW2iu9hi0xSdBNDEexxpxL
         Slww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798438589; x=1799043389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FVQfgf4k8fMuqcMPSa0GvkBVIF5DFPvosiv/Fk4rWdU=;
        b=xaPD0iFXn6R32kh4TXjxYjabYxCwYvtcXYlkWVdA282O8yGWx6PLqEz3w0oAJRYDey
         FuG47J46iQYEKBRfUtFZ66S2s8RDPUovkvTHbByxgS01R/Nbn/2NLa4UJHpR/tmRAMZM
         fYWFmKpnxJ/HFYkNTDCvw23QS9aMvZeRgRH8rsdp02e3C2t2JEF2P0S/91kTDRrpG8Nq
         +QpJR0YHlpa4Z5bPZojBvaqRyBAQcbNNML8egPqtyjDlWCARKgz8Exr8A5cDroxF6SXg
         j5Ag7iSzyemaCBVASpGfTlczxWVSshR/qoW8N/IUlQe2rtRtm8K5ldZrqTZipJDx5rkw
         UBuQ==
X-Forwarded-Encrypted: i=1; AL+hErGnVnkwpfri8tGqn9nDDvMsmX4QbvDUa0CeT6rGX5xravAVtwvlwHEQ/akq+rTUFG/AVELw/Ho=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDF0EQeDYAQOReWPwP/IpGB31JpA9/Oyuqq4e8r3pZtzNeaUHn
	8YlodK90S3iJDUXHmYwa1BuIidv9jEl2i9nuh1+lViZB0IEGjhzqKFj3
X-Gm-Gg: AZFdTZcpHxPl78sn2PAncmzMTvjjNC1LFzvMRWG0JevZzuYMP9jNk27JPH4i5Vovzrx
	OONTgrCMa+SwDEkVWam3g/cywyysU3XvrJscUIwuKNNVOSt7BeN2/YiOnPVSmmSw8YlDk7faqtm
	SrmlapM91yCBkPap8f+xi3Ctx0JaGV8Ix3BuBa7I/cOU02uWCTZPuInfuiStcqaopAzCgQgyz+b
	+gkK3IeWqCws4AXnoHf8hNz2D0SpOH5GkHT2zfZkXi94fwdtxGZH51ZsK+Vq024jr4uZ4daO/xo
	LTR5jovynq+xqmzEkEFZvJjN2zk8ZU/PDNLVF/0ICssQ76rLJpEaI4OWzUgh6nP36Kcto+xj/ja
	Qu+8sWsbk7vbJg9bb/n9HE3dMOXstagwe1Q5mTjWp1NV23LPoYYRnvASGxnvH1WPXITv6ZHY4Vl
	3vJAvznom4u4dL3M4c9MZHkWkwDPpoovDfAuMDo3rNbQMtNVAFV4HtLwNv9uwDbXDCSF/idMLCl
	+vRBqlou56j8oukG6Q+lKOm0ONrx48wbZGzVyUbHYZzKKdi3WFFikTmFAJ6VZbGe/X/0tTNSK9C
	DerEyEDpye4bSc0dKYIzTnFKVgIScAh4L8tMXcv0Oq8W9SrHynIdLJXx5Qjy4wfrKoLfYizkHZc
	MBxk=
X-Received: by 2002:a05:620a:1a26:b0:94a:d3ae:4a25 with SMTP id af79cd13be357-9562ba34369mr3577939785a.70.1798438588843;
        Sun, 27 Dec 2026 22:16:28 -0800 (PST)
Received: from WaitPleaseWait.home.arpa ([204.111.33.226])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42a410sm2050849385a.16.2026.12.27.22.16.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:16:28 -0800 (PST)
From: Nicholas Gould <ng.contact.secure@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Nicholas Gould <ng.contact.secure@gmail.com>
Subject: [PATCH v2] ksmbd: always initialize struct msghdr completely
Date: Mon, 28 Dec 2026 01:16:25 -0500
Message-ID: <20261228061625.227764-1-ng.contact.secure@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228060130.211528-1-ng.contact.secure@gmail.com>
References: <20261228060130.211528-1-ng.contact.secure@gmail.com>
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
