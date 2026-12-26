Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256567;
	b=kxvRCO1AuOIjxcSU8LJA4+diqYSVEn+OFSAUOLWZyU6O/blvXB3sZtm6x0C6/Y5vc1nz
	 m0K2qDaJpI/T96G8BjKF9NmJvyyn5UwpOcGnH0I0b30hpBRfNlX5QHXGfqU4XSBuLxI69
	 DxUve0ajnNd1hu+8ElP88uqsDvaH5Q1a0LKza+9/JuXCp842Lk0gWlCvdSSLwOvlAy2nL
	 sTGFVhixlCAH+3AqbXclUbwJi6PCkrDi5bpTciR9V56FFED2+pi98xKO0Z5pri0OfzuwV
	 9aLbfQKxKMy0wF5/+LkXf+/WqHSMlYKM2l0TG76KXNIp+tK34WzMnwt9w5Ht08ORiHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bd6YovGWTtnTgUYYmjnPKF61VX/OLPGJPC+uEUVjf1g=;
	b=uk4X34envCA+JCxZ2vzRLDSWIAwAHWCjqTKyDKoLud5QNSpOwoKXYo8ost/4ypJAr08U
	 vu49nzerKUT65o6+o5FI7yWGtiSo9KuaZ5LcPGagljkwIEUpdf/dXW7o6yY0xTzAFvE//
	 gMCIf7Zt152MhVrMDbDm9azW7Wpuc0AizzznckVEPz6UvwW3Tid6AVaOgRiqmlmhXiN6r
	 eGgEZW63ZozAidSEWjw/yMF7ef0L61X+/fB/0MUEvANo972msJqDrdpj43ZihQROX2Ezk
	 88WpbLyf4yTO+Ufe1k4M0DzALaku0GewUgDjNrLSKN7zPyOT/+d0E4NJ3U4QgUzgerw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=deZp3sNJ;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB00606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CB00606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=deZp3sNJ
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-70059e4dab6so1923148eaf.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256566; x=1798861366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bd6YovGWTtnTgUYYmjnPKF61VX/OLPGJPC+uEUVjf1g=;
        b=deZp3sNJtwlTsvIZMMOO5LohE1QztQ8ZAX1gW4mWmfG4CttFtoXBdoPKA5gll1qMYC
         mlMABxooxaGqRo6zp8t8xYPb8pdyBWe90b4F+vlzPhDqlrVvBSX4ftpFAFpaPfXZEXbA
         HqeshH5rjl6EEbGZ0hT2H8s/TwHjcqbBEo5a15pyCQSG+sgD8lgFhHT1jpJpa2MJFy4H
         FHtgH2sfGNdOt01/jgjziq6ukmqNbk6ZH+sAJlXRCFiMaZK7dgrS8t0OI+z+u39OnFW2
         JylYDNPz3JuK+4euTqGF6OXw59ecpjB6vfFxOuJ3LNNA93b2jXaPE+/VHK/FmewWIMs3
         NMWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256566; x=1798861366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bd6YovGWTtnTgUYYmjnPKF61VX/OLPGJPC+uEUVjf1g=;
        b=Tlot7/LX5Y8LKZ+KtGEovoH8uw4BUvTjR7x6DkH4+Gsa3iPbbVolkTPfGtW3A/bnuH
         K7w+XWoLJkR2SvXuPNsMItevPmz0I7WtVxl/J5++vW1FSUalRd2lXc1VTqJ1473j5SHD
         t9yS8aOiTHaOBR6LzRZwjrRdfGfqq8RP0UrVEONeK+ZSMUCcme7P5N8ZgQv1Ny0jLORD
         RJOWpO+H3CRgVXwG726PeefFYMChRrC9LBT8kmqrhV3O1U3LTGxuVXFc6rEKDBFa4e5M
         3x2/vQaWNz2BYeE2s/e52bif8qCx95eVo2T7gEiFhH2JTeBVI981/NHr1MuOIYyOmtcA
         Wwxg==
X-Gm-Message-State: AB4q+uGBk62JeGnxrzn3UHotm9T8jhjXi+PrZnDKXwbT7/s+9CI/YEsl
	IO4ETrBTS1UrHKP00pImBrBtBw69lGu55rlkeqz0MYYHqoQi2mKD/BaCIq567T7hX3FwDKHpFu1
	OlqIbew8=
X-Gm-Gg: AZFdTZfia0NV9uvWjqGAw9WOaM/XvmuuaN52EQK1ScKMJrJul1m9zhSXDmM4uWCVQln
	prL85ybi2RxvbYosWZlfpfCz3HoNxCepHZ4rtzRw4bWxlUt060JeuZTMq3XiYU+BhD7eGPysw9O
	IVIJnAZxG+vqnzcmFaMZoGadAgZASwAXUM55FjsRHlrHG+GroYesc3P9YaTnOv06d67bSoOjmSi
	Q+k2wUHwRfKOgftmL1FIyCyIKjfLZXDfCyi58w7AJgJC8JHr1IpoNjru9ouWxyBqkvpx9W/UIeD
	p3LYd97E8XUo9bg5Qr/Zc+QV70No75+alDpJ+KkYGS2qzWQcSXHwC8cqNyZeGrG8jSmqZCnzKkv
	xfnj2lmu7hLV4Q2TjJcIZSfJkSyEdGgg9CGdVchrsn3x3m6Xs3e4PwdpMaak1NJLNZJwBJvVSBs
	4kyp1o67b8jwDIaDdSDEUEAH7YogKVuuSmxzgXOOuFJS+fiuNLuxqwjc6oR0UafLSQd9gzkHuCH
	RyulZMOySIqd452oSHzKsiO9IhUT4R6IWzDLECahK19/R7mxexe1t+bUzBBqHg3AEIfbI7Kqu1j
	yDVMnpISAVEhqre7VsEV56BZjYS2uhImUEBAlG8YX9KQotEX7JyTUX+033upGii4RMDOZwFYHEh
	ueNGMyPdqIgoZMh1T1Hm4zuT0Oua1zmL7cJF89qGToJmvuN2fzBmNGJrROA==
X-Received: by 2002:a05:6820:1394:b0:74c:ba8a:4c83 with SMTP id 006d021491bc7-74cba8a4e8fmr548147eaf.10.1798256566077;
        Fri, 25 Dec 2026 19:42:46 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:45 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 06/24] io_uring/net: cap a non-bundle multishot recv at the remaining limit
Date: Sat, 26 Dec 2026 03:42:13 +0000
Message-ID: <20261226034232.3326424-7-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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

Commit 7b60ba6c09720e1c730f759b46654713fc3091ef upstream.

For IORING_OP_RECV with IORING_RECV_MULTISHOT, sqe->optlen limits the
total number of bytes the request receives. The bundle path caps each
receive at what is left of the limit. The non-bundle path receives up
to sqe->len bytes into the selected buffer, or up to the buffer size if
sqe->len is 0 or larger, so the last receive can go over the limit by
almost a whole buffer. With sqe->len 0, a limit of 100, 4096-byte
provided buffers and 8192 bytes queued, the request posts one 4096-byte
CQE.

Cap the non-bundle length the same way. On a datagram socket, the
datagram that crosses the limit is then cut at the limit and the rest
of it is dropped, as on the bundle path.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 0ebc9a7ecf6a ("io_uring/net: Support multishot receive len cap")
Cc: stable@vger.kernel.org # v6.17+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261206042127.2023162-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 10ceb1bbaaae..0500e324360e 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1211,6 +1211,9 @@ static int io_recv_buf_select(struct io_kiocb *req, struct io_async_msghdr *kmsg
 		len = arg.out_len;
 	} else {
 		len = sel->val;
+		/* if mshot limited, ensure we don't go over */
+		if (sr->flags & IORING_RECV_MSHOT_LIM)
+			len = min_not_zero(len, sr->mshot_total_len);
 
 		*sel = io_buffer_select(req, &len, sr->buf_group, issue_flags);
 		if (!sel->addr)
-- 
2.55.0

