Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358364;
	b=SCWRbcykdBsUYCGfe6qd3VGkahNQJMUCWxpFHdDF60WCMYamL9zsAR/8j3mTEvAfxeK+
	 WZ2TP5kckbgF9gUG+XQuAnb5bxnx4VW3T0vG7Dc+WUT33Zh0kcYwwGCyJr1AQ+DCFQvtY
	 zlwGbBjyarXacNY/olkK5J5I+uoXHw3dd1hDOuLm6XiDJwjhWkjwE10ZrdZ9UnBduvl54
	 nFOnVBDXqUumPblPmgp1s0DOVX7+MY+zbX1k/cD5UTX+iGYIG+tokw0ooMzHgl/gkajZ5
	 UAHYTcxTGbvLkXAUIhXCsL5bSbIQHiH3kiGxRwOM2Eu1RbNatyGSEw0jfdng23qmuBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358364;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=diBCWaLx8C4lf3DUrCDRWt6yA5xxr/3C9n2bslNkLlo=;
	b=ZYDxb6aYhG5YmyFRNH8IXL5YZ449u4cm99GifheuHVf4lp59LlzQ6He7O0v/kv6GLqTd
	 ZLq8ZQc7+51BOhe1XQRBoGuF85sDHav/V3/ktmnWNrcgPGr2OcJHVSxq3eQfilNwz1sAp
	 1GkB0x5CQn8YBjrpcZOt9kkwcaq8arwt1WbiUErU6buMpCaFwUST2f6syIM2+tXgj50D4
	 tyZmIc4XvxHngAQzFn86TR5rOd75F7kF8gSgQLycAXiEPFbyW/C6Qa/9DFUWj2XvKWBM4
	 1hlQgW0ahLP1ZPHS4ytBkWLYHhm+3/jkvYd9T95bn0mqRek5gZjIV/CXmnGWYlyt9uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=As8P3IOX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD29606A680
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 04:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=As8P3IOX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D62B31F000C2;
	Fri,  4 Dec 2026 04:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796358363;
	bh=diBCWaLx8C4lf3DUrCDRWt6yA5xxr/3C9n2bslNkLlo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=As8P3IOXb6knbC9vBXp/2W6ahIHn8wb1IV2iRXe+XYUaxwwvGHbyF/WFUDFUtLhdB
	 HF8SQNQ8JqLjSTMNS/15F7spjufvrGVqm2f6sjw5paXYmWBv3N1D/INkB0PSCRB3pZ
	 J+9gspldYRSfxDqxTkuZOyKbN7kTyBHpzWGgkzGiVu35Syqo3clON/kSv56OzwksU9
	 UYLlu6aPPNqDOlzxf2iatmUZKir+M7t964GCfcCXoc50AXuMCcutB8Me2DBrz3AZYS
	 AW6vFgWHFj1rspcm50dJ08YUqccoeuaJy3HT61EEiecYyYtEoL0LGckXaAjIhRS7g6
	 VMzDy99ZGV6nA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>,
	=?UTF-8?q?Michal=20Such=C3=A1nek?= <msuchanek@suse.de>,
	Vincent Donnefort <vdonnefort@google.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] ring-buffer: Do not check si_mem_available() before deferred init completes
Date: Thu,  3 Dec 2026 23:26:01 -0500
Message-ID: <20261204042532.2593268-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120215-snazzy-reflector-835e@gregkh>
References: <2026120215-snazzy-reflector-835e@gregkh>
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
Content-Transfer-Encoding: 8bit

From: Amit Machhiwal <amachhiw@linux.ibm.com>

[ Upstream commit abf7185109d3986c1f945641d2fb20e44527f7c6 ]

With CONFIG_DEFERRED_STRUCT_PAGE_INIT=y, only about one memory section
per node is initialized early in boot (16 MiB on powerpc).  The rest is
initialized on demand by deferred_grow_zone() when an allocation would
otherwise fail, or later by page_alloc_init_late().

Until then NR_FREE_PAGES can be close to zero, because early allocations
(SLUB, vmalloc, ftrace records) use up the first section.
si_mem_available() is derived from NR_FREE_PAGES, so it under-reports.

__rb_allocate_pages() returns -ENOMEM when si_mem_available() is below
the requested size.  This check wrongly fails the buffers allocated for
the boot CPU in early_trace_init() and for secondary CPUs in smp_init(),
both of which run before page_alloc_init_late().  The resulting boot log
shows:

  ERROR: Failed to allocate trace buffer
  ERROR: tracer: failed to allocate ring buffer!

Skip the check until SYSTEM_FREEING_INITMEM on
CONFIG_DEFERRED_STRUCT_PAGE_INIT kernels.  The allocation itself still
fails if memory really is short.

This is the second half of the fix for the early boot crash reported on
ppc64le KVM guests.  Commit b3b974008388 ("tracing: Do not initialize
tracefs work if tracing is disabled") stopped the NULL pointer
dereference in __find_event_file() that followed the failed allocation.
This patch fixes the allocation failure itself.

Cc: stable@vger.kernel.org
Fixes: 2a872fa4e9c8 ("ring-buffer: Check if memory is available before allocation")
Link: https://patch.msgid.link/20261118183235.63310-1-amachhiw@linux.ibm.com
Reported-by: Michal Suchánek <msuchanek@suse.de>
Closes: https://lore.kernel.org/all/arYskzbiaNzBR9MD@kunlun.suse.cz/
Reviewed-by: Vincent Donnefort <vdonnefort@google.com>
Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
[ sashal: Adapted the fix to this tree's flat si_mem_available() check at the top of __rb_allocate_pages(), without upstream's branch chain, subbuf_order shift, or deeper indentation. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/ring_buffer.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index dcb762664ce73..104ceb7e1135d 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -2336,8 +2336,17 @@ static int __rb_allocate_pages(struct ring_buffer_per_cpu *cpu_buffer,
 	 * memory. It may not be accurate. But we don't care, we just want
 	 * to prevent doing any allocation when it is obvious that it is
 	 * not going to succeed.
+	 *
+	 * With CONFIG_DEFERRED_STRUCT_PAGE_INIT, si_mem_available()
+	 * will reflect the actual available memory only after
+	 * SYSTEM_FREEING_INITMEM.
 	 */
-	i = si_mem_available();
+	if (IS_ENABLED(CONFIG_DEFERRED_STRUCT_PAGE_INIT) &&
+	    unlikely(system_state < SYSTEM_FREEING_INITMEM))
+		i = LONG_MAX;
+	else
+		i = si_mem_available();
+
 	if (i < nr_pages)
 		return -ENOMEM;
 
-- 
2.53.0

