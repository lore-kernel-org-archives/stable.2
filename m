Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833813;
	b=eH3UXSm09fmhVYnNEX0pPGdY12s1PyPRX1aPtWdJsZoa60nYtjIIQBo20kVaTX0bUTaC
	 ee8YxXB1e0s23I+N0/J1ktFscT6BDkEzwouM/3YTMHqwbmrFD70AxHmo2AyFD5TUc42sr
	 6cRLbjziGvYTsn33/bi0UH5L3gfSskdwT3RzN8+4CcaTXGIap7skABgTip5pC3rqQkHdt
	 v4+xTOzO2pgA6d2CXXL4UihMFwf0H3w+DtpokImg4r2M0Y+MmcDte9uZEiltWMj/jPpCA
	 i85NSmGFO5zkX1PvBHEul8GficcyIxy+PuCQBNEeJitRqLARPvF+ptuMGCewwwSXgWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zDLrScDA2LJA5fyGVQ4PMA0UOLNedzX1YwFCKAOlwso=;
	b=wOx5cFfWzuN8AMdYxolXF3PYxpMfTLShzYjQAk70AZ1Gd0mxAdfnN9r2EpWvPaBi28Dc
	 0t8AqvqnnjqXSFiMNLprfidiTpiIITlJx7fSQ+epVWNTrsE37CoAAEYVGk0K9s/d6Heuk
	 ER2InQCIX234DehczsFHfkigmKsEETxcHeqaEw0jkThO61W4QcrZlK6zh+cgY1eLAMhae
	 XZblku+ZJpyRj8LdYjOgoqvYRbsf1EsAa8fJhdOvpO4MYfQ4xCytGkcpFxqxhOic3CwtL
	 XEj7IU2mK4Fs6h8m80QTCqhikW7ZDJu3G91vaZNzUNOz1YS6DxsE6l8GYWbTfIahWFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=c512zsGZ;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A96606A685
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A96606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=c512zsGZ
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4b28d9537bcso6190403b6e.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833812; x=1799438612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zDLrScDA2LJA5fyGVQ4PMA0UOLNedzX1YwFCKAOlwso=;
        b=c512zsGZNUBxqtkVNxZnpDFwDhR6Nta9qUPUlUoqcMEi4h6jlnucHibr9lWiD0mYwd
         x9fZAS4B6eSNL3fawcWjC3UoIJ//hJcHcuqwGirvcxsoijJGlYkLhvbJWg5flJaY/AtG
         HGpvXRZEwpWKbVNFtaFxNa7Di7pLx5GJw4gRSJMU5alxv7shwOc3W8St95c26vVabEtc
         cL03qHSn+oWAkv9hc7i1EerN+XASSLMWjW2mgjjgqSUcTui0QC22Y5CJeO5utmVfdsdQ
         Qu/vkge7WBY7cD7mGuctkAmwhnasE9RB4zxO54B2bnjwHHPLoo7F4Qyrl+djEKIuTi1L
         fsJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833812; x=1799438612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zDLrScDA2LJA5fyGVQ4PMA0UOLNedzX1YwFCKAOlwso=;
        b=tLlkHL3ebJzSbQo49f4MqKZqXnpBZn6zd9TeN+7QyzRwPqxnayL64oYhGJ3j/z31ng
         sk7czCOkVuOmo40BqhtkkFp+F3S0J349fIHuMj3jeVUwhxZSTn0QB5Fw2RPigSyhDsFG
         WpUqNXUlhutV4GZA2/Qf4ADNkovvX24jGNtecgA2fN2enNzTaPvAfmqK3FzOwK7vcIKx
         DZhDM1Pbq/zcemDIVoNZhl1AqlxRWs+B54CY5Bfs49SkPY8Flf4cjyRwc3oqYbCK7SD6
         XE6bm1rwct1gLUvIE37NKi+Ism5QtV+sFPlYLc+AfLvvuBJjMIpHfBoauaDPccsOASyl
         QOtg==
X-Gm-Message-State: AB4q+uG26vqPMs2IZPFoL22NMyZJXF0QUeJYkOUqw7STG+huB30+Zo12
	HEpU8tSHtvyycBgWgzs1mgMzE/ORXMJfBh2bERp17rwuahI/txBzvpLsCm0F/umsOrzv4vEyVLT
	mosbnUC8=
X-Gm-Gg: AZFdTZeWTac/HDKA4Qn3kWHRQwiF+3DI1/8LyuOiMPBGlNuMvA/7JFCf1MHCOcCFmED
	8MIm2rp5pVz0J8u7EacqQUZa64uM6U7nkOpYuuBO60igHPxQ0p1vvUOII3HxrZe1xj6aPYne937
	sL1FIsFUbWCKt2N1ByUv9uRvfwjwrc6/Bx5kwU/Ztn2eQemrVkWfH/pKf/NAUUQBhgZ2SXdUovH
	sVb9KjI82Rq6ck0yVbG8ZQ6I4uPwkZemlWbZ1DAYiPLiF3H54+T5VJdakRgwqh4qq0kgjQU5cj+
	shlfUy9Zmswy0Aby4Nq28cuKxx55AVa3F4K/5xRQAtuQpL9wGzrqIi1/mj9vdJXhe0bGSo5WUyo
	FPFtFIKViFJdntOuAvX7EXilAib1+Uf9OHvEarJhw0cqUx0hqdMEU48JGSMjR6QWmJP8Oe9BqPL
	DlBCY6FhKNzNtBMwDqz3hyK/rvAnTlAmplu0/7fIsnnika7GHpvEjLroACfnX+vRMj3+6v5OBLe
	nXa4/A4/DOV8dYoP8J8Kb6r2KCysSdG/sxRYVrU98hidccBJNR2vE52s5Zbh1aZTUurYR/+21Rc
	mqz7pLoOMuVVzv0XW9IaG1OIgINn454Jj0bdcnXoo1ANsg2q+XWaTPUrGtEVLhblgu5LZKEvq5d
	nIkI8jTKKPIp00sd92b9kFyuTHEj0UpS+4X0Jd3ycWtUAoYEIlrjqP+bWxA==
X-Received: by 2002:a05:6808:1703:b0:583:50dc:ebc7 with SMTP id 5614622812f47-5892d698bffmr21582826b6e.30.1798833812254;
        Fri, 01 Jan 2027 12:03:32 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm30190160b6e.11.2027.01.01.12.03.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:31 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 06/10] io_uring/net: keep waiting when a connect retry gets -EALREADY
Date: Fri,  1 Jan 2027 20:03:14 +0000
Message-ID: <20270101200318.2874063-7-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200318.2874063-1-axboe@kernel.dk>
References: <20270101200318.2874063-1-axboe@kernel.dk>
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
index 721b64933778..4a6fbb085522 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1858,6 +1858,13 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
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

