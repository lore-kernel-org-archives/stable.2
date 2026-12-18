Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628626;
	b=BebWOASzolnSw1ZkGc0JZje2AHFdmN8+ENfw9JrgGxJ8nPWg94cNmY0C2QFKEZ9ZxUo1
	 cq0gbBrosjI7VuKANJGIXHTxM8HJ5l+VstwHpbcn/WhVXnHvltyGhD1t28tsNAL0H8gy+
	 W/ssrkccK4Oyttqi72H2v9jKZ9t4L++Tw2Hbxz3aqT8FmPsn4tkhjw7YJm+FF+CEuigiQ
	 1/ZlGwwJwyn2+wNwlpEesHn8OYrv9U/ZZ242QpF6AUt0tt6qtmRp1Yxgq5KMIyRa4qiQ3
	 H7QY8qyPS3kLuwXsqzQR3HDk/iBNm8dGMJU+eEYenIpTQjHkvHoXNPNIoQknfq5UxbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Up0B2de5AR6Qt4O+kS+KxGoT56OLc+lqbe0Z+LYxOG0=;
	b=suijImTK/RtU5Ihqx1TCza9R+kx0exdGaqL7rNCrHoneshAtqlioP7z+PJj+N+0BzQP4
	 sl8L7Sd6ls9+0puNJZDFN+bPuH0OMzbtA2aOtGqye6pqZI+f0/A9SMr/BC320o4faYnD6
	 x+s9x0A1ZbUOZxi4DHOCJcGLACii2qxEcQQOAJMSEiBF4nxo6KLZvYPDUguEBVn4Bb4/3
	 5k9r4jakBjq1Pc8fHGIdTgJrmmMp8qDiVigz4jLu8LUGgSciI0SEhMN8WjAytYhz+oHie
	 rSz6QfaLLGZqAxusWmp0AYJLsvQJCeGak289EcDnDjddGxEgeGnXTJancPRltA0Ot4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RSCY+41F;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90ED0606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 21:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90ED0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RSCY+41F
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so672567f8f.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 13:17:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797628625; x=1798233425; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Up0B2de5AR6Qt4O+kS+KxGoT56OLc+lqbe0Z+LYxOG0=;
        b=RSCY+41F4iBM9JFYe7ng4omEoJy6wGzCb73HvL+uufpwbFCxURNHC9HPbC1D9u/gZ4
         Q6ZTrBExeDQIg/7moHTiaAozhI7JH7wU08uVmpfLGVnzvugr3FXloGSFNMvYQg+cmzOT
         wkCHRu1z4CcEIR1FBOJVXdKSFKjhpuls0DWbG+adsIhvaDPI29G9GKQ7bGmYT2mf7XUY
         z6sg2q6rQB6D0UR4yA0LvxDgy62xhrj0m5/3MAStJRnk0fB3yOx1J0/mDrk/5Z8vHjQl
         J4q+91imZwM6xGyZ5si9v5Ld35tb6TD/SS9mj0xd1KE3zEQhTs8uRP0kRAJnFYkP3l1r
         9jlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628625; x=1798233425;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Up0B2de5AR6Qt4O+kS+KxGoT56OLc+lqbe0Z+LYxOG0=;
        b=zKU5C+etOVP6dCAIEBT04XTVas+TTZHnCufrg9Wmsjm7Nfj/uhdTqrNVXlLrP83HfK
         Jo7Qu4dXjSEVHQv8awKT2BeIhiZTveKTRUu1bRMWxlYmpjsXKFFTGCbqCR4Nf/yjamTr
         quQZ7QntFsuoHGE8A/Gt98Z3aACvtFKJqGuYkOx1nC5ZoRdFb/+00rGphliiiWOpcJcY
         Lh3Jrs2LzrB2Ny/MLe+vq0YTSlwl3UvzGxdB4jGhuXtvTdxBxqMdAxke0ClVQPO38+23
         uehWWN7G6shEjUDn4POrBh+96dYVI3r1ti9e0iafeNyXfYLkafjFaLIGxs4xqIzLVe6h
         4YpA==
X-Forwarded-Encrypted: i=1; AL+hErElCPmPDXr8JsxbbTqGWGwyhSAK4E2UQzByoUR054Z44i5+1FmCQOB4oZ4wwJb6c4rKBzcO0O4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwdBgn5teWTDW55nLfYLUQFXNqK+3c++ucMT5GcebvzifWRfQ5
	O+zH/V/1LU/iL8PjCjDg8DLP/sED+l3hY6I0+bx0ASZCM6tdNuwDYbgiNSS51Q==
X-Gm-Gg: AZFdTZdSew2jcPrZJPWSMm/bAPoaEEdps4/yZNAscy2gDQxO0th/u/FBLMiTDrN58vo
	T4RXg9vBngmEImWMhKvhwabf0JS6JhtpP7IklRNK63n1PtIuI0Lhf/OrQz+kOVpTUwtdc2h7kel
	b73Lu/ohGABfHIO54vKU9EwFl35T/W84K3OQv1/NC0sW5U6juRgjYxjkhxdgAPMNfoiTDbiVbWK
	x1gQNYXC0NDqteGEKTVho4tp3V/o6KvmHX2T83YxKLbC6IQgaNK+edmDSb7I6cFo9Pwk4PFQMAK
	3TtRzx7wzCsIatmwvoCYaWwmiMuynf1DD6wAQ7HVSWv0kBszTjr7Ssx83tydtsc9kacaU4Z7j7G
	kJ3/NGLFLIDhWE+k2cMcHL3mQKW/M0CnFf979DQWN0moJl4rmXIgIkeiL8Xo/0SutyUiLhrh1Tc
	+PvwHdgiqeGqYXXIUd6rkRDaw2hcOA+V/1DvUWOuZkT05W/WYD75MPbnwOZsFQfwnGCwxKoOe5L
	7J03CQo/GrRyD6M2Zl4N4oiTjD4ALOeWCY3uSXgvrMgrSGbA+OcrHvMTlL0DClLGSBZ6uGj9RUn
	IH0bVYiOjRqBeWWqv5rS6LuDbG3ulkfbpVSFkYMg3T7UFdgvZsWfjmaairpb+uub+EkYJFnSbTE
	ksRr7ouxDNhAU1vctIy/1kkXjth1WSOyEnYQ=
X-Received: by 2002:a05:6000:2410:b0:4ec:e9fe:712f with SMTP id ffacd0b85a97d-4ee50cdcfccmr1995255f8f.11.1797628624651;
        Fri, 18 Dec 2026 13:17:04 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm20742401f8f.20.2026.12.18.13.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:17:04 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] tracing: kdb: Do not truncate trace_flags in ftrace_dump_buf()
Date: Fri, 18 Dec 2026 21:17:01 +0000
Message-ID: <20261218211701.130275-1-devnexen@gmail.com>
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

Make the local a u64.

Fixes: bbec8e28cac5 ("tracing: Allow tracer to add more than 32 options")
Cc: stable@vger.kernel.org # 6.19+
Signed-off-by: David Carlier <devnexen@gmail.com>
---

Notes:
    v2: only change the type of old_userobj, keep the save and restore as
        they were (Steven).
    v1: https://lore.kernel.org/linux-trace-kernel/20261218054058.11514-1-devnexen@gmail.com/

 kernel/trace/trace_kdb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace_kdb.c b/kernel/trace/trace_kdb.c
index b30795f34079..0a872da9bbbf 100644
--- a/kernel/trace/trace_kdb.c
+++ b/kernel/trace/trace_kdb.c
@@ -23,7 +23,7 @@ static struct ring_buffer_iter *buffer_iter[CONFIG_NR_CPUS];
 static void ftrace_dump_buf(int skip_entries, long cpu_file)
 {
 	struct trace_array *tr;
-	unsigned int old_userobj;
+	u64 old_userobj;
 	int cnt = 0, cpu;
 
 	tr = iter.tr;
-- 
2.55.0

