Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254979;
	b=d3O2y0LnFr9pCPDoWqBMkZEw7gvvJCLGL9QbWkdkSIzmvsLTozWBDSiD+8yz4u+GqzkB
	 aoE0KACQxNesI/jUHMenZYfTo4sIXbWkhGhFerQMg52sq5wtadZZjQpAYYjMTwMochSuC
	 4qqwkmbefDEEabm0ZUEK8GklWSQFvGZmrUM1bnJ+04y2utuc5WLP1hF5PinO76qM3aeyk
	 GYU+BWiv8NZtH/p/zcQrSPtkCFcvopefQ9tOc+dy1WKtz6JuOKaNY4DMH4SUjcSO6pYOW
	 pMCLAKdiweKzpUydRdZhAXAJp5PUxjEoCMnQtADW9hrCVtyVhkNik1y7Nik1Cpb5Adw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IRdC5c0gRwBv3Bq9UcSJxe8i77hrspw4ldUuKoJ//IA=;
	b=hnTtP3in0SzHVOwFDYSGcgl1eOw1cMqGzfo7gnYQOL30YsmWmjCSlq+hJJsyQV7Dvcxv
	 2NjP++x+Ggwj7jO6GiNd9gvM5JW9X9Bqa+vRgrVOrgLVdbjQb2MQsnZKuxflVvifp4y3W
	 ODFBfZuIObeFw2O7ebPEaaDfajY7Yw036ihMHshftPpF2qKIIibV/WQczZFYRHi/R4a0j
	 QhV+oa5uDpQGio/WvBxkrFb5c4Kvns62YndpH2sYOQ8DZTPTTVvXXmaLrFSzsyjtqce3W
	 LqB6J/GHifrcsR7g7fqkzwtgnkwccthKkDQDtmz9LAxvwZ2HPV8URjpdePIu9GnTvzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=F+uq2F+n;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD23606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CD23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=F+uq2F+n
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-70bf1671c21so2394804eaf.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254978; x=1798859778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IRdC5c0gRwBv3Bq9UcSJxe8i77hrspw4ldUuKoJ//IA=;
        b=F+uq2F+ngNWz8DGbnJluNEA1iQHmOn2gW1FEPQ9A7ZMGBmJ4uFQK7woS5NhaYNebkj
         lug7IMPIe3V/Rqj4DBvxFAGDut28JcctqK5fmZSxaAAwvVvXawmFdgg1g8et3zDL3EtB
         DGzPKOW6L/3ImA2fAhhfOMw+opJ6UqKkEKeM8aNaRJdphZesThI+TLAm8AruVbWg09JY
         WO4q7jW0GrP0PGejbYDUHZ1BLK7mqqB+roN2uT9z6I1WBFJmJupm7n5HKzFthAJfqNFl
         sZFZvM5wlj7nUFqvcvbbGYEMRa5dL85vvurvKRQV+kQhandKlMpnel9msNBVjGSGgT3A
         eVoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254978; x=1798859778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IRdC5c0gRwBv3Bq9UcSJxe8i77hrspw4ldUuKoJ//IA=;
        b=yXVURXOWXmLFCfjVbcl7fXwRHMdytj043RbRpRw61MA/HKhMFwPGm+Oe/nOfBGFlab
         a/miqLC6VyI/gtSH5ZY3/BwmnvPbPY+MVLQhrJKMyhaGShTZtF/Crd6HGfu1mSOBjJW/
         ugIZEBNN1qfR7XcfrO/HEDT/gkelj+PJPANTt485GBT8jqwWcnJo5drAEx8PD2lIL/RR
         a0S2ZnjfkRr5H4+KrBk91WXK+d0ty7TxYXxVP1dkWZBgcES/VLtFnrcUBiRASPmNHmTt
         xZ65Bn6nOVZgCYeuNNJYXcWQYlyKYxPIPT3ZE6Kt/h8I7k+hNtIVOXN508H5od+wCRe9
         Henw==
X-Gm-Message-State: AB4q+uFP+vSIvpoWsvqyg1e5B8C7F27NtVyB7L7Sj9nj00Stb01VPgKw
	cUlmn7sYht2977l60qj/ogLZwzoCSCmvGxthpDT4m8/VBVQxFArj/uJgPaQuyrze2+yNr5MUL8X
	3qwOwJfQ=
X-Gm-Gg: AZFdTZeUW9g4ebEisH3P/KMFYoTSqibr+EdZByD61sKeb325K/Caji84rxA7F3e5X75
	wihlgYcp15o/q3j76u2jlmAbn6gnq2U6zqiSPP3Ec/BhBizoCP32f7UPFGlvSycxTkFPJgwnccw
	Uj4PY3I534OpCMvH9HzIbCMG8/mWaUjTXph6Pc/4IrqXGaU+Zo32cOWABq8w5Kqs8kzwQjo78Fj
	rOZi2F6bZqEegTCxtQ50mBicFwhDlgaKMwfIOmD6nxssOgvSlHIx+faDoGN8J3r++MnoFHUiPhn
	Ir+4inOI36WNTHhlGFzgM0cyjGK8Iz9d5uTLm+eS7Q3i7AAbRHvtYhpz3j8hHWilHduQvjk4c46
	o1Q/nPGpT1lg9uREMEGFP6wDAhCm77b74tkAU3tirWCr7q9XpQ7Hq6AdOdoDW8H9Hrmro1KH+KF
	WsyMDtOsUW1uPsFAg6i0P7zdHz/iTwKrN33W0c0i5LeAB2zrBc/gD4ICp041bEQjlWbtIgKTGGh
	lWA7v7ipPgSU6x879sElIGllvPq14t6/p29DClS+Ph8P35+VbeQwy0vvJ0wbejTLKvGB3vQ6s26
	rcSuqutQiYGt/PyaDNsUXdx+4dz7Lfox4KOcKxUSXb2sz1pu0tt1w3idGe45Xr21aHwxeu9Wn2z
	cKW79q4K6L5UX4fi47jZYZjGAJ9Hzouo0pau0KkdNM6Omy6JkU9eAgq9eMpU=
X-Received: by 2002:a05:6820:4d01:b0:735:fb5e:249c with SMTP id 006d021491bc7-73abcd62ad8mr10493768eaf.1.1798254978091;
        Fri, 25 Dec 2026 19:16:18 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:17 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 04/13] io_uring/net: restore msg_controllen on compat sendmsg retry
Date: Sat, 26 Dec 2026 03:16:00 +0000
Message-ID: <20261226031609.3146085-5-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031609.3146085-1-axboe@kernel.dk>
References: <20261226031609.3146085-1-axboe@kernel.dk>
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
[axboe: 6.12 has a separate io_sendmsg_zc(), save and restore
msg_controllen there instead of in the sendmsg branch of io_send_zc()]
---
 io_uring/net.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index db693e150c03..b14dda95aa9b 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -569,6 +569,7 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_async_msghdr *kmsg = req->async_data;
 	struct socket *sock;
 	unsigned flags;
+	size_t controllen;
 	int min_ret = 0;
 	int ret;
 
@@ -587,8 +588,11 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 		min_ret = iov_iter_count(&kmsg->msg.msg_iter);
 
 	kmsg->msg.msg_control_user = sr->msg_control;
+	controllen = kmsg->msg.msg_controllen;
 
 	ret = __sys_sendmsg_sock(sock, &kmsg->msg, flags);
+	/* compat cmsg conversion changes it, restore it for a retry */
+	kmsg->msg.msg_controllen = controllen;
 
 	if (ret < min_ret) {
 		if (ret == -EAGAIN && (issue_flags & IO_URING_F_NONBLOCK))
@@ -1547,6 +1551,7 @@ int io_sendmsg_zc(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_async_msghdr *kmsg = req->async_data;
 	struct socket *sock;
 	unsigned flags;
+	size_t controllen;
 	int ret, min_ret = 0;
 
 	sock = sock_from_file(req->file);
@@ -1566,9 +1571,12 @@ int io_sendmsg_zc(struct io_kiocb *req, unsigned int issue_flags)
 		min_ret = iov_iter_count(&kmsg->msg.msg_iter);
 
 	kmsg->msg.msg_control_user = sr->msg_control;
+	controllen = kmsg->msg.msg_controllen;
 	kmsg->msg.msg_ubuf = &io_notif_to_data(sr->notif)->uarg;
 	kmsg->msg.sg_from_iter = io_sg_from_iter_iovec;
 	ret = __sys_sendmsg_sock(sock, &kmsg->msg, flags);
+	/* compat cmsg conversion changes it, restore it for a retry */
+	kmsg->msg.msg_controllen = controllen;
 
 	if (unlikely(ret < min_ret)) {
 		if (ret == -EAGAIN && (issue_flags & IO_URING_F_NONBLOCK))
-- 
2.55.0

