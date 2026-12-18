Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613117;
	b=2YlZG+Z1R6DBzUHUQOGOWY8RlTv+b9nRsTHPKJ3EtauJ4DNvbhwECwWlG9Uebpq1PwHb
	 teW/xE4TaBjUw2emRkS67Ccu0dAetFr+gcuOs9YwnAaddwPt/DVZrwDKu5BCPmM+95izi
	 d0s2nOhwFDEWpGL/TM3ul7CWr1om6vjioqaK4YJbGm1H9ZPL8JVODaYkRkI1Pzx5a8FT6
	 BiYcxhhixRjD+cCSPGRk4HYhfJnH4kO3ApU+vyglioHkof6vSeZbCtgS6LLm4+jRYYuGZ
	 zbWih87Dq+zeQ1VVlSJCnLDVFde1Y7ykV8npiDFM2Ksupbh6+d1AfjAGA1Rmf+skoMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MwV3qK+6plI+lbKSWpZel+Kl9odWd7zB933VmrN02xs=;
	b=jHq3+D6I/SUgZsvXRpT+OZR+WUefC8wICQR5bwCK580NKoIWkcqQC7iOH+Uzbgw8PdhR
	 kwXkcU2SYhw36dJo+6wuMzDoOZdMeQImD9uhSJ/vtVDbnlJq8+5Ao8LpXA6xRfY4l9sQP
	 gYSkx1u6CbDVAlC9Uub36/5+hYWTw2KD1/XKOT6qX7TBEHU7sJ/3NiqPBkOiHYv32BjML
	 rQLoigQCxYM15e9C47yVJlTpO7gtkQhHQuwPUqk0OXtf/QbnCNCM0C/FJpUZ6Xg1Kz7kt
	 s5ggf0D0wkC8QF5wGABmGAKeNPL0LoFe31X3nF0eNNgPvHieMfO3L5/iku+vt07u8iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ExRlvTtx;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB6E606A333
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EB6E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ExRlvTtx
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4f5baa543baso1502746fac.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613116; x=1798217916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MwV3qK+6plI+lbKSWpZel+Kl9odWd7zB933VmrN02xs=;
        b=ExRlvTtx2h2cqCKcwbCE0Ml2hOe/AzBmlZDEoLk06pzmUkuOyG/blfrJuRU6QPXg1X
         UyHAeRhaQxWazwsqt7hnHa2HAU6jaT4N7do5GOKejM2ofYbcRdcXZkMeBRJwy+x2VaZ7
         fix+Zt+47D1XJzFBeN9Il/oP8oZBiuGf16C0fbLH3c+ECjctRMhFCvJXq61xOnt1hU3S
         9/5gtYR6Wrf4p/8/dRLT4RIrd6SQ1c2bYoTR5RiTkv3MdfdZepPCSTo4Ki2vZHbbipmv
         pwD5u5gpK+LtkIXfROU5cLhdj2BJv5NpI4rEtFyfcUuFONvKO9NWl7R2cWV5Px/yJdfK
         9v9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613116; x=1798217916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MwV3qK+6plI+lbKSWpZel+Kl9odWd7zB933VmrN02xs=;
        b=qk+XMM7hsj4jBtBqzfHOTdSPRIhmwKoGHP91F0jHFCgbNWNnfsTMCB+SseVfASHV/v
         rCJsaQfNmIrIMu5acY9UL64VvsKqGef9i6EZn9f6a1h8EfNfzMJxfLcUBG33NUyIvW4+
         PcuJ2Bu808BkuqFc3ICqmlJqW97uBiFVIAvgLXaSELTjLKGh7jGKi9wNVgZyYinnH+te
         CSpn3w43sArkjuiSud/K5y89ztnESkdUnBbrOqdkDB5q7cMjmK0iXbqI3ersu/9BjFwJ
         Z4yZ/P5UwgOTkiA5TmdiQWBPd6nMz6xKtiswdbgciERAeAXtumoQcRILavjXf0+tSPRX
         GYkQ==
X-Gm-Message-State: AB4q+uGU9/NA5t6Tvbel4gl9WeJD28BUDkwGN0Ewaz+g5M+dyCQ6XphJ
	CD2rWSwCBDMyqZvfVj23WEAHix4fk8/qIQE8lh4YMg8Skysb7OuyHKfygdYbqOR36FT4PbnxUIv
	R/DT7qeQ=
X-Gm-Gg: AZFdTZe7lNK+UOkhZE4nnpYbHC9iMXvT5/LlstMNfKJ73Wm5WI54x34AH6I+EsV6JMP
	IKXiAN0ihsZfIT74JeYvfU2slpR4oqP7Cr6FTfmpX24L7i4alSMtzgcRyDqQ2HltgYDK9T3cc/2
	VkWqhbF+mu+bRvYkivv4uaGC1dnaj5vy5TAN565ufDnaLMyxVOMwJcmZudIzesnarw9iUlPCEY9
	kmYcTg0jGIRhxCAeU2snmn+Y3RPBsHtQtdEDTsAyopFV/BEx+ny9HJcKolc9+gvJ9mAgrz48q3o
	6HDxdR2eZ3EPMyWpiPFdPFkt14C7j1RI8tbngCCOpbOVoM48fAIA6Ye7cui/tBs9DBFs0vVV1zZ
	f7DcUKxAIkbglNKlOBVhEWQ4oZMlK416yj+4TOUCun1LG2m3EmY1hWr9wsB6DxpThY2Tm4x199a
	xbrikAnKx7wv+5MLu7pyDhsYVeTLH/pRAsxs6warArgc93yN3nMedOSizy3KexMu6SNkEUa/ZT0
	qUOPdMUFQ2+7StSpZ2Uvtx/k154rLqwyegU1DLuWJhVaTab7/AJxprpHAk8N9BPF2/QOldbYkfe
	/+mLlK44OyCsWALIns1+593iriLzu/1sTDOkTPFnO+Fy5qCi5rM7nBK+8YMmTTX0Rucd04+GTZb
	0GgnSeRwhcotuYuyPHtTOxXsU1XDj+L2PgMmtypvVczhxEhOu4VT4ZswpRg==
X-Received: by 2002:a05:6808:c3ec:b0:57e:bf29:e30c with SMTP id 5614622812f47-583c11baef9mr1934821b6e.67.1797613116079;
        Fri, 18 Dec 2026 08:58:36 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm5889443b6e.13.2026.12.18.08.58.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:35 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 7/7] io_uring/futex: return a wait's data to the cache when it fails to arm
Date: Fri, 18 Dec 2026 16:58:21 +0000
Message-ID: <20261218165821.1683067-8-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218165821.1683067-1-axboe@kernel.dk>
References: <20261218165821.1683067-1-axboe@kernel.dk>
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

From: Austin Schuh <austin.linux@gmail.com>

Commit 02caa5922184e99da04b37fd3336066625ea8e2e upstream.

io_futex_wait() takes its io_futex_data from ctx->futex_cache, and a
completed wait gives it back in io_futex_complete().  A wait that fails
to arm kfree()s it instead.

The usual failure is -EAGAIN from futex_wait_setup(): the futex word no
longer holds the expected value.  That is routine for a waiter that
re-arms with the value it last read, since the word changes whenever
there is something to wake for.  Each such failure takes an object out
of the cache for good, so the cache drains and from then on waits
allocate.

The cache exists so that arming a wait doesn't have to go to the slab
allocator, and that matters most to the waiters that re-arm the most:
event loops, often real-time ones.  A kmalloc() or kfree() that misses
the per-CPU slab takes the node's list_lock, shared with every other
user of that kmalloc size on the system, and may go on to the page
allocator.

On PREEMPT_RT list_lock is a sleeping lock.  A real-time task that
finds it held waits for the holder, which may be any task on any CPU,
to get to run and release it.  Priority inheritance boosts the holder
only up to the waiter's priority, so the waiter still sits behind
whatever outranks that on the holder's CPU, such as threaded interrupt
handlers.  Re-arming a futex wait should not depend on any of that.

Put the data back in the cache on that path too, while the submit lock
still protects it.

In an event loop re-arming one IORING_OP_FUTEX_WAIT per message under
load, 0.39 arms per message failed with -EAGAIN, and io_futex_wait() did
0.39 kmalloc()s and kfree()s per message.  With this change, 100,000
waits that all fail with -EAGAIN do one kmalloc() in total.

Fixes: 194bb58c6090 ("io_uring: add support for futex wake and wait")
Assisted-by: LLM
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
Link: https://patch.msgid.link/20261019231243.802569-1-austin.linux@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/futex.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/io_uring/futex.c b/io_uring/futex.c
index 5986ce2a121e..25fa32ab10f1 100644
--- a/io_uring/futex.c
+++ b/io_uring/futex.c
@@ -349,12 +349,16 @@ int io_futex_wait(struct io_kiocb *req, unsigned int issue_flags)
 	}
 
 done_unlock:
+	if (ifd) {
+		/* As in io_futex_complete(), or failed arms would drain it. */
+		io_cache_free(&ctx->futex_cache, ifd);
+		io_req_async_data_clear(req, 0);
+	}
 	io_ring_submit_unlock(ctx, issue_flags);
 done:
 	if (ret < 0)
 		req_set_fail(req);
 	io_req_set_res(req, ret, 0);
-	io_req_async_data_free(req);
 	return IOU_COMPLETE;
 }
 
-- 
2.55.0

