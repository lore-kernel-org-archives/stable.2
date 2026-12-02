Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221329;
	b=0CPmv5voWLYt+GctTZpya3Y/wvIU86EBV//78S35i6WwTPt7X09w+OVhyFd/DMqIiqr0
	 UAdNhB2uq0DoaHZdX+65EU0fhqYZpFg34FdUxOCBrFl0YXiys+VxHHBUgyC5tP/tMF6hi
	 6IGLFjUnrIeFKQVz2R1DYE2cgvvk7S4+lbCQTy/yIfs0T3qcSqVBa1IPN0boZ/2tsI4Ox
	 TcxBR/jPmO96cBmOS6asjql8kbxA6IQf7QZYJFJQAQtBiNvK2+kGpubMAnSPhDUnBxtvG
	 gexGaeCpBEzr8Ngi/lBfKIrocY+aI1NN24MjhDlz0JOvU6R8MItvqIhKecw/mcZQlyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221329;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3T4i7nKXapaKBE9PXey5LYXDqWUF2F9l40RWRdW3CW0=;
	b=idMpWtkY9714QWx8144yzTGwA3obmmHuiL+myunSHJUaQFVnAprKiTUnmBexbjcJ7aUN
	 wAcGUuUD5HOUG15xmI0Psy/oeRO3Zmp+NiWAF8rOykGPO7iXv8loIjZinGv2NPV/s7baT
	 4eaDCuTQ+R+FX6yl3KvdKRzkIrJTjOiZpoUuBJ2Ti+4R3PdjGlyWie51WEtGXgX84fdZ6
	 ECjfh2NXVqQL6FoOAhbL5HHqkQMvb3Y2AnZ95xem8LtkeCzJazvjy712k8i4Stsi0BPtS
	 G6zSb1rksH/+wXFP/NeDlsOnh7/6KeJ9DkiCGsC19BVgsr/+kGfCdWwAmRhI1NHdbRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r8zrVZbU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8100A606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r8zrVZbU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B283E1F000C1;
	Wed,  2 Dec 2026 14:22:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796221329;
	bh=3T4i7nKXapaKBE9PXey5LYXDqWUF2F9l40RWRdW3CW0=;
	h=Subject:To:Cc:From:Date;
	b=r8zrVZbUq/UeLpl6JxUPZVbmVo8Mnr+lCdDlryNlnIw0ytzFDcifzzFTCXUDCPWsU
	 50Z+KQrQSy6FhJAHm6KLWiJa9sZGLodR4+XaWiEbhKtfLD7l9vQN3Ng7wTYw/IzUut
	 wfGtZbuVrL6uNHPKih7AH5gvyxVGxD4UfxKg0q1I=
Subject: FAILED: patch "[PATCH] ring-buffer: Do not check si_mem_available() before deferred" failed to apply to 6.12-stable tree
To: amachhiw@linux.ibm.com,msuchanek@suse.de,rostedt@goodmis.org,vdonnefort@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 14:40:16 +0100
Message-ID: <2026120216-washbowl-lunchbox-031a@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x abf7185109d3986c1f945641d2fb20e44527f7c6
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120216-washbowl-lunchbox-031a@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From abf7185109d3986c1f945641d2fb20e44527f7c6 Mon Sep 17 00:00:00 2001
From: Amit Machhiwal <amachhiw@linux.ibm.com>
Date: Thu, 19 Nov 2026 00:02:35 +0530
Subject: [PATCH] ring-buffer: Do not check si_mem_available() before deferred
 init completes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index 0a1c7f98159e..a5a0adc934fa 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -2468,8 +2468,17 @@ static int __rb_allocate_pages(struct ring_buffer_per_cpu *cpu_buffer,
 		 * memory. It may not be accurate. But we don't care, we just want
 		 * to prevent doing any allocation when it is obvious that it is
 		 * not going to succeed.
+		 *
+		 * With CONFIG_DEFERRED_STRUCT_PAGE_INIT, si_mem_available()
+		 * will reflect the actual available memory only after
+		 * SYSTEM_FREEING_INITMEM.
 		 */
-		i = si_mem_available();
+		if (IS_ENABLED(CONFIG_DEFERRED_STRUCT_PAGE_INIT) &&
+		    unlikely(system_state < SYSTEM_FREEING_INITMEM))
+			i = LONG_MAX;
+		else
+			i = si_mem_available();
+
 		if (i < (nr_pages << subbuf_order))
 			return -ENOMEM;
 

