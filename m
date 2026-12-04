Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796359168;
	b=1AhZ7Xzr3Mwvcozc+HctjJ+FnMP0je9qXaoniAkCklVMwQYW6BcNhgiVvF08BbWmpHml
	 DVwDjxu3nlusLPiovfC+gsCrXj+Y0TaLBCt++dMDQpTm8VlUgHfQQx/rcfmlz2GwVOXTa
	 v68bHX/rGr+2yxxy6MKGud5x8WwDMMOJr0ns2FEu2GoUU/1TjNyYf0FUi9a3yM2OqrY9t
	 NWMgNqipy5+2HmMKBPy6nUUJyR6bC/zYmdIDEuwCHFCpc9sXDqG0Wj7Kdg5SI1p9EKPeQ
	 OYxTQCf2IZmFHUp/i9NDTQhHVCUG03IAA89EzlBw50uyOBqOP05jGLT+6pSAuaOT9Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796359168;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SuSY3FyMDHejDZxXsE5zoKv2j3+aPSHRRF8N1osNvPs=;
	b=0FWDQE5cSDZve432icRZmA6XjDilDTHiCPIpnG4oXf/EL1hhIGA6NSBfUcQgaUs4bFXj
	 6GMLlyJ7SadbZlLriKGp8Z4d5gAZBL2ZuYK+G18OAFkjppp45j4Siei0jc35fYqCYPEP2
	 3VemmYhnfOZTnVo+QffzDlR+hivnPO+qo2AMRZHOn0Dbj6JUWrEBS5ZPaXHa0ytoTlWvW
	 XXwdkHRgB12dgD0TruApPLWDYdYdXad0hqKSZHHtvUGHSN/ankEwiQFvkh3lsR+SngV9Y
	 e9mTNlMuNXBP/aDOWWQp0jfnaeMGXyfBFty98YvhzHSBmUjcOCWpshU7uju1uwTP8bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIvCpqzW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4194606A681
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 04:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIvCpqzW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A95971F000C2;
	Fri,  4 Dec 2026 04:39:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796359168;
	bh=SuSY3FyMDHejDZxXsE5zoKv2j3+aPSHRRF8N1osNvPs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nIvCpqzWbz3beiCbI93FO3LMhfF4WkPOSZDfgcImBK5iFLGohv4dvKHCtqgrYloIs
	 Nh70lAo2uuxg3guRF6PBvFAv53r3TZtpzVn/ej3GWeyKqfWEF8Kau/Nr/8N14HCjem
	 W81GPSkB5IfgpZ1+4B7hSrPBsGHjAvzjo5J2n/A9av3RmHEBbCknSAuPjAS7N8EK//
	 84b47SzmX04TYgLN0x0bxudyxZilwTC98uJbkoNWFt/6lAE3wiFioCpPuCHPhwf27z
	 zFA1BMiY0QBr+yhHVmp16x5Zyc05+5lZwb532wSaQDsOlCz+y1DLN8cxRAuxezJFro
	 MIk7R+Z7GLm+w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>,
	=?UTF-8?q?Michal=20Such=C3=A1nek?= <msuchanek@suse.de>,
	Vincent Donnefort <vdonnefort@google.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ring-buffer: Do not check si_mem_available() before deferred init completes
Date: Thu,  3 Dec 2026 23:39:26 -0500
Message-ID: <20261204043705.2636295-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120218-autism-encrypt-e49e@gregkh>
References: <2026120218-autism-encrypt-e49e@gregkh>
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
[ sashal: Adapted the hunk to the older __rb_allocate_pages() code, where the si_mem_available() check compares against nr_pages with no subbuf order shift and sits at a different indentation. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/ring_buffer.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index a36f1e411d3b2..6f81707d942cb 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -1648,8 +1648,17 @@ static int __rb_allocate_pages(struct ring_buffer_per_cpu *cpu_buffer,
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

