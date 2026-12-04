Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385977;
	b=H133K+VaI2G+RU3/ZwnFkmeSifaPtU8TcI1j/V70gU5RXdIDNz++TluXzoF4bjluWYFu
	 +XnKEEU6DmcxMZ0YLnh5mf8JmJAHy2QkecN8LyuqKv+5ffSJFv543Cq14XVa9hOq9N/i1
	 2Su7/rJXNU4Shesw+uE65BvrAdZqvP68HYA6uSPN2gVSxMHbVa0CrtabR7ufYfe2bxhnH
	 aB/U9TZGbcmO4rU3t4rMA62TN+bfSyAIWlLGCE1n/EtO1KE2XBCN/trTxLTBBwQvHFi5G
	 I+uu3Jxa++wdU0OHiIDYQ6/yE9HAuEnbyNUMbZKAfFVPL/+lkTCg8kwTfFc8TZlvadA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385977;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CIiBdl+6EC19tzW3BhC67n/kMrQ48xkEOLlOFXJZYsk=;
	b=BMqI1POsdONuVBj8kesxcqkrSzTfaZMn+oZfl+NNf9+wiF4fRtV2f2RdwK/Z6UZvPXrA
	 TNrN339NdkvDSft+1oEyau7+TAAFZ+aXwGdwqh4XVenthrGyKA9ycgZtHO88Q5A+8kN35
	 Cnydo5G/Qg9F7bSbXD9ccXnW0Uvq5ITiQIYVtIAPXzGbqbKThyzkV4xB4lmsZOlidSc5F
	 sxd4crr4wkz3o683ryH73kEEMawUNweEmA4WQahZpTHNwnY0pJq0mG9W9bM1mFLkXJ9E2
	 P/+Fq+LRcN26sETHW8Uqi7g7aX5ONevBD1nfuJQqCikjCl0O9ENd4NYvgnPF840jLpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VsyDHGRx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C3A606A332
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 12:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VsyDHGRx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9F8F1F00897;
	Fri,  4 Dec 2026 12:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385977;
	bh=CIiBdl+6EC19tzW3BhC67n/kMrQ48xkEOLlOFXJZYsk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VsyDHGRxGrwp5uZRnMzsNHzGWviq0I+aC9SQMefrBXnUiBmHEraEmB/ZBVEfPMxf6
	 ZSJuAPVUAvlomBwwAfjEZVFaRv3RSnhIiCANSpQy9AM3gzkU95qfVtSJP0LLPuv42i
	 2m3xjfloPlyRHTFc9YcYNlqxLXIV2AuRZiIoLNB/B23zFTGIft8RxD5IzTHk+OOZPc
	 j6Uzp6uW9rofkdua9PasXxnoJPsra2QMRe6PXOV4IEqvFqAXfQzNZK0479bTHPq8fp
	 /GNVGughCcZt340iKFWyjY7fQnRzQUV3h3mPbZY1NbOvOnJoSZ01fthLmxc2fUmY7v
	 KYChrAaouu9Yg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] tracing/filters: Fix MATCH_END_ONLY regex matching for fixed-size strings
Date: Fri,  4 Dec 2026 07:06:14 -0500
Message-ID: <20261204120330.2881738-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204120330.2881738-1-sashal@kernel.org>
References: <2026120211-rising-candy-cf98@gregkh>
 <20261204120330.2881738-1-sashal@kernel.org>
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

From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>

[ Upstream commit b82178ad9e282e20c3f3636bde5c52143ed5b933 ]

regex_match_end() calculates string length as "len - 1", assuming @len
is the string length including trailing '\0'. For dynamic strings
(filter_pred_strloc) and pointer strings (filter_pchar), this assumption
holds and allows O(1) constant-time suffix matching.

However, for fixed-size string fields (FILTER_STATIC_STRING) and "comm"
(FILTER_COMM), the callers pass the buffer capacity rather than the
actual string length (field->size for filter_pred_string, and
TASK_COMM_LEN for filter_pred_comm). Because these buffers hold
null-terminated strings (e.g. prev_comm in sched_switch holding "bash"
in a 16-byte buffer), regex_match_end() tests against the tail of the
buffer capacity (typically trailing '\0' padding at offset 13) rather
than the actual string end. Consequently, suffix matching like
comm ~ "*sh" or prev_comm ~ "*sh" fails for all strings shorter than
the buffer capacity.

Furthermore, for trace events like ftrace/print (trace_marker), the
"buf" field is defined with size 0, denoting an unbounded NUL-terminated
string. regex_match_end() and regex_match_end_str() return 0 when len
is 0, causing suffix matching to fail on ftrace/print events as well.

To fix this without penalizing dynamic and pointer strings with an
unnecessary scan on every event:
- Introduce regex_match_end_str() using strnlen(str, len) for fixed-size
  buffers (FILTER_COMM and FILTER_STATIC_STRING with field->size > 0).
- Introduce regex_match_end_dynstr() using strlen(str) for unbounded
  strings (FILTER_STATIC_STRING with field->size == 0).

Assign these match callbacks in parse_pred() when MATCH_END_ONLY is
requested.

Cc: stable@vger.kernel.org
Fixes: a3291c14ecf0 ("tracing/filters: Fix MATCH_END_ONLY filter matching")
Fixes: 10f20e9f9da9 ("tracing: Have zero size length in filter logic be full string")
Link: https://patch.msgid.link/179323785497.740114.7643531772387726730.stgit@devnote2
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_events_filter.c | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 194116bf0c1ed..22b2bbc80eb7c 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -940,6 +940,30 @@ static int regex_match_end(char *str, struct regex *r, int len)
 	return 0;
 }
 
+static int regex_match_end_str(char *str, struct regex *r, int len)
+{
+	int slen;
+
+	if (len < r->len)
+		return 0;
+
+	slen = strnlen(str, len);
+	if (slen >= r->len &&
+	    memcmp(str + slen - r->len, r->pattern, r->len) == 0)
+		return 1;
+	return 0;
+}
+
+static int regex_match_end_dynstr(char *str, struct regex *r, int len)
+{
+	int slen = strlen(str);
+
+	if (slen >= r->len &&
+	    memcmp(str + slen - r->len, r->pattern, r->len) == 0)
+		return 1;
+	return 0;
+}
+
 static int regex_match_glob(char *str, struct regex *r, int len)
 {
 	return glob_match_len(r->pattern, str, len) ? 1 : 0;
@@ -1540,10 +1564,18 @@ static int parse_pred(const char *str, void *data,
 
 		if (field->filter_type == FILTER_COMM) {
 			pred->fn_num = FILTER_PRED_FN_COMM;
+			if (pred->regex->match == regex_match_end)
+				pred->regex->match = regex_match_end_str;
 
 		} else if (field->filter_type == FILTER_STATIC_STRING) {
 			pred->fn_num = FILTER_PRED_FN_STRING;
 			pred->regex->field_len = field->size;
+			if (pred->regex->match == regex_match_end) {
+				if (!field->size)
+					pred->regex->match = regex_match_end_dynstr;
+				else
+					pred->regex->match = regex_match_end_str;
+			}
 
 		} else if (field->filter_type == FILTER_DYN_STRING) {
 			pred->fn_num = FILTER_PRED_FN_STRLOC;
-- 
2.53.0

