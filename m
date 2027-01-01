Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833917;
	b=XryNsSCarVSrswN6UwF7AwlYqNpVbGaQImFogfm/42GTX6JsC4goVpKauZ40IJZMZZeO
	 3UmIk9uVUxvyBeCYgw+gBllPxn1PpLHC5fS3yFcJrq94ev5PFNAb4GrDivW9Fn3X0wIBg
	 XNcO869zr8YkJS4I6b3bh4I1JzyP+mkUHkZJevvXgZjBakh1jmnwfXJoyHMWD2S4qPg3i
	 q2cx8wFVXQks9OIazV7X+pKYQRnxzgXme6mUPilQC/E1lJDZSXw1viROcFcAQ/jd5MlGo
	 uMfLMB7aKO60Jzo1a0GHHksDS9yqCJKFiFg87S5Zkgcno9iQjkPpOS6ekmtABMDhbBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ARBgmFUhW/3cKvlZBJvi8mT96AgahkfpRhiAkHuNzCw=;
	b=48cWDAmBDIWfxjZdrofFxIceEklyOcvA+TQNwYaKTbA0j7SiBw6UUFPjjPqXEe8Up3vB
	 csVy5r1tuKmxL35kmxsQKLs7k/P/gPuCU7qd+AZ9/QfHheIYSJfpnwBR1DJDUo9jUlG8r
	 qZtzwR7FaFfZaX9KO0hplqB5U2RuPN1083Fl9sZ68Fkocv+5yZsJz9OolXlP9uQLRAQBu
	 up2EE7mcKNWNoZD4gZ1NNB+LCUJmyFXdGA4Q2HaB3xrHGooH8CZyjmp2v/aTNLDQe4fYQ
	 Qiykf+gS8sau9dHrBr3CX6AZ8QEDvPYXW5Qkrm5SQZc4baE5QsBZ2moealrPCaKw/dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FTsrO8If;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BFD5606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BFD5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FTsrO8If
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-58041c193fcso3431623b6e.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833916; x=1799438716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ARBgmFUhW/3cKvlZBJvi8mT96AgahkfpRhiAkHuNzCw=;
        b=FTsrO8If7seD+vC1oKMkpZBMCnjWaUF4F6GB6u37F0jcNQioucsDvVVoaFXeQywVE4
         VpUxwbpLHG4C602gmKk9eLMvXDrEQR0kQoJExeW1cGbpmJ9Co77aNNWH6N6E77RBjDoT
         erDUnBo9+K/ACmVZDsqcGxhOwQ4Gs7Fb2XXCdNLj5PzoReFRyPJjI0cY/aEG0mhtk/so
         4IrbKN3h5EF1uUqaZbp+fh++ckXB8FHNAd3qPpfUlhinsH2yYDsmwpPnm6tcLUP0fIkj
         vXUurP0mhdxoRH8ltBZFcuiAaT2jf0c0NGDM3YUlxeQ7m+a1YnQBWUWBAhQl2zfnY+88
         nJzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833916; x=1799438716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ARBgmFUhW/3cKvlZBJvi8mT96AgahkfpRhiAkHuNzCw=;
        b=UYmAyKnglFCf4BH8Na8NcP2GN9l++lFB1+izRpQ8XRvWKaunLc2zmjuO46whgJvMcL
         HZE8jZ9LCwJmYtsfBXLcE+3WEvbw5v2LdNpR5ooDDFIAHzUpkwXDzM+tkQ4fWvzN/n5Q
         33XLUS6w7H/RZ8mJrZZUiKs/QFAtIQKmSM1BQXYPMBql2b5RI1gkP9u9P9WlT24jSx8q
         Pa/6c5hj2syKdcqokI0X6XBupwRy7wG8lrWdfE4wqpqYTnw/HPIL/Lb7gGZPaxtTO55k
         Gg9W2NFtEa7opnFYHyVDs3tYpU2nBmVKiDbyvcRYOTbFy+GYjVDgVQdSZH0HgPhC20LH
         +HWQ==
X-Gm-Message-State: AB4q+uGWMiNeR1MC3RE1ikZL2bM+IumysG+EEQcNiz9WAauEJMB2q9C4
	POzirTndp409PvCHH2pIqXJyJ2G+FlDdhzs7edjvYCPe+BEnO1Z8a9aLZUcM7Flhzams+azigcA
	W1ennRxo=
X-Gm-Gg: AZFdTZcncH73u9Ahd4m+4uwneLMUboxy5DSWpPSENNmvYQu9mvvog14qSoYZANFamrJ
	nohfWk8JSDmb76QBwhzf4z9F8mm7ptICbx8TYFctth2VtBpXqnSOTWPHCN1Nnn0S9lEZZ0avYoG
	b4eDhTIi9b5eyoIOohkUA/rMajIUHptKF3iS3lOZKDcKKOyu01QCvaf5fOKGXocIAgfG7qm9JTC
	J15Luxj/qVp7/C+TUfeCX8MuoVtt+zuNRhhbgmxmIisvagvRHVF5OdL/9quwmVH6xzZ09IFD/Fu
	Cx6CECPOxgwmYuOL0CFhnLYeHrKPQgu8xXbarWfsh5Hj9pVst7Jw0eUqCZ+bfpGFMB0RNOsh9G9
	2SstyQy0/yN5HnWYoZK4GvlT9uLjekSEcAWYGaOphhobRX1WFmpijmOOqRV0xrvHfQoM90KmIYt
	DoOoMiXtk5XVW/+r8MVjyKYhQBtW30JLjKHNsgFBkOgdDPvyVZpQLn6BXZ/8Lfj259mpCkxV8wF
	uXNAqGyBjOKtRsie6F8RNVi/5SS+cCCG5WO+POZDxSpmiMv1pV6cdeAtE76w/p+lS4FtSqJw+8s
	QRcrvu1XCpO5KS14KdzcRUro6c8EH3DbRZ51rSKE4jmlcsYXdAEzVx3eX6SOQYsT2vNJl27dfmF
	uF3wG8VTvGuZmBQRPXmZeUKjoCQC0IhfSXh6CtEmXPFPp7S7MnGUr4+fYTA==
X-Received: by 2002:a05:6809:744:20b0:58b:f94e:7cb1 with SMTP id 5614622812f47-58bf94e7e9amr15250431b6e.8.1798833916238;
        Fri, 01 Jan 2027 12:05:16 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:15 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 16/21] io_uring/net: keep waiting when a connect retry gets -EALREADY
Date: Fri,  1 Jan 2027 20:04:41 +0000
Message-ID: <20270101200446.2885154-17-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200446.2885154-1-axboe@kernel.dk>
References: <20270101200446.2885154-1-axboe@kernel.dk>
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
index bdaf19adbee2..a29854755130 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1942,6 +1942,13 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
 	file_flags = force_nonblock ? O_NONBLOCK : 0;
 
 	ret = __sys_connect_file(req->file, addr, connect->addr_len, file_flags);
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

