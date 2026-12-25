Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798177647;
	b=jAKv2w3E+5P1slgnOAzJukJnNEcZpFiSgbOEU7ZaiuvV4yGuTM3b1TGaHTTJBzE/D19a
	 T1V1oVex9Y5J5CWUaBysGWKLq1xOOgeKPo+j8Ss41VYUTga+0Y96y6EEOavq2N1N2gf8B
	 JjoDcI3ZeJW2/QkZX9UuOl4cGGQErjyNd1B26K8hnvBae5aWMh6GyhW1XcxrJY+wepJW9
	 uyCbVq2bpXSKrSLRNFjwa2GzJfakI5RC81wuIvBIxEWlJ1J8Seq7/Y5QLovM7N/Bxl3Rr
	 TVRUo3DC72EW5CD4OAhS7W3NnprCqj/2yTRVWUgMFULYqQHr5d8qqu0rpA1h1qT57Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798177647;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=0vu9hNUIJwWg8f4ZzBiAGQlZfLZ+gOYBqyw/Dwd+Mvo=;
	b=JxshK0vED28R14ez+gJNnARxeQSfVGQ6/kgnE9CAKWzEd578oniHXczaMXMOpARoMPq/
	 +i77OiUbeOZJgfigOlTRnBuEn8OopOgeeeiWIqkz8ABG7ghHa8ixpSQPE2ntOY4fv0oad
	 rSIerPDEF/F8xsRK/7pmNi3n7ztHI0mmCmQLhiPqvj0fCVoFjblktGpKT6bhvizCJFI/D
	 LyXW/5dd8NtCdBr3qTI+uDL25s8DQWjyth8l7k1vCo21pPQ7A68H1XeOz48wO9eMAJmLd
	 vLIKy1ppWzG+vg9BP6CiZ1r1Ji1nlPTlJSKf3LsFSo+yAVc436Man2zT3rOjLttOFSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=jJuCZpu+;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A98606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 05:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52A98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=jJuCZpu+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1798177592;
	bh=0vu9hNUIJwWg8f4ZzBiAGQlZfLZ+gOYBqyw/Dwd+Mvo=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=jJuCZpu+sIDpDaw8H5T+PZVW5K5M0HG3F6I3hcXCbGxa1fEO78sHoKn4m1MjPjXEF
	 CJ/VSjXYWwP292I43iQJaYgemGKud1uXuqjbFNAV/WN8kil01u6xfth7ku6w7kHAk4
	 UkLBq+rJHsz4f40fXBNcwzLr6cvdArm89uq6xve0=
X-QQ-mid: zesmtpsz3t1798177587td7999e58
X-QQ-Originating-IP: 3+wcWcDMgUEa7hcrSHFSH/SFb+BD/9MJiX3jr+rqkv4=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 25 Dec 2026 13:46:17 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 1380143270161308953
EX-QQ-RecipientCnt: 7
From: Wentao Guan <guanwentao@uniontech.com>
To: wutengda@huaweicloud.com
Cc: gregkh@linuxfoundation.org,
	mhiramat@kernel.org,
	raushan.jhon@gmail.com,
	stable@vger.kernel.org,
	"Steven Rostedt (Google)" <rostedt@goodmis.org>,
	Wentao Guan <guanwentao@uniontech.com>
Subject: [PATCH 6.12.y] tracing: Use __free() in trace_probe for cleanup
Date: Fri, 25 Dec 2026 13:46:03 +0800
Message-ID: <45CB58E26CF78B41+20261225054602.2623703-2-guanwentao@uniontech.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260902094215.1515011-1-wutengda@huaweicloud.com>
References: <20260902094215.1515011-1-wutengda@huaweicloud.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: OG0WlE0zuF8HG6S5+oARXca9lcJJOTp+90WcIgZIMGbLa0cE2z/c7Lwx
	PiOgpALWXh1HHgx7ru9jYxZ+AwNhMUzvCmoyaZIJRGW4vpgQtsev7z65EK0IjlJI4Gjlkru
	4OyfjJDDYGroHeYAZWCLA0QXIYONIgG0iQgkyTiJ9fkG8C9lVTGbRr5JfMD7pRt1bYnLPic
	yCeqdpNjdb9kRVlrDBw7kvwuJWpKEDRLJhP7HKmFKVJhi17PkZGUlbx96VTNLA4L3HS6GPl
	qrk9naqtMqwyQTyC0kVPN97+z4z77P3rD1lVMmyhOSOg93OsIOAV9xTrc0Aemx/zSL2Zr/x
	K/JHoGJUFo4fFDoT0u+jp7eSQds5uYDGsamAX7qyh+yjP2iWCRkeCNLXjgQHrbmm6uE7PYR
	5UmAnBBHVdVUGflgcKg4fkR2VX8QgmEadE0zJ0C7n/w2Y0TiPLSDr0+UAGWOg1UP4hjXbzK
	2tF7D3PK2dbflOL71VDOOhSlLizVasPvZKEVubZ7hbQqcylqQsudbJ9QM4ca+bslbaUUd7P
	xrGLWOqNc5ZiIl5U5JugLqARM3MHW47htfg9y56Gtsoxmvf17Yp8VXfeXDcCHmk+3KjiQ+1
	Gn8RdFZc88ix7bRGRYUSoGPpNODk6HM7QQQGYkKHGq3MbSbrP1rZyda3UcuOx5h/Qn7ScyB
	AK1lR8NFUuTkkf5v+caOpcSulo5r4YjIePyZgcHTwRnAxbL10ZsE7XybH69J1+LgLIaS3n3
	XBYQOpn+bdu3nySuuqg+HXsnkfopSXcLojfC+PEMl8BEaDVSjtMwxttwEfeWIYURXrthO9A
	xL5b9LXXO/AyLgQvgjcgBi4kH7uQJtrFY34JImt0o6A9oiHb7JFstFb/UNLjeVpYSodkwUm
	qkdXEFEtpE3pe/cmNy2dOje5PL+0fccc6deinY78p0BUUSRvHppx6BB+z9YjDTzcJ/LHKO3
	Ql1blSCge3pitkb++mqIYwfstdUoUAAzegvE/Q1e5/dHuj9hEjxfO4W4dlYuk/U1YRpx3Zx
	/Pz6we0Jtr+wo0kSaVFBK7fC+83t6dzuVEzREwYy7AB7PKwnRiDVDfflph+7BLEvSALiODH
	w==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>

Use __free() in trace_probe to cleanup some gotos.

Link: https://lore.kernel.org/all/173643298860.1514810.7267350121047606213.stgit@devnote2/

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Reviewed-by: Steven Rostedt (Google) <rostedt@goodmis.org>
Reported-by: Tengda Wu <wutengda@huaweicloud.com>
Closes: https://lore.kernel.org/all/20260902094215.1515011-1-wutengda@huaweicloud.com/
Fixes: a30d991b3dcf ("tracing/probes: Reject $arg0 in meta argument expansion") # v6.12.103
(cherry picked from commit 4af0532a0f4799d5944ea966c10890dcb4390d19)
Signed-off-by: Wentao Guan <guanwentao@uniontech.com>
---
 kernel/trace/trace_probe.c | 51 +++++++++++++-------------------------
 1 file changed, 17 insertions(+), 34 deletions(-)

diff --git a/kernel/trace/trace_probe.c b/kernel/trace/trace_probe.c
index f361f19c37725..f69bf311bd2fc 100644
--- a/kernel/trace/trace_probe.c
+++ b/kernel/trace/trace_probe.c
@@ -1493,7 +1493,7 @@ static int traceprobe_parse_probe_arg_body(const char *argv, ssize_t *size,
 					   struct traceprobe_parse_context *ctx)
 {
 	struct fetch_insn *code, *tmp = NULL;
-	char *type, *arg;
+	char *type, *arg __free(kfree) = NULL;
 	int ret, len;
 
 	len = strlen(argv);
@@ -1510,22 +1510,16 @@ static int traceprobe_parse_probe_arg_body(const char *argv, ssize_t *size,
 		return -ENOMEM;
 
 	parg->comm = kstrdup(arg, GFP_KERNEL);
-	if (!parg->comm) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	if (!parg->comm)
+		return -ENOMEM;
 
 	type = parse_probe_arg_type(arg, parg, ctx);
-	if (IS_ERR(type)) {
-		ret = PTR_ERR(type);
-		goto out;
-	}
+	if (IS_ERR(type))
+		return PTR_ERR(type);
 
 	code = tmp = kcalloc(FETCH_INSN_MAX, sizeof(*code), GFP_KERNEL);
-	if (!code) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	if (!code)
+		return -ENOMEM;
 	code[FETCH_INSN_MAX - 1].op = FETCH_OP_END;
 
 	ctx->last_type = NULL;
@@ -1587,8 +1581,6 @@ static int traceprobe_parse_probe_arg_body(const char *argv, ssize_t *size,
 				kfree(code->data);
 	}
 	kfree(tmp);
-out:
-	kfree(arg);
 
 	return ret;
 }
@@ -1757,7 +1749,7 @@ const char **traceprobe_expand_meta_args(int argc, const char *argv[],
 					 struct traceprobe_parse_context *ctx)
 {
 	int i, j, n, used, ret, args_idx = -1;
-	const char **new_argv = NULL;
+	const char **new_argv __free(kfree) = NULL;
 
 	ret = argv_has_var_arg(argc, argv, &args_idx, ctx);
 	if (ret < 0)
@@ -1796,7 +1788,7 @@ const char **traceprobe_expand_meta_args(int argc, const char *argv[],
 				ret = sprint_nth_btf_arg(n, "", buf + used,
 							 bufsize - used, ctx);
 				if (ret < 0)
-					goto error;
+					return ERR_PTR(ret);
 
 				new_argv[j++] = buf + used;
 				used += ret + 1;
@@ -1810,8 +1802,7 @@ const char **traceprobe_expand_meta_args(int argc, const char *argv[],
 			n = simple_strtoul(argv[i] + 4, &type, 10);
 			if (type && !(*type == ':' || *type == '\0')) {
 				trace_probe_log_err(0, BAD_VAR);
-				ret = -ENOENT;
-				goto error;
+				return ERR_PTR(-ENOENT);
 			}
 			/* Note: $argN starts from $arg1, so $arg0 is invalid. */
 			if (n == 0) {
@@ -1821,18 +1812,14 @@ const char **traceprobe_expand_meta_args(int argc, const char *argv[],
 			ret = sprint_nth_btf_arg(n - 1, type, buf + used,
 						 bufsize - used, ctx);
 			if (ret < 0)
-				goto error;
+				return ERR_PTR(ret);
 			new_argv[j++] = buf + used;
 			used += ret + 1;
 		} else
 			new_argv[j++] = argv[i];
 	}
 
-	return new_argv;
-
-error:
-	kfree(new_argv);
-	return ERR_PTR(ret);
+	return_ptr(new_argv);
 }
 
 /* @buf: *buf must be equal to NULL. Caller must to free *buf */
@@ -1840,14 +1827,14 @@ int traceprobe_expand_dentry_args(int argc, const char *argv[], char **buf)
 {
 	int i, used, ret;
 	const int bufsize = MAX_DENTRY_ARGS_LEN;
-	char *tmpbuf = NULL;
+	char *tmpbuf __free(kfree) = NULL;
 
 	if (*buf)
 		return -EINVAL;
 
 	used = 0;
 	for (i = 0; i < argc; i++) {
-		char *tmp;
+		char *tmp __free(kfree) = NULL;
 		char *equal;
 		size_t arg_len;
 
@@ -1862,7 +1849,7 @@ int traceprobe_expand_dentry_args(int argc, const char *argv[], char **buf)
 
 		tmp = kstrdup(argv[i], GFP_KERNEL);
 		if (!tmp)
-			goto nomem;
+			return -ENOMEM;
 
 		equal = strchr(tmp, '=');
 		if (equal)
@@ -1883,18 +1870,14 @@ int traceprobe_expand_dentry_args(int argc, const char *argv[], char **buf)
 				       offsetof(struct file, f_path.dentry),
 				       equal ? equal + 1 : tmp);
 
-		kfree(tmp);
 		if (ret >= bufsize - used)
-			goto nomem;
+			return -ENOMEM;
 		argv[i] = tmpbuf + used;
 		used += ret + 1;
 	}
 
-	*buf = tmpbuf;
+	*buf = no_free_ptr(tmpbuf);
 	return 0;
-nomem:
-	kfree(tmpbuf);
-	return -ENOMEM;
 }
 
 void traceprobe_finish_parse(struct traceprobe_parse_context *ctx)
-- 
2.47.3

