Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221597;
	b=1YcF4QxPQUxCdOuHKnl+A0ui/JcPv5fqtKKvLw/jaTnB6FE/j8Pivq6HTd/WX87WxUL4
	 eNfwII1WEKkbOsAiCtp75uOvsKgk6dHM9XQSKHLSdiEMEEbEsTr9Ddoolf3Z8qlWAowwp
	 qK3lQPfz/DxHHTcZWuy2WEAKKzIesaGYWSjrTg/RMFz7MONmKozaFRMxclm3nFhuJiRS5
	 LsGi5snwBKxSrmZfRok2DMQj8ASMuQLTUCwWvlpJtufxQgHKGrQsKEDvHUEGZxZWer4Y7
	 zAYz2PjcP6EH4nClF4dUNoYMmgcDTlN73VvT/JQGxYXK72+SddM6PSRGKcqhABaGWNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221597;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vZ0I97ShLHF8rBmZx+qotGyxFyjUA+YN0K98UqWA6fQ=;
	b=W2crvQPY5Ex3SOqlUBsx9ZaTVokHAJ7uwCFkmEDYis2tuSR1BHcDTzwoc5pHwyVrk0tY
	 J49mqt8fAxiENydaNaAqyc5STgdPoLXxEkECb1izVlIIYiLrgAPDUSyI8+qlo3niMU9Au
	 WHSgpnkrZolLuUshPrwJpXC8pXcJazBU94bsMtGcg7sV3mJfaoD6B/Fw2ZOEWbg40EUMl
	 a7nFRjDPHrUN4sxG8u031XATl/O2QniprFUXhXrwNyFF8/ZUP2He48ozGsCoyeIeQwiHQ
	 Wpid/4bAe5ORZFek/etP5hMPyXmbiijMB3p55GXvJsoNLL/G7g6YN6Xbo6OU42OLNMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NCq3AbLb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FCE606A325
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NCq3AbLb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D57081F00924;
	Wed,  2 Dec 2026 14:26:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796221597;
	bh=vZ0I97ShLHF8rBmZx+qotGyxFyjUA+YN0K98UqWA6fQ=;
	h=Subject:To:Cc:From:Date;
	b=NCq3AbLb72uyx+bDckU48WuyjY/PjO+RC+3tBsn8qT3LjAyux5YLIIUR8XSDA2l/u
	 RTspDjbEt9/j9UpCQr9Gx6FgUNQsrmAKhOcIL1ByYCpTDwdsCDB/BgbHnOsZ5uxsxr
	 On2xVmbCsa2v+PE3iKbbQd+v2r52VUp3PJmGYVr8=
Subject: FAILED: patch "[PATCH] tracing/filters: Treat zero-length dynamic strings as empty" failed to apply to 6.1-stable tree
To: kylebot@openai.com,mhiramat@kernel.org,rostedt@goodmis.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 14:57:29 +0100
Message-ID: <2026120228-pronto-undoing-3e29@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 97adb02064c6e3f378523b35563848cedbc23ec7
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120228-pronto-undoing-3e29@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 97adb02064c6e3f378523b35563848cedbc23ec7 Mon Sep 17 00:00:00 2001
From: Kyle Zeng <kylebot@openai.com>
Date: Tue, 6 Oct 2026 15:56:42 -0700
Subject: [PATCH] tracing/filters: Treat zero-length dynamic strings as empty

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

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index cd0da148414d..62444db0f78b 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -891,6 +891,25 @@ static int filter_pred_pchar_user(struct filter_pred *pred, void *event)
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
@@ -907,13 +926,8 @@ static int filter_pred_strloc(struct filter_pred *pred, void *event)
 	int str_loc = str_item & 0xffff;
 	int str_len = str_item >> 16;
 	char *addr = (char *)(event + str_loc);
-	int cmp, match;
 
-	cmp = pred->regex->match(addr, pred->regex, str_len);
-
-	match = cmp ^ pred->not;
-
-	return match;
+	return filter_dyn_string(pred, addr, str_len);
 }
 
 /*
@@ -930,13 +944,8 @@ static int filter_pred_strrelloc(struct filter_pred *pred, void *event)
 	int str_loc = str_item & 0xffff;
 	int str_len = str_item >> 16;
 	char *addr = (char *)(&item[1]) + str_loc;
-	int cmp, match;
 
-	cmp = pred->regex->match(addr, pred->regex, str_len);
-
-	match = cmp ^ pred->not;
-
-	return match;
+	return filter_dyn_string(pred, addr, str_len);
 }
 
 /* Filter predicate for CPUs. */
@@ -1037,7 +1046,8 @@ static int filter_pred_within(struct filter_pred *pred, void *event)
  *
  * @str: the string to be searched
  * @r:   the regex structure containing the pattern string
- * @len: the length of the string to be searched (including '\0')
+ * @len: the length of the string to be searched (including '\0'), or zero
+ *       for a NUL-terminated string of unknown length
  *
  * Note:
  * - @str might not be NULL-terminated if it's of type DYN_STRING
@@ -1046,7 +1056,7 @@ static int filter_pred_within(struct filter_pred *pred, void *event)
 
 static int regex_match_full(char *str, struct regex *r, int len)
 {
-	/* len of zero means str is dynamic and ends with '\0' */
+	/* Zero is reserved for a NUL-terminated string of unknown length. */
 	if (!len)
 		return strcmp(str, r->pattern) == 0;
 

