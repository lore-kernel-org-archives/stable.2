Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373016;
	b=2/7tsorcBBhjsdfE6LYz2O7f4ffC3FcRWUvgLrv2MCNYTVO9w1Umf5vmqywXk5u7zp9P
	 GwU64xWQ3PHxgLwlUDNIZ31NN59mn2RUAs8/OTi0bub1I9U99auQNeh3j40cR8umUwzO7
	 bB/RsNdyib2KZ4UB3jxtsLcpbG78QXLoLUOelsxlfOSi5Roy0fHFLgVQUv6m6m7Is+TPj
	 +HZPmwRKolv+2zasBDr6LcKvcaZvqfaWHXTaZMur8mg08fDdCRloJKcER5p9tSnoYV2Kb
	 bKMirV5hHG2qF8XtteCnqy83+YayP/s+FgxwLtd/85ymj5P39udiKq/RBkEBcbz9ztA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4hwFKxcRVmq7vqbHw2T7D7Ej47RysnznVbxV52r592c=;
	b=Ph7VXpqhuWlqhq9d/oi7+12+tYw8sLtvpng8UyqIxUIOFz5Zx/RT7UTi7uizsGYZkLBp
	 7IWmhftRDHY1nbyc0Tlh6b4eUZ7J8ybgVD8Cmaze0nGpKMXGQJ15xdW7AaAqu23klNIyK
	 CIRFUt9wFf+T7uhsEmLfMAQ0UYIs8Coazss6lxBNOnUFkvKxacm6J/JmSXqCcYQiWhmW1
	 eomEi6sZqxJWG6wR6XtJBbu229iP/1nki+GTLFAD0dPwoI09sDUobS5v5hDCcJLF6vvpM
	 A2viOPvOqkugjdPPi9jjTF5G9inCgx7rxlMP+Ximyu3/y+ryLOAd9v3cPLReafJ56iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhmP13wJ;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216AE606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 216AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhmP13wJ
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5365f9a04c5so13143071cf.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797373015; x=1797977815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4hwFKxcRVmq7vqbHw2T7D7Ej47RysnznVbxV52r592c=;
        b=WhmP13wJAvM/sd+uicK4DQwsUJvJbAnvFmsD8UenzC3zDnsgQIVLrDM719W8yKlrTt
         vdbwh7w1oQwKQJD/mro9GRdiSaRiyMR4mzJfjT114ide8IKVPSryF2Ck2tFVq4B50ycq
         MH9R6YjsCuGTtOTO64j8Zv3lRXde2sgCgz5ec7eFsqTgEFnuG2ra5R/51SApEJvq9mJa
         LT9gW+ZKnhpZ7TscrDTHIXmWQuIN7vcO+dZtgeWtQOQEDYzE9uGJqCDCa8uNpH0kgjMW
         ugGk69Y6YvDJd2eaLY/5qmnhyiCCsqTTMyETfZRWzwp/aDfF544/iSzrevee5FCScOTh
         X3FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373015; x=1797977815;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4hwFKxcRVmq7vqbHw2T7D7Ej47RysnznVbxV52r592c=;
        b=PqO3bShqWsiQWjOTGu+47EwmG9cEbZokTdrD9GEqhKR4hZVZ9rK2r56WIlbzcFuXRd
         OXuJiaLpoUK+GXpwbtYYPikLTekDlHC6vqd+dqX4KMmhY2V9MXSaDa2mmT9R33N9WHNw
         1lZD09lKmHD2o7b4MapU0bxt6u5ODLJa0eiU2fhyDU2eTbjHJlCFsY16LIPulTLIvgXh
         3DGO/HppaKDLxnFlCA4JLRVx61+mIEo1VSyu5Kr01tp4TfmBCiO0hD7fC8DTQAqp7z5f
         P5EwplucbynHka2gAcck6u9jyKvTSxf/wAjy4CvLSZUedyb/SVtlvuczUlF+J7KvI91X
         I2pw==
X-Forwarded-Encrypted: i=1; AL+hErGwoTpTg4NzCe3rPTZL+vpNXTj7f+TrHNJVdHeHamsZgTMynnPe0VBjhN0D2qFeZWjWnhmggL8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHp/OFxXBCiAGUxAzq5S0Joiqfn0hW2cYAkAHdgyBJA4+FvMFYe
	PqKtrspcLkuJA9k49ULkGPhmbGnmHC2KEuYOGcHxI1RQEiNSU+gLoUWp
X-Gm-Gg: AZFdTZdZ1fz+U3cOCTAcovt3A1PtBlDZutODnGlq0tbRkGZaYSn1RxUXeVFQSBzj5Qx
	WTKXfbSWR8rc4fKwP1W/DKy2jWbwQNW0mXAb1/MTS1xSH60bFlyyzjbT7kFn4oFD9MWhOG2I+M5
	nI3LzH4MPcO38Nld2YYhQ6rj1R2CA68unLXSb+FOUz80cTyISz8hBPkmH6jZw6YwOsvAN9naqgQ
	y3lR+DMhrADac+UvIODWMkWxPajOx1/agM0vjqFLe+nq6+/u5iu0EqoeAy4sUK/AoCLY10rHvPR
	UL/XxxL+r3zq7ljfdylW7IfNphsvsza/ampPp0VVcJbYVTQi6te0/Ysn0LF0xFaG8C4SGLRD8Dw
	n9lNzUTP7VRDJ0fGukCFahUm6Zpdrl4Jmq/oo7vCozScnxxjj6nstLBr8OIpU2TzGjt8CqsJcMy
	Mw54mAPkF0gvwYLBSvLqLRGQ7MtrFySDXQmFjbStx7NRlzEPDaQoQXezhvGqVLajwP7dR2+VRo5
	vr2rkRL7zuh74A9aBXJFRUIiM9Tqh0O4DbKwfawWvxUXCQ6WsTKT/km/aiaNiTWE9rcHzjgibqR
	/EeDod1TSrGx4VL0Dx1B1NvEJBZRdSVHzqGxAVELPf4AC1WXxtzJ6mWd+0I9Zb8wVg8BnwiwAS1
	dJIsMtRMlt94eP2AUphVWY158Ow==
X-Received: by 2002:a05:622a:606:b0:55f:77ed:ea9a with SMTP id d75a77b69052e-5603fe01a3fmr1690051cf.27.1797373014910;
        Tue, 15 Dec 2026 14:16:54 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b0e35sm4864301cf.17.2026.12.15.14.16.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:16:54 -0800 (PST)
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
	Ravi Bangoria <ravi.bangoria@linux.ibm.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()
Date: Wed, 16 Dec 2026 01:16:52 +0300
Message-ID: <20261215221652.95-1-ndokutovich@gmail.com>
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

valid_ref_ctr_vma() uses offset_to_vaddr().  offset_to_vaddr()
evaluates the address in 64-bit loff_t, but returns unsigned long, so on
32-bit kernels the result is truncated modulo 4 GiB.  A private writable
VMA mapping the same inode at a file offset 4 GiB away from
ref_ctr_offset can therefore alias into the VMA address range:
valid_ref_ctr_vma() returns true for the wrong VMA, and update_ref_ctr()
or delayed_ref_ctr_inc() updates an unrelated short in the wrong mapping
instead of accounting the real reference-counter VMA.

Check that ref_ctr_offset lies in the VMA file-offset range using 64-bit
arithmetic before accepting the VMA, matching unapply_uprobe().

Reproduced on a 32-bit i386 kernel with CONFIG_UPROBE_EVENTS=y: a uprobe
at file offset 0 with ref_ctr_offset 0x100, and a file mapped privately
executable at offset 0 and privately writable at pgoff 0x100000 (4 GiB).
Before the fix, enabling the event increments the short at offset 0x100 in
the high mapping from 0x1234 to 0x1235.  After the fix the value stays
0x1234.

Fixes: 1cc33161a83d ("uprobes: Support SDT markers having reference count (semaphore)")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 kernel/events/uprobes.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 747c680b1f6e..02d532265e19 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -281,14 +281,16 @@ static void delayed_uprobe_remove(struct uprobe *uprobe, struct mm_struct *mm)
 static bool valid_ref_ctr_vma(struct uprobe *uprobe,
 			      struct vm_area_struct *vma)
 {
-	unsigned long vaddr = offset_to_vaddr(vma, uprobe->ref_ctr_offset);
-
-	return uprobe->ref_ctr_offset &&
-		vma->vm_file &&
-		file_inode(vma->vm_file) == uprobe->inode &&
-		(vma->vm_flags & (VM_WRITE|VM_SHARED)) == VM_WRITE &&
-		vma->vm_start <= vaddr &&
-		vma->vm_end > vaddr;
+	loff_t start;
+
+	if (!uprobe->ref_ctr_offset || !vma->vm_file ||
+	    file_inode(vma->vm_file) != uprobe->inode ||
+	    (vma->vm_flags & (VM_WRITE | VM_SHARED)) != VM_WRITE)
+		return false;
+
+	start = (loff_t)vma_start_pgoff(vma) << PAGE_SHIFT;
+	return uprobe->ref_ctr_offset >= start &&
+	       uprobe->ref_ctr_offset < start + (vma->vm_end - vma->vm_start);
 }
 
 static struct vm_area_struct *
-- 
2.43.0

