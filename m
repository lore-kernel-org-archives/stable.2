Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833769;
	b=IGa/vmKuxt/QUhG2/P7FBHz+JO8SCDbezfsIWRZHGlt4hFfJZ5SNr6euAzKWSj1s60Dl
	 T1BmAn6kV7jCU4Wbe99yqr3FCWDuRcHBlTvv3au7msqlJBvSeY4T1J6825i9IGHwSEcBU
	 A+NSUCylIeZbEIiG5HVszE7rPqi/8JLT3g5YeMN16/czMNbB6tS1e6hDx+WRoeKF5m14l
	 LpG5NveiKlybmJua7JWTIXtTemowsPs8isUi8d0rfJn1bGULF+ajwilCzX74f18NCMLts
	 CgfRe6xbx+cM1D4QdkZ7WK0TYHqR4MCBcgqtCFCwpNNxcPJ1CfC2GDO/vJHgKwLR9ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M4srAK3vkneXMH+mfqZe0wBmWkapY+rKEqiL00FwNT4=;
	b=bSvqej3EtHOc7tJsvPkcfMtZJdC0hV0hkThMb5lAiTcezndtFm7pcFhCGKM6MXlywgr6
	 Me5aJi95waRtQ+3bzOZQOQ/SHbGqYduZ7N/mfb8yP32RfQ7joATfZ0hQrIu+bC6t3+Zrb
	 IoIKO2SFpV8g+DdnUVq6yNmz13RuKLCp+8ufvaD9JegCskgwnsFZJf3vIGkw6mP6st+Fn
	 OcQCRTXWH037EVYz57Ob7lICMNd2fYFVgxXVGl8j3QjUfW0Nx3SBUWrX4itzGOA4UUzxy
	 U1/gvpy0IGb4DrkS3wCSYOfjImkS3g7yU5nzrtZEAB8evBf+sE1UCATBjBag9oC3cFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RVg8eVor;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D8A5606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D8A5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RVg8eVor
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-483a66818edso4558455fac.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:02:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833768; x=1799438568; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M4srAK3vkneXMH+mfqZe0wBmWkapY+rKEqiL00FwNT4=;
        b=RVg8eVorQm6moHCbuKvu++3EmCldXu0VnSJr36RbsiETyyS/AAD8GBOh43wLKHtrW+
         ZLn4Mla7Ac25QurTX/EVWDKJ/puvm0/UPXohNOxgAitOlvn6o7yJySdaJnsbCNWehHJ6
         ab7/qIzGtK/X3K5BuW4qrrDaJrdZymjlGC5OSiDEjTp/EYUH4Y4jWqZSIi9ylr565yxa
         1Fl4HwhJCB7nk01j6hUZkldndBNagxhQq9qZ1PYbXm6D8jVmiX7sitrGpTfHdMNH5cSN
         di9yRGgmTMaekqmHYzMhKKN3lDIuX6Uk4jqD2NsFsSiu09PC4WDFiuZFIBeM0d7rNKV1
         sRZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833768; x=1799438568;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M4srAK3vkneXMH+mfqZe0wBmWkapY+rKEqiL00FwNT4=;
        b=Q4egMh6uobn81T4A9J1GZtYnt/jcfMyhjRlGPj0utwusqZOdJ3vaLOMtvUo1CMnE4n
         Offn7nbVmdPXKdpVTl9khslTkON3KyWDfHnbdpBYZtLitmE1E6NxiwAU/d7JygV7YMZx
         KecW5Z/wPRSWmAaLo3iNM4TnyGgqNFmJeOXcex+qx/W6K8kll7DEgKfEzKPshs5VntPW
         kaYIkVSvBSwNGvgzkNEzNem2iAD802j89hdXvWScU2Ogu5E59wb1jNihXuh65xwXxKw9
         x4eUOpgP2t/GWu19fYF6HfVu6/WqwG3lR2MagWSuE2Vu6/h2Y31ciMf0oe1YhyTQzh6o
         WQnw==
X-Gm-Message-State: AB4q+uGVQnfnc4CMgcQ9Hnr9lLCHRXNMKIU10zuUUAHvConKI9KTB/kc
	t6fL1xHOS+QudDfXE0ng38wQD1jZFyd6aljoZmaZznJu1Ycp5zDqwyjfKGaXLopp5lvUmFNHObj
	s7za+Q/0=
X-Gm-Gg: AZFdTZfrLEfMKhjmyv5Jdii5GBS7y/bh47evbotcBlQMnHH/a5UDciN6VSGfeDx3DKU
	EF5/q0ol3DKpU4XJ0JljUPOG3fBJLO2IJPRupKFz3nc+LMvB7jkUGQuIpIoZcfunfKweLWlU2kq
	EIOrEF2jyDnPweirH7hgb/GNWAyUhjwXJ71InIbi8cxiBKrsXM2NWQ8/1fiIJ9BYODlJVbtWpTa
	dZOWIcVG6aVnf0AsFfCJYMKjK0wcIBGWUh9yWEy+T0Ln1IaT5K1Fnp/W1fRBwpS42qpCTj2OuhS
	iLxTq1rVxYKLavs5S3u23lrwraQtvATtx04WuvUliTzwWicvQbZSUYKyJwEJKSnCYWYcy4XCRf1
	gjFVhvGPxjHirPvkUEyorYf1nq+1e++dkTBQdJBRNDwkYr4XoTSIz9r7ByRhmyWFuFMummrEjTp
	T4xo0alvwCDkvGt+YMs43ThKKlIxGKzhmZEV9xZWx3y3YKtxLGcUMknp/VZliCHdydm9mqHJ2+n
	N5vOKPQzxC9Zh4wVW9oe31o/2OuCHYbZBQ+3m391C7nIO51iHw0EMYR31KcbOh4BM/YD4PxS//o
	I2EjJ2lS9qbMJUQ30nKoCD+t2x9JdHiLcYwDTa2lGXZqrySOS1gTp5z+MZFTIbnZUenVOvrqdq3
	1AaI7PQ5OsDXfYzgKTr54PLe4Qr7XMakshe49LCRqBKQryrZwd8YbtMFu6Q==
X-Received: by 2002:a05:6870:3c18:b0:4a7:2342:e65f with SMTP id 586e51a60fabf-51a792a29fdmr28959382fac.61.1798833768331;
        Fri, 01 Jan 2027 12:02:48 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm34373783fac.9.2027.01.01.12.02.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:02:47 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 5/9] io_uring/net: keep waiting when a connect retry gets -EALREADY
Date: Fri,  1 Jan 2027 20:02:31 +0000
Message-ID: <20270101200235.2868480-6-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200235.2868480-1-axboe@kernel.dk>
References: <20270101200235.2868480-1-axboe@kernel.dk>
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

From: Dominik Frisch <dominik.a.frisch@icloud.com>

Commit f589bf8bcd6ec0e4df2251ceb02eece29b6055e2 upstream.

A connect that returned -EINPROGRESS is retried when its poll entry wakes.
For AF_VSOCK that wakeup is often not about the connect: freeing the packet
that carried the request wakes writers through sock_wfree(). The retry then
finds the socket still in SS_CONNECTING, vsock_connect() returns -EALREADY,
and io_uring completes the request with that error although the connection
is established a moment later.

io_connect() already handles -EBADFD and -EISCONN on such a retry. Treat
-EALREADY as -EINPROGRESS if this request started the connect, so that the
request goes back to waiting. A connect on a socket that something else is
already connecting still fails with -EALREADY.

On x86-64 with vsock_loopback, four processes with 2000 connects each got
-EALREADY for 7849 of 8000 before this change, and all 7849 connected
afterwards. With the change it is 0 of 8000. The same loop with epoll never
fails.

The bug was found, and this patch and its description were written, with
Claude Code, an AI coding tool.

Fixes: 3fb1bd688172 ("io_uring/net: handle -EINPROGRESS correct for IORING_OP_CONNECT")
Signed-off-by: Dominik Frisch <dominik.a.frisch@icloud.com>
Link: https://patch.msgid.link/20261227180545.76213-1-dominik.a.frisch@icloud.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 978120cc9ce0..0d66703b7433 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1552,6 +1552,13 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
 
 	ret = __sys_connect_file(req->file, &io->address,
 					connect->addr_len, file_flags);
+	/*
+	 * The poll wakeup that led to this retry may have been for something
+	 * else. AF_VSOCK, for one, wakes writers when the packet carrying the
+	 * connect request is freed. The connect is still pending then.
+	 */
+	if (ret == -EALREADY && connect->in_progress)
+		ret = -EINPROGRESS;
 	if ((ret == -EAGAIN || ret == -EINPROGRESS || ret == -ECONNABORTED)
 	    && force_nonblock) {
 		if (ret == -EINPROGRESS) {
-- 
2.55.0

