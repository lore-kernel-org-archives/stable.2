Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354414;
	b=D6bmfoDlTPgDDlWpVMT/6qi+6oXY6+hK4VlGDezKONR9arjp/uO+79z1y7W7jHJ17PwW
	 iOtWvNkBEtITQr+uXa+EAKTYB8rzxSM4b+UCuBkWkRIehYt91H/kCBpFHDVv6c6dk0Huk
	 tXWTn/7m6A01GM6Y6yJ/DT/DQEKu4B5+7oiaLp/8N9pGxQ5QRFsyTLxbnqVVJ7RAA4aLf
	 fu1CTFQQ6ygYFeucle+hYH0f2tInznRz9iRBw5lXgvZepQ7dgTejNTq+4peL2rrUVXURi
	 PU32dad2KoecxcAKSQoQIVkMIivg2+a+yP7d/3D1CJl0kUtSMtO9TWBdVcvGZuSWBTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354414;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sumboCitym4YEB66JQLtyZPQycdISCjyrDvFucvxdwI=;
	b=A6vD+LbJJlG/7nW/INmK3/PefTv11NoUDovCA23fTubeswZLQyWceiB89zqxzJrt4OOb
	 vllA+Spkclf6AJ6kIHCriCubkg2Hfi7WmDJAIjuNP+jOi9BDHVqZABDXnw2PjdMu1NDBf
	 zXJZ648jF1oS01YT3JaDL4lpUic40US+jc/duVmQ95rZ6n1UuRM0ROTRIcn14APehIdva
	 i2fbSl0TzCLXADLYzkKR+zbnbm9eo6anGYD6IJLS8U4fhCJ/hpvKhnwDEHMc+3y785xvV
	 k94o8ZJhXo29wgcUdbOhUrGZ5KB6RIPmRSwkvR5n2Bu+874KXtjYpmBWrlY/8DZQOxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uOWvuVGT;
	arc=none smtp.remote-ip=95.215.58.30
Received: from mta1.migadu.com (out-30.mta1.migadu.com [95.215.58.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBD1606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BBD1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uOWvuVGT
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=trySewpseXVE1vT84BUnL8YT8Og4cOuJaCmYlEUyqJY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797354411; v=1; x=1797959211;
 b=uOWvuVGTEwo5aOMApyGu+HFhF/WbQk9q1tw3VzBuZX9ebfiXJ9g0j60BHBTwfjF2a3P2X23c
 EJOz2IhwYZ/8CuQR+vP+ltGm9EZut38mxvFP2TBtFnYAeAKrrXYhxPPm23iAybbYO6zTZ3BWe+9
 yeW2UPHCGcp4D89ZRpBwrgqk=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 84838b7ca7d3ca23;
	Tue, 15 Dec 2026 17:06:51 +0000
X-Mizu-Trace-ID: 84838b7ca7d3ca23
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: gregkh@linuxfoundation.org
Cc: arighi@nvidia.com,
	maghasi@disroot.org,
	stable@vger.kernel.org,
	tj@kernel.org,
	jserv@ccns.ncku.edu.tw,
	chia7712@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH 6.12.y] sched_ext: Fix unbounded format string reads in the bstr kfuncs
Date: Wed, 16 Dec 2026 01:06:39 +0800
Message-ID: <20261215170640.27429-1-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121535-dictator-override-6460@gregkh>
References: <2026121535-dictator-override-6460@gregkh>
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

From: Andrea Righi <arighi@nvidia.com>

commit b2b011d3d9cd7e01308ba8fa5775dcd1f2f11f70 upstream.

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
[ chengyang: 6.12 formats exit messages in scx_exit_bstr_buf, so snapshot
  the format only in struct scx_bstr_buf ]
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 kernel/sched/ext.c | 62 +++++++++++++++++++++++++++++++++++++---------
 1 file changed, 50 insertions(+), 12 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index b460a15796d8..89c990915087 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -15,6 +15,7 @@ enum scx_consts {
 
 	SCX_EXIT_BT_LEN			= 64,
 	SCX_EXIT_MSG_LEN		= 1024,
+	SCX_BSTR_FMT_LEN		= 1024,
 	SCX_EXIT_DUMP_DFL_LEN		= 32768,
 
 	SCX_CPUPERF_ONE			= SCHED_CAPACITY_SCALE,
@@ -983,6 +984,7 @@ static struct scx_dsp_ctx __percpu *scx_dsp_ctx;
 /* string formatting from BPF */
 struct scx_bstr_buf {
 	u64			data[MAX_BPRINTF_VARARGS];
+	char			fmt[SCX_BSTR_FMT_LEN];
 	char			line[SCX_EXIT_MSG_LEN];
 };
 
@@ -993,6 +995,7 @@ static struct scx_bstr_buf scx_exit_bstr_buf;
 struct scx_dump_data {
 	s32			cpu;
 	bool			first;
+	bool			busy;
 	s32			cursor;
 	struct seq_buf		*s;
 	const char		*prefix;
@@ -7066,12 +7069,35 @@ __bpf_kfunc void bpf_iter_scx_dsq_destroy(struct bpf_iter_scx_dsq *it)
 
 __bpf_kfunc_end_defs();
 
-static s32 __bstr_format(u64 *data_buf, char *line_buf, size_t line_size,
-			 char *fmt, unsigned long long *data, u32 data__sz)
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
+static s32 __bstr_format(u64 *data_buf, char *fmt_buf, char *line_buf,
+			 size_t line_size, const char *fmt,
+			 unsigned long long *data, u32 data__sz)
 {
 	struct bpf_bprintf_data bprintf_data = { .get_bin_args = true };
 	s32 ret;
 
+	ret = scx_snapshot_fmt(fmt_buf, SCX_BSTR_FMT_LEN, fmt);
+	if (ret < 0) {
+		scx_ops_error("failed to read format string (%d)", ret);
+		return ret;
+	}
+
 	if (data__sz % 8 || data__sz > MAX_BPRINTF_VARARGS * 8 ||
 	    (data__sz && !data)) {
 		scx_ops_error("invalid data=%p and data__sz=%u",
@@ -7085,19 +7111,18 @@ static s32 __bstr_format(u64 *data_buf, char *line_buf, size_t line_size,
 		return ret;
 	}
 
-	ret = bpf_bprintf_prepare(fmt, UINT_MAX, data_buf, data__sz / 8,
-				  &bprintf_data);
+	ret = bpf_bprintf_prepare(fmt_buf, SCX_BSTR_FMT_LEN, data_buf,
+				  data__sz / 8, &bprintf_data);
 	if (ret < 0) {
 		scx_ops_error("format preparation failed (%d)", ret);
 		return ret;
 	}
 
-	ret = bstr_printf(line_buf, line_size, fmt,
-			  bprintf_data.bin_args);
+	ret = bstr_printf(line_buf, line_size, fmt_buf, bprintf_data.bin_args);
 	bpf_bprintf_cleanup(&bprintf_data);
 	if (ret < 0) {
 		scx_ops_error("(\"%s\", %p, %u) failed to format",
-			      fmt, data, data__sz);
+			      fmt_buf, data, data__sz);
 		return ret;
 	}
 
@@ -7107,7 +7132,7 @@ static s32 __bstr_format(u64 *data_buf, char *line_buf, size_t line_size,
 static s32 bstr_format(struct scx_bstr_buf *buf,
 		       char *fmt, unsigned long long *data, u32 data__sz)
 {
-	return __bstr_format(buf->data, buf->line, sizeof(buf->line),
+	return __bstr_format(buf->data, buf->fmt, buf->line, sizeof(buf->line),
 			     fmt, data, data__sz);
 }
 
@@ -7180,20 +7205,30 @@ __bpf_kfunc void scx_bpf_dump_bstr(char *fmt, unsigned long long *data,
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
-	ret = __bstr_format(buf->data, buf->line + dd->cursor,
+	ret = __bstr_format(buf->data, buf->fmt, buf->line + dd->cursor,
 			    sizeof(buf->line) - dd->cursor, fmt, data, data__sz);
 	if (ret < 0) {
 		dump_line(dd->s, "%s[!] (\"%s\", %p, %u) failed to format (%d)",
-			  dd->prefix, fmt, data, data__sz, ret);
-		return;
+			  dd->prefix, buf->fmt, data, data__sz, ret);
+		goto out;
 	}
 
 	dd->cursor += ret;
 	dd->cursor = min_t(s32, dd->cursor, sizeof(buf->line));
 
 	if (!dd->cursor)
-		return;
+		goto out;
 
 	/*
 	 * If the line buf overflowed or ends in a newline, flush it into the
@@ -7205,6 +7240,9 @@ __bpf_kfunc void scx_bpf_dump_bstr(char *fmt, unsigned long long *data,
 	 */
 	if (dd->cursor >= sizeof(buf->line) || buf->line[dd->cursor - 1] == '\n')
 		ops_dump_flush();
+out:
+	barrier();
+	WRITE_ONCE(dd->busy, false);
 }
 
 /**
-- 
2.56.0

