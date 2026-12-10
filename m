Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915241;
	b=zMjLqH9My63KH3gVoPnZSMNx8iDM0m3a+tlq7PvcLc4kpbZIn0zBYQ3TSs1NASJTX1/a
	 l2ytopU8lZ0XHRFp5KSyeAL/gxUVz5K1Yl/AjP5e7tgcvctOZVN0/QTm0Lcj8I7echgrs
	 bRM6IdpY16v7YJ6FrKUZnW9yq9UQt1EROpWUYKCSGq+1hwT5ZDW90Tcc9QYsUyKplpENv
	 f9Dcf3ZcU6SEE1PMkl9SOS4TeiaFd0DR1n1SfhjPWVx/GPbwdoW/QASt6OSj1o1q5jCR/
	 ho4wK5+/zT0m6UCBirveConv0j5iMSnXy2rrpeJDr0eaVaXpGENNHrvBxGkhrAY1t9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915241;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YFT8nP86MInChoVL4T2Xog8GyFt8zGKL2iL3Te+00sE=;
	b=PKA0wB3tisyRFP0WXkbE29QgXi7C6+Mh//zk4rAO6OxAOqkzKvLcSQtqUG0c2Yy3EXVQ
	 M68VzKukJGIcT15GHBq0RxIjAy/bzjVoHjaJPlQTjS/HrneEci02vrBNsTQw+Iw6cVk+m
	 GMLFkeC4zvOrdX4TxB1OUj3YImbq/WxlKjfyLlZo8setdKH/f1Ncw1gkHXKqRjJWJrBaA
	 PN8JUgKpiUC1AGGRVQcPLdS321UoYkNhgPsNsHoFuh61Yu5LveFDvGIOicIccva1Z8Rr+
	 X2OBC8Dpea89DYlZlzENz+ltxGC94gXoMsRU21Jganejw5n5pmUEtbjkBlW4xSpliCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YY1f21r/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337AE606A334
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:07:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YY1f21r/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 611951F00A13;
	Thu, 10 Dec 2026 15:07:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915240;
	bh=YFT8nP86MInChoVL4T2Xog8GyFt8zGKL2iL3Te+00sE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YY1f21r/IgfDXko8x3Xl4owQKfBO9G0qlYWit695mZe0xtD+4jEQvCXVsiWpgJVEi
	 p+BxTg+YZmISpFMzrdSSw8kyKMFrdreC5Fjkb1qqkgMfpHAbKQMEVRdCTEoaSuQdvx
	 aDFJaFNOiutF1ovAvHQ+a2H6cmysHVYjb13FoD2LAETCGMogIGsY4UJds8kFJFyNzR
	 FOolNhfvco/1QI1TWnCydG0DrzIhku3Ta3/i/J5AvLbDDepgxs1wWGgtgECMB3pDfh
	 RBRh8sKCvexFXUV8WXynUElQaImJYRWG174VeWRuFPdCr5ufV+iHS4uo7pW0xW8p18
	 NtdDZ2hBRHtCg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] tracing/probes: Zero out faulted dereferenced fields
Date: Thu, 10 Dec 2026 10:07:19 -0500
Message-ID: <20261210150703.3381909-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121023-brethren-jumble-6717@gregkh>
References: <2026121023-brethren-jumble-6717@gregkh>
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

From: Steven Rostedt <rostedt@goodmis.org>

[ Upstream commit 23c8af89aac3feb3867c5eb47aca5b3a2dccb70e ]

While looking at tasks global descriptor tables, I discovered the
following anomaly:

~# echo 't:sched sched_switch prev=prev mm=(task_struct)prev->mm ppgd=(task_struct)prev->mm->pgd' > /sys/kernel/tracing/dynamic_events

The above creates a tprobe on the sched_switch tracepoint and records the
previous task_struct pointer, it's mm_struct and the pgd the mm_struct
points to.

~# trace-cmd start -e tracepoints:sched

            bash-1050    [000] d..3.    90.829478: sched: (__probestub_sched_switch+0x0/0x10) prev=0xffff88d30b623600 mm=0xffff88d30108c600 ppgd=0xffff88d33352b000
          <idle>-0       [002] d..3.    90.836024: sched: (__probestub_sched_switch+0x0/0x10) prev=0xffff88d301870000 mm=0x0 ppgd=0x0
     rcu_preempt-15      [002] d..3.    90.836031: sched: (__probestub_sched_switch+0x0/0x10) prev=0xffff88d3013ad100 mm=0x0 ppgd=0xffff88d33352b000

The first event has is a user task that has both a valid mm_struct and a pgd.
The second event is a kernel task where the mm_struct is NULL and so is the
dereferenced pgd pointer.

The third event is where things looked strange. The mm_struct is NULL but
the dereferenced pgd has a value! That is: NULL->pgd produced something
other than zero.

The reason for this is that the probe_mem_read() and probe_mem_read_user()
do not write to the destination on failure. The process_fetch_insn_bottom()
loop does not check the return value of the dereference (as it is the last
one), and does not update the event. That leaves the value for that failed
field to be whatever was in the ring buffer at that time.

Have both probe_mem_read() and probe_mem_read_user() set the destination to
zero on failure to read the address.

Now all pgd are zero when mm is zero.

Also update the stage 2 of process_fetch_insn_bottom() to not return on
fault but to just set the value to zero and also do not even bother
dereferencing the address if the value is already zero. This allows the
code to continue and fill in the zero into the memory location on the
ring buffer.

Link: https://lore.kernel.org/all/20261124092447.4dbf5233@gandalf.local.home/

Cc: stable@vger.kernel.org
Fixes: 533059281ee59 ("tracing: probeevent: Introduce new argument fetching code")
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
[ sashal: Inlined the upstream memory and string helper checks in process_fetch_insn_bottom() using a precomputed addr variable. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_probe_tmpl.h | 50 ++++++++++++++++++++-------------
 1 file changed, 30 insertions(+), 20 deletions(-)

diff --git a/kernel/trace/trace_probe_tmpl.h b/kernel/trace/trace_probe_tmpl.h
index 6991ab3b9e0b9..8b80f49d840c4 100644
--- a/kernel/trace/trace_probe_tmpl.h
+++ b/kernel/trace/trace_probe_tmpl.h
@@ -96,7 +96,8 @@ fetch_store_symstring(unsigned long addr, void *dest, void *base)
 		return -ENOMEM;
 
 	__dest = get_loc_data(dest, base);
-	len = sprint_symbol(namebuf, addr);
+	/* Do not dereference NULL pointers */
+	len = addr ? sprint_symbol(namebuf, addr) : -1;
 	if (len < 0) {
 		*(u32 *)dest = make_data_loc(0, __dest - base);
 		return 0;
@@ -138,41 +139,42 @@ process_fetch_insn_bottom(struct fetch_insn *code, unsigned long val,
 	struct fetch_insn *s3 = NULL;
 	int total = 0, ret = 0, i = 0;
 	u32 loc = 0;
-	unsigned long lval = val;
+	unsigned long lval = val, addr;
 
 stage2:
 	/* 2nd stage: dereference memory if needed */
 	do {
+		/* Prevent dereferencing NULL val pointer */
+		addr = val ? val + code->offset : 0;
 		if (code->op == FETCH_OP_DEREF) {
 			lval = val;
-			ret = probe_mem_read(&val, (void *)val + code->offset,
-					     sizeof(val));
+			if (!addr || probe_mem_read(&val, (void *)addr, sizeof(val)) < 0)
+				val = 0;
 		} else if (code->op == FETCH_OP_UDEREF) {
 			lval = val;
-			ret = probe_mem_read_user(&val,
-				 (void *)val + code->offset, sizeof(val));
+			if (!addr || probe_mem_read_user(&val, (void *)addr, sizeof(val)) < 0)
+				val = 0;
 		} else
 			break;
-		if (ret)
-			return ret;
 		code++;
 	} while (1);
 
 	s3 = code;
 stage3:
 	/* 3rd stage: store value to buffer */
+	addr = val ? val + code->offset : 0;
 	if (unlikely(!dest)) {
 		switch (code->op) {
 		case FETCH_OP_ST_STRING:
-			ret = fetch_store_strlen(val + code->offset);
+			ret = val ? fetch_store_strlen(addr) : 0;
 			code++;
 			goto array;
 		case FETCH_OP_ST_USTRING:
-			ret = fetch_store_strlen_user(val + code->offset);
+			ret = val ? fetch_store_strlen_user(addr) : 0;
 			code++;
 			goto array;
 		case FETCH_OP_ST_SYMSTR:
-			ret = fetch_store_symstrlen(val + code->offset);
+			ret = val ? fetch_store_symstrlen(addr) : 0;
 			code++;
 			goto array;
 		default:
@@ -185,22 +187,28 @@ process_fetch_insn_bottom(struct fetch_insn *code, unsigned long val,
 		fetch_store_raw(val, code, dest);
 		break;
 	case FETCH_OP_ST_MEM:
-		probe_mem_read(dest, (void *)val + code->offset, code->size);
+		if (!addr || probe_mem_read(dest, (void *)addr, code->size) < 0)
+			memset(dest, 0, code->size);
 		break;
 	case FETCH_OP_ST_UMEM:
-		probe_mem_read_user(dest, (void *)val + code->offset, code->size);
+		if (!addr || probe_mem_read_user(dest, (void *)addr, code->size) < 0)
+			memset(dest, 0, code->size);
 		break;
 	case FETCH_OP_ST_STRING:
-		loc = *(u32 *)dest;
-		ret = fetch_store_string(val + code->offset, dest, base);
-		break;
 	case FETCH_OP_ST_USTRING:
 		loc = *(u32 *)dest;
-		ret = fetch_store_string_user(val + code->offset, dest, base);
+		if (!addr) {
+			*(u32 *)dest = make_data_loc(0, get_loc_offs(loc));
+			ret = 0;
+		} else if (code->op == FETCH_OP_ST_STRING) {
+			ret = fetch_store_string(addr, dest, base);
+		} else {
+			ret = fetch_store_string_user(addr, dest, base);
+		}
 		break;
 	case FETCH_OP_ST_SYMSTR:
 		loc = *(u32 *)dest;
-		ret = fetch_store_symstring(val + code->offset, dest, base);
+		ret = fetch_store_symstring(addr, dest, base);
 		break;
 	default:
 		return -EILSEQ;
@@ -224,11 +232,13 @@ process_fetch_insn_bottom(struct fetch_insn *code, unsigned long val,
 			if (s3->op != FETCH_OP_ST_STRING &&
 			    s3->op != FETCH_OP_ST_USTRING) {
 				dest += s3->size;
-				val += s3->size;
+				/* Only update a non NULL val */
+				if (val)
+					val += s3->size;
 				goto stage3;
 			}
 			code--;
-			val = lval + sizeof(char *);
+			val = lval ? lval + sizeof(char *) : 0;
 			if (dest) {
 				dest += sizeof(u32);
 				*(u32 *)dest = update_data_loc(loc, ret);
-- 
2.53.0

