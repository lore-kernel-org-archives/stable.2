Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915453;
	b=oiqa9deVya8FuZiSfo6BAmevGBVoQlTK2hrDYVfvyrO88eYmL3/fv+xHMkDNqDU1oAko
	 7yV6ypSMkeRba4ptYn0UbwkabQsB3bkDHXbkseSJo1Pv31AO0bjEHzhtIpwbC5CFSGkyk
	 smdgQh2+JVGYMhCVtx7rQf93WqIZ5jFCat3hCCliZS6Z1m+SrptZ7H9t569SZuCmK9ONu
	 1RboUvlDN8a6eZQN+XRPIQXKMwNoH1xoRYTtARqxpZkoQ0ctWgtBNHlSVay1yjno6qSXW
	 3t072MMhd4T5HC9dHMlH3emtIzya3ATByUgwQ4zf89IIJcm+wmUh7Wn0pler66+4kRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915453;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DWSm6bF7x/FIyvaoMeAJ7dTVvmrFhs45v0ViqfccAfA=;
	b=Lkfpr2e7febS5489oqevp0+SmNFOkwU81le4p+9N9pPe6m7p53B9JsOY0wV4zByO+waS
	 nQyWiZGDguKEz/4qstb2ew+QeKUkdMjuBnEGL+lxVBe8NwmVtY005ux4yEa25ocO6NjwG
	 vi/IMNn5mrM9FJYky8hWG9xsd0TXysODOMCofAWaKhlyN2ylsxQV3fvAlzw/4NRy/3DWy
	 1TeHrNtDz9V2P3yRVOV0/i//317CXsw0w2zyoRpmebb63o6fN+b2T2U+wV7bd0uJXsSjo
	 2dphtS82BGgVqqHwUIQJMmc87IEiNNzotvRQGuWiidZu6eynBTc0a4mDscDNbb/4Vww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lT9L2Gun;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7376606A325
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lT9L2Gun
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 116061F00936;
	Thu, 10 Dec 2026 15:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915453;
	bh=DWSm6bF7x/FIyvaoMeAJ7dTVvmrFhs45v0ViqfccAfA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lT9L2Gunzsj1JPu70Kqn5QZNki59hOtnB3XenFMip9NJUcxMzISfGFM3Av5TPJLlz
	 WDNTk2hx9k1bQuotmTmiPLrnL1odXOfUin9Ic0sr7LhMIARk/zigxFSUGqSl7lggyU
	 KifAhozh6yOcaOufWtgxt/sE4C0ce7EsnAMiVrhWWDAs/bOoyCpb6sAVsjbMVczYr5
	 ZeVeaa7SU2Cjvft3LYNfZJDvtFFdpxDXX+Z5dFTm0XYcqDg7YGxoyuVhpOpUsNLpyv
	 LkRSVx9cuDi3pWbKjCzDBqpFbom1Ng8XfOJM7Yo9iBCwZLR4bHVONutpkZSe7lM5OF
	 FzufGGUUq+WJg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] tracing/probes: Zero out faulted dereferenced fields
Date: Thu, 10 Dec 2026 10:10:51 -0500
Message-ID: <20261210151035.3384638-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121024-purge-anyone-4344@gregkh>
References: <2026121024-purge-anyone-4344@gregkh>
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
[ sashal: Replaced the upstream read and string-store wrappers with inline checks on a precomputed address in process_fetch_insn_bottom(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_probe_tmpl.h | 50 ++++++++++++++++++++-------------
 1 file changed, 30 insertions(+), 20 deletions(-)

diff --git a/kernel/trace/trace_probe_tmpl.h b/kernel/trace/trace_probe_tmpl.h
index 5c6a3fd1bd163..978ba6038d42e 100644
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
@@ -118,41 +119,42 @@ process_fetch_insn_bottom(struct fetch_insn *code, unsigned long val,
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
@@ -165,22 +167,28 @@ process_fetch_insn_bottom(struct fetch_insn *code, unsigned long val,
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
@@ -204,11 +212,13 @@ process_fetch_insn_bottom(struct fetch_insn *code, unsigned long val,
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

