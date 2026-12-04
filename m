Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358600;
	b=rhT1vqP4Jusf4KCjZYvHKC9lfLAeaweyDQmqUZawYN/plNJxBPrqcGDmmKNEUljLaKbY
	 z/T4E6zCICaOmgtbmyW/dDvSTHhdmALDIncac1ztAr5gbtT7kWn3iuEu4tNwmQbGjvCmR
	 qxMq6/09dzlon6OWIlLQhcdh8G+Zkom1X8RZPMecWdbcuIaHZOA+3kiRwlFpZ7GZRG2zq
	 BL4spE6LmmsneHjSy/IdLDcmUUcBPqW96NFSqhOD3bgi3kcP9M+oFjl5sgGNI3fhwjB3Y
	 vL5+Obs3XwBCK3Q+tIRec9afgw6OXTafuKLXj6uQ8vq9zXyc19Q+nwW6i1ECYYESr5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358600;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pjkE1W67wmdmN2COpsS9R+4UpYiIH7OpvxZI79ZhxPU=;
	b=2BD4epwbzhOkXL64RI+CMkqRQ2aSgT3JjnyaAr3j8K7u+KYFQzr6B+DOShQOag6QdSbL
	 eSl9DGXuYihue5koWnRZ8wTr9G7IVQ9BN9uyd7TvMOGN4Fav1LaqTJfSTVznckOJHlxPA
	 rg6+sQIBqlKOSfYrLQ8Jo9YahtuWrYkUAlkE70Fsr8+xAY0LZ1/LSZnEqXnSjvhww53GT
	 ZREYPzE/b8vo/82SwntREnQIs7D48RZU0o7X62mfvD38Gqq07XS7NrXU/R4xpFvLDwljv
	 orp6z2Z85eFKJQepnSRHgAf0TVrfyRZhk7b1OMpCF1ofRcGR5GDt1ksOZi2jCzYsEOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kuoKB4pr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD863606A33B
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 04:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kuoKB4pr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC7721F000C2;
	Fri,  4 Dec 2026 04:29:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796358600;
	bh=pjkE1W67wmdmN2COpsS9R+4UpYiIH7OpvxZI79ZhxPU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kuoKB4prMGBld0wtRVoidgx0hIO/bs7A2AZSlvOKxVECcfYxVqzT+xmc10/iZDHr9
	 fJg1lPtW2y0PMYBIHOJFkg5/en4jEhirunQboH702GF8Sc/2DwsvDKLpD8adnmtZBu
	 vZs0i0/zENZEIKVVBLP/Y2sxnUCdsAWEUlC9YGVDdsprA6Gb33ha0pPyPCdI54vTjO
	 9Cq6tN7zJPR2cUqgded4Tg0BLqK9DALCqT+BYNvzonXO7+zDGyuByge1VDwqV2A75d
	 7Om3mkpYpBbHxsiQCK0BOfl3gXfFX9irT2367xSrEc608y6M+4WBsqVI47KwvFSdRv
	 Vx6DDxa+WiXtw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>,
	=?UTF-8?q?Michal=20Such=C3=A1nek?= <msuchanek@suse.de>,
	Vincent Donnefort <vdonnefort@google.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] ring-buffer: Do not check si_mem_available() before deferred init completes
Date: Thu,  3 Dec 2026 23:29:58 -0500
Message-ID: <20261204042930.2611616-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120216-washbowl-lunchbox-031a@gregkh>
References: <2026120216-washbowl-lunchbox-031a@gregkh>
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
[ sashal: adjusted context for an older __rb_allocate_pages() layout, where the si_mem_available() check compares against nr_pages with less indentation instead of nr_pages << subbuf_order. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/ring_buffer.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index a203c19cebce2..1d2580f923cf9 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -2150,8 +2150,17 @@ static int __rb_allocate_pages(struct ring_buffer_per_cpu *cpu_buffer,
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

