Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254929;
	b=uspQm942KuCNErIWMFSfAstm7z+DQp4J/7OGW6ziVphpiGaxhP068OW3GmUGXV23kfoD
	 x/tRfNNpRJS9H2Nt8Eib8EYQMcSWhORO53/7YrjewEnOZJVJVLUpLaujfDcAZ6IyTfEBq
	 MfS2hU097PWJNrYLGhHYR7hQy/3va8CJwfFV7voWrxvPolluZ04O6MfRTDu+spi/An7Oy
	 NIB91R/bNRBKXbofGCXsXzbSIaHIN/XUu6XXdpnlypbccuVymLlNr284WbbYpYutP94mS
	 rNVYKBtIM70cn/ESWRNNmjvaP5fw7VgPQoUEGPn57aG+DHjGeROe93uUWxtDr8YqpwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2WK+6SX9jHyboMFhnftM60/GIras31TFxNXRNFM3C/E=;
	b=34m7WcvGlc8XRdh4pEHhRq7TSeGsmYcXuu1ul9Slo3zdwKcnGJ551VuAzSafD1wiqamb
	 gXZZ763wFQx3K61ePtlSBNWo/2UDAgS8N09oOGh82XcqH59y/kSXBbJM+T0tU3SkySXAE
	 gdqeaVUAbZzzR+8yXInubGJk+EDEpcY9zlI+FUXbaap2lCQon+zv+Ca0f+teDn1nFEPQV
	 w6UEZMHDAfLv6iSPrwuvNbCUsNDakd8lgxQveMqeiYMfuaquNlb62Bmz8rNr8sGYqgaA9
	 MzQIdzHAejfivHZNgrlNMvCSpUsDmAyRusLmplRL+YsqHYporETZ8WAQXbUTdgDAAkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jJoJIHDQ;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860CB606A320
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 860CB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jJoJIHDQ
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71dfdc6c0a2so2311414eaf.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254927; x=1798859727; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2WK+6SX9jHyboMFhnftM60/GIras31TFxNXRNFM3C/E=;
        b=jJoJIHDQYlIJfV7k0G5tuJUDIJ3LJaV9RIV9W8ec1dj4tXNfu+9N5Fx78LrYAZkF3N
         mviHIwnNL1he1htFqiAUl0F8+ishV+Hv/LNMen34lo3sMqLDko3ErC7OJKIBFK/HFko4
         BrRvUok5RIhC0zQwFLOuOvKWi5HvStvJh86113zsUO2hi9fXiEXuzkib/D5WxaqAb1GZ
         GrxCiYTpwZSogVND+QxR7YwVf7WXMVRKqCZeGWz0FiA+gjBK/IH+mZdHI+57onu4efKM
         ZGNmQTXgRck4S95dGfovOsKPWlBcd4rSrGk+f4G9vzUTxPEVM3ePTUbbCTeXkNgv/wVc
         xa3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254927; x=1798859727;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2WK+6SX9jHyboMFhnftM60/GIras31TFxNXRNFM3C/E=;
        b=O3i+VnzuWQ9lXPsUNjESTSvSxEHSZt4xAkHVKJiYB7E4I826R6qurnbxKTeB80A932
         EgwVl7G7xpFaeBctA9PpL6JhBg9/yHZdGqwN6A+DIqNlzPLfCifbMnXGEXpf5ZSU3Ny1
         6Z4zDvKUqZNGdTa17CotV/EVQPmiNI6ODBSNu8YOFQ+e/HtgNo+yI8C3/+ZTcRnhXc+Y
         ejcXGrvu+GpKuY+Q5B9CwPXeUfkqdCM5ZP7r8mxRRjlB/32OIJ7TgwV9A19FS0IlDZox
         kgv7vNECULQZgDRR5D8/u6i4J24Yv3jLxAze9ytku0DFuMFLcPBV/l30DyRHTAyOEG//
         QU2w==
X-Gm-Message-State: AB4q+uF9n38vJzMqHki/xVtRvZJ4iahxKEFH6S6SI2OV/6Z3jSlF96rR
	9aHrM/GXLEpnqHG3zO7YbsXhym5jVAcPQU/a/n+pS8LMiDcw0p6n0SLQnK8q8mfrzHY6H6yrYYh
	j+KrgRTc=
X-Gm-Gg: AZFdTZet9uINtNwGoa2lm5CG9h1b5/PR3bYDFJSTGV9azXqM6fW8kkmMtjVBRLZzW3P
	iBJwMCGpIBZ622IyDgWHcuU5NW1+1je216UXdRlWLa9INjNtebBa5cqta0eEPkHe/NZqT7rtFfd
	mI1nH+RxckVoxDITyIdPn9XchX99pO4P7NHgJxjjZ+PcIRlV3G/gPbexm3eYLbjqx8NXFgL3qK0
	kKZADv+rYPr7X+nZCB4gGl5GpmHODqIEq/pPAYw05pdvayEiY7GGFVo0y/B84Hxur4BV/S0gxUm
	kZPjDeOjXsrk3dTwtpd0QZTjzWQwsY7Y9S9op5583QZF3u3MYLT4Juw6RE/1vw3arPRxRWbjgy5
	lSCZstlktjtRMZttwtEcORmLE7bgsd/97gT5JQdPwNQI/aUdOHhluPKjnTQCYOGgQNwkyJIBnYI
	ns7GajZ6Tzkq/23z3EurWUMQ9n7dLwr45tkfnDuN+KMR3bCu07gpBgDA0Lu50wWML0WNv2WWIQa
	faYmQyKR2b838Uk/Fc6vCUSXfXLxvAW1j6HhQWVkXtKtEHX96MeBjeI6jCLGPcgVrOUdhCZRczG
	Nl9I5/ZeklWm6RuEZ4jgzm4A57grnphM3cOHiIc9gSI0lw5vuEffu7CBn9TTa8KC+0sBLFVoJaw
	tcvjUjv++UVwki9JSvMDQ1IFvsQBNzidsROBvmsFMqb2sP5rKjHS0hKrKVA==
X-Received: by 2002:a05:6820:6ac3:b0:71b:8dd:7e8c with SMTP id 006d021491bc7-73ac3e101ebmr10600947eaf.28.1798254927582;
        Fri, 25 Dec 2026 19:15:27 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:26 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 02/17] io_uring/net: restore msg_controllen on compat sendmsg retry
Date: Sat, 26 Dec 2026 03:15:04 +0000
Message-ID: <20261226031519.3145372-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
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
[axboe: 6.18 has io_sendmsg_zc() as a separate function, restore
msg_controllen there]
---
 io_uring/net.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 3336b3a08501..a0be9d52ad0a 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -567,6 +567,7 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_async_msghdr *kmsg = req->async_data;
 	struct socket *sock;
 	unsigned flags;
+	size_t controllen;
 	int min_ret = 0;
 	int ret;
 
@@ -585,8 +586,11 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 		min_ret = iov_iter_count(&kmsg->msg.msg_iter);
 
 	kmsg->msg.msg_control_user = sr->msg_control;
+	controllen = kmsg->msg.msg_controllen;
 
 	ret = __sys_sendmsg_sock(sock, &kmsg->msg, flags);
+	/* compat cmsg conversion changes it, restore it for a retry */
+	kmsg->msg.msg_controllen = controllen;
 
 	if (ret < min_ret) {
 		if (ret == -EAGAIN && (issue_flags & IO_URING_F_NONBLOCK))
@@ -1607,6 +1611,7 @@ int io_sendmsg_zc(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_async_msghdr *kmsg = req->async_data;
 	struct socket *sock;
 	unsigned flags;
+	size_t controllen;
 	int ret, min_ret = 0;
 
 	if (req->flags & REQ_F_IMPORT_BUFFER) {
@@ -1640,7 +1645,10 @@ int io_sendmsg_zc(struct io_kiocb *req, unsigned int issue_flags)
 
 	kmsg->msg.msg_control_user = sr->msg_control;
 	kmsg->msg.msg_ubuf = &io_notif_to_data(sr->notif)->uarg;
+	controllen = kmsg->msg.msg_controllen;
 	ret = __sys_sendmsg_sock(sock, &kmsg->msg, flags);
+	/* compat cmsg conversion changes it, restore it for a retry */
+	kmsg->msg.msg_controllen = controllen;
 
 	if (unlikely(ret < min_ret)) {
 		if (ret == -EAGAIN && (issue_flags & IO_URING_F_NONBLOCK))
-- 
2.55.0

