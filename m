Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.182.66.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795954669;
	b=J8UCIo5FNb9RCY3bpXoZ6DpOTQEdmE23ojB8nEYXVzvTcJ0OxXZbIjf/9W1Kzk+sLWeX
	 aOVa+e5ULZnIg6fY/SyKaEX6m5vVJIX3P/HPwtODuV5kx5cLFS2panUDQmmfdwQMXdGP0
	 9aKt0AW9sY4dWKiNgG2WzwixhBTt6dngmnxYNo6uxEtCWoZMsgARcjrVrMbcl/SV01FS3
	 os7kAJJ9sgriZ0I/tx2JqVG5Jw+pZ5vl4QkKCa3nsNCH68wk6z9cYIIj5PPppMiLGZgz5
	 EgeEuuV+ibHyYGwSkQz9OI7ycKMF7XN8Px2nNsJlizPqKoxlWw7NrIdNMDHM3sLHRPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954669;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Spamd-Result:X-Rspamd-Action;
	bh=+xTy4LQx+o6jXr0jgGZdg9068xyoJrT/fXGmNfN7Sjw=;
	b=ggq11okpyzuOJcmsP6cBQ2OS0MnLvaKzIO3M6tNpEeik40JidgSYIBmRquYKI4XLD3Iw
	 u7FuOGOfvipoZmwD0pc0ZaSVDDda+HZx2UiQj3vgeILs8LumbZBQOUnSwdIlJh3Xjz3gl
	 tIPhGioU4OB4cud5/fgrDR9boMhFWc8mI6tGFjxsZKlzOlh8TCKiq2KpSruakfMntIyeL
	 cHnSrQYfU0wbw9hTnO6CdPU/XrOPHStMkFc79PEalkvDkHxh9VdVr6/Uo2CHxvTBDcKF9
	 7sfN6f4uChJXniOhkAtKYUcxAzF0LwHu9unY05nc2jwSX7n5TFpdD1wu9uFVX5xim6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aosc.io;
	spf=pass smtp.mailfrom=aosc.io;
	dkim=pass header.d=aosc.io header.i=@aosc.io header.a=rsa-sha256 header.s=default header.b=HCZYT8ih;
	arc=none smtp.remote-ip=217.182.66.161
Received: from relay3.mymailcheap.com (relay3.mymailcheap.com [217.182.66.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AFF606A31C
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 12:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49AFF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aosc.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aosc.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=aosc.io header.i=@aosc.io header.a=rsa-sha256 header.s=default header.b=HCZYT8ih
Received: from nf2.mymailcheap.com (nf2.mymailcheap.com [54.39.180.165])
	by relay3.mymailcheap.com (Postfix) with ESMTPS id 9F458407D0;
	Sun, 29 Nov 2026 12:17:39 +0000 (UTC)
Received: from mail20.mymailcheap.com (mail20.mymailcheap.com [51.38.223.107])
	by nf2.mymailcheap.com (Postfix) with ESMTPSA id 549A740070;
	Sun, 29 Nov 2026 12:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aosc.io; s=default;
	t=1795954653; bh=+xTy4LQx+o6jXr0jgGZdg9068xyoJrT/fXGmNfN7Sjw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=HCZYT8ihVWRmHQmcqsDUwf7b1U5/dd5e8s4TqDZJGkfzeo5/eshvJhZ0gkYVBOFui
	 LFOevmJg1ZqZUnV0D1O+5+LIHI3JfEkQXhcGti9T8v6ZSBA9MCYDgwtJs0Y3iI8DqH
	 yeRURxk0rEaCUeJq9feuhDB5sJ0Rj8gz4vbxHXeM=
Received: from aosc-loongarch (unknown [113.200.174.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by mail20.mymailcheap.com (Postfix) with ESMTPSA id 9CDC7E1FF7;
	Sun, 29 Nov 2026 12:17:31 +0000 (UTC)
From: Haoyu Sun <shyliuli@aosc.io>
To: shyliuli@aosc.io
Cc: Hanlu Li <lihanlu@loongson.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] LoongArch: Enforce 16-byte alignment for rt_sigreturn() frames
Date: Sun, 29 Nov 2026 20:16:52 +0800
Message-ID: <20261129121654.47697-2-shyliuli@aosc.io>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129121654.47697-1-shyliuli@aosc.io>
References: <20261129121654.47697-1-shyliuli@aosc.io>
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
X-Rspamd-Server: nf2.mymailcheap.com
X-Rspamd-Queue-Id: 549A740070
X-Spamd-Result: default: False [1.20 / 10.00];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	MIME_GOOD(-0.10)[text/plain];
	R_SPF_ALLOW(-0.10)[+mx];
	R_DKIM_ALLOW(-0.10)[aosc.io:s=default];
	LOCAL_OUTBOUND(0.00)[];
	RCVD_COUNT_ONE(0.00)[1];
	ASN(0.00)[asn:16276,ipnet:51.38.0.0/16,country:FR];
	MIME_TRACE(0.00)[0:+];
	R_DKIM_ALIGNED(0.00)[strict];
	TO_DN_SOME(0.00)[];
	DMARC_POLICY_ALLOW(0.00)[aosc.io,quarantine];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[aosc.io:+];
	RCPT_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Rspamd-Action: no action

On LoongArch, get_sigframe() and extframe_alloc() align the rt_sigframe
and sctx_info records to 16 bytes, but the rt_sigreturn() path does not
check this alignment. However, the retry touch logic such as in
protected_restore_lbt_context() relies on this assumption, allowing
userspace to craft a misaligned signal context and trigger a soft lockup
in the kernel.

Follow arm64's approach and reject misaligned frames early with SIGSEGV:
check IS_ALIGNED(regs->regs[3], 16) in rt_sigreturn() and
IS_ALIGNED((unsigned long)info, 16) for every record in
parse_extcontext().

Antigravity assisted with code analysis, checking alignment handling
across architectures, writing the reproducer, and translating this
commit message.

Fixes: bd3c5798484a ("LoongArch: Add Loongson Binary Translation (LBT) extension support")
Suggested-by: Hanlu Li <lihanlu@loongson.cn>
Link: https://github.com/AOSC-Dev/aosc-os-abbs/issues/18594
Cc: stable@vger.kernel.org
Signed-off-by: Haoyu Sun <shyliuli@aosc.io>
---
 arch/loongarch/kernel/signal.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/loongarch/kernel/signal.c b/arch/loongarch/kernel/signal.c
index d4151d2fb..4ea6138c5 100644
--- a/arch/loongarch/kernel/signal.c
+++ b/arch/loongarch/kernel/signal.c
@@ -700,6 +700,9 @@ static int parse_extcontext(struct sigcontext __user *sc, struct extctx_layout *
 	struct sctx_info __user *info = (struct sctx_info __user *)&sc->sc_extcontext;
 
 	while(1) {
+		if (!IS_ALIGNED((unsigned long)info, 16))
+			goto invalid;
+
 		err |= __get_user(magic, &info->magic);
 		err |= __get_user(size, &info->size);
 		if (err)
@@ -907,6 +910,11 @@ SYSCALL_DEFINE0(rt_sigreturn)
 	struct rt_sigframe __user *frame;
 
 	regs = current_pt_regs();
+
+	/* Signal frames are 16-byte aligned by get_sigframe(). */
+	if (!IS_ALIGNED(regs->regs[3], 16))
+		goto badframe;
+
 	frame = (struct rt_sigframe __user *)regs->regs[3];
 	if (!access_ok(frame, sizeof(*frame)))
 		goto badframe;
-- 
2.56.0

