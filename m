Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385556;
	b=Xs3SBrA/vEir85uMRh7w6xInwcWA7G/VvyJ2z1s/a99LXxIBtGr7DnAO2GApoVCcxnk9
	 eEyAFCiOhXdarZV/hliu3dGv7AVW+lavXgo/PXNEwKoj2WeJOBitaGrvqTBPVaGz1dd+v
	 Akaix1uFiH+J5e6yZC5PcMg/sdVqpuEKGZbTGSaFLHqYhx603ysyLAIlvw4vKPvmKYg7K
	 k2LPlMENx0P2pjzAwfyp+vG/VSn6sDgrkJ8YnQkVzGktbDBU09JVz9ZJpcxXfnSS/HHRs
	 q5teJXUeB3hgv2+/7G8P9FzjgBKxUaktSmwEPkCXCQqWnls962i6Dy0eDhmfUvwEYog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385556;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=c5tNhDUh5u8tkZEGvlKp9ZYG5P/xbebkZE36K9y0oZ8=;
	b=eTib4KMiRkBUM+K9XtNyBrwSNkQkj+Z/+2Mum3NshHuvi7fdKGd+enbgkErWIJAnE+0M
	 Q8UuKjjEIqVWKcX34SY7Xyql7XsWTmtbStqscmQH3cJCkWqG1u+JuIMUSy7z6A4ADpy1H
	 DRrpyXtiXN0TGCtX7Afn1E0i+QYNK+2Wh2FABHduC8yzz/j19X4LoTJzwnXnrQQKWJM68
	 Dsg7sylgfZUYxqjULBclqgCJBN1XtZ2aqA+B6YUDJWMg1sBC6xLmV9P4yy2Nt7mpxZCbt
	 xDv9nSWi9E5haZpu0GcdOidi7oYMuVFDD+9aVE7qOOwTJaTXI8XDf4y+PMVZd0OSX7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANHfiIxJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49526606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 11:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANHfiIxJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F9991F00A02;
	Fri,  4 Dec 2026 11:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385555;
	bh=c5tNhDUh5u8tkZEGvlKp9ZYG5P/xbebkZE36K9y0oZ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ANHfiIxJsiwmcpHrIpCkm9Rpnn6/OQdV5VoteHC28LngRk6hk0O3WdhlHVLRbdu5b
	 MGWexTbjuiLkEksWISnTBa9qqpJr6Uv9ZREmpuYcmH28Z5sobAl16KKkmJHspXHF73
	 kWU2nndn6mUiU7aFcRlksAcyboxhVwqov1hy7OkulqNToiYzM86Yu54WyNdMfsgM0h
	 n93XF7MpE9TFgEIvgBIph1Pp5nuGSckk5wWzaVFMczmsBCey4XJ2tlmsxYClkz8Hn3
	 wjkX4UO0bWWb14s+kUwk4+7KZJJCwOl+Z3Vjlzf2Np1VEPIYdwPAvBx35d9kSl2yiy
	 qSxxBCjp7KDQQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Kyle Zeng <kylebot@openai.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] tracing/filters: Treat zero-length dynamic strings as empty
Date: Fri,  4 Dec 2026 06:59:11 -0500
Message-ID: <20261204115848.2891346-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204115848.2891346-1-sashal@kernel.org>
References: <2026120228-pronto-undoing-3e29@gregkh>
 <20261204115848.2891346-1-sashal@kernel.org>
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

From: Kyle Zeng <kylebot@openai.com>

[ Upstream commit 97adb02064c6e3f378523b35563848cedbc23ec7 ]

The regex callbacks use a length of zero for NUL-terminated strings of
unknown size, such as the trailing buffer in a trace_marker record.
However, filter_pred_strloc() and filter_pred_strrelloc() pass the length
from a data locator directly to those callbacks. A zero-length locator
has no data and need not point at a NUL byte.

In particular, syscall entry events can contain an empty captured array
or a failed user-string copy. Matching such a field with an equality,
prefix, or substring filter can read beyond the record. The per-CPU perf
trace buffer is reused, so an unprivileged counting syscall event can
disclose bytes left by a previous kernel tracepoint even when raw
sampling is denied and exclude_kernel prevents counting that tracepoint.

Handle both locator formats through a common helper. For a zero-length
field, pass an empty string and its actual size to the regex callback.
This gives all matching modes the empty-string semantics without reading
the locator's target. Keep nonzero fields and the legacy trace_marker
unknown-length convention unchanged.

Fixes: 10f20e9f9da9 ("tracing: Have zero size length in filter logic be full string")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261006225642.58778-1-kylebot@openai.com
Assisted-by: Codex:gpt-6-astra
Signed-off-by: Kyle Zeng <kylebot@openai.com>
Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_events_filter.c | 38 +++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 14 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 194116bf0c1ed..4ff941f309210 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -806,6 +806,25 @@ static int filter_pred_pchar_user(struct filter_pred *pred, void *event)
 	return filter_pchar(pred, str);
 }
 
+static __always_inline int filter_dyn_string(struct filter_pred *pred,
+					     char *str, int len)
+{
+	int cmp;
+
+	/*
+	 * The regex callbacks use zero for an unknown-length, NUL-terminated
+	 * string. A zero-length data_loc or rel_loc field has no bytes at all.
+	 * Match an empty string instead of reading past the end of the field.
+	 */
+	if (!len) {
+		str = "";
+		len = 1;
+	}
+
+	cmp = pred->regex->match(str, pred->regex, len);
+	return cmp ^ pred->not;
+}
+
 /*
  * Filter predicate for dynamic sized arrays of characters.
  * These are implemented through a list of strings at the end
@@ -822,13 +841,8 @@ static int filter_pred_strloc(struct filter_pred *pred, void *event)
 	int str_loc = str_item & 0xffff;
 	int str_len = str_item >> 16;
 	char *addr = (char *)(event + str_loc);
-	int cmp, match;
-
-	cmp = pred->regex->match(addr, pred->regex, str_len);
 
-	match = cmp ^ pred->not;
-
-	return match;
+	return filter_dyn_string(pred, addr, str_len);
 }
 
 /*
@@ -845,13 +859,8 @@ static int filter_pred_strrelloc(struct filter_pred *pred, void *event)
 	int str_loc = str_item & 0xffff;
 	int str_len = str_item >> 16;
 	char *addr = (char *)(&item[1]) + str_loc;
-	int cmp, match;
-
-	cmp = pred->regex->match(addr, pred->regex, str_len);
 
-	match = cmp ^ pred->not;
-
-	return match;
+	return filter_dyn_string(pred, addr, str_len);
 }
 
 /* Filter predicate for CPUs. */
@@ -895,7 +904,8 @@ static int filter_pred_comm(struct filter_pred *pred, void *event)
  *
  * @str: the string to be searched
  * @r:   the regex structure containing the pattern string
- * @len: the length of the string to be searched (including '\0')
+ * @len: the length of the string to be searched (including '\0'), or zero
+ *       for a NUL-terminated string of unknown length
  *
  * Note:
  * - @str might not be NULL-terminated if it's of type DYN_STRING
@@ -904,7 +914,7 @@ static int filter_pred_comm(struct filter_pred *pred, void *event)
 
 static int regex_match_full(char *str, struct regex *r, int len)
 {
-	/* len of zero means str is dynamic and ends with '\0' */
+	/* Zero is reserved for a NUL-terminated string of unknown length. */
 	if (!len)
 		return strcmp(str, r->pattern) == 0;
 
-- 
2.53.0

