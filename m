Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340364;
	b=u6hHBwY2VIMBdvQ16iy5Av7hIZuE5X1QAJ+xBSWEYu6YX85m4bzdkz7VOyOZSDhorBMY
	 +gXcFgJ0qkW9UsFbaZZWKy/RsHyGFnoWYk5oFN43cS7tX3m6lRLIrpNewSP7DeOTik/F4
	 qu6kO5PPFGanwjRA1vezJpEIo1TkMC7YT0XIJbRkloBXdNEBIwS9khxQr0s12wD09oR5D
	 XemO4YGIS7GFj/081KYxnClOfJ0DLzawtzqH93H9T2PPwco23o5ye/2yh/1cHKKdkNx08
	 0fndjM/LW3X07Rd3NXdE9te5SWZiHhdg4VDGlta/T0sLQOzw3/+xoY9F9xBFs4NK+Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340364;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OARgG4jbAJ16wBilQ1/tTAKJcr+V6noRgYYRI4aShv8=;
	b=vwDEFm36FzSEbJp++80v1FxJcb0viIy0gbwvFT5uo42Z4lMnQ648jXSYlnO1o1duJy2X
	 b1XEDr9+z4fptMoVHYxtc60MAU5RY2daG+OEXiTe6xaT9a7ueUmJvblMOtqKq+apSn6YZ
	 TeXvOKr4JtG8pPSAFrxQ1OjIEA+IRuZzAC1UrlSrRp4eEQqBMIA6AcNRbn1wm/U88wmAl
	 UGJFnMIKuUFx3bJWDi4auq+2mm88bcsy1y4PcEsOC95ij2ZcgdqUz5xxti1ujCJ37htOF
	 uqqHiYD6QutWEEAsdqxJQaN1dHfY4XN4g0tDXh9I2U91k2heQd53h3awCTAXwZFdwRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x68tSaqB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCA4606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x68tSaqB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E93D61F00936;
	Tue, 15 Dec 2026 13:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340364;
	bh=OARgG4jbAJ16wBilQ1/tTAKJcr+V6noRgYYRI4aShv8=;
	h=Subject:To:Cc:From:Date;
	b=x68tSaqBeXGkVcPt6lqe66/5p3bZObnhhEgk8XIrQI2PUXx36i+V+ZanbV/tAOIN+
	 WO51C9jpyezl/UaPryo4bOq/pzpyMZN1YEHMqQTpegLFLBipu2OWWlHw8tCGs+XAz0
	 FlEAFOK6u65F+xmm9urF+SB5rq1cnII58bItfWv8=
Subject: FAILED: patch "[PATCH] sched_ext: Fix unbounded format string reads in the bstr" failed to apply to 6.12-stable tree
To: arighi@nvidia.com,maghasi@disroot.org,tj@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:03:35 +0100
Message-ID: <2026121535-dictator-override-6460@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x b2b011d3d9cd7e01308ba8fa5775dcd1f2f11f70
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121535-dictator-override-6460@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From b2b011d3d9cd7e01308ba8fa5775dcd1f2f11f70 Mon Sep 17 00:00:00 2001
From: Andrea Righi <arighi@nvidia.com>
Date: Mon, 30 Nov 2026 18:19:47 +0100
Subject: [PATCH] sched_ext: Fix unbounded format string reads in the bstr
 kfuncs

The bstr kfuncs pass their format string to bpf_bprintf_prepare() with a
UINT_MAX length, but the verifier only checks that a single byte is
readable. An unterminated format makes strnchr() scan past the end of
the BPF object (overflowing the int parsing index past INT_MAX bytes),
and a format in writable .data can change between bpf_bprintf_prepare()
and bstr_printf(), which then interprets unvalidated arguments.

Fix this by snapshotting the format into a private kernel buffer with a
bounded, fault-safe read and using only the snapshot for both steps.
Formats of SCX_BSTR_FMT_LEN (1024) bytes or more, including the NUL, are
rejected with -E2BIG. The buffer lives next to the existing output
buffers in scx_exit_info and scx_bstr_buf, which already have a single
user at any time, and nested scx_bpf_dump_bstr() calls from tracing
programs on the dumping CPU are ignored so they can't replace the
snapshot of the outer call.

The bounded read may still go up to SCX_BSTR_FMT_LEN bytes past the BPF
object, which is fine since loading struct_ops requires CAP_PERFMON.
The kfunc prototypes are unchanged, so existing and newly built BPF
schedulers keep working on both old and fixed kernels.

Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
Cc: stable@vger.kernel.org # v6.12+
Reported-by: Masoud Aghasi <maghasi@disroot.org>
Link: https://lore.kernel.org/r/20261130054957.570822-1-maghasi@disroot.org
Signed-off-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Tejun Heo <tj@kernel.org>

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index b8e5251edd2b..4139b90d37fb 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -272,6 +272,7 @@ static DEFINE_RAW_SPINLOCK(scx_dump_lock);
 struct scx_dump_data {
 	s32			cpu;
 	bool			first;
+	bool			busy;
 	s32			cursor;
 	struct seq_buf		*s;
 	const char		*prefix;
@@ -7389,6 +7390,7 @@ void scx_bypass(struct scx_sched *sch, bool bypass)
 static void free_exit_info(struct scx_exit_info *ei)
 {
 	kvfree(ei->dump);
+	kfree(ei->fmt);
 	kfree(ei->msg);
 	kfree(ei->bt);
 	kfree(ei);
@@ -7405,9 +7407,10 @@ static struct scx_exit_info *alloc_exit_info(size_t exit_dump_len)
 	ei->exit_cpu = -1;
 	ei->bt = kzalloc_objs(ei->bt[0], SCX_EXIT_BT_LEN);
 	ei->msg = kzalloc(SCX_EXIT_MSG_LEN, GFP_KERNEL);
+	ei->fmt = kzalloc(SCX_BSTR_FMT_LEN, GFP_KERNEL);
 	ei->dump = kvzalloc(exit_dump_len, GFP_KERNEL);
 
-	if (!ei->bt || !ei->msg || !ei->dump) {
+	if (!ei->bt || !ei->msg || !ei->fmt || !ei->dump) {
 		free_exit_info(ei);
 		return NULL;
 	}
@@ -11355,14 +11358,35 @@ __bpf_kfunc void scx_bpf_reenqueue_local___v2(const struct bpf_prog_aux *aux)
 
 __bpf_kfunc_end_defs();
 
-__printf(5, 0)
-static s32 __bstr_format(struct scx_sched *sch, u64 *data_buf, char *line_buf,
-			 size_t line_size, char *fmt, unsigned long long *data,
-			 u32 data__sz)
+/*
+ * @fmt may be unterminated and writable by BPF, use only the bounded copy in
+ * @dst to prepare and format the string.
+ */
+static s32 scx_snapshot_fmt(char *dst, size_t size, const char *fmt)
+{
+	long ret = strncpy_from_kernel_nofault(dst, fmt, size);
+
+	if (ret < 0)
+		return ret;
+	/* @size means truncated or NUL in the last byte, reject both */
+	if (ret == size)
+		return -E2BIG;
+	return 0;
+}
+
+static s32 __bstr_format(struct scx_sched *sch, u64 *data_buf, char *fmt_buf,
+			 char *line_buf, size_t line_size, const char *fmt,
+			 unsigned long long *data, u32 data__sz)
 {
 	struct bpf_bprintf_data bprintf_data = { .get_bin_args = true };
 	s32 ret;
 
+	ret = scx_snapshot_fmt(fmt_buf, SCX_BSTR_FMT_LEN, fmt);
+	if (ret < 0) {
+		scx_error(sch, "failed to read format string (%d)", ret);
+		return ret;
+	}
+
 	if (data__sz % 8 || data__sz > MAX_BPRINTF_VARARGS * 8 ||
 	    (data__sz && !data)) {
 		scx_error(sch, "invalid data=%p and data__sz=%u", (void *)data, data__sz);
@@ -11375,18 +11399,17 @@ static s32 __bstr_format(struct scx_sched *sch, u64 *data_buf, char *line_buf,
 		return ret;
 	}
 
-	ret = bpf_bprintf_prepare(fmt, UINT_MAX, data_buf, data__sz / 8,
-				  &bprintf_data);
+	ret = bpf_bprintf_prepare(fmt_buf, SCX_BSTR_FMT_LEN, data_buf,
+				  data__sz / 8, &bprintf_data);
 	if (ret < 0) {
 		scx_error(sch, "format preparation failed (%d)", ret);
 		return ret;
 	}
 
-	ret = bstr_printf(line_buf, line_size, fmt,
-			  bprintf_data.bin_args);
+	ret = bstr_printf(line_buf, line_size, fmt_buf, bprintf_data.bin_args);
 	bpf_bprintf_cleanup(&bprintf_data);
 	if (ret < 0) {
-		scx_error(sch, "(\"%s\", %p, %u) failed to format", fmt, data, data__sz);
+		scx_error(sch, "(\"%s\", %p, %u) failed to format", fmt_buf, data, data__sz);
 		return ret;
 	}
 
@@ -11417,8 +11440,8 @@ bool scx_exit_bstr(struct scx_sched *sch, enum scx_exit_kind kind,
 	if (!scx_claim_exit(sch, kind))
 		return false;
 
-	ret = __bstr_format(fmt_blame, data_buf, ei->msg, SCX_EXIT_MSG_LEN,
-			    fmt, data, data__sz);
+	ret = __bstr_format(fmt_blame, data_buf, ei->fmt, ei->msg,
+			    SCX_EXIT_MSG_LEN, fmt, data, data__sz);
 	if (ret < 0)
 		scnprintf(ei->msg, SCX_EXIT_MSG_LEN,
 			  "exit message formatting failed (%d)", ret);
@@ -11512,20 +11535,30 @@ __bpf_kfunc void scx_bpf_dump_bstr(char *fmt, unsigned long long *data,
 		return;
 	}
 
+	/*
+	 * A tracing program can call this on the dumping CPU in the middle of
+	 * another invocation. Ignore nested calls, they would clobber the shared
+	 * buffers of the outer one.
+	 */
+	if (READ_ONCE(dd->busy))
+		return;
+	WRITE_ONCE(dd->busy, true);
+	barrier();
+
 	/* append the formatted string to the line buf */
-	ret = __bstr_format(sch, buf->data, buf->line + dd->cursor,
+	ret = __bstr_format(sch, buf->data, buf->fmt, buf->line + dd->cursor,
 			    sizeof(buf->line) - dd->cursor, fmt, data, data__sz);
 	if (ret < 0) {
 		scx_dump_line(dd->s, "%s[!] (\"%s\", %p, %u) failed to format (%d)",
-			      dd->prefix, fmt, data, data__sz, ret);
-		return;
+			      dd->prefix, buf->fmt, data, data__sz, ret);
+		goto out;
 	}
 
 	dd->cursor += ret;
 	dd->cursor = min_t(s32, dd->cursor, sizeof(buf->line));
 
 	if (!dd->cursor)
-		return;
+		goto out;
 
 	/*
 	 * If the line buf overflowed or ends in a newline, flush it into the
@@ -11537,6 +11570,9 @@ __bpf_kfunc void scx_bpf_dump_bstr(char *fmt, unsigned long long *data,
 	 */
 	if (dd->cursor >= sizeof(buf->line) || buf->line[dd->cursor - 1] == '\n')
 		ops_dump_flush();
+out:
+	barrier();
+	WRITE_ONCE(dd->busy, false);
 }
 
 /**
diff --git a/kernel/sched/ext/internal.h b/kernel/sched/ext/internal.h
index c77f62cd7bc9..9fa3bc0913be 100644
--- a/kernel/sched/ext/internal.h
+++ b/kernel/sched/ext/internal.h
@@ -124,6 +124,9 @@ struct scx_exit_info {
 	/* informational message */
 	char			*msg;
 
+	/* snapshot of the BPF-supplied format string for @msg */
+	char			*fmt;
+
 	/* debug dump */
 	char			*dump;
 };
@@ -2251,6 +2254,7 @@ struct scx_enable_cmd {
 /* string formatting from BPF */
 struct scx_bstr_buf {
 	u64			data[MAX_BPRINTF_VARARGS];
+	char			fmt[SCX_BSTR_FMT_LEN];
 	char			line[SCX_EXIT_MSG_LEN];
 };
 
diff --git a/kernel/sched/ext/types.h b/kernel/sched/ext/types.h
index 38514d6bf149..6450e94cc840 100644
--- a/kernel/sched/ext/types.h
+++ b/kernel/sched/ext/types.h
@@ -36,6 +36,7 @@ enum scx_consts {
 
 	SCX_EXIT_BT_LEN			= 64,
 	SCX_EXIT_MSG_LEN		= 1024,
+	SCX_BSTR_FMT_LEN		= 1024,
 	SCX_EXIT_DUMP_DFL_LEN		= 32768,
 
 	SCX_CPUPERF_ONE			= SCHED_CAPACITY_SCALE,

