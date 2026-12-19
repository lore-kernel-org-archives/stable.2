Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717887;
	b=u0UDKKbHmSgaFJy+TjIw+hOcQlm5pj/ZEl/bE7ltnWf24ZticN642fL4315OHeEV4yf/
	 EmtNLCE4iJxioYobb94AzbDCPzZmhEQ8wtDPLRkc37GaIhIITABWGCwI9NXN/8g9UYeU4
	 g2BzcKDOi/S3/KJrjPiOen9k0CvtYfoTeYrlMABdohDT3r+t99jVlVMPtZqMLANhNX5iW
	 fAkcc6uD2Gw74emyynU2JSS3le5S+YKBqHi3oZ61h4yLTMtWTRVBQCWVWoB/BE4ho6BrO
	 QdBfysmjWpCXu85DBdIGfpcHPCgwJq5lLQ/FO4sGh5B8OYPUw1N/2rVFHXxXVko33Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1Q9cU8y1/4RHcSXw2ZE57O9pIWa3qicgtn3uyW59OVk=;
	b=w+I/+vh2fPkI41RG99RZ1OP7wmQOKOBBO39zu3wgHsJ/kw8Ctddd7LArFpTVcSKNQdH+
	 A4k+KO4eo9gJm8CCGuQicqeWArXiB+qgRsKIRsZTW+AHLHecuECfTYI2CuGnvq5ZlV+w8
	 kAPdGpMRAj7RiM05CEusTB0BouaOI9RqTekuPRfFY6lccUTYLnWp6hcxNVhBLh9PrsR+7
	 BebLawo18IIHs29K5p/ORfzK5JVALEQwNApvpNvQCah6+mYib5Hry2m5ytrYtXoszbE9X
	 QszvJYZMZnxYHupY+tzd8N1FyqoBq0qjopdX8wZmNqg0nRZ6PzXEAHvw/EqaD/bRAKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oakRI/Ys";
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC126606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 22:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC126606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oakRI/Ys
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94caa6bc4d1so450115785a.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 14:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797717885; x=1798322685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Q9cU8y1/4RHcSXw2ZE57O9pIWa3qicgtn3uyW59OVk=;
        b=oakRI/YsVHy55cFH3wEqhC2rVygY9KXpWNyXwp/2cBMPDYpEEWcRKdPkRdZrBL5MyK
         9doVMOvivJsLNrsuLEQtfJVbMuGq9KbccfE7qI2xgMRCF5Yulbk6DKHWugG/mG5XYCh3
         r+nPn4xKJM8u11iuvPUvaxShJ6mIeRKdGFvlRDuEedETMdSLEAy6eBEWNkLrBPod/3MM
         Kc9jMg1B4SCumR1UjkQfylH14SFjTwwG3cSfQqklmQCgVV91pMCSYvVtHGt1gSDc7lLf
         5NBkNG/NjnISiljNDtYLaEf9whPwyUrN+QGvcRgettghaS50zVYL/DMmjFl5schh9jAH
         a54g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717885; x=1798322685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Q9cU8y1/4RHcSXw2ZE57O9pIWa3qicgtn3uyW59OVk=;
        b=WiHtb77/pMQsOvq0gn76ciF22+PUjO+1b9aBtICzyRtRFtCNwGWwooEzQfRn4mg2i3
         ZlK+imiYrWNSMZd5K0s4uS2bPCGcIRbDt97PlCliybScY/mIIOCIkAEDLxpCKt6ZXSof
         yBP+A74I5+TPiKeUqgvdxyjjz2P3R2rwVTPGYKFZIiiBlfjTzhwExOaLvTtAM75tjWSV
         LEjdMkpzEdKHkzDeETKSoInjWOVzrmxTZQMgYqJJIoVVuiA/DNdZNTsQiFhg4PmNMuNm
         ALZd6yEdiAOx8hQuxzlg19LJHwIL6tauGV1VIn5rj5xlXBo214ydKspLTsiIuHq200Vn
         ah6w==
X-Gm-Message-State: AB4q+uF2nBKC6YQmb8OwcH6e+Iemys4QZUzW4Qo1uimQNMAREml9ooEF
	DPZpKy+is/8vHz4uPr8jiyof9Py/7Yythvat04LDPREzqsnKEE6A3IoWlzXN4qHMJ7o=
X-Gm-Gg: AZFdTZf8DJT5tDbobOuUhVYO2ct+IBvd1RVc6EFxKtFoZeAKJTJTQP2o2YnKax+mMdg
	CbTnk2jwo0O/EI25ei1zCipjqdGZ/B5FgoEz9Db5pIBaw0IfWvWFH5rOJlmHFX03RMGPBi4/qCD
	0vb9eq3skkfexdrQvRF2PL+acmU0kEEMXSTqVnqfXpe575F3+hStBrIInsDhRaMXHo+ZJqwLN63
	O6SbhAk0Jahb40s0KpK8Zixu/d4jp+yvRlSZZefIQroT1DVbrLXHeHfK9FixCR+Ec4aoQW5P6zc
	Xie+grbhfvko+mhm4PbPye176Nf8C67sVYbpYNJWZZ+ZTBGbjQ6GMvLuhY/MhpocpSZjNDbaT++
	vdvK+9VlpNbcudqusaMfMeSH9KpWTWgWisDJBOzZCvqotO4j7vIo7aZdZcJ63tXt62aAPjj8139
	9jxfvZ+LBF2d62ViH7uJ64q2dE8k1wnkmgD/WJvHlDKsmnF+l3UTUNaNt3rFLjYkoWMr9c22fZT
	98yXeTKjY4Gd/8rKF6DzzTkO1RdhkRYwlcdobQ+n1XaDHD6wBz/TwUBBhcP7HwcvC/XBiNvxLDo
	v2IZkvv+ZmXMGwRTLvRkyJ+4xQ82H8pH9YIIiD4bg0Lto5/VKf5EpjlNcDMhCCAyYrn9X+JzYsz
	Z8qHwRTeCcr3w11faMN9VsXGUXQ==
X-Received: by 2002:a05:620a:c42:b0:94d:713:da52 with SMTP id af79cd13be357-9520abf4d85mr409276185a.17.1797717885566;
        Sat, 19 Dec 2026 14:04:45 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951e03c0ac9sm206070385a.43.2026.12.19.14.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:04:45 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: stable@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Subject: [PATCH 6.18.y] uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()
Date: Sun, 20 Dec 2026 01:04:43 +0300
Message-ID: <20261219220443.133-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121958-giggling-barstool-d11e@gregkh>
References: <2026121958-giggling-barstool-d11e@gregkh>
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
[ 6.18.y keeps vma_start_pgoff() local to mm/interval_tree.c; use
  vma->vm_pgoff directly; the page-offset check is otherwise identical. ]
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 kernel/events/uprobes.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 64d01b307ef9..a37e79f9718d 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -279,14 +279,21 @@ static void delayed_uprobe_remove(struct uprobe *uprobe, struct mm_struct *mm)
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

