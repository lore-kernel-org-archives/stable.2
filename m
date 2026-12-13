Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134915;
	b=asiQCvwtRfGcrQ5MJbqh3t5gKnkrlkSA45jpDBHDYuZIBSsZh++XwXxdoY7hxVja34PN
	 ppteNA1n/CEbuvKezoCJYPUVly4MjiT6QCPiw+VzBFO4R/4IBuBaktq9mlz5Wz2IYmT85
	 ELyXNQz9dDV2ZjZApp4ZV+raLTR6yL2iBMAO8c87obcIZxMwxRcFwBZxnlrDPBen8ZFdD
	 KlTAvONsCxQvF7Zi3JR3NtnxQBgkWXlwxOlNNbxasFUsHdEIfHSML+HEQ/BUJJF1XLid/
	 S0VyAZ9q10SK1tSh0p7FFsJxQrjJFVxPJ90c+YxZMpFa1Jv83kV4O4iBqemXb1cRjHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134915;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yqkYCC+hV7k/hok+wBynEXVFgyxBscdW/mNcgOtcLLk=;
	b=jCkkMJ/NjFNz1pPkf9/xoY2X992UUPt+Bt7pH1jL0tkg8Ev7U+bL8kTucvm6Dr6qEu6j
	 bZPWUbhCrZ+iLP2nItKTs0Gp0Fv3D3/XICsGYmbgsthbLOlnguxRUUgOYJR4og3+k8D9d
	 2fVke26lWCsadBy8caaPwNCZeKoWLxMtgTE5lrDac+jy4yumSkaKc9ruV58l2JeT3DCO1
	 nAxQsLykOnGsZMX1ugiGStjoiJ+zDg2UPOJGDMEwIMB12xSg72L5206Qp0A5CgzotTSgt
	 UbrkUrrb+qTrVmeDjJrWSzDZ8JG8eEPL3hc8nz5Is8+nRm97Rxn7fuEA2r5RLmwIAaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xMsBaEQB;
	arc=none smtp.remote-ip=203.205.221.164
Received: from out203-205-221-164.mail.qq.com (out203-205-221-164.mail.qq.com [203.205.221.164])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D73606A31D;
	Sun, 13 Dec 2026 04:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xMsBaEQB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797134910; bh=yqkYCC+hV7k/hok+wBynEXVFgyxBscdW/mNcgOtcLLk=;
	h=From:To:Cc:Subject:Date;
	b=xMsBaEQBRVOHVXiKKURfJlHyERPjTZPsPdp+LD3/33Vt1XrmaX10ZnYKQ4fAFS5EW
	 hn15wOXYSVHUch3bSVTAt0ZSRsTZEl1Ui6M8huyXWTGriyNu2Ib6cNXU4KwTKxhb68
	 CBOnjiaQrndgyYrn8X5iyGV1GIGj9RrwNBrHn53A=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 21630E4C; Sun, 13 Dec 2026 12:08:22 +0800
X-QQ-mid: xmsmtpt1797134902t74odu9qq
Message-ID: <tencent_7BF8BA57151B424BF0CC689D2D57A7E7EE08@qq.com>
X-QQ-XMAILINFO: N2tAbpslmkSCKzmm3YmUJYyWRrsgqwUlIFhdU1DO/i6nh5dd7guCHhvcfaGKi/
	 3T4w99kQSz2hwJm/lpO6xU1UdwgT/pgFz1sUtQXTB9hmLv4NdyEg9IKXNBneIvUj4yEeZtrmV21q
	 jdbEagjKe60vFgBklLcYd5/b/AYKVby2kESbyl34HVpOpKdTOIFO5a487jFY/mWQFPOCsmihVgwy
	 tTmFEPL/6JwMgIo01h2s6oiY3TVwNo0M1x2R5tofUjQdSur56CX5E4BVHULmGnn7nMmMyyWhhoAO
	 A2IQH1XUqIaXFlZ+pPDHlhpFfYpY/ex9jHyJevc4kWqr8gQOf6wfPQEV7zwYq0RKaA4HDPNi2/jy
	 PWjA55Yse//l6UDFbBTj5j0Bw1ZvYxTpixBqfEPB9Ak5C28pf8iDCm/9vPMxlVhRwNe6wnjrT9jH
	 9Fr5LKiiuXlK5c1Yg5nNdzTzwplXV0tik/bP7iHHYK4BhMmh4/y7TIp76HuI6/nb7GKHczFeWFwa
	 fBZ3Lh7moL3AOxSaBv3IuSeftj1ar1Ds911ypHNvw33k1qb1s3ilJeA/g7GHkV3qRdpS9kCZXYU9
	 WYjVyyUsMvjnCU3XVe3BRa1gtPAs0IaJfg30pDDbaB0W3rctpFYHWL99DlXI8FCHYap92enbC5ED
	 cg4ZN4owC5QuVf2G7F9NhW8I/PaldFq6LsESabFfaSsutuigt6ZOU94+k/PJ4QjRfA6L/8jE08OD
	 fapirhSR0hc1pt3WbpI1sHmM2ZR4wqZ10nhzCMHyCGbLXI10lGQapzqh5lCW8wvHjUAjikY2MDyK
	 /H0EduaQuRgX9A0rZiorMEJDWkfYtZLaamxQ9ffe5wBNDeVgig2PB+G4xkhPJKcU2lzIoE9O6Tr2
	 1NAWLz6pmhIJsqlFCNd+zoVg5Juyd9WtCVTh4y3KFmCFeESLVSBGYMFx4wkGb0MpzIDvyBwMF9+9
	 FuHK20xwaR3kmLwLMwT/WqSt7umyeeAZk+ZOxU8FiwIoHEY0mU+h1X7j7CMq4QTBffY/40YvBfwW
	 884gYJtGiAM1oT7AZy7jNErYtGtyteP7uN5Urk6bOJdmeV6FZTA5GY+oXISraQ5D/ufqNEA7zhrE
	 iZgNd7LU/THNB8KQBvOCkbBgqDGSncNjGdQqhj
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Jingyi Sun <1045704958@qq.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] io_uring: avoid 32-bit overflow of min_wait_usec in io_get_ext_arg()
Date: Sun, 13 Dec 2026 12:08:14 +0800
X-OQ-MSGID: <20261213040814.29669-1-1045704958@qq.com>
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

In io_get_ext_arg(), min_wait_usec is a __u32 value supplied from user
space and NSEC_PER_USEC is 1000L.  On 32-bit architectures where long is
32 bits, multiplying min_wait_usec by NSEC_PER_USEC is evaluated in
32-bit arithmetic before widening to ktime_t (s64).

For any min_wait_usec >= 4294968 (~4.295 seconds), the product silently
wraps modulo 2^32.  For example, passing min_wait_usec = 4295000 with
ts = NULL on an unmodified 32-bit ARM kernel wraps min_time to 32704 ns
and causes io_uring_enter() to return -ETIME after ~1 ms instead of
waiting ~4295 ms (verified on QEMU arm vs arm64: 1 ms vs 4298 ms).

Use us_to_ktime(), which widens the microsecond argument to u64 before
multiplying by NSEC_PER_USEC, in both the registered-wait and normal
ext_arg paths.

Fixes: 7ed9e09e2d13 ("io_uring: wire up min batch wake timeout")
Fixes: aa00f67adc2c ("io_uring: add support for fixed wait regions")
Cc: stable@vger.kernel.org

Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 io_uring/io_uring.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index d8491f86e480..63c5944c88b8 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2789,7 +2789,7 @@ static int io_get_ext_arg(struct io_ring_ctx *ctx, unsigned flags,
 
 		if (w->flags & ~IORING_REG_WAIT_TS)
 			return -EINVAL;
-		ext_arg->min_time = READ_ONCE(w->min_wait_usec) * NSEC_PER_USEC;
+		ext_arg->min_time = us_to_ktime(READ_ONCE(w->min_wait_usec));
 		ext_arg->sig = u64_to_user_ptr(READ_ONCE(w->sigmask));
 		ext_arg->argsz = READ_ONCE(w->sigmask_sz);
 		if (w->flags & IORING_REG_WAIT_TS) {
@@ -2818,7 +2818,7 @@ static int io_get_ext_arg(struct io_ring_ctx *ctx, unsigned flags,
 	if (copy_from_user(&arg, uarg, sizeof(arg)))
 		return -EFAULT;
 #endif
-	ext_arg->min_time = arg.min_wait_usec * NSEC_PER_USEC;
+	ext_arg->min_time = us_to_ktime(arg.min_wait_usec);
 	ext_arg->sig = u64_to_user_ptr(arg.sigmask);
 	ext_arg->argsz = arg.sigmask_sz;
 	if (arg.ts) {
-- 
2.43.0

