Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613093;
	b=seqayp+zqX79eFSUQdyVT1cSlTpOVbGUzu03Jhlxg4ndS61jJ9qYU7QAzSsff8av5RFx
	 xDFlxCvGmZJ83Rk6vQ4pEjc+Uyvx8Bw1FKBTHroBoxEA0+ykelQvsO5kj0HoDqBEBCkne
	 ZwXr6Bi1BiGFrYg8ODrYy+Hyk/HvDg2KcDGluedkNCiYBggrYChVtM0u2/KTwfsbMMuza
	 MTiVrPCLOmTP7CUkf7aU2CQ0FvId4RCimDctO/JQZLL17CVMlpBEw5Q5dXO/uGKPQlJ7x
	 VQgBBOfi0vnlVDwxC5TK52ecqW+N4HBxbzOR1LwuUpuTdoDAoFv8cRktyes6hal0LOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=31ChB7P5OOkIpIIJjvGQ1txUdqy90FwGAhPJharm2/s=;
	b=ARfulf8nimKU2CmR/2PQzMtTUTn6Ml7Slt2Vc/u1zHwe1+goawk0l1nFwMTzhsoHPJkx
	 l/DM2tZD8zZYcIeWCvy61awhe9bxO9o09fGvfGlv1E8j56bQvNZs91VDrtrs3N6YIsF91
	 3+HSDJbS/LmCvOQVhMIlG9oBM35KnLSgYbLK1ebLXBIRu75osmQ+utYp1nWPFtcrm4fgL
	 uao7exhckWv+iaTOOWt0wIbv37U+PO/LEv2v9HpQcYEPtTdyE5Hh9jy4U5+QRcStHRNYQ
	 pyMyFxkE7mmAcunyt2ufwA+LE181gtXfkuiNgscpRcuBYanGkr8e2TmdFW+ehvfUjvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ftycZnbr;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB5F606A336
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB5F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ftycZnbr
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-720ef8fafc8so1188822eaf.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613092; x=1798217892; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=31ChB7P5OOkIpIIJjvGQ1txUdqy90FwGAhPJharm2/s=;
        b=ftycZnbrqtAkzITRUsJgFk434/r3QwvMiYYl2Xzo9JbNUZSIjYNsRh2Tpbo3x54dVi
         hH0wCRYrItuVlGlERYABzPgYWvWXUdPiXXIHajAwpbQkHFY+cum5hxbuLygS3pjx3v4p
         PGtSV/m1LIC99/TpH0MM9elk10puQswqZ69rWAvvkY1yuoUHacA3wuYBFQvIWAOeMtPi
         vtqaSpmDCYaOZeqqrvZrAFOpRIp9As/XJmH5lRcktWvmzu03OAiiFmGR68CpYZWTlZ/X
         U98jUc02PBGx0enVZgLh0WtNyQCKS45zC7mZ1eONX7leV8bjy6Iz28kCFPgtR0UIENUn
         7bmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613092; x=1798217892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=31ChB7P5OOkIpIIJjvGQ1txUdqy90FwGAhPJharm2/s=;
        b=TUfYQwXTYRqpTA9rHIWXgGA0SJ4/0G0EdWJ9ixubw1DWU63mpm7vuTIVF4w1tjTcWh
         e/Bd8Pl/PQep6cvaxxVvz5K/DTz39VBMOOqoaujWrGPMS1JFoSOOCfb2sUkr6ZrmgZ/D
         xx47AnecCo7YSbLcSaX5L9ZBWek/dJiT0GUbXhH0XyIwH0wpdnBD1+zNo0hoAwKhWgUh
         aD+FdlJCLtv9BA13NTpTDlWJdTSoqHW0xuvpj2NBJsgV90JCji/Yq/XdL2FaQK6jjBuc
         4lP0thjr6snGNBOrx4eAOmW1iHobt6moEKcwlZch5fwCK/iLO1vG2t7To02yHtEh5Kxy
         hA7Q==
X-Gm-Message-State: AB4q+uEDrnfwWrZ8UQ9XpDObk4aFj4MpmrLSiCaBSLVdbo5MwDJ71C+5
	bwVIJT2MJ3ZdnSZhYAHRR7VcLNbIRfn+T6ixLvqh0j7yzvHGpGexs6eqOCVV13Sl9/uI8lRZyWC
	Khuw6F78=
X-Gm-Gg: AZFdTZeUu0U7cUqlcDodBWuylj7CmQ+5Sxvu0cDsHldyy9sfo89H2C+WPGw9V8Lh9+8
	2KkZIPGIFiDlZPL3HMFBn8nStRaBXDuCidBsBtCZ+ubnI+nvMqTo+YxQEbz+ixvWWz/ZO9kNh2I
	cPlw8qVGnxN5Z6PTtb7+x0upgVq28VQRAmZ+Ql4KozFiAduvRypHvcnyzwYDBNm9UAC/xIePIM0
	uUGzjlRDY0pEC/+EsiBmp+Z5cxrBDFiaVTHXJ9/db2CC5XWhEPhtuvPIKjiPJZyyCPvggwMUeOQ
	LMl3McDfxbjTE5z5+TPMWyxk5t13eR10u02dUOfN3Lw/05evIlWhxZOGDJtO8Zw4lD01XL7V7qC
	UDbWzMJwgJcoUge/UI94gOQK5e4O/SzJz4/iLHT7Gk9H0oWMSXV4Y7RPLZnDzGdfBw07Imb+F3H
	M6XmMSz2GZ4wVrEKvmcLENFIbjp9dCSmSLWli63uGx6RfkKWkpwWMcdGuseTeClKaJXVceSfrlE
	jTC7tT0L+329ZSdx9Yg5Lvk2nvKPc4p5N6EQ70Z+0aT8HO/2EjFqG4KE0/VbBdDJ+DfJ09Eyzmj
	ynubLNav5ZqmLFqz227nUSQ4vpXB0Y5M0TtzT1NuZwau3aNzxzZuYN651+voCyaIjkX3EQxC5KX
	nX89Kd9XEL1/EXQRkyETO7qe5ZSzZBU92Mc0uoR/3xH/U1ErrWxd8B1Z55w==
X-Received: by 2002:a05:6820:1992:b0:719:1803:3132 with SMTP id 006d021491bc7-725d7a8271cmr3949995eaf.36.1797613092421;
        Fri, 18 Dec 2026 08:58:12 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa146602sm11042072eaf.1.2026.12.18.08.58.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:11 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 4/4] io_uring/futex: return a wait's data to the cache when it fails to arm
Date: Fri, 18 Dec 2026 16:58:04 +0000
Message-ID: <20261218165804.1625064-5-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218165804.1625064-1-axboe@kernel.dk>
References: <20261218165804.1625064-1-axboe@kernel.dk>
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
index 8a85ae20964b..615eaa9104b1 100644
--- a/io_uring/futex.c
+++ b/io_uring/futex.c
@@ -354,12 +354,16 @@ int io_futex_wait(struct io_kiocb *req, unsigned int issue_flags)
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

