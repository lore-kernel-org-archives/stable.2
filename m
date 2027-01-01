Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833841;
	b=EY5coMq1aMPxhsXlO739yg6+l/NdWzm1D9ZH+HpVxaE+fQSaEE+J+UMLJTQ+U0LWqpTV
	 oTnsXv9M8lYZpurOfbOfg9hkrO+RkLeOdUqx4o/fetmsfO23BLOkEuambKSR9RNpp+WSz
	 3oB4qLcU1NatB5rUOIzOVx6xKrFpNrPY7gtCdcAMKHKiHloJ55yf8mA6ssl45PIIIGXou
	 2EcPrdPYQK1GmnvAwhw0qH9lDNbMFgn009h5Je4Ty/GAK6tbfqeF3HjI9z/0C2wMVnPxk
	 NxLO7++PtTFt4T2gLmiKbia7JxuYvBy7Q2slQYHpq7DVTy+yazWpzrEqMlv07JnI5Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nDBDX0rBp7Cvn6FcuLo6ENKBjb5AvjiRoovfdDca8d4=;
	b=uooMxXtv1VstpI5HA/ofU1/maow+qafFlNHcpun1MU2J/8+UPoTBFdAi/yq5w4NnwwkD
	 V9IBa9+6m3hsaozKjvT8PDEoqITAFe2amB2XSfKW7494DOTsyro8OWPjo9tJDhO5jYFlC
	 k7D69oaek1qJjBrcO7Buro/++C1amBKVt0ZSYY/SJh+FBbb4euDtsnmPtOrJO3MR0/1Rk
	 62Pp2G97By/6wTx0PwRh3z41BA3j/vfTMzoguw8jj7sQcMySb836uo1y0bONXeGs7ebzU
	 qQ0MwtV2GqTFGGWZDfOBHlpgFpuUVlvPK5XmUhQKkBkc0AbyBtxdZiTx/psn89sqWCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=TNuuQmwZ;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41ACA606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41ACA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=TNuuQmwZ
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71e0105c82aso4626003eaf.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833840; x=1799438640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nDBDX0rBp7Cvn6FcuLo6ENKBjb5AvjiRoovfdDca8d4=;
        b=TNuuQmwZwsitXyG16UlBRZbEf2Hi7HypcaI/OhE/8rxyLC2E7/DmacYGxqNKUEsTUZ
         p0PGHAK6EGuK4PhU5Mjd19xY4ZxF6Imzww3uW+bEryutvqF3NrytILvkjMsZQAJ1iPPY
         GpCi8CruaJWLgRCENfMB98W9h+21ul48r8RT+AZ/1hCjzDit5FjF8xW2t0j/L7DLoYAZ
         DxoysPH8kwoS/rrtMyJru60/6YLxiDKEB/E7DCO3DDdy34nccAw+k/stPjzwEPBVXE9/
         FC803jHUXfEV1Jh5ehM91U85Mk8xRsbsm4IO1hXHBWLi/nTC3ug0TYb6tixEWswPznLk
         ISnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833840; x=1799438640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nDBDX0rBp7Cvn6FcuLo6ENKBjb5AvjiRoovfdDca8d4=;
        b=asR6fteJkZxmuvxWRHg3mMH6L7MbFacMvJ7fC5uzt2EGJEHxzikqlJ+oorusn6605W
         Z8ozxBvpt/MyR6W9RJmqBd8+UoHuYBY+1/8VslrzS+IBGKVP0wAJR3N9JWNz9+DnUWM7
         /UYKBOJc+uSAQu11BS1PaDqMnSyNAZVFP/iI2YSmXykLzV3RIYgYL87/re/gLQ4oomoR
         DS6NXe4JwkMDeHNN8EBijKXAIqqQb7BhM4VdmDwF+rcylx2Iii1AA2ZXcsQiUSDaIFma
         q/Oq4O5jClaGl2hqryNEGPS6+6XzbcNguuopoz1+G3hPXHKvjAjgxjww4WazX+Cd2gmL
         EqCQ==
X-Gm-Message-State: AB4q+uFVy6FgSm0oCZdXckzs0fk87eSR5TRgKsiOsuYnXYGaUHnvqZfM
	8/1BnCkuJVVfiJtsl4CkR0ksA8BWYW2WdNRipqx4wgnQa2AqlhGLQ/KwLZrQTpttfn9E1j8QV4Y
	hZc6OE0s=
X-Gm-Gg: AZFdTZf+mMGdmkRjz7c3Q3UC2ML1N9XL7aixCPa2V9EW5OJkkCBfAaCyTGJ45slEt3w
	yLpsQObFgB85KBYsFn7N52VhkmUVt75AqFcqHiv6cu4qPAdGJqeCFtns0IX6hD6HpgeliolvaZe
	N3l2BU8D98lcXhYI+sspjMI5rNA9xaqAJZxYJJTzqZWClhWBTJ7rNPmFAY8fLtMpxS62HGg+vNu
	I4S39ZVZ4F5gwMgNgGpuroCO5LxWrIgBLm0tfjy3wAxyzX35PvHOqoEkfs+4ic8TzEG62Dl4fNE
	kqFGSrJg+iML/Pv6Zi5CW13iXVbYRewDrK5lUeZNdxy9xR5g5Bzb+QnNryuAYHOkIK6+PNJYihb
	nKOB7FfHfGunntJwytJR6cSxiwt8Qqbigtpd3TdRLuPid+U8bpO0UO6zTHlKy2Kh1az2n6jF/Ud
	FdCIExpA/oHQvgYChmm01sH8igkLfETUwGSRqyXLnOQTzQpi0z+0b7YRfUxV7MojDYpss2bA6hQ
	t0hOaZu/2/ML1T2jK3bCncLLwR6kKg52dRTC8kAGVlENLgw83sgBp6FgzUzCMnpeK4tY89w0C5u
	s/IjtChTjyMwtRbVZ6c+k/vkgBoDqLr7G6MfI6fQz8bSIBLWJXhK2EucCSv4DkbX4nzkw2UtLrm
	dJ3x5m5+V9hd8nyobsi0yjR9l5Oz9X0ab9Q3x3w4NmJFw6gVBN0mUNo45th7Sp8G+/VOCdMlmFI
	XlZ74=
X-Received: by 2002:a05:6820:1509:b0:73c:4ac4:7f05 with SMTP id 006d021491bc7-73c4ac48017mr22314633eaf.27.1798833840308;
        Fri, 01 Jan 2027 12:04:00 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.03.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 09/13] io_uring/net: keep waiting when a connect retry gets -EALREADY
Date: Fri,  1 Jan 2027 20:03:36 +0000
Message-ID: <20270101200340.2877106-10-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200340.2877106-1-axboe@kernel.dk>
References: <20270101200340.2877106-1-axboe@kernel.dk>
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
index 04f566d0e8fb..01daac5ba1ed 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1928,6 +1928,13 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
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

