Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162356;
	b=sbVxWmMDjIenqPTJEvIfedRK1dyACbRo0YTJkix+H31XCz2rJFDnxUqKyW7AiITnDJhA
	 dq05f1/v9TJ7jg7/flofkNBRz3l9Pz8C1L+fuMGzD0MqqQGi7KOjCrUVhyZ2q0CkeQUtB
	 EL7wZC0PXnTWkJZyHOE1ZcqxWfyJHOShC9qnN9n8EZNyQsgUGtUbuCPvJYsZcLba/yNmQ
	 IF2xxyli7JUbsSvVfkgbpKewbUejP+o6YxphFUcwQlH6PrLZiiQFrm6KmQu7i2NSxs3lM
	 4Owlnz61GCpb+S705EX4C+siZ7H4LxpllXFV5ZhAggQiMXzLUVl4yMgBnnPKZ+cl3GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UgG7ZNMbpXSOm1GvuLnwYbhuhCMrmQdHzU4aIP4fBFw=;
	b=4Sm2kX3K7k7DrrPaQWcOn4M1vS3aXK3KlREqhTuN4erHz2sSh3IVTArREZe0JqoLbi0g
	 Wwqwj21lkZkubpz5yo8QvAZkp6Is/HWmhrFtqv/89pYgTR7N+fKPQxxA4iRxKj49Rwvul
	 oTpLThRYrZ6Hi0SZRuqwg+OVq6x3J5vUnKdqiYRWSjmDMduG2uiIPFCawzYSDIHHHmJSJ
	 ozRhXPpacGyHavlcQ420hJcYu/C/MACnHKjTWdW36KR46N/7e4Uhihp/a4SMdkVIIEhnN
	 lvXtFoBHI15pqHvZOMHOx3WSMmmI83I1eJNmuM4mROmc23Gofvpn0D/0O9vEizO8lEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqhxQLcE;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B14606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 21:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2B14606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqhxQLcE
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so9467126f8f.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 13:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796162354; x=1796767154; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UgG7ZNMbpXSOm1GvuLnwYbhuhCMrmQdHzU4aIP4fBFw=;
        b=uqhxQLcE2CG4jYpGPnT9PUaaG16MC3opH6u0h0ENov6VPOTQimLJUx2tx7JrY7Sx/q
         BDmu37EkBEheVMeC012scUSQEGGhcpxaCabWnQWJnBO+qoCuastHIMLF0UYOu1qCWBOF
         5Cqx5oszLZM4UWOMRol8qbLzaVhaPHXBDid1A7e7QUT8HHedsLY3RamfNUr8adbKY43L
         bd6g8T3QNCpvFJuHQmwTzbeJiLoOp1EDBt71cS1eVySCm8Ks0yr0aKJ7+QEzGL3Vxcjo
         OGAMKmfhwQ7qpjBVwy6q9GTs1Ska3FCAHaPWzXDUznvCiJkudiZ0KQGJdXObsdqB5nxD
         oaDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162354; x=1796767154;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UgG7ZNMbpXSOm1GvuLnwYbhuhCMrmQdHzU4aIP4fBFw=;
        b=NpI3W0T3PRF9yhPxgf2Xdb+rc8hdaz+DV+r835Eb4Yii+873N5EzdDtbs8O3xYhBXj
         o7dfAXZ02FaucNyuLqMxe0qTeDRmnsxX8PSORDwktKtJjjabn7zoYWmGUrRjD/Q6xn4A
         kWkwWNLOzq/f86+rPsgiJtwq6Drc/NzaT+TcDv1i2mtuLLEGaXkbIM8ccuE75Dkmhj+w
         4fgxJu4wbM6lsdeitW7+FHSWAdVLVJnboSqtXcvYj5CCV/pze5ACIn97eaDm3yhwHkjy
         CL4d5wcbULIURBEqqTUKtiT5SjCBpsAPDW9QZvS2EMq+nm2hBTNw+C7JxG2UimEAYlc1
         6FpQ==
X-Forwarded-Encrypted: i=1; AL+hErF6kRhNq85ny/GvWvv0RzeJqtSKLpmgUWEi9b8Ttdyk08WqqGg73Xf2RnoFbRlorBPYcHofHCE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ecki6g8fiALiL1N0FaP2LW6bxI7oQ/dCc8dNcw2YCR7F3MyNZ
	3ZcW8nDNikKZ2Uc/yios6fwDX7IBSrN4o1V50XOCnaCpK9ZhrWQTVKGd
X-Gm-Gg: AZFdTZcia48l5seLGY4q6Joxj4M+9OeLs6luDOJt+30VIHMycKEv3iCX08fy0JJ9jD+
	wJgpzpwQWqBwnmzAjtgzJLw7xiNw6eYfZqsa4E7iMEJRFBAGWxeLSyLQVoe2nDDsuDZRKLXvVV8
	WsQI+33l7c/qbyK14uXd5jWuUxhpA/gUCEFCouFN4b0rdpGiVEX6PUvuKcqM6CkhvrV414H1CQh
	dDgiruk+2hfbbnRQpn9TFq4t+ZQgM39txgEY2eaQ4jkx88gSWO6XoEb3zKv91NGq9KqjMaedbS7
	VDswPpXcfWYWb0IM9uHO++ZxmxRGbugnOE6dNYDBkjztzEKr9sQsjbNgPHrN4moTiQOG6JAJ+tp
	0jXX33U40nNOdRaoiDMjSE0U7Y9ypXJF1kEug8UdgJiRk9i57GyjT/Y2Qkwt4xUL+9qPvLgMY1E
	v9fxK9Yk0o+sQy6V7QaY4/mtNpq2p/9bjEszI3RqsQUt5kpKIigERmUKNFMlDzY/ygszbOPS51e
	E+PtIK9Rm68vR/Tktvu7tFSkW/6ZSfwKlqa1AFqMYDxu3x6Ep5xXdXJlN+0Bat6m/OThGcv6nya
	NUCTHb3NGj6oR0u9BqQm9Z1Vdzx8M9607wVhaP5VmElWhF1A1ASHFMJuplE5hzJkOp8E90xAjOW
	5S56Y5oPZTb4ybw==
X-Received: by 2002:a05:600c:3b1a:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bb8881d4damr815613855e9.28.1796162353799;
        Tue, 01 Dec 2026 13:59:13 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbbaeb1e4csm322053645e9.13.2026.12.01.13.59.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:59:13 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] tracing: Fix trace_event_file leak on read-only instances
Date: Tue,  1 Dec 2026 21:59:12 +0000
Message-ID: <20261201215912.723997-1-devnexen@gmail.com>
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

event_create_dir() takes a reference on the trace_event_file that is
dropped by the release callback of the "enable" eventfs entry. A
read-only (backup) instance only registers the first
NR_RO_EVENT_ENTRIES entries, so release_ei() never reaches that
callback and every trace_event_file of the instance is leaked when it
is removed.

Move the release callback to the "format" entry, which all instances
have.

Fixes: 2c79da099aac ("tracing: Make the backup instance non-reusable")
Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: David Carlier <devnexen@gmail.com>
---
Changes in v2:
- Keep the comment naming the file whose release drops the reference (Steven)
- v1: https://lore.kernel.org/linux-trace-kernel/20261126214544.1202386-1-devnexen@gmail.com/

 kernel/trace/trace_events.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 7f89160aeff3..e36232218fd5 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -3276,7 +3276,7 @@ static int event_callback(const char *name, umode_t *mode, void **data,
 	return 0;
 }
 
-/* The file is incremented on creation and freeing the enable file decrements it */
+/* The file is incremented on creation and freeing the format file decrements it */
 static void event_release(const char *name, void *data)
 {
 	struct trace_event_file *file = data;
@@ -3298,6 +3298,7 @@ event_create_dir(struct eventfs_inode *parent, struct trace_event_file *file)
 		{
 			.name		= "format",
 			.callback	= event_callback,
+			.release	= event_release,
 		},
 #ifdef CONFIG_PERF_EVENTS
 		{
@@ -3317,7 +3318,6 @@ event_create_dir(struct eventfs_inode *parent, struct trace_event_file *file)
 		{
 			.name		= "enable",
 			.callback	= event_callback,
-			.release	= event_release,
 		},
 		{
 			.name		= "filter",
@@ -3380,7 +3380,7 @@ event_create_dir(struct eventfs_inode *parent, struct trace_event_file *file)
 
 	file->ei = ei;
 
-	/* Gets decremented on freeing of the "enable" file */
+	/* Gets decremented on freeing of the "format" file */
 	event_file_get(file);
 
 	return 0;
-- 
2.55.0

