Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047219;
	b=wkMS2iS+MCjC399ReD5L0QehTslV1eOtOd2i7c5COsMF793yKnV2mJ9TjTcCDUJRYMWJ
	 m2mOM5xPpbRDOfccUqNUpvqRF4hu4rQCcIyHgt8Ety9zrnBiWmHEe966JQLoe4xmnbxBd
	 oM2YrVmCdRTuH8LVGJXYK19Un0805pWqy7rm15p6tGlGPalsrtE1jBTGu0IQjaoFqXK10
	 VaY4G+UoW6wRiI+CUrYE1xQzubw46285eKtsCWw+VNqXNQu1MTnebOR+8H1FE36uVhRmp
	 MIpdwzgzlCb6jLI9LzSCCIuRRFQFuSe7cur/7SLNgS/bjZfjwdsYDEXbkyUSsRtXzeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047219;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=GKuV8RVMeWl6Jl+4wkjwYrX0DYjR0m8f9F1tD4uK/Qc=;
	b=SztFgZZST0kvadK2EQ8VDIGgef+/h6rhBORb8gR2jF6CjnMxF+7vrON3iemrMZg2C1dM
	 qqbK4PvBaktulybBOJDdFcTeAAx7QeSHtEd+iravGJ/9IVEa4NkoKhCGNwvYOzibZY7Zq
	 OnNd+P3byw+nCpGMBT7z3DPKSTdlqq78PGM+RfVv/1AgMSFXF5Ew4YG1YeWDWxLzreXCF
	 5yp9EnM1GnO1scSOMGf+1mNZoNb9ZXik3+KsprCaaX/WGrFoB87xBygOgdPo+co2h90lS
	 giZKbJ9bDiCiTkq0bzVVB08xAoKRBYxs+dBv+CKpl2VMF5usZcUBVN1/3BackDnGr1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WX5e86dc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 185B8606A339;
	Mon, 30 Nov 2026 14:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WX5e86dc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C14C91F0092A;
	Mon, 30 Nov 2026 14:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796047218;
	bh=GKuV8RVMeWl6Jl+4wkjwYrX0DYjR0m8f9F1tD4uK/Qc=;
	h=Date:From:To:Cc:Subject:References;
	b=WX5e86dcdo0xOwAgp28XBClS4W2+rONMo0K2YZZs3aaz7/CJFR976xkunybrzRDcr
	 HriWu+NjhQljuajVw3zlXB/Azc7tbzhWI0oqAoh8our54K8ci7B5CtxDpKfL5R4raw
	 MPJJr1CjeJ7hGULtGoBcOkP5pzkejc+fD+xWs1oj5eulNOgpBEa9famLEtgOzv/Bug
	 DZiDVqmCw7JSKpqzIWwbr5KSCJqZ3UIusMjO1O9lXAWuGxJCGp1sAnNsBKpUgIMw5J
	 5ubArS7qEQC2F1ehmT+F41L8eP+LW7JiP/3CyGZiafDI6AiqNdBnrmapVTl3pMIXev
	 BkUI5aBIYdkyw==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xY1vW-00000009Iat-04ej;
	Mon, 30 Nov 2026 09:00:18 -0500
Message-ID: <20261130140017.823497528@kernel.org>
User-Agent: quilt/0.69
Date: Mon, 30 Nov 2026 08:59:50 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Beau Belgrave <beaub@linux.microsoft.com>,
 stable@vger.kernel.org,
 Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [for-next][PATCH 1/5] tracing/user_events: Handle ioctls from 32-bit tasks
References: <20261130135949.755499997@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8

From: Danish Khateeb <danishkhateeb03@gmail.com>

The DIAG_IOCSREG, DIAG_IOCSDEL and DIAG_IOCSUNREG ioctl numbers are
defined with pointer types, so their size field is 4 for 32-bit
userspace and 8 for 64-bit userspace. user_events_data has no
compat_ioctl handler, so on a 64-bit kernel every one of these ioctls
from a 32-bit task fails with -ENOTTY and such a task cannot register
any user events.

struct user_reg and struct user_unreg are packed and only use fixed-size
fields, so they have the same layout for 32-bit and 64-bit tasks. Add a
compat_ioctl handler that maps the 32-bit ioctl numbers to the native
ones and passes the argument through compat_ptr().

Cc: stable@vger.kernel.org
Fixes: 7f5a08c79df3 ("user_events: Add minimal support for trace_event into ftrace")
Link: https://patch.msgid.link/20260928171424.199202-1-danishkhateeb03@gmail.com
Assisted-by: LLM
Acked-by: Beau Belgrave <beaub@linux.microsoft.com>
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_events_user.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/kernel/trace/trace_events_user.c b/kernel/trace/trace_events_user.c
index e29e1c772aa7..9cf786a422c5 100644
--- a/kernel/trace/trace_events_user.c
+++ b/kernel/trace/trace_events_user.c
@@ -8,6 +8,7 @@
 
 #include <linux/bitmap.h>
 #include <linux/cdev.h>
+#include <linux/compat.h>
 #include <linux/hashtable.h>
 #include <linux/list.h>
 #include <linux/io.h>
@@ -2749,6 +2750,36 @@ static long user_events_ioctl(struct file *file, unsigned int cmd,
 	return ret;
 }
 
+#ifdef CONFIG_COMPAT
+/*
+ * These IOCTLs encode the size of a pointer and thus change their numbers
+ * between 32 and 64 bits. The structs they point to have the same layout.
+ */
+#define DIAG_IOCSREG_COMPAT	_IOWR(DIAG_IOC_MAGIC, 0, compat_uptr_t)
+#define DIAG_IOCSDEL_COMPAT	_IOW(DIAG_IOC_MAGIC, 1, compat_uptr_t)
+#define DIAG_IOCSUNREG_COMPAT	_IOW(DIAG_IOC_MAGIC, 2, compat_uptr_t)
+
+static long user_events_compat_ioctl(struct file *file, unsigned int cmd,
+				     unsigned long uarg)
+{
+	switch (cmd) {
+	case DIAG_IOCSREG_COMPAT:
+		cmd = DIAG_IOCSREG;
+		break;
+	case DIAG_IOCSDEL_COMPAT:
+		cmd = DIAG_IOCSDEL;
+		break;
+	case DIAG_IOCSUNREG_COMPAT:
+		cmd = DIAG_IOCSUNREG;
+		break;
+	}
+
+	return user_events_ioctl(file, cmd, (unsigned long)compat_ptr(uarg));
+}
+#else
+#define user_events_compat_ioctl NULL
+#endif
+
 /*
  * Handles the final close of the file from user mode.
  */
@@ -2799,6 +2830,7 @@ static const struct file_operations user_data_fops = {
 	.write		= user_events_write,
 	.write_iter	= user_events_write_iter,
 	.unlocked_ioctl	= user_events_ioctl,
+	.compat_ioctl	= user_events_compat_ioctl,
 	.release	= user_events_release,
 };
 
-- 
2.53.0
