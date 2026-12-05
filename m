Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512375;
	b=pK+ENZGO3RDNpm09R6aG1hkjusYn6WdgRdb8mY/klr19lEdq46nW9JSojWoGxZbz4Q3J
	 yg8dQMDRWZtHXNo/lrHHjoulEvOFKhAhy4RuA78a5i7x8Xd/p1YDCKTSAc1vTiB7xqdoh
	 zfqY7tz/SchWwhFQzOEhLeKXKkvBS1H/Ts6wsHi2sx9tAS6I2tciZvDNikptil4uIa/w/
	 CmaanjBWps12OHy01VhcH3GiHhk4j/pB9XC+O02CzUJPWabTdgnGdlTEnsrEYaKqht8+Z
	 PgJFLcoLkxMx/Inws3SKkhJoYeURW1GCQ2CClXThJc+TohaoYQD41FbP/Y2u7HzU3dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IuXxb1ayUVJzO9a7jCQIDdyGv8bSNxfryuQa6vlLdN8=;
	b=BNjiiZUPafHGjZGgbYN25IwDtEvSUnAw25wM9R8QSEw3OBjB326p2nPqXa0gH2A/YuRa
	 FYwbOV2X0+ekfJ461RQ1m6dKzr89rGW3rqL+0BCRgvivAUBNdFWRM6suHZ/VB9tzN6PM0
	 i/O1EpEvgLj0v/rtk3AYkP2H/CeOw5ZhMOYvUdiI+h06+c15BR12+/UTXEW7/Lbb2wFXE
	 F9oSDIcJqryO9Cf16V9g1UqTKOQh4FyNotHTQEVIPeQYssgfKoqIJ2MXMPQU36TUjjuQL
	 A2e066HrVVe23Y74g/lXUQRrgU8x6AphqDCybalX22o38SpJGTHIeSHrJbn2U7qtcdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GoGkdHN7;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDA4606A330
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FDA4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GoGkdHN7
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-847ac7ccd85so1210145a34.3
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512374; x=1797117174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IuXxb1ayUVJzO9a7jCQIDdyGv8bSNxfryuQa6vlLdN8=;
        b=GoGkdHN75zG9QKO/hfG50aJQDLgIivneqmhHM2Jm2bhhx+/I0dUx8MCUV8UvdDQsCM
         taRn4GFpJ3SG7/IuJouX7Nffy27dTMwBLGLU8YuJGg7D02Kb6ihTRESNmo/W8/ZQWUv8
         5txQ6k1Oyw/19Vt8D1dY7xYDZlvpHEDh+5XghYflHu0notFLx8bYCEmJHbGUKZ5I+hDm
         dBqhT9vCZu1yJKn3F+aTuhvv6/ArNnYVvxD6UIN3xR/ZP1fTbykbfoQtEkUSDWjzzYmW
         SZpdvIM263CLgjS+TgXT2QuC0dknBoFXjGdtKwVBNLCiyToafMiWoKKtF0KVEOGkyW78
         zWMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512374; x=1797117174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IuXxb1ayUVJzO9a7jCQIDdyGv8bSNxfryuQa6vlLdN8=;
        b=GoaSFwR0F0R/nmc6ygPY191BsjHt5qVZJzy5YMHhLdBgMbkxmAUjWRAzSTtby3Rf/y
         UreCarZu3HWPzjwOgDEF9B3+0JOURzCrsxwacTRefy7H7VB3b83oVj8+FKZR6grLmIVK
         CQn0cWjE0/gPlR1L6xzIwV+k3eEZOxLzaRxKBzBfPHxPYFrIviVNRXYQg6YIe8/PodHh
         PCEq+S6gtoixqrlRT1kzzekICQzf65MziJpsLql8m4cIZcD3OoDdmWobqHHxPlpR5s1d
         NpGk+5FnGuU3gvkgjrxgUAmC+PXwrHUMSKyNHYTe0tuL/WrcmTWfn5SKwiLdcSVpSLRt
         yOIA==
X-Gm-Message-State: APuU4Z+AAewx4XQTmg3Wa0Jq9mNp9FDdOQa/W5FBceQktyDS27mcMkCb
	PI+AC7l2NpzXCOZWxoJ6q08XbxMrHzFclMHf6NPnzFIDq/rjg9BDZbh6sc0m8H29ZQLfu4JtyUa
	f30bld6k=
X-Gm-Gg: AZFdTZc4d0lRk8ciu4CsiFM+YUXTgvKNd7Vl+PKdemF5hOZ/O9z9t4hLDGYgBSCiMVx
	smHz427U4nVhOtnxZ652J73qB65b+xnvc0VtAJmOHBRbAD6Ez5KpM1/y5KPW3m4cJ8SjuqAyn76
	oX0ETp964EtwoSf77i47cvb3W7NepmQbrAfH0K50mzm/IgVQ+ezYfV/2ASv9fPV8YFYhOZjmJUs
	IxyaffS/VodIGAoR78T0fvQc17JdWqdiQApaikLqNSAryW/3JvrkLkB6akc8KIAWX/xs7ialBl1
	3GH+EooSSl3WctXZl8anSFPKjkJnaxOZNSac3SQbeW0XHHlfCjGs3Yo2PhiUm+jqm9AG9CthcqX
	UTs9QHU/hYdLVymWf83quC5/r6IagFcnb/JNPyEps+97+BtxGMef3fgFqYOrKUco3h4RNqvMvxA
	H77CoL8TfRWrxFzTIg2g054o5gZVIGyrIIIPtmOZU29Nb0Gv9GImdQs0W0/35HAu+sPGaMCHZfU
	FByOoIJhrpiItfvSGjfH741EQYKIk+aAjhLTFOc4hqzUxRtGnLHKrIhbpVooQVGK9fNwoCv1I/P
	v3N38rcqA8F7kaFh1XAz8ATG3tOJNYntpP9wFZ/1Xcmv/JnV/u3Ar7okeE44+u0qoW/c9arGFG+
	wL3CAFf2cLLOj6ZbjHRqrgTtunQVmiBENFwYc
X-Received: by 2002:a05:6830:25d6:b0:844:a8bf:7dc7 with SMTP id 46e09a7af769-863f89d129bmr7257945a34.17.1796512374200;
        Sat, 05 Dec 2026 15:12:54 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f7dd42a8sm6279788a34.0.2026.12.05.15.12.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:53 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 11/13] io_uring_poll: kill the no longer necessary barrier after poll_wait()
Date: Sat,  5 Dec 2026 23:12:31 +0000
Message-ID: <20261205231233.4140988-12-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231233.4140988-1-axboe@kernel.dk>
References: <20261205231233.4140988-1-axboe@kernel.dk>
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

From: Oleg Nesterov <oleg@redhat.com>

Commit 4e15fa8305deecdf20233558ed9f7a8a62b708fd upstream.

Now that poll_wait() provides a full barrier we can remove smp_rmb() from
io_uring_poll().

In fact I don't think smp_rmb() was correct, it can't serialize LOADs and
STOREs.

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
Link: https://lore.kernel.org/r/20250107162730.GA18940@redhat.com
Signed-off-by: Christian Brauner <brauner@kernel.org>
---
 io_uring/io_uring.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 7a05875d2b7d..11f7679eba60 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -3202,13 +3202,12 @@ static __poll_t io_uring_poll(struct file *file, poll_table *wait)
 
 	if (unlikely(!ctx->poll_activated))
 		io_activate_pollwq(ctx);
-
-	poll_wait(file, &ctx->poll_wq, wait);
 	/*
-	 * synchronizes with barrier from wq_has_sleeper call in
-	 * io_commit_cqring
+	 * provides mb() which pairs with barrier from wq_has_sleeper
+	 * call in io_commit_cqring
 	 */
-	smp_rmb();
+	poll_wait(file, &ctx->poll_wq, wait);
+
 	if (!io_sqring_full(ctx))
 		mask |= EPOLLOUT | EPOLLWRNORM;
 
-- 
2.55.0

