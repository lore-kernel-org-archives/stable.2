Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264708;
	b=QuCMwlK5i0s19mqMOgkJVXtJpZfwlrlFyw1eliiBweG91TiF531vpVOfcbvb3TohFY4Q
	 UxBWvc/KVTDv3MmYjmpKIaov505rfH09KpgJyq1CBUlngGhlidcVV+RcoG02MyzXNrYiP
	 uj5XOTnYQlAtcaW7nvztqQ3grlAGNQUmfVNfg291K/oxJ4uBiwUwPXpjTnq2SuVIHJsOG
	 1WymcLtpssb3wTJ+lYmn9lUMwUlUMMwQdrLvN4SDUmwEqejJKnnd1ZDO7JFQcHdwkdkXn
	 aRqjsF2iPDC9pq12gtAyth5QHmyTjmjaBd5TMorT5mziMkE7WC7OR3SnbpQSqSSVV7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2jfQo75z/Hdiihl3gwI5Tuvv2ubnUkEZ5djs7Oez+tU=;
	b=P+RZ45qRqLkjcIu9NmypQQSqeIP0khde+4DGOTur23wMDUaeDmnEZzanu+OO0T6hXE6J
	 Uei0NZD8Z4oveeokLb6giSjdaS8GnLgiPzUd+yn4MAuQb01w0M6Cfd18xjeNVn+FDtg7W
	 YnnQa8kOVcIEtLqoDZVoBTuxmxUY5Mf2NDhNPK7lvxe/fEKHQzggGndmmTVBZIckOH0rJ
	 3pqtde5YGTQbdkeS4PgTFqfSBc/pAqByCxKoxEoUCkS1aXgs8M9lm1WhsRiXAuekkNmOz
	 Pqo/SbLFOZ1ajdxtdSzKvse6rlzbmc1Ul6/xfbGXmg9HEQfrKm7nHgLodqRln7K+1qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGdyVxce;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C33606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 16:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3C33606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGdyVxce
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-9908c849564so897314241.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 08:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264707; x=1797869507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2jfQo75z/Hdiihl3gwI5Tuvv2ubnUkEZ5djs7Oez+tU=;
        b=iGdyVxceL1s0Jk06bVrKG/NWd5lzaUI9iuU0o5Tolx20O9ZNv3g+GeptvdiKNSO798
         03NsI1n2wgaKrjbQjUtyqM/2S4oX+2GZI2+mb2+OST5Jmr7UzFaBYSHz6vDae08h9YIk
         ggF7SPUnd02HRFCOYnY2fOToQoM+DrmPWK4S/dsRH5ScGhoKWOl11pdIhpaZH4GMAbE5
         fR+N0daLRdSLOibioo8TprvAnHhBUDfiqK8YSnNdK3CCxkGV3OhaHhUhvEeuOuhzvVoB
         32x4ZcgFHMCq8W4FMGF2UZ4jsxq6L9j+R8WKSQFTwxmf0WXg4KmMCE6jrb1mOMOq3gqm
         2TKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264707; x=1797869507;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2jfQo75z/Hdiihl3gwI5Tuvv2ubnUkEZ5djs7Oez+tU=;
        b=E42XJN3/8N8gMVO6YytPVF8pL6FJPhQqk8eYc8NEQBQPXg/hqC1hEkIfMDz26PKFZz
         rL/OS3XA2h7P8JEN/pSNNn/xtwkihZUJBrDjXRmnJSXn2ocEYSASrzKiW5o8grFCNszB
         Vy8+CVIo9Si/zSLijJFtYOGpAWofd8CIoYNX8bvdndpeAM99Qa93HLX7U4q27QYY3BmI
         KeoSPLRj0LG5dV4GUKpiimRWTtFpYRZAE0uVOEvZQJ/KJu+/lCezC2ey3fygXYS3UACA
         iFJBZRrYqo1GCcOEbtlWqn/eYIwZKNrpWICMW/IY8RQQn8jN1/zJv7LsmkSGKJrrqUbI
         hYYQ==
X-Forwarded-Encrypted: i=1; AL+hErGi3V7liTXIhGS36f3HQ/Ds3qC+sHNAb8xpOSMjtawdX5LlFAll8Q3oTTjRQ30x1o1sec+y2z0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEu8p1YxZCfkHIU/damtY2xS7MJYD5gk2/HXziT7KggVZaTmFWa
	eo5rsHNnd56o10EZ7aniGzlIlykzhA87kk5TcFgNiiIS9ysp0KTf2zEw
X-Gm-Gg: AZFdTZe3D1D6iHdRkLVaBbPvAriWXPi3XUPiZRHTYz5jnHdMyZgQn/a5JQfhfQvYniL
	BOrh6k8/XVdNdJ5nZTxNXc8ddRA+Pj2Ob9ntLt6lqaz3gRN3k2g26HTEA81JST7AUC4Q3yFs6AB
	K6H5jKux9Id451Dpw3Y+bbHpFnsLHOTIBKy/GC/Hidwhjv8okgrDGk0RlBotoBuZkn/WCBswSMA
	LFr59zK1iZmCn3eMTq2lNA/0w85PUGPqek0ExbtgaBYFhq39yUu8oRPyko+5vNZlwP6wC8Ow++S
	gcgwynubajpCPyk0ZBIAjDV1c8lt3zRUtRUfKF4m48eP+5yjhjDUH6JRVV/GxJmwrj0b2gtGqcz
	HiLHSnVDfHyqIrlrKXH/tJjqP4C0LBdOfil/Wtcu5qJIPu3LiSXKdL546cuEQr0wDo7eZcKy0RJ
	R/PNzfeYBH5hReRLKZSOWQwo/nGwHJBCELcMRgLmBk/O86opvy/Lu7Uw+rXoJI+i65nU4mC2IrH
	hfDisN7RUkSXZLjhskLaYAw52snGls2cOTpfCTb2pIMiDF7lTWLSY6SJuO+Byj63msTY0ydkxyE
	0Z2EZwYH3aLM/S18kuGug3MjTtFfDW3XGes=
X-Received: by 2002:a05:6122:4d0b:b0:5f0:35c:60ff with SMTP id 71dfb90a1353d-5f17eacd39cmr3299662e0c.22.1797264706613;
        Mon, 14 Dec 2026 08:11:46 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id 6a1803df08f44-92407c60e08sm38464796d6.31.2026.12.14.08.11.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:11:46 -0800 (PST)
From: <petegeeg@gmail.com>
To: "Steven Rostedt" <rostedt@goodmis.org>,
 "Masami Hiramatsu" <mhiramat@kernel.org>
Cc: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,
 <linux-trace-kernel@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH] tracing: Compare field offset in compatible_field()
Date: Mon, 14 Dec 2026 10:48:11 -0500
Message-ID: <20261214154811.0b25605f2f163195@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Named histogram triggers shared across events whose identically named
fields sit at different record offsets silently record wrong values.
When a second event attaches to an existing named histogram,
hist_register_trigger() reuses named_data->private_data directly, so
the second event's records are read with the first event's
ftrace_event_field descriptors.  compatible_field() checks name, type,
size, and is_signed, but not field->offset, so sharing a named
histogram on pid across sched:sched_waking and sched:sched_stat_runtime
records comm bytes as pid.  Compare field->offset in compatible_field()
so mismatched cross-event named triggers are rejected with -EINVAL.

Fixes: 5463bfda327b ("tracing: Add support for named hist triggers")
Cc: stable@vger.kernel.org
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
Tested on v7.4-rc7 in arm64 QEMU with the ftracetest trigger suite and
offset checks. Applies before or after Kyuwon Cho's v6 series
<cover.1797148495.git.kyuwon.cho@skku.edu>, which extends these checks
to expression operands.
A minimal reproducer is available privately to maintainers on request.
 kernel/trace/trace_events_hist.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index 7f5ec9ff1..88d455a32 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -6473,6 +6473,8 @@ static bool compatible_field(struct ftrace_event_field *field,
 		return false;
 	if (field->is_signed != test_field->is_signed)
 		return false;
+	if (field->offset != test_field->offset)
+		return false;
 
 	return true;
 }
-- 
2.53.0

