Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466053;
	b=1Hh595cEkmaitAKoq1GbwULLJ3W2nYqIAvtwZL+c2sCOy81dy5XUAkP53L3AQ/OrGe8I
	 SjsJ2v/8b4r7L+b/gxxf+7Ia9BB98KZrjqYG0s8F+Bo+IJR3+MVDhZ1oFNZjNPlYX7WVD
	 shM8DDNoNlGYVC0fNODFOJeIuZvU30OuwjJHlYKXByWB/C/qec/eUul5P37mD5qFkyYky
	 i4xs1o5vDGFKusnjnALb6AIpBcgpEiRvl+pNllfJCq6fI7vWYiaIe95GKbpSfQK6ZzRvo
	 C17XmrzzVLi2unJXHG+hmAlUzULJidJ/lbE9Af801n1FrH8iCeehvj91cyChRdN9ZvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TBf28hcJFAcdgMSECngljKnRf5yBbLnSdDzzIeyAlek=;
	b=zai3dIk7dNPWYQRH+4v9zJeKQyclIX5xSbOczNSiqwaxU7gH/3p9V8EFqLAoNqH66DRj
	 XzWi6XfeQjJnw4k/Ol2lReF8GbPS+cJKU0AEPlLhlyTcWPNIY6cnABOfKgktlp7dHwpfx
	 2qYo/fTfchcCWI2+LZBBQ5hgrZyzCmAAcVb3BM0pZaUWhAtTm2C0CNWMIFfdvhVuPY/KL
	 950FygPz3C6z9W/PSYtjF89yFF+5grcvQCt5VEH+7jSSfxNPJCZrpwyqCdOOsPi8s8ArY
	 bLQgMzlIbZu4Wigy0mQk/OUM0eLPeAJ+NjQBAA3qKK2yZdEykIeSEhWZ1XQMaZRH6fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PBGpfTP+;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424F5606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 424F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PBGpfTP+
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-580417d2c44so3050716b6e.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466051; x=1799070851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TBf28hcJFAcdgMSECngljKnRf5yBbLnSdDzzIeyAlek=;
        b=PBGpfTP+QXeJMvYkNE3fmcTll0yOlMl/NyRwqC4BK/Yzy68+SEEkmg8qn7ehdayE8L
         lI1jSwWRdzUCRll6Xa6jyErsn5tyQX409g4hDBao6YRtFG7e0viISColApAdfxSWMkId
         H0tVgbFxxeOIKGO/HmTwEiFscjLiP5oG+p3AJdomjFtirFta9iio12PQf6riH9maESLi
         1rcPYsQ5+h31nGrILRw16gpBQ6xFwhb4DNLSUVGFylSiroa0/uahn0D9NU8v8Ordw7B+
         9ya+YyACS7v6AE52TkwZbxQTw1nzCTl6T2Y85NE1zv5CFL3qdqgfESpEj/Kcslp9zina
         qeEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466051; x=1799070851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TBf28hcJFAcdgMSECngljKnRf5yBbLnSdDzzIeyAlek=;
        b=tqKnTCAEbm+tryEdFTrLCJaTITiraUee3WKp7mCf9Zzh+wVA82iWsw67luV+Xc9HWa
         Adbb8jHrUp5mUvwgbomN2VDDZCpSeACxdVH6sd6vCVsS2xgf+zcwNEgTYuTcS7Ukcwvg
         LAL2D+UHXsKAZ/0G53gensoj4VKgInwXbz8T7HgfN3LMJZld7pQ7a4KDb2HgtaBrIhaW
         UcGAG5rmKkf3fu0nWjgNjKKICJhcW2tg7QeMyskqCUS1b4Pqtt0dFj5SbgVeMeoChYNk
         wvi+ED6SP6/DIkgWOhlwLDXtlvAR3vihJ2pii4lv8ZX8WGaz093MJO8OfztQclreCd3A
         zQpg==
X-Gm-Message-State: AB4q+uE8omEtr9ug1nOfB5qd/+Lwju46mERJ1MWwI3N8At/AxgcKasvZ
	+IJ7h/irG5ySMQcM+eCpoJHC4HrjjO9MKkXVBJX276+RRUE+kt/GS546WO1Zw7TDM1o=
X-Gm-Gg: AZFdTZfaa+rbJSteO4f/94JjfGW4hceGWbFIxeLVuAaObeYGVsBlEdYEa7Jy10jCFfr
	fd8LVhDoWpo/pulXNd5BuqxlBEWefesaw/8ZPyflxrsevC/UlnA8NUtE+NOukxQpfSLKx9GEwwi
	HAJDiS7S/sT6XfYVZMNFkzvKiocxp+k4JOv3zyWbOEAXKme3NR7+2ex3o0Dcw14jZxyJsWS3hCJ
	aY0uI9GdaDGpa25ITv2UVOQUxn3tza84expop0uMjE9VmhGsudv7psc8pksqbI7SiwMeGn3NznU
	Hw3glkofn6dBePAwTFiPnLaL/PAfDkmDyzFyCmjMmOEMuIV4jQUWdoyosiSSEx0T/pr9DzjZtZO
	J2gGnE2cvPuLD8r+wDSjPqdXsHkm+z+HzZOQfUSzBpu/HoWZU4Znfn6/2mQG0xgDMmE1d6nFBNt
	eBf7GiruSx2y6GYOJBykYj8HuUABeWsMmX62/npA3Um5J5MYFcJk2MtrKGjat3Qo3jv3TQ4twlU
	lH5AjU39rwaqlDuRQL7bdUHtir268Mk6r+siTlUMM79j6joxINr5P3Bwr1nP7xeWB8m+sfeftCM
	E9jibw5O9rV5h+FPEpcM2svX9dLft1exDpkEhmBnJqtr4DeZK053m1Tt+xf/dutcu1ceLWXJmGy
	w0wmHzt/gwTuPMVKeMtZxsepb7J65Gquo8ZzNCF+AaSv5BvBdPOvbGrm2Gj6POTDorAOHg8C1Df
	DMp9LKQZibxMqwpyU77zihu1Hn/7aYqRaCqwG+CVM=
X-Received: by 2002:a05:6808:150a:b0:564:5fe0:dd60 with SMTP id 5614622812f47-589a04966f1mr15946474b6e.9.1798466051267;
        Mon, 28 Dec 2026 05:54:11 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.54.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:10 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Ming Lei <ming.lei@redhat.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 07/15] ublk: add helper ublk_check_fetch_buf()
Date: Mon, 28 Dec 2026 21:53:15 +0800
Message-ID: <20261228135323.3014430-8-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228135323.3014430-1-tom.leiming@gmail.com>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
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

From: Ming Lei <ming.lei@redhat.com>

[ Upstream commit 3446583f81fc3b98dddaac15b37d9c4ff2b569af ]

Add a helper ublk_check_fetch_buf() to validate UBLK_IO_FETCH_REQ's addr.
This doesn't require access to the ublk_io, so it can be done before taking
the ublk_device mutex.

This way also fixes one missing return value of -EINVAL in case of early
failure from ublk_fetch().

[ Ming: adapted: 6.12.y has ublk_support_user_copy() instead of
  ublk_need_map_io(). ]

Fixes: b69b8edfb27d ("ublk: properly serialize all FETCH_REQs")
Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>
Signed-off-by: Ming Lei <ming.lei@redhat.com>
Link: https://lore.kernel.org/r/20250713143415.2857561-9-ming.lei@redhat.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 32 +++++++++++++++++++-------------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 584b03588fd6..8a37c405e9f6 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1885,6 +1885,22 @@ static inline void ublk_prep_cancel(struct io_uring_cmd *cmd,
 	smp_wmb();
 }
 
+static int ublk_check_fetch_buf(const struct ublk_queue *ubq, __u64 buf_addr)
+{
+	if (!ublk_support_user_copy(ubq)) {
+		/*
+		 * FETCH_RQ has to provide IO buffer if NEED GET
+		 * DATA is not enabled
+		 */
+		if (!buf_addr && !ublk_need_get_data(ubq))
+			return -EINVAL;
+	} else if (buf_addr) {
+		/* User copy requires addr to be unset */
+		return -EINVAL;
+	}
+	return 0;
+}
+
 static int ublk_fetch(struct io_uring_cmd *cmd, struct ublk_queue *ubq,
 		      struct ublk_io *io, unsigned int tag, __u64 buf_addr,
 		      unsigned int issue_flags)
@@ -1912,19 +1928,6 @@ static int ublk_fetch(struct io_uring_cmd *cmd, struct ublk_queue *ubq,
 
 	WARN_ON_ONCE(io->flags & UBLK_IO_FLAG_OWNED_BY_SRV);
 
-	if (!ublk_support_user_copy(ubq)) {
-		/*
-		 * FETCH_RQ has to provide IO buffer if NEED GET
-		 * DATA is not enabled
-		 */
-		if (!buf_addr && !ublk_need_get_data(ubq))
-			goto out;
-	} else if (buf_addr) {
-		/* User copy requires addr to be unset */
-		ret = -EINVAL;
-		goto out;
-	}
-
 	ublk_prep_cancel(cmd, issue_flags, ubq, tag);
 	ublk_fill_io_cmd(io, cmd, buf_addr);
 	ublk_mark_io_ready(ub, ubq);
@@ -1985,6 +1988,9 @@ static int __ublk_ch_uring_cmd(struct io_uring_cmd *cmd,
 	ret = -EINVAL;
 	switch (_IOC_NR(cmd_op)) {
 	case UBLK_IO_FETCH_REQ:
+		ret = ublk_check_fetch_buf(ubq, ub_cmd->addr);
+		if (ret)
+			goto out;
 		ret = ublk_fetch(cmd, ubq, io, tag, ub_cmd->addr, issue_flags);
 		if (ret)
 			goto out;
-- 
2.56.1

