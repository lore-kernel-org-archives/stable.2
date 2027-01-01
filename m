Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833817;
	b=zgektNTAAgmbopudEqYfs7H0etFVTLU2Xct/sJYDSyIq/Mr89zQV2t3DN+tpCdvCG299
	 4NLDptKy6eIMhAAg6sKGsMMh/Xa46EUkDJniQM4mFIPWYXITVlmpsZabB7yhTfdgW3EHZ
	 aSc0rPHFnM4Es6VHmIutj+nCyRdRVgd6RWZgFZv0uLspGIxzbnY5yMrXcH/jixHFLGlP0
	 3BA7dZScXwaFApJBU6BtHX9jf7f5smV0JknZMJaq5vSZuO9Y8HvgZuQqlnh8GDokz+zdD
	 4yDwud3AhIEWIqEUQX7aXoMGlC1uOmwFeUtTmOPLqOwPyxfk1ZVxivysk1k+ePKkIIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mWT7RX6qKPcZqCIOHL7Q3N3VNkUOpXIIdg3Fu4n2p2s=;
	b=0IJ6exG6QBhg1T1u4EainX3p++AKcXrKpyWJJ4aP0XGWaWEmyunlQg827v+UBxLd+Fom
	 kvvl45GKEzxMzmB36YhLe8bxPkFftX3XJBlo8V4y53Q5HlqvXFmvwYwquA8makSuVjiUE
	 O6eP9WQCR9msDmR+tWbmjXc6ww0gsJ7c0YLIeMKQB5qTM6MJUeSIEc/TVeqH0bmZ8IP6x
	 yLn8UGCPu1ffBXYgSmMXe4PQ94VCzrKUFQwsXlww0I4ZD29rkRZ5RWOtbEo1YU/sUmngN
	 wqqZNilPeUcMa6e6rvUoxCwTdrscmPkgrw4eq5JpYbzmUYEP5Qw3J+I8QGCETRucJKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FmtX0xfq;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32DC7606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32DC7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FmtX0xfq
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-586d85fe10dso5349454b6e.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833815; x=1799438615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mWT7RX6qKPcZqCIOHL7Q3N3VNkUOpXIIdg3Fu4n2p2s=;
        b=FmtX0xfqXk+U9rSPG6dlkNWAwyl8dxQzVPlEkYlPmkBenR9D6mK5pJ9HL5i0SXQDSS
         p0zemFCEzoyxedKwOMe2DsVg8aXgp1+g73cbMs9hnobDrEyVK7kW6ILQ9xudc9Z5dif5
         TYXT6AqQ7Td5MubJyNgoyUoP0FcP1BmsXoDhrjSTC0tE5sth//r6Q53ynjvuwA1FML63
         VjqNqoEh4y8IRlDHzH4dNmCRvJHNPXN/3v1FwFLQhFkc1tuQFleb/BFSdjizGAiWrnuR
         OS16xb3AfNpYT3ZJHjDd4SQ6Wooi4fiiGSJ1YcsXLhN/1TAjgKNcXk2VsIFZhLh4mUhG
         BTQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833815; x=1799438615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mWT7RX6qKPcZqCIOHL7Q3N3VNkUOpXIIdg3Fu4n2p2s=;
        b=vdDXk/qK+kaeoBCEcsjqfJxosDOjH4KE0lEXmk+rJIUg4CVLHp1BeMtfz/RmeKpu5a
         xov+AwCro7FtgRYuF8SWP7xVEliVoweCjHwde1y4TAr/N0NG5lTy1xXQffsqFxunbVCL
         ZZgcg+x+Tdz4ZQFxMjGoiYyJf913W0DdvUsRdLh9K5UxulggO4fzNdPBHWatj8C9n4yp
         8aOm3pkbNeJdk4v1tdspnO0yn5QjuKdxzJCfNaDxE1N8vWYMenX0LBjrGAmILfTLGhKk
         UzP8/Rjxxe8Qh5Tir0/NAeqh3lD/K/B6lT5p2iq0nog2ZurEnSLpGJkDVd/EJ7/Ahrs2
         jHUQ==
X-Gm-Message-State: AB4q+uFj8jxfxRwCwX99TJc57af5FkmIV5VggZw6D/1zsGkwPqPNBoI9
	+VLgfl0K4vDI1Cv+IvZ4eDbtw3VIoSCiEYP44hcOi52ydNcC811Dj39pc7B2xk65WUDgmHKNK1y
	WSbbl9Vo=
X-Gm-Gg: AZFdTZfxvDyG6wWg8xROVZB77RTvBEiEISC5E5RCD5x7B+cpWmBi+kTqjhJQsJ2zWrF
	zuVUWAgKHpxxn1IM4mLcdVtRwyTBNMmbAxfuM6z0E1sODjwqwEw7Im2Z7QvX3XhLnxPEONMVJuD
	PyHvJTZWJktIpTkKPkLj4IRrKWwp7usuqL3QZT/pM6OCI0Z5DZLd/2e1wq2iG8QDEb3UGJd1dFZ
	rLitVfUfIMOwMZgnwGAVpHLntBNyte61f87IQugFZEs2NpVA5ruV4+kCO1dU/tueU20PUNg8Sh0
	cEyeHdsjp9LEPWkUIW7shfuz0lGE0Mnumcquykt3+bTQHzdnDmYvBA38RCFuNZYC2G/7lfufoLH
	ObIRGMxXC6rNQ8JWMVypye51Fq/v4w3I7C2SstzjzdpuS6LQwWOBL4ZdZfSTTtY0HlchooK9vqX
	Dob+0eiX/wT4tBDbSZ6d4RMN9pvS8tUbsCN8kOp64bqAg4/4CU6tkkFnvGIdOh/+IWpJxUI9Fsi
	meDXWoOBpfWSi40rNEdi3YwaFL7ocTfBrTmsbUham6J+n/zQkOpuf2jRDle3vYNnXTS3rjZcbUA
	OsZu9fQom+wiX0HtyZ8zXjQF+J6rXen7Kf8BY1tM1unK6/CKRGyo5VQOG4idNXymahFUddnlPGw
	+8hWyR16kFd2DcEd+EWDMtk1eEWHRe3vPjS/Vp6HQoFK50LW2jrWpPHO5CQ==
X-Received: by 2002:a05:6808:3c47:b0:4f4:6421:5efe with SMTP id 5614622812f47-589a2d3d392mr25993917b6e.36.1798833815298;
        Fri, 01 Jan 2027 12:03:35 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm30190160b6e.11.2027.01.01.12.03.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:34 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 08/10] io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
Date: Fri,  1 Jan 2027 20:03:16 +0000
Message-ID: <20270101200318.2874063-9-axboe@kernel.dk>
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

From: Ardit Dulemata <a.dulemata@endian.com>

Commit 7608734c1361e30b96e21a0d55cb599f4c7abd6a upstream.

io_sq_thread() starts with timeout = 0 and only sleeps once jiffies is
past it. On 32-bit, jiffies starts 300 seconds before it wraps to 0, so
an unused SQPOLL thread spins until then. Start with jiffies - 1 instead.

Fixes: 7d41e8543d80 ("io_uring: remove indirect ctx into sqo injection")
Cc: stable@vger.kernel.org
Signed-off-by: Ardit Dulemata <a.dulemata@endian.com>
Link: https://patch.msgid.link/20261229-sqpoll-32bit-spin-v2-1-23cecf4eb849@endian.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/sqpoll.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/sqpoll.c b/io_uring/sqpoll.c
index 4c8fbee2c86a..90b3c2ee5370 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -310,7 +310,7 @@ static int io_sq_thread(void *data)
 	struct llist_node *retry_list = NULL;
 	struct io_sq_data *sqd = data;
 	struct io_ring_ctx *ctx;
-	unsigned long timeout = 0;
+	unsigned long timeout = jiffies - 1;
 	char buf[TASK_COMM_LEN];
 	DEFINE_WAIT(wait);
 
-- 
2.55.0

