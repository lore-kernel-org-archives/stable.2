Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254883;
	b=DuO4QeLXYd4BUaD8hYLgcWwj0BfzTn84jyAQaZFcZ7zfEwi8IEsP3FNa/SeKAFgBhuCA
	 fCG0dE9XzjlYZxxTZvhmE8OMTQL7RdgBPgw67fritKJ8KvIlmRPoolno9M9t5dioDaXkC
	 7j3IIO9fQTlglBNsW5Q8Q/oAuU95bnidmbMfiD38dtAjj/pFre5XE66bPEkKUJEONzy7y
	 xWCHjC20GYf1VCqp6NzeVERd1nnDyEAE8v/6bda4ntOkr3No0R3eAaTi6tW39xQLZKay5
	 fXqoI2aDnqJdfY9R7HXTM+kys+DwHac7nVIAY99upoMeBSk4fxNunhiXliyyioBYSSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fug6nKfPneWp++uSvnuubzjy6ENvv9HAIuAUI9a4b4o=;
	b=Co/xTUo7aKwKfT94ION3EfJBD7RbIGa36PumMxFiKIM5wzshLi4FHp3Xj/h2FwnI5Eeo
	 HLIC+i2wo4vm9F+48yUZaINz/c5/217FjTjHMX5ZIyP/6SnaH+5LRBqBgCIG14wgLEWnu
	 MCj4CnOI3h5UEFKdH6M26D5MtXxrIjS67swcZhuxtx4WxGVzVx+idtmyzIbFN7OvrAr7Y
	 wNcfMrblQ8c36b4SCmf+x4+N9oYYNP9VD4xdCd72JtM0QbVU5DhzoSNEbIYo1maODz3xC
	 fVeh/uFeGcaCgl2wXTOtDbziOw9ho5YyzGQ6Gl30SeAXnxp7cGAEL536bPnK/8myjaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="lsDOrjH/";
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F70606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8F70606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lsDOrjH/
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-865d82bfaecso2406075a34.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254881; x=1798859681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fug6nKfPneWp++uSvnuubzjy6ENvv9HAIuAUI9a4b4o=;
        b=lsDOrjH/XRPe2DlpEWTDgOxELZd+p8z+b+yoiOryijLQAQe2izk4K6lS7/N1EZkLH5
         P9dRQua545GP9HUAvcY1LlwhA6r2yhFg9FXVMhSn95VEed1WtF+EnvoBPWdjTsmvn7m1
         XEFHDnnkBKrsBMeYYAWhD3xNApIlvdtqi+b9XWqwPVooLO1Idra/at8dqBJ52mkBoxRw
         9ZDfkQb+fevoAJZa+H4XCOCwKBzKMKn0HwYxjynM9mAsZU05ZmlSykeb6cS7UoeDzHer
         XJYTNn1ifz34+hZAOIp9oc5MOziA0RhheSGaF2Xjjy6C6bH4U1t5V8rUXAH57vGuhEeQ
         ZEvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254882; x=1798859682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fug6nKfPneWp++uSvnuubzjy6ENvv9HAIuAUI9a4b4o=;
        b=z/bwdyFU67OfV0/UY3w6z3NYhsktzVlSyZ1sr9syzFV6TXOS/HmI6ozYW+hTFy3faa
         Ykovyqa9vnYROKZTOqNJjxLKDVC4MuwHP5BnsS4W/TyUu297sZC58O6laRJUUhA1HOiS
         WJYnuWtJzE2kYsdPukPja4zDE8hSK+mm+ZFqMkCSul6P5RVmRmqF6Uzfw3DpcKCCoXaE
         hFkasOJKVoFou5FZkiAAr5OkHFZY14OgXFE5sZG61GdMhdiYKyHh/Yq2MQGTBmpjRoGJ
         1cn2Hvq8KTSn+rtxUOmdirAWXzE0VPmqEh0IgfGAaAUEjrx4LyQFUBBpPOH3HDV9VgKE
         b35w==
X-Gm-Message-State: AB4q+uEULqhSQh0dK7jLBhpN/pxrHKYLMCuEE14Z6ys7iLs/9+6nxTer
	bnGBzBbMn1VVB/ElwGhOdz1sIgj6P1Mmk/zCzkrTuQjJ/pz09p1ZxGvhQGR9Mh2aLqDSGOQ8pXH
	+R9454fI=
X-Gm-Gg: AZFdTZfYscJy0ykfylMy0S4cKzL2HFPUna68H4mmd/syzDzo87NtzDVTemSw/y2bwDE
	Q2KVBrj+NlgNtJvof48AY8M/SI6SIj541et+pyM3KaSENEuuR3boXCAkgEPhtRpaQZz/8dfOgGf
	uWyADKf3tKjh6VNLIXUlWpBhARKg70iAMBh9WsSIExzy35ugkgw+SCz4s3txXuL7J/vVWwjFJmx
	kyowZZpOmCch4svyNmagkHDA+yFnOntkIr2ZoZA3A1i3y/YdVFrlRmM8mBbgGDvTmVSnboSHnXB
	O+Qi3DSHWl7SXYpLp1g0IsVd9QGtQaVfEMZm0J2l0Tn9aPlP7s3WB1AHEV+xllZpJSFbFpXMaFR
	ys9xOqce5vaiR6a4qgZogkPuBO6T3W7tYWY05QqPO9QcctUNlwNe+UZC7dBFg59eVl6gsp5LnR2
	SI0e7sy3w35vx8FRLmRaRcnigZmJ11Z2GWgiiAusWPjuej/h5zUrXyNxqrGIAO0JT2NpLCPH3lV
	l/2IgB4KIqIKbD8Uz1ypBToxcJ8maxS4pB8O1AQvUPGHToffMAwv5zqzxrCbUZJ+6CSTleHpmil
	V9Hms+392upctMr7mSbDbXmHZ8MzRCavr/5gnc3vUqSyaCrHDFcmy7I3TFkR+4d2J3TRo/CpbtQ
	4Cr6j6Rs200VL4/AZOR8qBGap5/IrTHsq6lktAZWErGrYlqdJIyY+FJ3JbQ==
X-Received: by 2002:a05:6830:91b:b0:826:b77:adef with SMTP id 46e09a7af769-8668400fc68mr13396523a34.14.1798254881685;
        Fri, 25 Dec 2026 19:14:41 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:40 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 02/21] io_uring/net: restore msg_controllen on compat sendmsg retry
Date: Sat, 26 Dec 2026 03:14:14 +0000
Message-ID: <20261226031434.3144574-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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
---
 io_uring/net.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 7ba978b36d0f..b08608877c41 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -549,6 +549,7 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_async_msghdr *kmsg = req->async_data;
 	struct socket *sock;
 	unsigned flags;
+	size_t controllen;
 	int min_ret = 0;
 	int ret;
 
@@ -567,8 +568,11 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 		min_ret = iov_iter_count(&kmsg->msg.msg_iter);
 
 	kmsg->msg.msg_control_user = sr->msg_control;
+	controllen = kmsg->msg.msg_controllen;
 
 	ret = __sys_sendmsg_sock(sock, &kmsg->msg, flags);
+	/* compat cmsg conversion changes it, restore it for a retry */
+	kmsg->msg.msg_controllen = controllen;
 
 	if (ret < min_ret) {
 		if (ret == -EAGAIN && (issue_flags & IO_URING_F_NONBLOCK))
@@ -1602,8 +1606,12 @@ int io_sendmsg_zc(struct io_kiocb *req, unsigned int issue_flags)
 		kmsg->msg.msg_flags = msg_flags;
 		ret = sock_sendmsg(sock, &kmsg->msg);
 	} else {
+		size_t controllen = kmsg->msg.msg_controllen;
+
 		kmsg->msg.msg_control_user = sr->msg_control;
 		ret = __sys_sendmsg_sock(sock, &kmsg->msg, msg_flags);
+		/* compat cmsg conversion changes it, restore it for a retry */
+		kmsg->msg.msg_controllen = controllen;
 	}
 
 	if (unlikely(ret < min_ret)) {
-- 
2.55.0

