Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717896;
	b=EuZdoPGvyJbMF8KQ+a/iPwfqwE+XWjMYiRrKxs5ra9wgOYsXBlWt4EuJTRKJ2u0mBLNf
	 UlsXpgkVk36zxwFp/Qpnd8VZ/gpEnF7k3xVN1qirAfKFJGi8xuemD3h9N5e5ImakDYj+g
	 ISEGxSm6T/5B9aahDEbUExgcne5/VJUnipntWVL+wSLRj8OofgnRDjBeUDWV0uDrTSUfN
	 NNhA8vMkH5PODu40teRS1TYlJFNpq0cZqEQ20rZmbkFfMxH4DGjI2VMahXwh+8e/TUC1c
	 nJufSV95UXNKyKstjj+LWJ8ahhPNTdorTD18n9kjVKqtg7hPAAV1Zz+Lb+duSbtRzJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o/9Z1riob+BXcQ7R2mKJnsCrnwtsh+GlKqWR/1xn0Bs=;
	b=f0dwcC93ogNPDBVX5yoEVHByDHp/o+FWNb2cRx5DkQp3/BCPAJ6DPfHd1hrupIA2vOSJ
	 fSezIOtNHN8xDq6uWKEfYZ+gQb5OrABv8HRxzIVZL5mqT4DmzhHZFlPFiewhZosBzqdxI
	 ugyYRISNDAP7YZUh1tTLtEjlbcO8yMHT+mq276zHJRXkpPOSndJvPtweMOIWMvMAPNrzM
	 gZA0B48Nuyh1i1m0yke5qNeXC1ucUnShu2CAo73o3lCd9Z/h12uXYv7LmxugcxPlc0nvm
	 WBx9femBZY5rd4Mz8WLo2Whftwl9DLNBepu3ztI+KccbqGhNnHWhZCMb7xjEAdBusow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akVbudsR;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C398E606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 22:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C398E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akVbudsR
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5361e313e63so34255411cf.3
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 14:04:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797717895; x=1798322695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o/9Z1riob+BXcQ7R2mKJnsCrnwtsh+GlKqWR/1xn0Bs=;
        b=akVbudsRVkcaxz7lwrrVyvDk3eN9bFE78/l6NPlblfPkjNg5RLB9iQrkT90nkGNRMS
         xq8NLFH0NZaiEfihTsfT07JnVItRlXuByl65SbkIGUBaDGjUnpEJyR9gzTBHA/8+jhVv
         SS/B3Ey4blxGrToMnLTvtb8poDoxSkOc0Iv1cSKq/zAHt36yuDsc2fa7yX5J0+uAU8xU
         XcqODqaa1I8Qn519iyDBIvMHYh7qbccRA99W5Nk7QF9W2ig0dPmWAA4i0E8C/HTitPBF
         Br9EejEDIcjqgQwOryrATsWgqLwEB/eorMda4QS5RHODfXzdgtfPwXauz0OrV2ZHNs3M
         I6WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717895; x=1798322695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o/9Z1riob+BXcQ7R2mKJnsCrnwtsh+GlKqWR/1xn0Bs=;
        b=h1sG1PvEoRCfFF/LYNEHKvJVGndTYJ0iNnWuC34a3LScKz+ZwNOu2htQaOhE3/8o2X
         RGMh+MXQlPMTpKWO6cIISLKGDT5btouCpHoUax5bZ53LbPZ1dvuaeuVcnadSd5b3hcBO
         EiLReAni0MmJJjGsn86cQuX9nyxQRustTGs8jmvA3wAaIuRrAAk+se6CQrdhipBQE6PZ
         /DWzCA/55ZjfsfvWDpMuofrqcGwtLQQ+5bD1fGsTaJRTeaPeGgK/BoN1Rj+EVDBsdpes
         W48u80dMNm9F57fjwub49rEOljNi1V6mP515A9sMIxRexsu9o9ER8yThFk5uHSYc5h82
         BK1w==
X-Gm-Message-State: AB4q+uEA4evhC7sxu3a6TZ6cTEbiVO4CwgJoA/+DAp1ardd9cCZzcK4w
	GiKOOn40HueuQunbzJre4xnPiMj1ExuU+jzhcqE/QAmdnQAMr7qXhb+/ngPwcYxy+ss=
X-Gm-Gg: AZFdTZeSBKZ0xHmoLMxtHCsZYh+pBGV3/DsS9P1/NbSJ8NzVeuALV+JFMyaH+lvROft
	jcySmNHaziriPfFR9tPvmYe6AN+fi0oOrPwemdrWHkNlhnT0KlwRnPeeTJ7UdGSxgR1IOIWyzf1
	WUs4XfKasndDaOoy4FNyeDNBgv96FF3WN8Zsblw2ORH+/zgSKVyVyad9Z4P1pST96vh4r/ST3JF
	4xVWo/KXv8dBIc4fGP2GTSG728TYOBvUapwXrcKfhkSm7WMWIaYonyQUMqEXKe/vrFG1Jhmrp7g
	nv7XSdMHcNcRGD6TCO+EsBOTO0PpnvLhdZXp6EI6/L5tk3/fhaMEIhnJaGc0A4IVLLLUcBCpedF
	Z1xO4AuFvr3iFj5pEWufaTxTGKnm5Rx9w4IdJIddpIuzbB4QHgRZSFLSefdaSEGTt0OvqHfQKdq
	Z6aCypJvqOezMrJ6G7HCW2wxojb6NLsphGzzhGJp5P02PUl5CriMxc56YYJ6ILoJJg9pHOZ2dMu
	JuCcnDKfvSoApepwKTvuqpwme+ls+dN8eYhh9GfiwscXLnZpXt4xjd60Ci4g1lN+ARVLKUKjD2z
	BTpOpO0O8P644WZyAjVF5CKB6n5D7GKbfNFZ28uQYlAHFcY3/tjO96me0ITVEEPsln5u+UJ2AV5
	fyi7AP2DZQuRbtkOxF2sxkELCKQ==
X-Received: by 2002:a05:622a:1ba6:b0:560:2a64:ee7c with SMTP id d75a77b69052e-5606a47ebbfmr51746331cf.7.1797717894749;
        Sat, 19 Dec 2026 14:04:54 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56077113824sm3157661cf.15.2026.12.19.14.04.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:04:54 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: stable@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Subject: [PATCH 6.1.y] uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()
Date: Sun, 20 Dec 2026 01:04:51 +0300
Message-ID: <20261219220452.169-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121901-aviation-lung-65d6@gregkh>
References: <2026121901-aviation-lung-65d6@gregkh>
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
[ 6.1.y keeps vma_start_pgoff() local to mm/interval_tree.c; use
  vma->vm_pgoff directly; the page-offset check is otherwise identical. ]
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 kernel/events/uprobes.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 2527a908647e..24b24f880f26 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -338,14 +338,21 @@ static void delayed_uprobe_remove(struct uprobe *uprobe, struct mm_struct *mm)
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

