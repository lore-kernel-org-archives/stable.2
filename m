Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255005;
	b=VWdXsf0m70v4kQxff5bw+yudyQEd4xmLzfhIPYwd9mAWr2rtcc5uv8zMqJ6DX5g76+FS
	 Yb8+be3YbfvnPa9wC95jM514JfkDcFruUERJ8dAuJwnTxa3DsTxPj9eM8dysBrI4iduXO
	 EEHKbaxsw8ZBkYnTRD6Psiu9Nx9dJefYOrAccxTv3ky5Sjwqpgw54Ju4w0VypHUVyG4df
	 1lq8x94563ap/xZtKRwOsSZbLpMjvd6LUNNZ23ns/GBRru8DrjZt4pj2Q/j/aYkK/UkWK
	 J+X3oJ9uzH0ydoCDAhFBilL12E/ytJwR9GxP25a02Y7N1hGgf5fmvQsKEAGV1ZfdNPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EeaTuCG34dG+lsHmFlldJUjqungYst7yzVT6sJqbcig=;
	b=qgUuUB6IlFih6LGD5v8sudmw2VaJcnMiJaIbJh/p3OPFCUTbQ4+MtehXGrrxQ2IxR9MQ
	 SKCHCnc88WksQnMCCijJAH7bczMMGDZwYU10V8XW8sFWQpj0y4S+S4rM06ar2A1XiKL3n
	 nviYOftPs1eFacEmXaG13kqHu9Ryi3/9f0F+teUioZZTY2DktjYltx70wdrNVg3zrN2LX
	 MpL7IKr/zhBbGS06vYfiblnUWiJQe8cEvDDyYLNZ7bjbZw3xXd2l0MGps199HIM0Fpxv/
	 g7PN6VQEEQ7I8XK+2965xs1CbBW/xExSfV3Rj0G6+yJufkTHkHhJEvVoldg8tQatkeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=QYDLvCpG;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE4B606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE4B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=QYDLvCpG
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so2260841b6e.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798255004; x=1798859804; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EeaTuCG34dG+lsHmFlldJUjqungYst7yzVT6sJqbcig=;
        b=QYDLvCpGJDwO4lLcq2mDr0vCqKCenJcdqJlnGCK+uYuTpg54etUjR5ebmu34SwE7Uz
         +LITxZ6v1IQvRFJjrHLgkN0OpKnBwscnKwe3zDW+nmWWS18M7TSK6AIovJ0WRhJvlWtN
         1WiFEA2Su/2wcSF3etfG1/lIo/iYiO0ZjFX9zbstDup/vkZaGJYIIGFyp06eci8q8pcT
         860JP01wjXDR/4HIR7Lsd1es7MVX9O2afQVvtF8dR9TV2tz1NdhA4Jztl5MaZyWlb7rr
         uRNNYewhId6MU200AD1RlnWj9MxUg1AQu7De42vHzhFbtDbLVxbAOdgJnTj2asodcP3U
         Ahsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255004; x=1798859804;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EeaTuCG34dG+lsHmFlldJUjqungYst7yzVT6sJqbcig=;
        b=GUdloCQA2YQ6ZLhhOiyseE8NneU2D4NAsbtoITPM3JIMGQMiwqC7sKycX9PAtl3CMe
         cT4koi1GVKhFhzlSrysZLTPwW4GtWmLOh11ywCo1avip9fc84HnOIQ6knCU5rdDQSwjk
         HNBS5zxF2TdK47Bt5PSBqyiQqmNJOdoKigldjnyKWUIeb1ovAR0iFNMUu2r1u6NOWQbi
         OjLzluFK/bJGPMNlatHBZeq30YlQQ4o4UxsZFj/XmV0MwKTOYgbUOLOxh01tsRpbbha1
         Z74OyositJC02Lctp8lhjveRyhgXsGs17lZnRtw+we9YpNWJRFS/aYVcjC1fpuxDAH6c
         YBkg==
X-Gm-Message-State: AB4q+uHk7MiLOJ/afaV9OG+7hsXJWAmKGnfJ1Yhq/hcrokUNpMVPKpjD
	+4vZvxhcduWZp6qoUnp3lEM1jze2ez/Hbq7/ixK7zps0NB7Nm7UflLhqakTs8IkeVgh96tBojSr
	VUCQDNr0=
X-Gm-Gg: AZFdTZf+kz2xJv+wDBEUflQEhDa3dBE4l3Wpd3qlehvBHtML10+W9PIxzIu4AKCFk/F
	F9VmFZEjWImHz7lqadCxDG3pH0cX6gxP1YMX4XTDf66EKUe31IdhBoDoceKRIoAZSf6BV1QhAuI
	soLFYsO8foIt+qxmf/CZisdrDjC1XCFwgo+IdN2pjnnRB4DlvKYSH6rF0bPHSLYzF/UP7yfFIi4
	ObG6vZGkjzeJlMZbvdgXV7lc7fe44Ol1rakCMbIMM5zLEJRUeRrAeE7H7gJrbQ42xroR4eZDWwl
	RcTg4AjgcsF9snmdwuvt6xor+WRvYq08mgJcSukOHCJGCXPfnEr6XgvcZkH/pRzGvzkMd1JdgFh
	FuB9P5TWVECt2yMhBtwR9WOvwFDEnBBCezCYWhOfd3Q73dExZcMYujOqyOa6Rkct245IPTvuowW
	yhVpZ9YuxhwN9Jolbd1fElX2eDvjG4p/Buh3ZefDOJHIpQ5CUba13HVO6u2RfMxHfZZWAuNSSuM
	OL9vu27MoE86QcxfbgyQCo4foC9V73n7QiA4Ln0PuoYl4fDsZvORCCPZzZyaHgHS1Um0C/EfgYS
	6C1+R9kS81GwtzXa2w87szkjVyftvgm82tY3PIYh+cawgiof3zkDojxy+r/v/v5odh4avK/hY5I
	qCy1V2fBdADlxJF4T7uPVZWgpPfwXdJsnNqrRNaTy+0WHBqEIj/RO1uSY1g==
X-Received: by 2002:a05:6809:22d3:20b0:58b:eb53:cb79 with SMTP id 5614622812f47-58beb53d310mr4521250b6e.66.1798255004411;
        Fri, 25 Dec 2026 19:16:44 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm15222319b6e.11.2026.12.25.19.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:43 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 2/4] io_uring/net: restore msg_controllen on compat sendmsg retry
Date: Sat, 26 Dec 2026 03:16:36 +0000
Message-ID: <20261226031638.3146773-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031638.3146773-1-axboe@kernel.dk>
References: <20261226031638.3146773-1-axboe@kernel.dk>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit 3a3bc24f5a20461cf439a48310acc65b66dabf95 upstream.

On a compat ring, a retried IORING_OP_SENDMSG or IORING_OP_SENDMSG_ZC
with a control message can fail with -EINVAL.

The compat cmsg conversion in ____sys_sendmsg() replaces msg_controllen
with the native length, 24 instead of 16 for one SCM_RIGHTS fd. On a
retry, io_uring restores msg_control but not msg_controllen, so the
conversion runs past the end of the user's control buffer.

Save msg_controllen before each attempt and restore it after.

Fixes: cac9e4418f4c ("io_uring/net: save msghdr->msg_control for retries")
Fixes: 4fe82aedeb8a ("io_uring/net: restore msg_control on sendzc retry")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261205104854.1207958-2-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.6 has a separate io_sendmsg_zc(), save and restore
msg_controllen there]
---
 io_uring/net.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 4f4a386d6a33..ce0627f3fdb0 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -413,6 +413,7 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_async_msghdr iomsg, *kmsg;
 	struct socket *sock;
 	unsigned flags;
+	size_t controllen;
 	int min_ret = 0;
 	int ret;
 
@@ -440,7 +441,11 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 	if (flags & MSG_WAITALL)
 		min_ret = iov_iter_count(&kmsg->msg.msg_iter);
 
+	controllen = kmsg->msg.msg_controllen;
+
 	ret = __sys_sendmsg_sock(sock, &kmsg->msg, flags);
+	/* compat cmsg conversion changes it, restore it for a retry */
+	kmsg->msg.msg_controllen = controllen;
 
 	if (ret < min_ret) {
 		if (ret == -EAGAIN && (issue_flags & IO_URING_F_NONBLOCK))
@@ -1291,6 +1296,7 @@ int io_sendmsg_zc(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_async_msghdr iomsg, *kmsg;
 	struct socket *sock;
 	unsigned flags;
+	size_t controllen;
 	int ret, min_ret = 0;
 
 	io_notif_set_extended(sr->notif);
@@ -1323,7 +1329,10 @@ int io_sendmsg_zc(struct io_kiocb *req, unsigned int issue_flags)
 
 	kmsg->msg.msg_ubuf = &io_notif_to_data(sr->notif)->uarg;
 	kmsg->msg.sg_from_iter = io_sg_from_iter_iovec;
+	controllen = kmsg->msg.msg_controllen;
 	ret = __sys_sendmsg_sock(sock, &kmsg->msg, flags);
+	/* compat cmsg conversion changes it, restore it for a retry */
+	kmsg->msg.msg_controllen = controllen;
 
 	if (unlikely(ret < min_ret)) {
 		if (ret == -EAGAIN && (issue_flags & IO_URING_F_NONBLOCK))
-- 
2.55.0

