Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254964;
	b=xhHoHaWvPEzl1ZhVlN1N5WxmywfICE67Y32s6w2G0OvMJWVL6gvmb/voFJv5Bjw2ja6e
	 fXejGqTI5RKuHOicZkQwSbfmMxPOUq4Bme7/sFNv4hcXVTK1/tbhwF70hEgWZ7O2fR5zp
	 3noZUPrNp2yeJm2WDuE7p47HVFCgKhygBjA805LqK4rzLdbrwHJWssHAVAWBxw51Gv1aF
	 m4Z4FdiXYLlRZh0RnxnoD6HkX27theN53POXYOTZbC4+R5ESrgFPir25b3fFAdWDKc/TI
	 bGrrTIsUJF5dmqLNQQSCSdMGWtYTrPuE9ONSMFseVDd2LkcSoEKEmYJHia4ejHdmuzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QcShl4vo2zFBURMldip0Q4Bom2gS6bvE2rs1SD0goHQ=;
	b=GsQnSwne9nKiW40JTrf60vzu1r301m4MHP4YFCEjV3Pzf/80uDyyZa0H7D2krDnZIA1I
	 WP1laKNi1ilzXYWaZNgIww6mIdLs+UTSk+2K9RXddIwHCYPgBXmHUITm5Qx6jW/iDt84X
	 733Z0iU2QYfR8yOqs3h1vhFkt2EXbBpsZJknbr3PLrSyJ+v196aFFomnzLoDOMW/wN33F
	 KcfUvbgIUn/I/1AWu6eiQSjIra7PRSuXtfZno23L9vwAY85b3J0aGMDVJYy9sf9OGHfQq
	 uj9DTh7oN6nijqvVpBjLec7yTqUzBdW8xJofRXUF3V4De04uu5IUoIYr6bnfckutM+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OGqaiFuT;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27430606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27430606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OGqaiFuT
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-7401ba7613aso710404eaf.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254962; x=1798859762; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QcShl4vo2zFBURMldip0Q4Bom2gS6bvE2rs1SD0goHQ=;
        b=OGqaiFuTi242ToWma5rhP0cXG7o2Nzgu2uJLRn/1zvaq7RJw+ncTvhA/b9gxoGqJBN
         omtS6S8k0YPBTMebbwbXpJa8MugekPUHeZsexIOpOEYyWqUnyYg1CSkTOMRWjw6wph5+
         +mxiAxozr4Be5kBhFyueDTuKplEgiI2exkYdu1Ka08xMgv/IWtHDHdIo5NHwW8Hjdv6c
         heoQuUvIUv7Y2KMtQLTIrdaxgwRCG3uV9pPcEndpsxXKm5sNO7i2P0YkD8V22kAZpRAG
         EogEHcLPCjNGOCIPPPDw4Uhje6VRhrk5qhCC1MtDmOsPqCggtqaGtTk+G3t8opy5laR5
         O/cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254962; x=1798859762;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QcShl4vo2zFBURMldip0Q4Bom2gS6bvE2rs1SD0goHQ=;
        b=H8NMqFUdyoXTTYTl9VDlNMaBaaceWI9ZOxfn0TkG9Zd9rkwhoFjXjd34PnzX6lOdU1
         5g5Mh8dkYBLHMrJTOtZofGEYTFBwcsb0Y86NLI+h8CG3hQX/+0caI9TH8J68CkKr4/hO
         b88podI6E99xJqv7uYkukL+Nqg0T0iV7qFj5LBkdNO+ahA+7Z/XUvkOdVnuxL1Aufr84
         DtDx3jh8YeDAXI8oYp8cGqC7+lSzB4q92E45vAi+xGSEyPfYfQE62vRB4RIgRpkdMgZU
         T3CGp3CALMAFluBqvk6NdS1ecYlw9KuqOBbAniVw4eZ2DQXjRoHsmvvB1bO+dmxBTbe6
         vA3g==
X-Gm-Message-State: AB4q+uEgOl3BggCjmR8NTHHI7zD3/eLyJ2YMwu0tFPZ763PqIDZN02mL
	vQ7cg2zR5OvkyxU+je73WCckF/I+Llucz7C1zmngtvl9HZuQdEVKp8bEley19OhS2ttwdkRDnKf
	pH7NC208=
X-Gm-Gg: AZFdTZcYGWC88d9LXL55kmhZelX7BbWdix/BgowUKQtim1ZlR1n9N+JD9ogP4vNzxJz
	nueSl2/WOjFt4v7bXFUbdqyLoe2QA7oyQrr5oUzVfmNt7mN73mMNUfNZFsXm8ZsmOX92tP1JmKy
	7CTVcD+7TTxqcApz3YhcGTgSFthpAGeriaEh6wSijG2ItOD7A49c6G2cy0f/WX4FTQnPxIpHmro
	XTwd9vTUWfr0ZmLF7UDZ+da+8V2xtmzBAnpH2WaR/trqVgxdnXuG2hZSVMizSlZcLaIzeKM4vQZ
	3T69uvxJqICe2tMeDa7Ddr7skclrkLIw7nizS+4I5Xs9eT6EYrHwMey1vWQVrrJ38Dn06245E4C
	IZbo1YifARLRTRCR4XQ3fchLQpiQ2RMVwhUQi/4rl5+tQlh9VvAVBKEA6BWqmAaJB/l7YOJkL3i
	9g4Po+INa+XtLt62syZgAV3YpEygWK2V5ODaoW9NYCoU0VJs2KSp2Xd4EoBPpSWSFouRMXmpfrO
	EItTJ/5rQlHI+xQ3SRVIEmMrIYsYQTJM1Mljxhn0VBuS9/xa8QAaUVDbPZmkAd0thUJsz1yQ4xA
	t880eiHcZeRoJMaFHx3Gg7VB/N4RqQG34WmwcHTTVCaWh6XFkXrOYBTBl+SpipcX1A5UQuPQtLG
	rmk8ds7bPwO1GrlysxIeJRRCjUErQwFZzwAREyoz68tFF5GW64eb9z/MjDA==
X-Received: by 2002:a05:6820:6ae4:b0:727:4770:d327 with SMTP id 006d021491bc7-73ac6e2f0dfmr10302148eaf.49.1798254962169;
        Fri, 25 Dec 2026 19:16:02 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:01 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 16/17] io_uring/net: recheck buffer exhaustion before continuing bundled sends
Date: Sat, 26 Dec 2026 03:15:18 +0000
Message-ID: <20261226031519.3145372-17-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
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

From: Forest Huang <foresthhys@163.com>

Commit 9d846c814d90a97e98cc3e20e9b2b1be00293ac9 upstream.

A bundle send that stops at sr->len in the middle of an incremental
buffer has REQ_F_BL_EMPTY set by io_ring_buffers_peek(), even though
the commit leaves that buffer at the head of the ring with bytes left.
io_send_finish() trusts the hint and ends the bundle after the first
chunk, without IORING_CQE_F_MORE.

Validate the hint against the committed head with io_kbuf_is_empty(),
as io_recv_finish() already does.

Fixes: 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties the buffer ring")
Signed-off-by: Forest Huang <foresthhys@163.com>
Link: https://patch.msgid.link/20261217080740.1878908-1-foresthhys@163.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index 0dfb17f2a8da..8dd38bdf331b 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -542,7 +542,8 @@ static inline bool io_send_finish(struct io_kiocb *req,
 	 * Don't start new bundles if the buffer list is empty, or if the
 	 * current operation needed to go through polling to complete.
 	 */
-	if (bundle_finished || req->flags & (REQ_F_BL_EMPTY | REQ_F_POLLED))
+	if (bundle_finished || io_kbuf_is_empty(req, sel->buf_list) ||
+	    req->flags & REQ_F_POLLED)
 		goto finish;
 
 	/*
-- 
2.55.0

