Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833791;
	b=nt96KYwQP46QwaKlVrhootUODysyBVkE4mefMwIyjzK1Q+xm7KfrGX4LPEuT/hc8f4i1
	 aNYzPI2yzdGYGWVOIOX86SZzuV36A/TvXrsjDEp8L24z0xb9lutC2VmAUeTBZtw4IHSkH
	 I8ouxY/4OrHa6I8QW14yRT4iDwj+ZA9a7WR25w+uxc1qfGwGO7+i1yzbnVAcBc2M6fHsH
	 83xPVmOyCsBQI8JnABLqJacFB/gRAz2FSUNwoPRrMGNUO1M/IZRcXcTuQrv6/2aUZFSXl
	 iodMtQe2/lACfz+JzL0vikdeySXB+Y3ML5w7CDBvnTDiw/BIAP9FybxKmucEeM1kjlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5AXzgy1IZOrg+o581HvI4DBiAS/798rav4Ih5e0UQhM=;
	b=advaEkIc8CkB4paMeuhKjmciZ7r5VwTnQpgTz3SZOqNhN4iN/jzteSLyCPyGymV5iW8F
	 w8srExpPt4y9YZbFSf1vL3ATX6OMkPwcK2Kir5meuPdn5Em1QoRRQOBLyTdOz/60o1j2S
	 PgPWVwJytxUByKVOp4V9PhRNs3EH/XUwGj8sh5LG4DimuklrPpBRgA8ZElYrGEoh1+mTK
	 bvJxQ7da1FrK22mrHuSPQFVqtmr8BIEB2c5oHKmuPyZqxS0gyXThWhos0gIZJPDxIpqD8
	 kc7DHvRTKE142NXOKuu2xGbmFOleP1eM5NywWC4k5/n3P9oYsbz9j3CQ9zxezFehcWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=WNNF7uoF;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EBB606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8EBB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=WNNF7uoF
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86667bee4d4so5120579a34.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833790; x=1799438590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5AXzgy1IZOrg+o581HvI4DBiAS/798rav4Ih5e0UQhM=;
        b=WNNF7uoFDKpwSVmUob5Kb2ol/jH8Gt8lhX2y4hx9e1GcNIF9DB1gc5WFuU4NGh11Nf
         WMaK+DBdy68lqv6HYMgi9JYoIrcGV/lgbOkyYCW7rAxTKUHkh4IJ7/kEf8/yOlVewweQ
         ji7rt2lceY/chQrXmp683vNRimFrBM6fIcWM4uN9EGfYcvDasdRO/xsy7Sw3SJ0mgQTU
         sUwUfNXGciUPbW9a42lDuDpNgnUUQ1r6jmmdYZjmKAD9hqN/iIpynap6wn4FvZfe2/8S
         C1CY7RTNUTX0rtl1JlM3NtF6iBhlGzR9u21aOSeR5pMv+xx1XiGRQEYSVou4rpKmPNwB
         EkVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833790; x=1799438590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5AXzgy1IZOrg+o581HvI4DBiAS/798rav4Ih5e0UQhM=;
        b=oyXrUhbYepD7/wpHfjCCr+ocwUUiJZrX0NSp1n1QjNIIff1Vm1v7umwiQBqN4C62NA
         PnDDOyo1g/LJwuC0HM/OlFUIzb9O9NVy4pEOzmEn6m+pjZE/AD9DpsOlZApjXqOxMDDe
         4lpZv35klnRtMf3Y1TYZygSYHUj+7dQbzlSgwyQF93OrmHTCj/ojOE19aSWMihwOXMvG
         YHPoU8ChJONwEGnh44JgoY683nVsMdYD42h5DLAQ3CEF2NLy7++cS6OAgg9/2MQT2vwB
         +4wNmwiDVjFNO+JbyJVExoHokm0kXPXDueJH60fvu0yXTPH+g8lkTWVcIEGE3wDwC+2R
         EWWA==
X-Gm-Message-State: AB4q+uErWhLSTyOVHc/zrm2tu6oehVVXNsNPtx/dihenmfgjYgK5LZ8W
	OAiP6zwN6z3p58E2KRIiEbWdue5DZs9C9Lda2y0ImL3riBwpPGPouU9lcr1YRHbwkoDu+90K++a
	dnZoYKHY=
X-Gm-Gg: AZFdTZe05/Z60yeVYwSMxsn6KYkgkCi5egBJ604U+n4D1S/zjRNXZinXMUt2tGqHNgK
	/0VbanClwyqBVZE2u6nlA8cLaHgFQn0gi/6D/u162wiBTTlkm0uUoDLQ2zZXb+ZP+EFKJn/sgbu
	AuvvjK/7O+VhCTJBeF9yFc9ZtS1viBbgZlGAsGs/71s4bRafH1XPmjrFMDViC1Ca17hyKkXcmTr
	7TYdtEPwL0TW0My+OwovYWeuCtkbAkTArvu3zToxOW/f3LUU9qRfGexRnjkVRwGX9TuDC9CMR+z
	ROY8XPtX1YKkldRi/cZgwuElMsSg5N2FH7wZ6oPthc9yH0ABvQnXDfXtZVzhTDeeh6rc3SmA1Y0
	o7JU5A+E1krVMYowAZV86WAF+JpHqDsUBtBRerxodQOtp2iWWrxCHHv7G+1DwY1JKrHy/ymE3c+
	SaSxzSELyiFshSbpQRn3fFciaLvpsve8lQKUeGkE1ndknUfiAcVT2alVT4celn6xgZuHoYvx+RC
	ptJw7GNCEw5DPCNLSTvA0ZGrjNSDb5ihhieBFmQmgUlu8X7Y86XPJOzar7bWo+m+g2ebbkRoSHx
	3iB78IcVZ/Wt5hR70BdS0BT/aafKbDR0Q/xG1gMKY2wdjrWHlb1FWx8bAc2mGRUEWuYOn8TlZYj
	CLGcR3xe7OjvqWn/RbiJTuhuz7W6vfa4Jv4WSiKY2bRtHf6srao5v3cJTUv1wvNthJGp+eW6dBr
	+vluXM
X-Received: by 2002:a05:6830:a143:10b0:866:84c2:ae2b with SMTP id 46e09a7af769-86684c2b5ecmr19442804a34.31.1798833790004;
        Fri, 01 Jan 2027 12:03:10 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm36188620a34.10.2027.01.01.12.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:09 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 06/10] io_uring/net: keep waiting when a connect retry gets -EALREADY
Date: Fri,  1 Jan 2027 20:02:53 +0000
Message-ID: <20270101200257.2871077-7-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200257.2871077-1-axboe@kernel.dk>
References: <20270101200257.2871077-1-axboe@kernel.dk>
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
index 60fff31eef2e..fdf388035301 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1611,6 +1611,13 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
 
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

