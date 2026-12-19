Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717889;
	b=YFnRPH16IH6/bHVe9ViBIOCHNXIpubtXGJMnkIaB7o0cTvdcQFUsz+xwlxR9Nz9xA0QT
	 aZuaSe2E4PakAT9vTKP2FYkWm9zE7KCqICGvDJeaj5I4q+GVz3lDLUoPEaWn/v8gO0r5J
	 B/BCe+tJrxAoMQ+JKpgeB9o6gXi6ES/Dy1id77soNkzqFDxcqXalZOcR40fqxW/IB31S2
	 3HoeCx7BH9tY4uHVzus3DGfm3iAYfdbd38TqEa29AMIyAOnDvDXo74yeh87WyXtehMARX
	 xoSB/JG8MIPyfmQZeeYQSOSwXfJWkFU4XCV6lFdLh/aq+NpgzSWZBi5cF0GKW2KxDAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VpnMsEe+kbCsA/4pfg5gWcuAIX5Kfl1F7o0iVIssY6c=;
	b=2dqS0JWv+RJmIZKVzRZGZHd1grQaiwu8ZVxgRyMTYzWk+aTHDDA8UfWRx5Yqq5QQlNxi
	 OlURENMs4SWhd88XCQaySM9F0Q54Vcac49pdTkuYq26Q6KIetXTH7QIWvsBa5BZsVR9bD
	 mRoxsHgKdxFqOrQr7/uNgVu4tNBc7FOugh9uwoKcyK65+PWxv1TjsoiKNEmqwTXkc+K94
	 ee7T+rNdsUK57H53x2l0mU7CmfFNVs7F/xUh+8h7UJp/xwzp8BGy5NjlshBG7viGzzvYb
	 59RYyK80/C0kKd3pN+itWAlQ1f3kZg5hTzyc/bwOiPt+5HG/tIwiVC6rCMrYZE6ZpMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sAJp3fEm;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD8D606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 22:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD8D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sAJp3fEm
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-952643d2dffso67460085a.3
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 14:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797717888; x=1798322688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VpnMsEe+kbCsA/4pfg5gWcuAIX5Kfl1F7o0iVIssY6c=;
        b=sAJp3fEm9vdfS7Qn5+cJJEhaE3/8l0mmcwML1+WljCv+g6LsOWioUjbIZmqp1JwwXD
         pAIMVuPzilfY/Q2VhhxOIUgNX5XggVLOF4sUvpbfzu4RFcVFlMS/3G0KksHoCB3i2vn+
         SlZUfBAlOiGLxnO7Jf0yRM8rCXpwkErbDexmWs/j5WXWVSf9jCn6HMRIwaYz9AFJqC2U
         m/49SxMhQiQIfjK7O/G/miq1Q+3/ZR2ZXlVKH33Ee4IuVYpKS3KIh0WMzrTGgEWaxL7E
         giAwySpIPeF67Vh6S/BgPhhEZiQpEJEeE0drOpUuntrWijFmOaUThYfPJle31Yt2a3HX
         0qMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717888; x=1798322688;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VpnMsEe+kbCsA/4pfg5gWcuAIX5Kfl1F7o0iVIssY6c=;
        b=RI2gUKQOsw3O/QEN7NBNlxVeXbi5D8OhkYda2p3oeqgt74a4ZjztVqZWAtYcMYmEDn
         6Fja1SSVkIR9pbHUO3YAydAoQ5iwCTkHKpznqKDAq2yO3O2kGX52inmmVCyKXh3u/NlL
         0nkUCgWfnLPX4KnwYEjQoDzpReBSSz6zDm7yRQn0QPdm0EJ0HqKKa23ab9xgLSFiyOee
         eX/ztdxVy2U6hPBmCyTsZrX2j5e3CqVsm7ZmdQAe6YtwLeirNshXo5t3PjFYmQazfVnI
         HidUT9CXQ9YJclS+jqsTZ/2v7U6vJNxZQOcZN/6TxbaNKNjpiKEnmVVw4TURYfX3qgDG
         x0fw==
X-Gm-Message-State: AB4q+uEJGYq6yttgsdjGS1ssgnPDTKP4e4vRFwYE8O/BmA6HE+ebSMP2
	5kXmKuuOeV4lG2rSgyZxbiqFM8y4nOZHGrBCtqpMzYiN7cjYEaBfzEtr0IPF3Ia8lQY=
X-Gm-Gg: AZFdTZfU3GD9v0FiPRMx2kxyP7+Xz+rCuqy49DD0de2JMyEadUIi4Ow7fVMtRRrSofL
	XYhb5xBX3nnNXAo6NLSqou6Pi/q1qMDC2Bz6INK4/nUdqHd0D7KqE74X4lle3y7dvabiFQnFni3
	OH/WMronHsHCP5YGNynsO+Llp6TFFgoeHSMY1GHkTi9fOUaPcYEJXhy31I1pX5F6w+Vl4gXq4VS
	VNdpt6vQgcxzjIfaRlwA2TrnSd7YmEi/TCXtyHK7PSbPMxjpxbmG+iHt9WfIBKMbcfb4MiOFsgY
	4N/Q55+r2Qw4idS/s+wV31QCRpES5hBrWjwIRFZQXGBM5OVabusYUNkezu7gNiFA2v2tdYXyVO3
	wKzblglxgvI/34+cPKbK3heEEH/yX9IfbPRMSOsRdu19QqdRouc0am09pe5sL8wAR0w0mDWP8D+
	c+qkUKXWt2QaKJRO9OGhL6D2qixrxm07oMS496c6z9/L2G+OOFukrM1r31TCA2G5UhYgLfhC3FA
	3egOfwZ3oCqVmPIovr+9YuVZOdsiuv0+6QcWTDgcOw1xvJUlaPCGth1Phk7rNWKnprMGVPxi4eD
	ai1sSfika3Ep/B+YQmi7kheJmlRDFVCnScwQtm/5KPorzNXw4Xk8k2c0n7wNPuGRkl+gROOjuSM
	CH0IhkzFDLf5TJtzo0Z8Ut+WaAw==
X-Received: by 2002:a05:620a:4449:b0:94c:99b8:1d51 with SMTP id af79cd13be357-9520c321fefmr440106985a.71.1797717888389;
        Sat, 19 Dec 2026 14:04:48 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cfb0sm207789185a.13.2026.12.19.14.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:04:48 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: stable@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Subject: [PATCH 6.12.y] uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()
Date: Sun, 20 Dec 2026 01:04:45 +0300
Message-ID: <20261219220446.145-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121959-snowman-trustful-c2c4@gregkh>
References: <2026121959-snowman-trustful-c2c4@gregkh>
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

[ Upstream commit 0fbc0605e0fd10c7b867a21713d5335f66871235 ]

valid_ref_ctr_vma() uses offset_to_vaddr().  offset_to_vaddr()
evaluates the address in 64-bit loff_t, but returns unsigned long, so on
32-bit kernels the result is truncated modulo 4 GiB.  A private writable
VMA mapping the same inode at a file offset 4 GiB away from
ref_ctr_offset can therefore alias into the VMA address range:
valid_ref_ctr_vma() returns true for the wrong VMA, and update_ref_ctr()
or delayed_ref_ctr_inc() updates an unrelated short in the wrong mapping
instead of accounting the real reference-counter VMA.

Compare the page offset of ref_ctr_offset against the VMA page-offset
range instead of forming a byte address.  Shifting vma_start_pgoff() into
loff_t can overflow on 64-bit: a high-pgoff VMA can be created with
mmap(), grown with mremap() and split with munmap() so that vm_pgoff
reaches 2^51, wrapping the shift to LLONG_MIN.  Reject non-positive
ref_ctr_offset values and compare u64 page offsets, which avoids both the
32-bit truncation and the 64-bit overflow.

Reproduced on a 32-bit i386 kernel with CONFIG_UPROBE_EVENTS=y: a uprobe
at file offset 0 with ref_ctr_offset 0x100, and a file mapped privately
executable at offset 0 and privately writable at pgoff 0x100000 (4 GiB).
Before the fix, enabling the event increments the short at offset 0x100 in
the high mapping from 0x1234 to 0x1235.  After the fix the value stays
0x1234.

Also tested on x86-64 with CONFIG_UPROBE_EVENTS=y: a private writable VMA
moved to pgoff 2^51 via mmap(), mremap() and munmap() is not matched and
enabling the event succeeds.

Link: https://lore.kernel.org/all/20261215234716.26-1-ndokutovich@gmail.com/
Fixes: 1cc33161a83d ("uprobes: Support SDT markers having reference count (semaphore)")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
[ 6.12.y keeps vma_start_pgoff() local to mm/interval_tree.c; use
  vma->vm_pgoff directly; the page-offset check is otherwise identical. ]
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 kernel/events/uprobes.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 6201f9bb0225..0ae4051102ad 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -356,14 +356,21 @@ static void delayed_uprobe_remove(struct uprobe *uprobe, struct mm_struct *mm)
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
+	u64 ref_pgoff, pgoff;
+
+	if (uprobe->ref_ctr_offset <= 0 || !vma->vm_file ||
+	    file_inode(vma->vm_file) != uprobe->inode ||
+	    (vma->vm_flags & (VM_WRITE | VM_SHARED)) != VM_WRITE)
+		return false;
+
+	/*
+	 * Compare page offsets instead of shifting vm_pgoff into a loff_t:
+	 * on 64-bit vm_pgoff can be large enough to overflow the shift.
+	 */
+	ref_pgoff = (u64)uprobe->ref_ctr_offset >> PAGE_SHIFT;
+	pgoff = vma->vm_pgoff;
+	return ref_pgoff >= pgoff &&
+	       ref_pgoff - pgoff < vma_pages(vma);
 }
 
 static struct vm_area_struct *
-- 
2.43.0

