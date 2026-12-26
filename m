Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254908;
	b=p2RnelELjCCQCeTg/t1cIgrl4GyRBHXEyEZxQKj31s27rcfEJudw5PMZiW6nwwt1/llA
	 jRyWBXPF69WqAeMZxd+1wCtbwL/bqb000XVRV+YO7Pe8XDZfkt/KBK6qNY0kNO+6SJBh0
	 PXkX2igAJmRlntabOVZzGPeTDa7bMlkb+xPulvU/TLF5CZ/NI//aX1Ge70m24iowZPatn
	 WdMdGr3I1O2uo0rpUw+CZLjJFgB/rHWxz7cew5YL8u4BGmIat7G3YNXKVW3MY/rayKKWH
	 fqlTHf28Qph/2XvbCogzxX0e/L+RkS4S9UsKV8uMLZ1lUoOHRLGV7RDR4fvp76F5JVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=POCm7txS+eR47I6jue5bERDgsfykygZqgpo1moeNLEc=;
	b=XT46aNhePw2K0tHrEweGbam5QTWz03g790supUwqZmFg07O6iT2XaOotO3Y+pZyV9vBR
	 n7tZOC4orriCJCkVoFzzFvz/XowNx0GIHleafVPVRw566QaS1lscIPVH3FEK3431oG5+n
	 pqhjgl/omY1buhRLF3cNDsuOWtPHzSYm8zu4QQ1z7ckd3mOgNW4Kn8qgLBQ4H0J/nXdSA
	 KUOgkajXmhGSJ00WZYkCIlLylJBsFRml0i8frtfyVAWMWtBf9/Ga0boNycN6omStJ86xv
	 brBnNeBh6++n6Qs3k9itFdG3wb1PIFYbROKmmD8BHvxEqMhmL77NjfOMneGgjuCAjag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="FzPe/R8+";
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE94606A321
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE94606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FzPe/R8+
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8654be80da9so2789224a34.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254907; x=1798859707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=POCm7txS+eR47I6jue5bERDgsfykygZqgpo1moeNLEc=;
        b=FzPe/R8+xjJIcNGg6bKYgCIU3FBu/tUgrl/PGXSNUpgJUd73W7oHZrr6VED6Ujk2h2
         VFOYqAWzSZhFmi73SvdFpFHgaX/ZdNYH2rNriohFDqopslZ5VgtABQ6IvgWMaoOFbde9
         jdsOzEYAfiYj/EoZGeHoAv+7ucqGKgcF8cCRVvDxlBjSFpJZRe4yamNfLeuTSCUXgkT7
         DlSPV+LdRevzNBvuuTIojQ9LrbIg/H8SdUbofIJaRoUe2XaQSq0GvH0T3oY/0KpC0tm6
         1SIk8XGpzuI657PKlIzntpt+Oj1KJGr01zQ/K+M0QJxm0HM3YgB4PuMy5CPInXAzbeJg
         Dsmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254907; x=1798859707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=POCm7txS+eR47I6jue5bERDgsfykygZqgpo1moeNLEc=;
        b=JKWvg95Z8NQbxKPO3kqGBhSyorasazmPsuBMNU44Yifwv3oPc/dv0zjHqN5cKIOEIC
         MtqAs1lPDdxhpTbWUfU//3gATuMM5jgEsPvVq6c9cpc3quV11TxtwOUFUg2wxWqYP7oR
         cM3OInj9wa2TZMvK0kupGDAexrsuSnSdnizvJJeykUn/XexA0kynpee/U+YexOuVkRV6
         0B/QWkPG60kxLoLOp7ULiCNWsljX5tjOSjcYhMerInBQXzxNsTvg3ZwVdxXPaLZeuJpV
         zFnLjJk3iBvfQi5GcR+PvzhorIRrBTrD2NH2zLUa8LYMfnHGlcbAeCoUNgX0qfECGpW1
         zIew==
X-Gm-Message-State: AB4q+uEzt1hLgDlnTuVJa+5mO/oYGIW/IN2G0aZHi4XVwwazQlZaPR8t
	j7CH10xkrAiXwRU8G0bk+Hpbr18m+u0vrrkhf8Qx1FwFlApTPI4LiFxv1smxsfxbyTX68WI3dB6
	PfqT+0JI=
X-Gm-Gg: AZFdTZe+FO1uaRkZBxBLvqO9H3m918G+PA3U3QXTzwrubxPaNGAgRSPBa87zEabyT8m
	g1NRHYdVz+pxtnfrEXZ4wGTZmZp8e5Sa/1oe/tDQguX9H6uHnjjydQckGQ5Ni+y5Z6W8LXf9svn
	2kjChUPAyePtLcvehKagLi6xRvlLw5VNkp4sVFm9LQbaH2ekunVa6za/HDJ5I12hgbH0KbtoiJW
	aVvldwEory2SNWRV4UcIHT8C+a71loHnLwf6bWGiQS9apkCjLu9Qo0K/lKy+leayLsUtN87LxuH
	psXhiqCw3zKizeXQVUzx4N+uUOy4csGFFT9JR+fv9WPHZSgylFkWtnbKlVzmfLwTqgb67EAjr6F
	2M/AdEl5Dw8h+ibMGecRdgf+OoUXa2mk52UNzbJJpqBVK3fwgWam2ZntRmwPJDXZ21RSU9/O7Ld
	it1PyBbNcLzSL5LDC7FZvPb0bad2kngIpDNebUI9hKDfVY/f/qyCN+DmCa8JrGDbG/gc5rUlOxn
	ZTQFgdPuEPUPifnjWqEL3M5C67LW0eDgo3MgDF+ETOqdLuob2/02jCmLjsfrrGqW23tpuCFqCii
	xmoc+AoIKbsqhI7AvjxvW3MOzBUXQdwBmpLq7GAwtEby0TUEGI4F46Rci3D7rhE3A71vNtBzHdK
	DPHn6W1k5aEr2JtuCIrqDAUdGLnx9MqClCmTAwbBIrdYfJmiuKDb17L3C7A==
X-Received: by 2002:a05:6830:7199:b0:866:781b:4816 with SMTP id 46e09a7af769-86683ee3543mr13136568a34.1.1798254907170;
        Fri, 25 Dec 2026 19:15:07 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.15.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:05 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 16/21] io_uring/net: cap a non-bundle multishot recv per invocation
Date: Sat, 26 Dec 2026 03:14:28 +0000
Message-ID: <20261226031434.3144574-17-axboe@kernel.dk>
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

Commit 9a5e16fbd705578606d123f576ac8e5c9731594d upstream.

A non-zero sqe->len caps how much a multishot IORING_OP_RECV receives
per invocation, but only the bundle path sets IORING_RECV_MSHOT_CAP to
requeue the request once the cap is reached. Without bundles, the
request keeps retrying while the socket has data, up to
MULTISHOT_MAX_RETRY times. With sqe->len 1024, 4096-byte buffers and
four TCP sockets with data queued, each socket gets 33792 bytes in a
row before the next one gets any.

Count what the invocation has received on the non-bundle path and set
the flag once that reaches sqe->len; one receive fills one buffer, which
may be smaller than sqe->len. Also clear the flag when an invocation
starts, as io_recv_finish() leaves it set when the cap is reached just
as the socket runs empty.

Fixes: 6a8afb9fff64 ("io_uring/net: allow multishot receive per-invocation cap")
Cc: stable@vger.kernel.org # v6.17+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261207063659.2460527-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 7678bc8961df..5299a723753f 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1242,6 +1242,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	int ret, min_ret = 0, consumed = 0;
 	bool force_nonblock = issue_flags & IO_URING_F_NONBLOCK;
 	bool mshot_finished;
+	unsigned int mshot_bytes = 0;
 	size_t len = 0;
 
 	sock = sock_from_file(req->file);
@@ -1256,6 +1257,9 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	if (force_nonblock)
 		flags |= MSG_DONTWAIT;
 
+	/* the cap is per invocation, the last one may have left it set */
+	sr->flags &= ~IORING_RECV_MSHOT_CAP;
+
 	if (req->flags & REQ_F_IMPORT_BUFFER) {
 		ret = io_import_reg_buf(req, &kmsg->msg.msg_iter,
 					(u64)(uintptr_t)sr->buf, sr->len,
@@ -1328,6 +1332,13 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	else
 		io_kbuf_recycle(req, sel.buf_list, issue_flags);
 
+	/* a non-bundle receive fills one buffer, which may be below the cap */
+	if (sr->mshot_len && ret > 0 && !(sr->flags & IORING_RECVSEND_BUNDLE)) {
+		mshot_bytes += ret;
+		if (mshot_bytes >= sr->mshot_len)
+			sr->flags |= IORING_RECV_MSHOT_CAP;
+	}
+
 	sel.val = ret;
 	if (!io_recv_finish(req, kmsg, &sel, mshot_finished, issue_flags, consumed))
 		goto retry_multishot;
-- 
2.55.0

