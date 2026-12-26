Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255021;
	b=WQG0ujsJteatEYHw0j0Uth9NKOTCV/WGCXdFgzh9oKXoh972YtFG3y75MUmqp5u2jxOR
	 Dc0ANrSlk3qUOp0tvMcr2+hQGRaxZU/OZBXfI3wMDZ2LR/QwBbv+P48oeZixM4Rx3mGdA
	 1NaeRxKGrn20so8X033DtrG7A+Mxzx6Rhk7MTKvBg5CBtZ+OuPbz78vrY9vSin402IBde
	 V+wOJzx6u4Nzqw6P4uxEiBE6m7d1JJfyjDCzVa9gCJahXFl4YxTU4F++qToBnL5wAOros
	 QUO1pDIp7LUvjnZLTFfV9cWzz9VeQQdp9HKHH8TPsfHYOwJjD2EwaBxajK4m2yg1O2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yoXoMg0IypPDQBGU9iPlwMykduawwz+zAbh9XQmDjss=;
	b=lc9iWH+Zcpals6Mo5bevBTqg4uVyF3ixPdNu+59kVW8w1BFRkI6CDW6+StCVkyLzI0CD
	 WQAEwra6J52/Zp6k62Ac0SdS1M72uYSGOX17wwugmFJgTQJrhjR85qHJWKeuFziziDL9N
	 uUk8B+0yBnsNsVrZpPrgQfEpFbrAQmi8GoyOFzf9/Uc9oSxwjpjOxV9O/d9ctlbhXQg3u
	 UlJaRtWnXz+KKqDOiIhHEusVCXI31hPBlyIwd8XhU/udLPnpP0+yaYbrhcQIaXwSdGrap
	 e4Ty8ftL99G9WP95rbzt6NA2DsE34NQe+jl1EqkI+8L6++TVGhJXjBPngcWvI44bZrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FaAdLGtl;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148AD606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 148AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FaAdLGtl
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-475920b9ca2so1206375fac.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798255020; x=1798859820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yoXoMg0IypPDQBGU9iPlwMykduawwz+zAbh9XQmDjss=;
        b=FaAdLGtl5UblOCmGt5Ev76oX2Md617XXjdi7v+6N/wDscnMMPFWsMBIzYP9uRyqMnp
         vxwKwJjM+wcyjKsrUpa0kQaQXRr7vYQ4ddL6fL0FUNjX8ZOyWVW22whpWLh2XlZgaeBe
         tVHWA8K8v9/Xvb5arzEDkhaJlF3rtlQY02ffm5xpuY1oedP+PbSz1hgwS+r+Z/KA/AN8
         dwvu7MckJBo5pIGD6hI6vIAkFx/3zr2b2caEO2LK6dsEQLDNNgy3fwtQAABj7AeeNJj7
         TS2x+cImyI/ihq6yUOvVw+gbEhKSzWD6w2jg4nbj5vWybKR7cI8Q25474fzYla3cWe6u
         FRoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255020; x=1798859820;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yoXoMg0IypPDQBGU9iPlwMykduawwz+zAbh9XQmDjss=;
        b=S+GS0jF+sxVEtNjr6PS6RTFIlcohzMQTjJhPHc2eDXPrDYKf6oXieiix1w76XiRfQd
         b9VWY/iw3kyeVNavCu6C0YD2b+xCjAYIn4/vWDL6PikSrhCXW96O/AFhoNNyfabrqxLL
         GCtxhfCotF/y+tHiHgFNWUlb4u9naXVtK0DjUwvm33sFtH+Ctz7BU1Q6Mn+TzvnpOBIr
         RYUgnvSKfnZ0eqQzAfRiYkDHD82LbEYuqNNonLco7i+KQ8zk2yoEvJWFYLuTm5X0lXr2
         DHGy7HQuGzUQAN6rIRq9MMhpm/Ow9y/ISXyztYt/9GgA9JcVcW3yfSjHXtwJC6qqVXzO
         q2tw==
X-Gm-Message-State: AB4q+uG23y8PuQAsZwIhuYzMm5VbWnlBBdTU19bFtPJ8QllbqO2dCmHT
	OhGZSu0OV9N/nVRPCLIAggditYAXdSYRHGk58otFCSoisB+9KZq67nyBRXyuCDYpJknFr9RhhIQ
	e2LG04WE=
X-Gm-Gg: AZFdTZd8yyzy35da8uIf+IlMEvdzaR+0hZK+OSzWgK/Im0+jIacGtJEhRr6QFOgYhQk
	6DYuwrXttckZcYvLrysoFLTxSpF1JtGqj2sZ4glTD2coCvCPPopetqg9JfOGG3fwe2wPDBjw72a
	T29V6Z1uUHzZPs+ipmuFdqeoXc9uOLlJg2q2SwTpVT8Qg2LIcGDFqvo25c8iAyhf8X1sLSF7IOF
	ItJO71Q3kCd1wTl7978/CNDCMTK1zl7cKk4BL/eYGnSv5is9t4DA4+pnVWIiie9uziFVb5E5z09
	zKbYJ8iJj8ASFF+FxctAgkyr9RMwLToDGP+A5J/lKon8POlTkSd15vcyBm5kZRDTcrv9gwHt43a
	xpjeWlKC2YkRlA9mONOXe87TMWHtgdRYaT4vHjdmJiLk70EyeiOUa2awIv+IYuANQmPfQ4osv3a
	pYNYveKtRiZXEsFkMlhWKOzrLnHBQAj0XI8syNKOKnGFacK+SIsHr+DJdZ5AOCYsh2Dtx0Q2Yw9
	dsJGZJxqzOQ/aO3kBeVifGSCaLuzaSWj+SATPJKnlh7c0vi+gf86PUoRkvnTotmafZvcHutI2NF
	j5vhtbazNrI6vdpcMQHEQytL08/DdtC6aEj0yPeJLd74HkaR+tuyYRRYMVkZGmdVmJUfiAkC7Fl
	LfzhPihQF9fu89cv+u8BjwoSJEwnZb36O/UcQpdaqOJBz8l2CrOH7E1JlFw==
X-Received: by 2002:a05:6809:102:20b0:58c:98eb:aa31 with SMTP id 5614622812f47-58c98ebad1amr3482506b6e.52.1798255020081;
        Fri, 25 Dec 2026 19:17:00 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cacf9dsm15522647b6e.4.2026.12.25.19.16.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 1/3] io_uring/net: restore msg_controllen on compat sendmsg retry
Date: Sat, 26 Dec 2026 03:16:48 +0000
Message-ID: <20261226031650.3147419-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031650.3147419-1-axboe@kernel.dk>
References: <20261226031650.3147419-1-axboe@kernel.dk>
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
[axboe: 6.1 has a separate io_sendmsg_zc(), save and restore
msg_controllen there]
---
 io_uring/net.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 4e06ecbf00ac..8af35aaf2114 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -385,6 +385,7 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_async_msghdr iomsg, *kmsg;
 	struct socket *sock;
 	unsigned flags;
+	size_t controllen;
 	int min_ret = 0;
 	int ret;
 
@@ -412,7 +413,11 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 	if (flags & MSG_WAITALL)
 		min_ret = iov_iter_count(&kmsg->msg.msg_iter);
 
+	controllen = kmsg->msg.msg_controllen;
+
 	ret = __sys_sendmsg_sock(sock, &kmsg->msg, flags);
+	/* compat cmsg conversion changes it, restore it for a retry */
+	kmsg->msg.msg_controllen = controllen;
 
 	if (ret < min_ret) {
 		if (ret == -EAGAIN && (issue_flags & IO_URING_F_NONBLOCK))
@@ -1236,6 +1241,7 @@ int io_sendmsg_zc(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_async_msghdr iomsg, *kmsg;
 	struct socket *sock;
 	unsigned flags;
+	size_t controllen;
 	int ret, min_ret = 0;
 
 	sock = sock_from_file(req->file);
@@ -1266,7 +1272,10 @@ int io_sendmsg_zc(struct io_kiocb *req, unsigned int issue_flags)
 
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

