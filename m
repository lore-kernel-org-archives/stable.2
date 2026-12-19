Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717892;
	b=qG9oiVAOsq6fn+Hledsf5QieG81hq8nPWBRtIjG+kYR8Pz3D5iADrmtDxzGzBlCUphCM
	 DjboZuDfsRTm1Z6wPerItvcXHxHJnLYlPPyvFnVcgF3Cj2dXOcp7Vb0JPRkP1TBXfjw10
	 qoqFS9RADhoBBN/bmxR8GcQHqw5qIm2HckPD8YiiLKtz0aYrLy+2M8qrmKy95kQIkb70t
	 SEuTbvY31ziIELpq7HdTijKb20TLpzti8tQy7LEOd0psFWNLVIYOHsjuJRDn25tSm0ASJ
	 GDC5NI/ZBcQkf1RQwAsQxqZ6CBA2RjyHh9p4vBsIYmqve32ugaRH3vFl73sRqDUurOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y5BPThwiRtETcv27SL+jUykRH3Mw2eRRB0ufUcsLNa4=;
	b=Aa7gh+HcSaGqI4Ae3GGMwQGWgzm82kygFGPPa5VWcnk7DJwTrStLRF8M57qI924h7kCZ
	 YWmWhm+VS4i/4wWqrmiYKZtmKS2qVG04jTwJ4FRspc6GIQfwpEvQZFzp/srUFzpAchyJE
	 vOPO5rfubvZuHEJln/3VPxRUPwNqigQVlx+LYhB9kqQ5sHH2udcSKUJDzBDq0f87DdKLA
	 IgtjmECP7Kxk5KRANlpLvxaDaYMXp+Ni2L+MKBDDJOAAPw27f9JfIaNM+ryA9k1CPkzrd
	 o7SY6KUHeSc8xoI2yRLDxORo42zF1gO11z2IA/bBUSB4fiabocoX2+zBecz0WcpgjGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KBki3Cfr;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B69606A333
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 22:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B69606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KBki3Cfr
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94b0803169eso350854685a.3
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 14:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797717892; x=1798322692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y5BPThwiRtETcv27SL+jUykRH3Mw2eRRB0ufUcsLNa4=;
        b=KBki3CfrmoF1oXUuliv77Ptt6hOROF7zzFVFmmm216GAermvmR9BQmCNeflj8fMmvP
         BZhg2nUX03Vf/SuvP/YJoiw/UAbZQpRE2SPS7ZMlhxDw1C/ZPQzXcCq/tFlUptDmMNRx
         JZ/ASj2Q9PO0JWRJIGj15HOO38Gw5mIgUqDjmcguaobRvP6/lMJC41Yth0n6RVCPv2Cf
         syhoRT+vAfYxYhE1Osg0D6jz8+I6797aiCMQTvRU4tRUf5EbiTH9Qqwxhv1R9RGLuVJq
         HN2C9JNfS6wbp5yG5+k5VyHU1t/AkCVgQ7ap0aIUJMz5+3TkU2w1LPmDnPGvQqJR9JGo
         8qHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717892; x=1798322692;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y5BPThwiRtETcv27SL+jUykRH3Mw2eRRB0ufUcsLNa4=;
        b=X4GqYXQOImIJclUalG/ZAZrzTJMTmKu3d/LjH/I9JdYNpA+wE4FbB170PtUvf7LGHg
         ZBESJw6eUzt7W0J3gItkih/MKQh6LvT5ROk9sLzbGQwuoC+q37IJ4bNMskmQogk6vx0z
         SyxW4lMYxcm5Ev4wp2FSoHh1+370wQdAgdsfgmhHC8ysr0IlLyL2UssqM5zkCep6WSeC
         PAeFnqr2EE7JvwEddASgL6PRAkEpvFEuLm0+7rpvyykwGDOv8+FuKiN9GBeFNMvRXhel
         Oxt7WTUWBMn8vOtfwNn5xj/GamtYRhoQ/lIzDVzu05ZlRyySSbGonp+9EvXAgbqZDCii
         YOWA==
X-Gm-Message-State: AB4q+uFn3q/m9harC1KJsnNddohaGj5tOjxVJk8Z8+OCzSQp3A7Xz1FI
	y4MFP2JO3JfMKdjpkmQ7wSw5+yX3xeD91NI6MNl0hxUa5QVrvuUZ4aQ1mGtjbd34xY0=
X-Gm-Gg: AZFdTZfgZYZnaXblt3KnwB+ygto+5Zesqer9AG+cHULKtMaMWDPUPTShiqgLvJ/QA4q
	Huc03iRh7pHCWF4nDa1dXSCgHC+6dKdDd8GQHdHuVD9Z2UCFvrwbwzD+giLRnyYgO0wzQTCB8ZG
	XiD42qECrNIH2I7f0PgkOwUGnIRHnrJsm3Eo65TnER6kYKrQuFPfbbttjyvFzlxhV+rQKvCKwvO
	e1rrR5r6c8zUu9welel/sR1K0gS53yUnQFDSTra1q5sVeFoF1qgdWjfWuWQ++gk/3EWumKdFMN9
	4qBmjhx/fNIu2ANnbww0arqnHHHjq9BlI5oXCbzihXH6h7+USHbpcy/VKk8Dcrhv8Rvak7S4kpw
	rsC0OobYelPMNYaTl+xeQgJsQvveFFWWTZ1IFV25gkgeIIi6Fpn28Jmnhw8/l6aMc+hZAlTL4ew
	k1yRrF6bGfirL5R6PqQagDrLpfLcX6t1Wi/05+z//kr2eBJy7t0gWY58sSrsMbcjB4LUh+nGFrZ
	GOBW6r+v7FAvt+Vqshkb0HRHJMc740sQcwd/FLeyvYY07kQ5JFmP3O1EKTrs9BHHwfeDLJGnSUr
	7Z//xcDRTTbG8sazbkszt5Af3efnb/IVGNTVTcakhUf90/3veguk1HrBDVDHKp1hpbzwixbSX0X
	HRVmz1XgwQa5huNRIrZ/VwpcM3Q==
X-Received: by 2002:a05:620a:31a4:b0:94c:b8c1:e320 with SMTP id af79cd13be357-9520abe4db9mr435761485a.29.1797717891626;
        Sat, 19 Dec 2026 14:04:51 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34bdb9sm206647485a.6.2026.12.19.14.04.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:04:50 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: stable@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Subject: [PATCH 6.6.y] uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()
Date: Sun, 20 Dec 2026 01:04:48 +0300
Message-ID: <20261219220448.157-1-ndokutovich@gmail.com>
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
[ 6.6.y keeps vma_start_pgoff() local to mm/interval_tree.c; use
  vma->vm_pgoff directly; the page-offset check is otherwise identical. ]
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 kernel/events/uprobes.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index b5102a8b886a..b923c9395b21 100644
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

