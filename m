Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961425;
	b=To6nAAttX0DqNGWXxkhs+8W+dt253EuOg1sRWlUf98Q3c1OdUhLiayRx50QpnZyUPHPy
	 FNi/HwZmrJViOLQ93WqKZZ03EwK2rWekOTDsdvO84nSPU/Z1F4VPzoCI1xmP/d5OsVjSC
	 y/3oqPJutSO5B9yOs+49ajQtE4bf4/q4iELhsG6XAdWXk6mISrJQkRa9jqNEHZlISOrZm
	 hVSb2WXfvw7fvJYQRPOikNge+2qYkmPkODH7wHfGOiUxO+XgCKt1hVIPWZKJa30PdMWmJ
	 F6Z/mm0ACfqJG248cLssT0KHjZR/JTcfdhFS2duli51fK7Men5miks+oMGWGskV/qqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xGpdwmdI97CdYwNk+ySDjzsx37BxR3svxLp7Cj3A7WE=;
	b=laKcbmAxcPG34JqQqWAPIHaIjiNz6Y0YvmqJSIBG9s9ElXBBA24z7QM2xSV+G7Lm9ycu
	 /OCe8OA5adyAB+t3pQFJQML9ObEmlx+kO4h0zdKBP/7Au8nS/fXaKo6U7c/D9DOS8TEd5
	 aDUD1gNGwmSNW1S9XTHuApUdt7mHXo3bpMMv6l1QNZ1e9xyY+BUboXtYUA7+Qhr91ecRx
	 RigFKSsbbIAB+aNj6TdMpFbROi8NXajtCgkzQVC4AS0XYtVpUfCVZqh5Iu59tfQd8BU6D
	 GI5cbHBbgLgoGwTbo+kEOsRpf0wC/AxIVR8z01Vn11jMggXkDiG0iJ3Y7qw7NRsCW0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WZbVlKat;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52215606A339
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 03:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52215606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WZbVlKat
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so357052a12.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796961424; x=1797566224; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xGpdwmdI97CdYwNk+ySDjzsx37BxR3svxLp7Cj3A7WE=;
        b=WZbVlKatirjaI8VN+CpeXZ4RNjY556vN4M8nx72lBnJzFJg6WyRj3O7eET7NmMr623
         8AjQ99tVO2XHzUdee5PMPtj4sezUSRUhcxxEIy9dm+NrTLLcE5lsVyLWYHg+bcYq3lxM
         rJQ4wlZLBLGC1wjRJX7U3jDiocvI7OXmpe2bFND6zp5AhLsYBq9Yno+uE+QiaYGqs/29
         OVa1Mkz730DH+PuZ9ZOdkSp946OWb7li6imIZ31goq9TtHanjrxMzsJQYAvaSLvKg1ch
         WhIOxWbTU3rNAeANaYONr+PiOlTuUvY+rFjKhPW3aOAKwTHkLnPJRNnznwXduWznTj6V
         42Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961424; x=1797566224;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xGpdwmdI97CdYwNk+ySDjzsx37BxR3svxLp7Cj3A7WE=;
        b=BfX7/TxKUka/MEH8aXx6fep9kjo/GBzFKrUlBGFHnSLgHyl7OrG4TUKgEZbfDiA2xY
         CkM5rucKjwiy6fVkXUskeE9qkaWOEzORBryLM44t5k7i8zoIoLBVPk83epBXTx5tWlQN
         8IFDHuRlSgmoW9qchGGVfPiX8UdQvy3zUxuv7K1JrZbdgNgfRZ0CoE98i59JRdHUCI/9
         PqncL2DL5pBVIKyhV+7v37kTcPweed9+aYJkio26UjoCiuRWYDBMFfSJhYNmHHxcKulZ
         7MNvuQS/+QCciyPMJOVyLfBb0N1WdYblVwN0OyiLVhBZH6Modj1U9vMpygYCFb+q3Cgo
         PkQQ==
X-Forwarded-Encrypted: i=1; AL+hErFsbCRZgwx1+l+a303VNB9f8tMD3xcVLjPak4nW+l+2zq0vB1CSGFpgzG/EP3ySV588IQwFjNk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9t9VbFtYYkdybaMovj++x7g+PAHufRj73OpHSe8Vq6GvBuPRhM
	/YdHfrvu/Qectn96sU51lymaiPBVKeUpEOl2q2sX08uy71IUkLaPJBsMcIljXSmk5WXvUIZf6VJ
	jlP7uoxK5rX7hI0cSKg==
X-Received: from pgby16-n1.prod.google.com ([2002:a05:6a02:6510:10b0:cd8:c6c2:d403])
 (user=tsehanlin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6300:2189:b0:3f9:a7b4:d09a with SMTP id adf61e73a8af0-41f33dbff52mr1358009637.58.1796961424500;
 Thu, 10 Dec 2026 19:57:04 -0800 (PST)
Date: Fri, 11 Dec 2026 03:56:32 +0000
In-Reply-To: <20261211035632.2181390-1-tsehanlin@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211035632.2181390-1-tsehanlin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211035632.2181390-4-tsehanlin@google.com>
Subject: [PATCH 3/3] perf/core: Prevent rb->wakeup from drifting behind head
From: Hans Lin <tsehanlin@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Hans Lin <tsehanlin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When rb->watermark is smaller than individual perf records (for example,
wakeup_watermark = 1 or a small watermark combined with large user stack
samples), advancing rb->wakeup by only rb->watermark per sample leaves
rb->wakeup falling permanently behind head.

With the signed comparison introduced in the previous patch,
(long)(head - wakeup) on 32-bit kernels eventually crosses LONG_MAX
after ~2 GiB of drift and becomes negative, suppressing watermark
wakeups for the next 2 GiB of output. Even on 64-bit kernels, an
oversized record (> 2 * rb->watermark) leaves head - wakeup far above
rb->watermark, causing multiple subsequent small records to trigger
spurious wakeups until rb->wakeup catches up.

After computing next = (unsigned long)wakeup + rb->watermark, clamp next
up to head - rb->watermark if (long)(head - next) still exceeds
rb->watermark. This preserves the normal wakeup cadence and overshoot
accounting whenever records are no larger than rb->watermark, while
keeping head - rb->wakeup bounded by rb->watermark without integer
division in the NMI path.

Analysis and this changelog were prepared with assistance from an AI
coding assistant (Google Gemini).

Fixes: adb8e118f288 ("perf: Fix wakeup storm for RO mmap()s")
Cc: stable@vger.kernel.org
Signed-off-by: Hans Lin <tsehanlin@google.com>
---
 kernel/events/ring_buffer.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
index c89b98fb9909..81752f0c1ff5 100644
--- a/kernel/events/ring_buffer.c
+++ b/kernel/events/ring_buffer.c
@@ -237,9 +237,13 @@ __perf_output_begin(struct perf_output_handle *handle,
 	 */
 
 	wakeup = local_read(&rb->wakeup);
-	if (unlikely((long)(head - wakeup) > rb->watermark))
-		local_cmpxchg(&rb->wakeup, wakeup,
-			      (unsigned long)wakeup + rb->watermark);
+	if (unlikely((long)(head - wakeup) > rb->watermark)) {
+		unsigned long next = (unsigned long)wakeup + rb->watermark;
+
+		if (unlikely((long)(head - next) > rb->watermark))
+			next = head - rb->watermark;
+		local_cmpxchg(&rb->wakeup, wakeup, next);
+	}
 
 	page_shift = PAGE_SHIFT + page_order(rb);
 
-- 
2.56.1.987.g2ec0ab4260-goog

