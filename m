Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886771;
	b=TcPuc9cetQKrZ02uSTtRezHegjn5nMtxOT6djFVC5CTkNbA9lftnWx4d4kKNOqHPjp/p
	 WEo0uSqVKtkSkRfrOTEaTuBY5NR/gYQRHxfgOLbVE0I4OeFoAV3aACSaei+mOTfNoz5CT
	 K0qWipAe9eJtKSy+VIFTfytSDVJINezbC+baB+1GdXMrbRo/8vsOlQZf+ZXunr++7Wi1k
	 wp4yenrznACvNoWvv88S/imYIoUcNYVc+LAPadcVDkW7YbkXAV1hMEO3Z/xHVFox5W6RJ
	 JZ5KDCQmR/ihpNRK5AF0qPmk/o584tBRwudWbXaNhowtxuuWI/3Igy/Mr8rQ7LrgPxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zQlYS4jYWlEJYvBZMulWZ/caFRPGziW7zt6B8hCEaXA=;
	b=aFJqorSplLXK/wWfO6FC9mFQJi2Zr2Bf5P2S9Y0wqnP4Y5pcBkA1DjwTcJdLKVDolg5H
	 MVNvXsYgKLMZ20exSLUF+1RJM+OSmy7geLh9e1iYp1ipxgpEDQIC97lWIAGbwUzAzOUmy
	 9uK01L+39mV3NJ9Tox8Ym/OhXNnQQV6jwAXyLmn9lje60yXBTPz1CgF3Mw9ej/dohgX8F
	 xN1PBr3zJCX91EPqVkWYI6FEYLrUFjeSOVgI8+/2WD9ucERfLj7ZNvQs6I2EY+2dDLlWd
	 SzOyZ5qBMj8Apv3pU234F/aaZ3o/LM3XNpQc61Ape2fClEziVZyxDpi0pB2Jom/ypFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSjoTgdp;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DA0606A685
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 10:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6DA0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSjoTgdp
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f1579078b9so5734702f8f.1
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 02:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798886769; x=1799491569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zQlYS4jYWlEJYvBZMulWZ/caFRPGziW7zt6B8hCEaXA=;
        b=CSjoTgdpYMVw0x/jjxvGuCD7RaLFFFCzzFB9zpPfUclxrQQrqxxgsDo/yJxOhQ8xjD
         EuNvH6QXuvJms3/+VYZ/oEm9oCx8eurbWQqVXgJl0q37ViM27ey8QZjwjUmFMCP7mvUu
         +ZpojhpTf8Qu5rO/KCcznBiOaabobSsQq+CMhs0a929AdI4giI/bstQV4NlJndKKSYZY
         B3S7JWXUOcvidRYaxiFHH72t0XaZptx3Qz3gBvjSxOVF0h5W9Z6/5U0xi4ATntA4E2mN
         NRyHy8j97vbkOCddNt3yfucrl720Pv5tUBLO8f2TfB6YALGT0jB0Ekr961Rv+vEwrZwQ
         j8ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798886769; x=1799491569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zQlYS4jYWlEJYvBZMulWZ/caFRPGziW7zt6B8hCEaXA=;
        b=pWaf8CLmaFRvjrzd1Uizs8OcCT6OSv2x4yXNiH8dbWUxdT+SDrWwlG6gNzrHufQ4Jo
         gL1G17KGzDQJVv0DBrqPDOxSWhMOdc/X4sDEBOyvrCuwzlXilB8jCvlZbJuAl5+gnJTy
         fPeVxzQkYh6i1iQHisEwWyrQqZsc3Hbb7jKF8SzHyq7vF78Lt73m06+JqhpGq9x9FE7s
         VxodF4q8c7JsZYwVdjRYFEgaEeX/uaRka3rVta88wX5ASbMz4wwgf08lYc19jAZFMi0i
         Uzv3Vj4dFxsemKA/CemX4+dF7R7ijll/bokxPD7TXJ33zoxUVvI/e2rJHAvXkqVl3cYu
         d0rw==
X-Forwarded-Encrypted: i=1; AL+hErFZ/9vE33pIVRV4+rcyEu0bjGanVUwvf112Mgp4CaEol6SvqhQEYCZH9Cs+m8t1INXD+D0ipDI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRMkkuVg2VN0wSXwZmP36gAcM+aqi5K+d0cwN+S9UUcgngcnGp
	A89qFskXce49kUAck0DbRa9s34RlK4hjEjy+CESJr7Hlp1H7X8kjVdxUYcMEeA==
X-Gm-Gg: AZFdTZehkrnZqBXxwjnoNPvziSy9ZHHSp88X4ZXMUC5Oaztg24Xy4OhOC5blsG8rNAP
	oBjs7J2PW/BetvhRDd7DDvlHM3+egHLyipqWOFf6eVBweMdTtIrcW3ZzDLC7NfU/YC2hHserYyj
	uFLWecXTpCkzuADinLX+RSD9Gfpd84kla0gGoWOCWDqlFwHtOTKG7nt5/w8HjVBMC+BDqvF1R1M
	2LgldyO0vuaAHVKL4XqwZL+7mLuTPvWxYXWKG3w7U4f9sAteEAJIcO9dXMrHpsSpfBjUAaCKL6V
	phVIXJthJlPNK6SotqM6G6GXfOOOR82EB1y5tXdSi3aS4h1QwFh5QqikAYxiqvrCFXzJG9bbKcu
	09hQPfrzPs+gxk2nosqfmrw/e+YGgfYvEfBtdFximW0Vd72/ft3AsemI4MkiXl3tPwJC5rEpkBh
	X2aGg1x3oCLOGn4K0xPiFcgn/2r5mdWWRHkphuSX0K6913lmKKtzSzMnM19VxZlofPUqQnPMd1B
	V6/QTEk/By88SPRBttssfemGRc8b8p32UEqrQdKEp0DIzSSsP/OXvU6yCWnUx0iE8v+bNxdrZ0F
	1O1H7xUsOmNv0/QOr0ONVXbAhLCXtzxWr2HX5DFVILRueplCkBGKbiFpupX40v1qn+Fc2Jzuv+L
	lxVTwp5Y8gpmOlqGe4kQ3zxryDrGAahriFYU=
X-Received: by 2002:a05:6000:18a3:b0:4f2:88f1:d1bd with SMTP id ffacd0b85a97d-4f288f1d47cmr2810022f8f.37.1798886768676;
        Sat, 02 Jan 2027 02:46:08 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm63917276f8f.45.2027.01.02.02.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:46:08 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	vdonnefort@google.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing: Take a snapshot reference per function in func:snapshot
Date: Sat,  2 Jan 2027 10:46:05 +0000
Message-ID: <20270102104605.68741-1-devnexen@gmail.com>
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

The snapshot command takes one reference per write to set_ftrace_filter,
but a write can add or remove several functions. The count can then
underflow and warn, or leak and make mapping trace_pipe_raw fail with
-EBUSY.

Take one reference per function instead.

Fixes: 180e4e390978 ("tracing: Add snapshot refcount")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
References can still leak if ->init() fails partway on a counted probe.
Sasha Levin's pending "ftrace: Free only the new functions when ->init()
of a probe fails" fixes that.
---
 kernel/trace/trace_snapshot.c | 55 ++++++++++++++++++++++++++---------
 1 file changed, 41 insertions(+), 14 deletions(-)

diff --git a/kernel/trace/trace_snapshot.c b/kernel/trace/trace_snapshot.c
index 1d1edebf6f3f..dea4b5a29f5d 100644
--- a/kernel/trace/trace_snapshot.c
+++ b/kernel/trace/trace_snapshot.c
@@ -897,11 +897,36 @@ ftrace_snapshot_print(struct seq_file *m, unsigned long ip,
 	return 0;
 }
 
+/*
+ * Each traced function holds its own snapshot reference. The caller of
+ * register_ftrace_function_probe() has the snapshot armed, so it is already
+ * allocated and the buffer can not be mapped.
+ */
 static int
 ftrace_snapshot_init(struct ftrace_probe_ops *ops, struct trace_array *tr,
 		     unsigned long ip, void *init_data, void **data)
+{
+	spin_lock(&tr->snapshot_trigger_lock);
+	tr->snapshot++;
+	spin_unlock(&tr->snapshot_trigger_lock);
+
+	return 0;
+}
+
+static void
+ftrace_snapshot_free(struct ftrace_probe_ops *ops, struct trace_array *tr,
+		     unsigned long ip, void *data)
+{
+	if (ip)
+		tracing_disarm_snapshot(tr);
+}
+
+static int
+ftrace_count_snapshot_init(struct ftrace_probe_ops *ops, struct trace_array *tr,
+			   unsigned long ip, void *init_data, void **data)
 {
 	struct ftrace_func_mapper *mapper = *data;
+	int ret;
 
 	if (!mapper) {
 		mapper = allocate_ftrace_func_mapper();
@@ -910,12 +935,16 @@ ftrace_snapshot_init(struct ftrace_probe_ops *ops, struct trace_array *tr,
 		*data = mapper;
 	}
 
-	return ftrace_func_mapper_add_ip(mapper, ip, init_data);
+	ret = ftrace_func_mapper_add_ip(mapper, ip, init_data);
+	if (ret)
+		return ret;
+
+	return ftrace_snapshot_init(ops, tr, ip, init_data, data);
 }
 
 static void
-ftrace_snapshot_free(struct ftrace_probe_ops *ops, struct trace_array *tr,
-		     unsigned long ip, void *data)
+ftrace_count_snapshot_free(struct ftrace_probe_ops *ops, struct trace_array *tr,
+			   unsigned long ip, void *data)
 {
 	struct ftrace_func_mapper *mapper = data;
 
@@ -927,18 +956,21 @@ ftrace_snapshot_free(struct ftrace_probe_ops *ops, struct trace_array *tr,
 	}
 
 	ftrace_func_mapper_remove_ip(mapper, ip);
+	ftrace_snapshot_free(ops, tr, ip, data);
 }
 
 static struct ftrace_probe_ops snapshot_probe_ops = {
 	.func			= ftrace_snapshot,
 	.print			= ftrace_snapshot_print,
+	.init			= ftrace_snapshot_init,
+	.free			= ftrace_snapshot_free,
 };
 
 static struct ftrace_probe_ops snapshot_count_probe_ops = {
 	.func			= ftrace_count_snapshot,
 	.print			= ftrace_snapshot_print,
-	.init			= ftrace_snapshot_init,
-	.free			= ftrace_snapshot_free,
+	.init			= ftrace_count_snapshot_init,
+	.free			= ftrace_count_snapshot_free,
 };
 
 static int
@@ -959,13 +991,8 @@ ftrace_trace_snapshot_callback(struct trace_array *tr, struct ftrace_hash *hash,
 
 	ops = param ? &snapshot_count_probe_ops :  &snapshot_probe_ops;
 
-	if (glob[0] == '!') {
-		ret = unregister_ftrace_function_probe_func(glob+1, tr, ops);
-		if (!ret)
-			tracing_disarm_snapshot(tr);
-
-		return ret;
-	}
+	if (glob[0] == '!')
+		return unregister_ftrace_function_probe_func(glob+1, tr, ops);
 
 	if (!param)
 		goto out_reg;
@@ -989,8 +1016,8 @@ ftrace_trace_snapshot_callback(struct trace_array *tr, struct ftrace_hash *hash,
 		return ret;
 
 	ret = register_ftrace_function_probe(glob, tr, ops, count);
-	if (ret < 0)
-		tracing_disarm_snapshot(tr);
+	/* The functions that were added hold their own references */
+	tracing_disarm_snapshot(tr);
 
 	return ret < 0 ? ret : 0;
 }
-- 
2.55.0

