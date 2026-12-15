Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373007;
	b=o4UsfcMrmZK/Vb13atX7FQz83zlJsAL37pUgXbVV0ESRonoIHwdEI/znc46lPZVTdMuz
	 ALbOeAtrrwhI8rG0Bcreg8qbF0s3FOP0VUKTsEpBWI/XPNs/zyrujw7m0TQYNAQNdRNSV
	 tMqCKQE85pyJrItlIAv/5CuVoVwWH2pHpqR2JWfYKb6JJR/Zk4PEO/7bYJdMBOLp8mdmG
	 FAXHMmQ3ic+eHCMML2GMqDGSYuF6I5g2bENHO/BWhWrhJPqxdmD0xxOM9Toyfp82wzGBj
	 DvU67kqFLutoKOr3NmHsN1hWQOKl+VQ2zGVmRV5pqANjSQMVtnmuhitj6LsEB29WZfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dGvcv2mkqWAYRkCjQMMAPAPSvrGVRWquddgm6/bxfPQ=;
	b=l7b+4NbLd8eQkxdaMTd8GIFIpABohL4J5QRr/UvkDp/1HI3PELxMemjAzAVUEwm6KMGM
	 mkb3sh/thv9QDMG4FIFZGzzEBlvfKGb55n5P5dGxR/zn/Hm6beg+w/lykeYxwKrkp647m
	 75kPTGaJu8YyuRuLn+SDlud+SsspnIWmI6M0QABE6GNyHx50q5WdaVXzbf1aASVAYdEA4
	 +Hbx/P3YZJNIWJ6hArY+sNvzj+bc+sTDOvh5HSU/7hH4DaaksO4epx8uFkNLSdc5j5fdz
	 csrIcoibIRAWQc4qtBvS/sjAu7YRAiY4G3YCjmRj79oJyd5ie6lLNuyRTWAy2zr7YdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpH+URkH;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF36606A322
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF36606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpH+URkH
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55f5dd35dd8so13211201cf.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797373006; x=1797977806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dGvcv2mkqWAYRkCjQMMAPAPSvrGVRWquddgm6/bxfPQ=;
        b=tpH+URkH5RW9nlPne0zo8TmStnfKa77M1+kIFUGc8FLl3L5gsf5yaMcl7PxS/BRR89
         VTNKWhI3eFzsghWF8Je968hx3d4V2S+WbuID+tdAhkDtzRVLZrimKa9ZvWbiqdf2fNrs
         HTr4DnV1zeZVoN+l+AXFMLLlDC4p1BiwDDbX/QM2GkrrTUfjyOdeOX5bH87DxLLi6Q20
         NNzhdTsYVwgqK7qbqYg5liA59GHCfW0zo7I9FfoD3HLHeJMKrFg3cs/kjcL36z0UnlHe
         IdvGKPMMhHOdCnb2aAAHH6UzVy8gu14bJaidsZmBEu2FLFaaMIADIBC58zFYoOVMoMS/
         ocTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373006; x=1797977806;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dGvcv2mkqWAYRkCjQMMAPAPSvrGVRWquddgm6/bxfPQ=;
        b=Ya6WpQD52Ve6ntHk8MV3K5E2+BBjVz+K3zT1T9xAV0J98KgYNejNUjC53dH7HLt6jI
         D5XKLJFd+5DZRwu+x0Ta5SGpHeOEq/NnyidLrVGMowlCwzn7+c2i+FOHnjlvy10tmXyt
         bfoCp/bh7zzMakVymYhlIG7HDyWMLu8+3opuooyJbVxlMHA/1LMC4r9dvx183emPkOfj
         lSFPLbqWdXX9vW7qwm2VHpeAWWBibZozy060zNIyYc0yViItRDfxFy7EQodubWKQvLRz
         lAXGqPOV5QvLyj0eB2EWAYgPgOpJzyNalpPkd/41VAN7lxs3VlsU/MrSbBHbP5eIB/yg
         aBqA==
X-Forwarded-Encrypted: i=1; AL+hErGhSleeKPIXflzPCDgnJioUp72i0nrnFF61rrShlvmCV27S6VH1Wy+MKW6HZ8tMlQAoG9fRors=@vger.kernel.org
X-Gm-Message-State: AB4q+uF82qF3I95HXQHTfW61UcQ5ETZGkEUgFxYjUa+WRtlYqlvUtGo0
	SooIl98hVMIEdY/6xxnUmYsmhd1Qw1buC4OYpMC4ac+AVHw0fCdOD17u
X-Gm-Gg: AZFdTZcjiVy4Vsls7g9hCpunQbO68M4TXTzMnjQMCHrThVexJC+Dzxbk/6yihclyFbu
	qyMKyUHntvA5+O2CHtY16Lc6eNe40qUg+GQwgDfr0R5J7JKM+VGH/5hxoLE6xke9WrRcomGGDAJ
	V9Jl5D0Xs2835lrJESrHbWPRU2yQ7FeetJ4oAomW57fMNhWdYmkygbBrC+OQbIXBQ6ko77SABJl
	wimOeUbvM31viHyPwcNI9s/NLCXlAE9dJsffyfd/lUtITHNapKI5MYl7SZUs54uxBbYUbFL9YMG
	IM/J6cQCF6F1LGD61u3NWnGi5QV6oJ6u4TzYA86hz/pFqetnHCck+QVCaxKh3KRKkPc07Jhi0Fv
	UeN9T1/EBcOiiUKbwszrfifBTcb7XxSu4Ep3cH0OoYmDSuDav11AsnK1gGJmz75fMt+GaK+TaMq
	FPMQfEdIhzFOQD/WHt+w+YyDmczusexT6kvg7i8beE4Ne1t0xzKtsyIyRx0ByouC9+H5qvtxw2s
	yy/M2cbikUZYnGGcIm/6A4/JujrsyKYgqC6ohISzf8jKZO4GRooAYGa/ZuKm3vGkPMJGxG5vmjS
	wZGLrP8i6D97Lj3yUgCMh8JSRb9Xlhx+QITpIOKppxF1xhMfAcdvlR+PiffZW59k1Hdn568bKGJ
	EMrDUlG57Xh+EE73xaym38b9eQ814qWgscepykcT5OAaTIzw=
X-Received: by 2002:ac8:6897:0:b0:560:2a64:ee7c with SMTP id d75a77b69052e-5603db20b2bmr13428371cf.7.1797373006198;
        Tue, 15 Dec 2026 14:16:46 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08702fsm4820591cf.7.2026.12.15.14.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:16:45 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] uprobes: Fix 32-bit offset truncation in find_active_uprobe_speculative()
Date: Wed, 16 Dec 2026 01:16:43 +0300
Message-ID: <20261215221644.79-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

find_active_uprobe_speculative() computes the probed file offset as:

    offset = (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
             (bp_vaddr - vma->vm_start);

The shift is performed in unsigned long before the cast to loff_t.  On
32-bit kernels pgoff_t is 32 bits, so mapping offsets at or above 4 GiB
lose their upper bits.  The speculative lookup then searches for a uprobe
at the truncated offset: if a uprobe exists there in the same inode,
handle_swbp() treats the trap as a hit for that uprobe, runs the wrong
consumer, and emulates or single-steps the wrong saved instruction from
uprobe->arch instead of delivering SIGTRAP (or handling a real high-offset
uprobe).  If no uprobe exists at the truncated offset, a real high-offset
uprobe misses the speculative path and falls back to mmap_read_lock().

Use vaddr_to_offset(), which casts the page offset to loff_t before
shifting and matches find_active_uprobe_rcu().

Reproduced on a 32-bit i386 kernel with CONFIG_UPROBE_EVENTS=y: a uprobe
is registered at file offset 0 (on a nop instruction), the file is mapped
at offset 0 and at 4 GiB, and an int3 is executed in the 4 GiB mapping.
Before the fix the offset-0 trace event fires and the int3 is skipped
(child exits 42); after the fix no event fires and the child is killed by
SIGTRAP.

Fixes: e0925f2dc4de ("uprobes: add speculative lockless VMA-to-inode-to-uprobe resolution")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: stable@vger.kernel.org
---
 kernel/events/uprobes.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 747c680b1f6e..5c089c3fc660 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -2484,8 +2484,7 @@ static struct uprobe *find_active_uprobe_speculative(unsigned long bp_vaddr)
 	if (!vm_file)
 		return NULL;
 
-	offset = (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
-		(bp_vaddr - vma->vm_start);
+	offset = vaddr_to_offset(vma, bp_vaddr);
 	uprobe = find_uprobe_rcu(vm_file->f_inode, offset);
 	if (!uprobe)
 		return NULL;
-- 
2.43.0

