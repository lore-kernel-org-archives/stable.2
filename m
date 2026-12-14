Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270585;
	b=nv45wtFxG/ENoQ8WqZmiavWV4mSPR5KQkUStbx3ymub+J89ezh6rJZC9gymnyyqZRs5h
	 xBjQnF1AwblXeNwSV9Nb1S1AnqHPUDswimhtuWYPLFhNHFq9Hy8JDHXZiY7mEqAi/lI+O
	 e1MuyPFQ75d3e3+vlDZjhZpwER7xzQHsbkn/bz7lrRabiFriimJezFk8tNhyFGNNIX2s3
	 /VCHwNrxA4m6WOg27I/FTru4/lx2Acay2877e1E2GgaO87abH1kbc+uCBtgNgspsqKAbc
	 AwC3tk9xGV/iZW9BbUtJGN6HE993LqYnQ6RsGH6B57JRxS9OEZKMBwCEEv6XL/8FK0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=g/HwEqTjR+sD5AFW4h8McxTBoUqqMldRtrxKwRKg/go=;
	b=WKpTJT5SR4GYWgZrqU/NZQqEXpVX5T02bk4Y8+COK3uMWyUSOex0hDjmligyP3FomCrJ
	 dUEhz7cgQZhAVlnzrbO9wWzMkg6MCx+ayFmh1VTYdbpC35nTP8ukigEnGhfrcjcNz2XTH
	 Lx4jt5n8XgFdn6K8HktfT2k5g0FLVJMwOrcsBZB58FIwPLog+hOD4VhQCKobmZ1F3Ai0v
	 RlYCfLs5exXCScphGNCGsNzUgoIN7/8978xF2Rcna7i2mORujRr+l6vAcUk90grdP1/7e
	 TrjW4NnadaWcVNCNtihBQ19XZYmFyUD+i4dRmpbI8q0E3tL4cqX29WUY2XfvEUnPoBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BQlru9qU;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860EA606A321
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 17:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 860EA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BQlru9qU
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso4221204a12.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 09:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270584; x=1797875384; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g/HwEqTjR+sD5AFW4h8McxTBoUqqMldRtrxKwRKg/go=;
        b=BQlru9qUdzjyTYOWULybKK+1+u4e5slSNuqdmNCilPFgOZDS6iznhdVQW8OR/db2ST
         VZeGCQECPOqCMBBn5EeuPlbfkndVcqNEjNlUZ0AVNpk24e3XDj+u87RjHlqDLAkTTNCQ
         AdXyI6IeqVLxWt/WiMWtULxxLwMBEZPEf5/Yq1HWILBy2E2p5LuJvoTwN/jL1Ga6vUMQ
         GtmkpmcDVm0o4Lq52fuVVx9wDTaWZmbbw4rCz7m/m0TbEzxR3EG/jdf3yXqnHnDKnRKY
         JkZn7d4W1hq3P7GMlNlbULUeRvP/X7xnfhzOdq8d6JtJfgOKhKx4of/fr+z3d5z/uDsW
         Sm9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270584; x=1797875384;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g/HwEqTjR+sD5AFW4h8McxTBoUqqMldRtrxKwRKg/go=;
        b=KOC9L/t25gGdJLQuolm/iXKfhhf2K0Pr94l3h6WtDvnDx3XIqlWe3/YTbWM5Vk1Pwo
         u2OlPm/FuN1NmA1FWLHN4nVvc5rmr3DGUd9qxbNwUQ/GDQ3ZrsjpD948bgmFqfwRbfvR
         a1hKiZBtI8nptEaNHsLQgu0wrsMBFvllezdZWTS7McCKi0qFfpMWPDsE5RSTN1yxz2Gk
         cLgPISNZOxpr+f+l0+9tT0TkhiRTY+UavA+fZtKctJgrSj84JxKMSo9u9sgV+PqgaI9M
         mid0kf17DZWxF+XggMgXlar7d0oQmOc5MRn4kCK3KVsOxJLl3sy+coIIw4OuqFLma/Vd
         K4Pg==
X-Forwarded-Encrypted: i=1; AL+hErFDdOPadUB4dLodQQgAm8Y3cyiKdJ23uT5kIBLMmXOWKXFwEdo0MJttFQp6O5JFEpPQ7lL6IRY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WQw3M0mMhSuEquQU1/pVP5mqKry3nYgL8SZ1NUm/GYldTcnbb
	UGDaitFx61sJe3v1R4luyN9R0gWfh1qWJCfRytnqspT9HgPxgH4TFjLv
X-Gm-Gg: AZFdTZehDgbGikqWtHJCcFcWtxS1sC/8Vk6O+cFDTsOAlQMLqElViGOK53jgbe6+mgY
	yA+pcHVr1p9SrHtXB1ArDIBuaA0PguhRAOTInOcNAViOlA5xlUcuslGW+kVS/Sb3FzHKmlOHeim
	LSe/3a1oAuinitt15jTROyLsYorHmP17WhjgCUJqgHsWbq2BO8O2zZlX35gGUsDBQGQWusZAO1S
	30cICcbwaVwoTU2C+GMS6nFIAgttQynqCXCiO/+vsFT0JuJkUvYOKRhQTMkrttlvYkzEqjSn6uf
	ZmpdYL+vAi5cvTOQr4EHT81eBrAIxkYcJQljqGorSKoCnWEMhuJ93PxKbTJBsQM1H6X6ORqD/6H
	vAAJJGb9h4xTCWw66uYV+90NaMJYMmr18T2ZdQE8eYiOQ0464tIAwE1V0TAQGPCdX9FBvuJdZN0
	WmAqx4YBcSQfIdYi6WtumS+cieJAOpko+Pt3lslhwkQspstImayK0IBgOdS4YfaSnyX+aTExD+y
	CYCH/4NhBqXSqzp1AmcA/HnhfIwO5ud4EFQUpaDfwkDM1iH80jog91TydpswmktJEEJ0TqhaL+M
	1gziDhftgSNtD+g6YjuDlGi7lIH56RgnJQRF
X-Received: by 2002:a17:907:d25:b0:c55:9198:a0ea with SMTP id a640c23a62f3a-c55edb1a8a2mr498133566b.12.1797270583831;
        Mon, 14 Dec 2026 09:49:43 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:e611:a93c:861:3d92])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c56017a3e86sm208184666b.31.2026.12.14.09.49.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:49:43 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Mon, 14 Dec 2026 18:49:29 +0100
Subject: [PATCH 4/4] bcache: keep the congestion times in 64 bits
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-bcache-fixes-v1-4-03ff58036674@gmail.com>
References: <20261214-bcache-fixes-v1-0-03ff58036674@gmail.com>
In-Reply-To: <20261214-bcache-fixes-v1-0-03ff58036674@gmail.com>
To: Coly Li <colyli@fygo.io>, Kent Overstreet <kent.overstreet@linux.dev>
Cc: Jens Axboe <axboe@kernel.dk>, Michael Lyle <mlyle@lyle.org>, 
 linux-bcache@vger.kernel.org, stable@vger.kernel.org, 
 Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797270577; l=3427;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=m9aNG0dH0UoX04Eu1YFEPN+MXvr/ADlvQUOaaz/5tw4=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QDb1789ONkbeUd9yMLyCCzqPJWiqNTHwoJJ7CrNqCE9ib2BOLlxNixE9m3RzDaZhYYNW0cVYPH2
 kJM+NLYQDQgA=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

local_clock_us() returns local_clock() >> 10 as an unsigned int. It
wraps every 2^42 ns, about 73 minutes.

congested_last_us and the bbio submit_time_us keep this 32-bit value.
One wrap after a slow I/O, bch_get_congested() sees that I/O as
recent and reports congestion:

  t = 0          slow I/O, congested_last_us = 0
  t = 73.3 min   idle, no slow I/O
  t + 0.2 s      age = 0.2 s, not 73 min -> congested

Keep the times as u64. Compute the age as s64 and clamp it to
INT_MAX.

A congested_last_us up to 1023 us after "now" (the clock is behind
on this CPU) now gives an age of 0. Before, it wrapped to a large age.

In bch_bbio_count_io_errors() the I/O time is s64. A negative time is
never slow.

struct bbio stays 152 bytes, because the u64 uses a 4-byte hole.
struct cache_set grows by 8 bytes.

Fixes: cafe56359144 ("bcache: A block layer cache")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 drivers/md/bcache/bcache.h  | 4 ++--
 drivers/md/bcache/io.c      | 8 ++++----
 drivers/md/bcache/request.c | 3 ++-
 drivers/md/bcache/util.h    | 2 +-
 4 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/md/bcache/bcache.h b/drivers/md/bcache/bcache.h
index ec9ff9715081..c5f6c12d8ec1 100644
--- a/drivers/md/bcache/bcache.h
+++ b/drivers/md/bcache/bcache.h
@@ -702,7 +702,7 @@ struct cache_set {
 	struct journal		journal;
 
 #define CONGESTED_MAX		1024
-	unsigned int		congested_last_us;
+	u64			congested_last_us;
 	atomic_t		congested;
 
 	/* The rest of this all shows up in sysfs */
@@ -743,7 +743,7 @@ struct cache_set {
 };
 
 struct bbio {
-	unsigned int		submit_time_us;
+	u64			submit_time_us;
 	union {
 		struct bkey	key;
 		uint64_t	_pad[3];
diff --git a/drivers/md/bcache/io.c b/drivers/md/bcache/io.c
index 01b61488759e..314d91defe32 100644
--- a/drivers/md/bcache/io.c
+++ b/drivers/md/bcache/io.c
@@ -145,12 +145,12 @@ void bch_bbio_count_io_errors(struct cache_set *c, struct bio *bio,
 		: c->congested_read_threshold_us;
 
 	if (threshold) {
-		unsigned int t = local_clock_us();
-		int us = t - b->submit_time_us;
+		u64 t = local_clock_us();
+		s64 us = t - b->submit_time_us;
 		int congested = atomic_read(&c->congested);
 
-		if (us > 0 && (unsigned int)us > threshold) {
-			int ms = us / 1024;
+		if (us > threshold) {
+			int ms = div_s64(us, 1024);
 
 			c->congested_last_us = t;
 
diff --git a/drivers/md/bcache/request.c b/drivers/md/bcache/request.c
index 3fa3b13a410f..7150a5ba15f9 100644
--- a/drivers/md/bcache/request.c
+++ b/drivers/md/bcache/request.c
@@ -329,7 +329,8 @@ unsigned int bch_get_congested(const struct cache_set *c)
 	    !c->congested_write_threshold_us)
 		return 0;
 
-	i = (local_clock_us() - c->congested_last_us) / 1024;
+	i = min_t(s64, div_s64(local_clock_us() - c->congested_last_us, 1024),
+		  INT_MAX);
 	if (i < 0)
 		return 0;
 
diff --git a/drivers/md/bcache/util.h b/drivers/md/bcache/util.h
index a0fcb7b91427..f7fbb1770db0 100644
--- a/drivers/md/bcache/util.h
+++ b/drivers/md/bcache/util.h
@@ -358,7 +358,7 @@ struct time_stats {
 
 void bch_time_stats_update(struct time_stats *stats, uint64_t time);
 
-static inline unsigned int local_clock_us(void)
+static inline u64 local_clock_us(void)
 {
 	return local_clock() >> 10;
 }

-- 
2.53.0

