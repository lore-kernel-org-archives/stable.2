Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478109;
	b=1RU3Oc8zHbj/+4Ia9Dx/jG73aOxh2Hep09xAktKpbHgUa8ELPzQIZawr/d4RudcKq1JX
	 /bn3z1UBo559Dmj5U4Ub/ereHKjTnEYAqXldZuJpRxdYjQEPz+me7ZwMNNNHXZkodxrDo
	 iKOUjZhrg4gjWJYj4eAbwhxX2OGGYjtRoecFTcKNhuIB0M30QeOSSksYQw2KgKB02bl/b
	 cF1qqIrpqEDQ/3s9yirSdARo9nFbLidKefGqPZRT3k8arOSwn9AN9gR8nJPHhII/tdcir
	 kA8Rj62XPhlSvonm0z7eYqCJRZI3tpBmmyNaY/VcH10Ps2G0+pubU9PFhcoOSKtq1Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SWBKXYhyO7IBwc/c3Mx5DbJZDex1NXx5dhwXb72HiPA=;
	b=JoVaPtAcs3CO0f/rTekt5vG9T9fLrKnuGDgjl76Eu9lCaLZtxR+n6apTQG92Lnw9yLrO
	 5KwIkLso+pZ/NZZm72LJybGROczYjBpENIS0O2e4tKhsUSeVmu48llBYw+Zu13KfFJAUd
	 fmai3oQHBZ0CmzuUAb/CP2GgJGeP8tzT6RwEF+yrTkphNBynSuZTguh+lCcmkhwel4BFu
	 /wdSfQCt7SKndkb5k3lH3OjvJbAUyPOWjmodvDoUuRdzMSNuO6Boh1+hbRIWQu1Wsma9w
	 qJWZq9Jy3ktQbB2JcPjHPYB987z53MABjVLHQZe5r+7Y1EAp/s5uutwqQJzODCpspNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yiAlA7c/";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C2C7606A68B
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C2C7606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yiAlA7c/
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso1544965f8f.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478108; x=1799082908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SWBKXYhyO7IBwc/c3Mx5DbJZDex1NXx5dhwXb72HiPA=;
        b=yiAlA7c/SmLOxnt9KN73lzrveTNLQkMrp2XWYRIc12GuZFQa3/4chubNf9sgVWembI
         Thwi++z/QN8/1Zp6218CgWCO41/CxNlzljgXcldkJ61Zv9BNV53AJbWAp09RB9MCUh9f
         2SnUFzjCPHuAEXMe05+5MG4Ut0qi+R/FMo0rsnDuoIcKjDyKED27EVBylQrOW+Reezsb
         l9bDh3NPvxdNVHE938fPwsWrU4rm9HTpF/RA113g3TcF71A3W+R1MdN0OWGmBUCbrzQS
         Irp2f+0tiBmxZodrTgvlyB6G4aaR4haIDLBBddlifriRHdT0i8IRorEza2xbwR3SQGPr
         X6iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478108; x=1799082908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SWBKXYhyO7IBwc/c3Mx5DbJZDex1NXx5dhwXb72HiPA=;
        b=SJcpZTcZbGN7ISz0D3lPtCJWu17VEgbEIunpMCBnkPSsln250S+LL6DT0ZUZFjvYOD
         Kgg7M56MKkcxf6Hiisy8UDeFLwR6LmnVOIpIe9tc3a0qzhYALNwGJo1v8sC+pMlmfxxt
         hXUZ1397MSKhCBsZKrdicdM9aQqbe8FffdD/IMpTUYA5/XOnOBRxWf0R3h65+UlD/5QB
         QqFBD2tdclqUEEXOGdYhsd+HCmoMVrlgZD7BYoGDzKR1CBJPAT7VvwRcrUstg+mGtEKT
         ovia4C79SezG0lx+Whonx0tOIWKQ9I41PNrp3I+hdM00G88d1dyJhBKFO0xdTUqOqOJx
         L//g==
X-Gm-Message-State: AB4q+uH2Iyy2R8/tfNQ/KANZ1tFab16VoTQu653H9BEc4te8/D71IV8m
	yyM9lHm4zYIiNcawN2Ood76WrgYO+/pL7B/wjBB2vGEy81k+XaYDK4IjKXqsXbL1Cu0=
X-Gm-Gg: AZFdTZeSvR6YwklgGGvBSapyvUn1SOiKinHzpnhwwD/vL+Bzn9oG9HPkZxg7FX+EsqK
	VOiuR7qpCqpbuUng/nhCezgPQby6wV0nM2SlaekXXMH3OeHDGgzORs0uB47tOkQBRI8ZBn8ws/C
	YGuuJHhyCqzgBz4fr5k7RK6y+wZvC71qRM5k1vPtu1zgFLvofENVksdcqzje0MDzQkEBGlp5yLM
	kBLHc0hh0wXvbbWyAHKiIwOdj5DeG7K/Y+oohhucNHoqRMZAe2UtdVAqOBveQeWUodsXmTn2xIv
	C2UTolUOIumchqfiMxYi+LCYRbakGqVBwFRI0/31JRNK5bG4p/Fycb3M6UresL8fEbaNfAPWU8P
	3NOVkGeBJmBp31et+7KjB5L5kW29x/rhdpm2KsGqenKvCLIDj4ycmPoPVYv3U/QcYE346VgGzoz
	lf0YWWb4Kr6jEcZVU3Th4yoYT3Ev/MFfcEeqKESWR1Nan8a9GrbM42RzdBWgYpSh85kG64iCFe9
	nJyRHZfWZ4BlFv1jFhVB4Oa2zMo5xRbPGHgKwdyX0JChGcxTxa33tJv8ztNkZs3fS/6ntEDIqmH
	BT+xIsSfjSjl9JiKYgnbZm4Yed2IerBf2h/Mf2u0fLoJlmGLlxplrpadAVOoh3H1jw8b
X-Received: by 2002:a05:600c:524d:b0:4bd:83e3:2db4 with SMTP id 5b1f17b1804b1-4bdcf8cbf4bmr350827665e9.18.1798478107580;
        Mon, 28 Dec 2026 09:15:07 -0800 (PST)
Received: from localhost.localdomain ([2a02:810d:80b:7000:4753:7daf:a65e:5355])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm33782850f8f.43.2026.12.28.09.15.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:15:06 -0800 (PST)
From: Arold Ngoumkoue <raskteg.dev@gmail.com>
To: stable@vger.kernel.org
Cc: Nikolai Dokutovich <ndokutovich@gmail.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Arold Ngoumkoue <raskteg.dev@gmail.com>
Subject: [PATCH 6.6.y] uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()
Date: Mon, 28 Dec 2026 18:15:04 +0100
Message-ID: <20261228171504.195138-1-raskteg.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121900-magazine-despise-5e72@gregkh>
References: <2026121900-magazine-despise-5e72@gregkh>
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

From: Nikolai Dokutovich <ndokutovich@gmail.com>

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

Backport note: 6.6.y does not define vma_start_pgoff() outside mm/interval_tree.c, so
read vma->vm_pgoff directly, which is what vma_start_pgoff() returns.

Signed-off-by: Arold Ngoumkoue <raskteg.dev@gmail.com>
---
 kernel/events/uprobes.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index b5102a8..b923c93 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -348,14 +348,21 @@ static void delayed_uprobe_remove(struct uprobe *uprobe, struct mm_struct *mm)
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

