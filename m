Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256597;
	b=AlQEpzTv1PNm++lPtUzdwgoo1+PQBqGnpFYI1ZFiA5wSWe4csd+8x1UlPYNzfc54/eQj
	 NkQi+U6NuO4S3GfYIQveuVZ0fcuWbRnEu/3MWC38Dwjlxws5qKtzp+qJxgz2sZIPbxvy7
	 9xzP7HjtChyvNy8WKdRAvIYpVtz3zH/0xNH1yOwtWTLCceDLabylnEm95eJCFWXCJ66yd
	 fH/i6knx+dQS8TVnshKwTxlVkLPD01CGWuXFSluAO3lSQuCNLpM6wp8KbnaGtOm6Y5LuK
	 JYBrDS6Al5UGuXNYUhydZj2OY/K6aZISkcitY1nlQv3sOJzYsJ6igCeCWtFWvCy7A/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Uq1MXK4EDYgpHelWsMo+zd5r005Ww5eG5HAvx3ocZxQ=;
	b=yKbebxQ+XLrYlXkKiap1EeFjjxZ1io4bK3IKCWzvORYJB7Qy+RPqs308TWpk4OEWcNHn
	 TquaF9pV0cped+gqcq+MTREtJrxaaCIM8dAayexFvSAL2wPvO3Cwy9fTcZfD2aRSZRr/j
	 CCc9Y0fwADSPVEjkeNMEdx+HNaXmE1mzWesqP1zsFXgGdAoj2ttvfEPj4NNDmCgCpaKKh
	 HcBt2CF2vu91gRWHLnmpg4kmIoXswiiDNAsPSyPy39DbqQnOuLDw4/3/Dsj4Y01T0eooJ
	 F3Ehb6MhjkS9VRjJegct/ej7OtBkqrzZOakgRC9U3TqEN8Zxo725ApzFMkqOXdxl1bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=X5dW0i8f;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7350606A320
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7350606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=X5dW0i8f
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-7206decfbc3so2060346eaf.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256596; x=1798861396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uq1MXK4EDYgpHelWsMo+zd5r005Ww5eG5HAvx3ocZxQ=;
        b=X5dW0i8fb2AoTCaRWIiIK+IgKwd9OVhf4N+PYA6gQswixai4p+FLRGbxSuPN7R3Boi
         f3dE+6lWKR1vVc/gZqhrtbz9tHUV/uNc3o2zL9xYh7+ijFahdJURoCWdl616ZkzL0AYS
         MdRkWQCQD37jgozuvHy675i8w3ZxpoeMKMyi7qL3BCDLp3ZB/riZMKQpcrtu3tx+GDSn
         RaW6zUbIrVCusWg44wWcZykvPbMfrTsZQlM1ixRtqRQarnXMFwNM9DLOR5qAX55n6r9E
         qG0kmBCJQyGYIB/h1NK+3MCZKI7HeN4DgnCdjWd50fJxlZ35nyDfgz1SlvwzEULdr10Z
         FmNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256596; x=1798861396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uq1MXK4EDYgpHelWsMo+zd5r005Ww5eG5HAvx3ocZxQ=;
        b=A1vG4CFiEPuK/l8VMk7wVUgH1bKe3wGR5KaSeC3e+hQVOnR5MTHwDm1qOtaUZEwWtJ
         OSO4p4EVr07yLaWOGbGsPq0Lo8AEeolCuxCedBx+Rx9A7FjZPS1kLIk0YRLnAXUQXEjf
         BlPx1KbHYh2B+irko9Y6iTmm/3F9lrwrFBpq6sBmkvLy2fBs9ZRnnBeWT0UnSUBD4BRl
         AYN3fyjnXn0h2QRN9A0/5PQcHQNYRKpZi9z/YY4EDuto9sJ4aaxF78d6zmbPNDBHIJU4
         GCQZvGd41MRhO0QK3Wu+IyKLeyZyP3Ot8erFpK5sHspMAtNXNkImW4X9omV08XNx/r7Z
         8RQg==
X-Gm-Message-State: AB4q+uExD8eAnr+m5EDJPa2ZnSZ9L2EQ6n90Y9A+82MUlbPsRKVy7/Kv
	tvpIeH0+5BC/0mZ4VbXK0YyfcQBjgek8wpc0r9mwLImlWdlcUuNlzswadD7FuBu7rSmHF8jcyT0
	SErYdrgk=
X-Gm-Gg: AZFdTZcUk9XaHxjCxi91AwHJthflCzkzbLd9JsCUSPDulExb95QAf4mZGRdyEUf737E
	Es889Kvf+/RgNJA57t4TMKWpk8N18TXotYcP7E5e1X3WxOJsNlyNwwU06Tr0t3bdspuCDw4L34c
	xo3LOvkXn93VYV66thB4mqxrUUBAK2G4gc9awMDz/n3Zn2OzbeVf4hN1mkNKj5morJOktS9/Un6
	9qfJLMHzYA3PX6oDLTM0qiLf+i34TLWT4OIaqSJRclDcbhlZVHTh7bOiVXJGdNQv/cSVDJMgTlv
	z/TMVSeSOot150q9gIgh0fMWCJtYRGUEbjJl/WdWH3H+8MIFcSM0tFkw2eUdBXF/0QmsvGPg0Fu
	2q3LMODOIit+MlIQ5oug+lHUG7FmGVtmvnZKAzeESaT91A99iwM0LRGzoX9LwP3i1ApTIDAP9oq
	GbZjRNQChNEVlTHB+L0G3p59vxXX35LtdfCnMC/M9iVRp2PEO76GjAnfYLyfbd+pyJaS0Ybtp71
	k6HV1+NKwEaQVsU5cIq26qHPji6Sostzz0CLDy+qizmxCT0UMdtewNIgDUi61IF2RbVQKs7si1z
	QuDzKL8ps8va02PX9yCN8iiCmf5b2/RW1hpTkXMavZKhkEEGYNLYK7/BQ5T4gdL/13I/vSa8p2m
	QtV/ukIYrW6ntGGJi5geNMpWxHlLESiidNP+OaOBh04k27xbJTKRwYydUQTJ8cg7YuonKJ2HeRB
	BqseY=
X-Received: by 2002:a05:6820:a289:10b0:731:aea7:5901 with SMTP id 006d021491bc7-73ac667b9c1mr7518072eaf.61.1798256595788;
        Fri, 25 Dec 2026 19:43:15 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.43.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:43:15 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 22/24] io_uring/cancel: don't miss the last completion
Date: Sat, 26 Dec 2026 03:42:29 +0000
Message-ID: <20261226034232.3326424-23-axboe@kernel.dk>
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

From: Josef Bacik <josef@bacik.io>

Commit 07b2d8a0ea75b0a99c0d27d978af25d0a18190a7 upstream.

If threads that share an IOPOLL ring exit with I/O running, one of them can
hang forever.

An exiting thread checks if it has any requests left, reads how many are in
flight, and then sleeps until that number changes.  With IOPOLL another
thread can complete its requests.  If that completes the last one right
between the check and the read, the number is already the final one.  It
never changes again, so nobody wakes the thread up.

Fix by reading the number before the check.

Fixes: 044e5f30b3e0 ("io_uring/cancel: cancel and wait for all requests on process exit")
Signed-off-by: Josef Bacik <josef@bacik.io>
Link: https://patch.msgid.link/20261217-b4-io-uring-iopoll-1-v1-1-cdbcaf0a04ff@bacik.io
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/cancel.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/io_uring/cancel.c b/io_uring/cancel.c
index e96facaae369..3fa60e3be3e4 100644
--- a/io_uring/cancel.c
+++ b/io_uring/cancel.c
@@ -683,12 +683,11 @@ __cold void io_uring_cancel_generic(bool cancel_all, struct io_sq_data *sqd)
 		unsigned int state;
 
 		io_uring_drop_tctx_refs(current);
+		/* read completions before checking for them, and cancelations */
+		inflight = tctx_inflight(tctx, false);
 		if (io_tctx_cancel_done(tctx, cancel_all, group_exit))
 			break;
 
-		/* read completions before cancelations */
-		inflight = tctx_inflight(tctx, false);
-
 		if (!sqd) {
 			xa_for_each(&tctx->xa, index, node) {
 				/* sqpoll task will cancel all its requests */
-- 
2.55.0

