Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572464;
	b=zkT6s4yIhOrfPG7baW5sB6ziHnvyYHGbVD8N7U1o5prAGVhGOz9zGWQQ9EQx1YBEX8eK
	 RVFlfQdUhfgQ7prnRG411N5YBLOWVb6EuLLQltalz1bbDHLagzvXejvvqlxZeJyb8G1b/
	 bAZU82aTXBFexLgLa3vVeTWuLm0Qe4Sl5vmAyLssY4iorBZ4Z5xSxx4YQmc6irCNqprEP
	 xAKxjqn8SCyh7QMpm8BBWuAsuUc1jqYAsNbtN+u1chbOcQGEfikqDMvIi+INdYO27iDMY
	 qkP6e8hm4djWRv74ZeoSaVN5FmYsLzpyOHqaXw0Da7Q3BC3DbmaVuG2F1jgzwyW8zYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cIfiF4peGvq86sPO9AKA/izlIyGGZa5CDBYtADeWy9I=;
	b=bFi0eq5pYgwQLFVsdMGIjzrck/rtyIG6njFDluK45iViDOBkv2T7ioj7GQXJSMQ5UXI+
	 +8TRwIYkvrtJQpX8/H3evju/wtZIjo9KJGwmjr/I8uinzN6qYV19HHzna6u9JYDa9v1SF
	 Y14/2zXkOBNSCtVECnH/ImpGnMfJOtzYgnlJYk/XLj3Q9bgUv8HDzVNUfcEtFuTYxYpO4
	 fEPHE5fTpKrYoI/g6YVzDcX9Djb2xv5wjbhcNKstzL7GCGmt2/JiosLi4sFIx4CHfamk4
	 QZ4SWtcnGoQrst9TSf4VIN4AN8mAxzY+ejkZJpVeUTTkgoVdmWFxAannXUEZ4nNkCcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6mqhAoZ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB9D606A32C
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 05:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB9D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6mqhAoZ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so11099825e9.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797572462; x=1798177262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cIfiF4peGvq86sPO9AKA/izlIyGGZa5CDBYtADeWy9I=;
        b=n6mqhAoZvSQw1esnWsVjNcpHspN2CpIX+/DH53KKm9g9TF0H/fhSd6XEKti8xxw0J3
         VoYrflOIfTXvDgbmYhLOvvMJzs/n0mwxroC02kFiDo9X+AiBASHVP06xKICh1+XlUh29
         Yi0xAmZ19EEEknpHmy68Lo1WTND4uZ5NHetWYtsvSHRLgnCFd2lnj9XC/xhU0/kN7G8+
         isa3qyVdRWr4gdB9E8TOkErbIqA5iCSuDxc1knpjKW3tXfnMISrWymi190pvkSwLDNYt
         7yR/4vduK9Oz57TWQMpBb2tsznCQ7Zt7aROdsTFmwraUC1al3wU4bu2caIWwpWNNy1Lp
         ThnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572462; x=1798177262;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cIfiF4peGvq86sPO9AKA/izlIyGGZa5CDBYtADeWy9I=;
        b=BlpoGh375zEjFb8DSz5rGntTNd4lnnDtrLgPuX5Ze+ieCXVHCtlz5TMyGT6UFMIF+v
         sjZfjG0u4RedQaHk7zcyZeqGOpR+WHWh9NL2h6aXBo33DvLZmWdky4sj5/RBgnk8YuDp
         fYRBxk53qa6DxsSanOibe1IOEq6x/9FigHPhbNEKuBT9f79Duu/hqMFgej/6J2d1CGNo
         R/+PJ9Pyh8b+481U2ZtllMJxAK3sUDLhLFL8LwdfZ0m4UWAsT6SkKWENBPQx75vBQ/tX
         v3narxzyiZawwwzbohRSiLyQcXc3T5+0GTApPSsJKvGc54+VMIgTiylf+Dn4oSrJuIho
         6wzg==
X-Forwarded-Encrypted: i=1; AL+hErHBB6BSVWWVMOtvwlC4tGusQ3YMtN40VrP3WH0s+rTvg5hYw1StKLjJh6DcjASUYU/rvcVtSBE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLfC8LcwnNobNJVZa7PhJkVQ819AJAwYrZBhUTSA1nF2+Zyjrx
	AzpvrDG9uGiFmJ5SoeTpfVrCqY3MDq24LuRLQ/a371AXMWX2+2jvh3bF
X-Gm-Gg: AZFdTZdi+Q1MFYP7GMGooJI1Yo4slAd3LJTNoFpxc35WHvI3z9UBueCzPRfdjw/g+kA
	b3ChmLR+6RUsFChw+vGLbJN1ttfz6nCat9MrYYVEr1jsnNMXA/fsER/5rP4wPAj1Mt/wk+mkFfC
	cXrJOAnjXihDga0LXbe+Bk8gMTJh+otnG31u7pkbO/QYz8Q9Cc9KX0QTzx1y9Q5AGvXyVb4NJFY
	CWfOltk6ERMTzIIkCWZuOw/MGIeA5fq3uEyycOXd9i6Yz0yEM/J3mOqBpHTVG6vHiBqQGk8k2z5
	QDfrFf7HRkyvtatPxPQlDvxIxoiIl5w/F6L4mfTfKPOy089gCi2ca7Ts31MQAHFh4ow8o/W+6c2
	rRnmaMD8x3/G1GB1DMR7Nw0hhJQTuLb2JRnF9fuz548qqdjHtaMLRGRg75yXMY8He6Pgza/JdqN
	kNDvF0SE/VIAiISicOH8s9+ldaoAIKV2gfX7mYGLzC/oERng7rzVZhHgmNgCsi31XjngGL4dYHx
	7fu7ks+xIGwlPzhh2roODhvRgMsrWMLz2lSUlCMopFT+aFdO8Qff0cJanl5Zp3F+6cFKm2LOM3t
	ahI/P7DdVU9eZXImNTTv7w/wCj44pDxqWucm3JvO8e++BQjAJ4Wn2ktMEzFH0cK1wDYIzW8ANYl
	TRE6ColsGho6FtsQOFFCaZjIic0lNmgYo5qDM0gBA3LsN+HMvwd4e/qgM
X-Received: by 2002:a05:600c:3e19:b0:4bc:2553:87af with SMTP id 5b1f17b1804b1-4bd9e0f7d1dmr60629845e9.33.1797572461590;
        Thu, 17 Dec 2026 21:41:01 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm264898845e9.13.2026.12.17.21.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:41:01 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing: kdb: Do not truncate trace_flags in ftrace_dump_buf()
Date: Fri, 18 Dec 2026 05:40:58 +0000
Message-ID: <20261218054058.11514-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

ftrace_dump_buf() saves tr->trace_flags in an unsigned int and writes
it back after the dump, clearing every option above bit 31 now that
trace_flags is 64 bits wide.

Save and restore only SYM_USEROBJ, as ftrace_dump_one() does.

Fixes: bbec8e28cac5 ("tracing: Allow tracer to add more than 32 options")
Cc: stable@vger.kernel.org # 6.19+
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 kernel/trace/trace_kdb.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_kdb.c b/kernel/trace/trace_kdb.c
index b30795f34079..0795e6da7c81 100644
--- a/kernel/trace/trace_kdb.c
+++ b/kernel/trace/trace_kdb.c
@@ -23,12 +23,12 @@ static struct ring_buffer_iter *buffer_iter[CONFIG_NR_CPUS];
 static void ftrace_dump_buf(int skip_entries, long cpu_file)
 {
 	struct trace_array *tr;
-	unsigned int old_userobj;
+	u64 old_userobj;
 	int cnt = 0, cpu;
 
 	tr = iter.tr;
 
-	old_userobj = tr->trace_flags;
+	old_userobj = tr->trace_flags & TRACE_ITER(SYM_USEROBJ);
 
 	/* don't look at user memory in panic mode */
 	tr->trace_flags &= ~TRACE_ITER(SYM_USEROBJ);
@@ -77,7 +77,7 @@ static void ftrace_dump_buf(int skip_entries, long cpu_file)
 		kdb_printf("---------------------------------\n");
 
 out:
-	tr->trace_flags = old_userobj;
+	tr->trace_flags |= old_userobj;
 
 	for_each_tracing_cpu(cpu) {
 		if (iter.buffer_iter[cpu]) {
-- 
2.55.0

