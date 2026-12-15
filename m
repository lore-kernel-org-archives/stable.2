Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378441;
	b=ZbNqU9RwxS4x2RyP7IxW2k9NKvQ1u3JsTtTA+ChV0baKQIQZsTJp7bUeHvjfGvDGbYPU
	 QmgbpKF94ByWjccqM0rt068KOf1mIXKItuDSiQ94Xb7m0JFUjqdhNiOB5mSNr+HtuVdrz
	 N5byVI/Tb2S+KqYizfjA+Z3ccacy5NTmajgTnuHMoFuUEWzi5LTEdos5DpSb3pCvbKb4q
	 S9Nyqio8DbT3HIYqirm5OHbQOrrRUOoG34dtk3lGqyrMCZF18/Jv1e+1uiwi3Q4/NbWoM
	 hJdqcT+4avn3XpQfJ07AK054THBZaJbE9HnOc+wKxfannfIL260J8A+Ho4C11q3wRmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=euuYPKRdJgJrHmIRVn27xP5AHV4OdvL7lyXVwrU9V0M=;
	b=jhb9jBXs+IoxrgVj8qIGMRXumiZQgkAOm/QXUDxeYXmviGTDmq8yo8hhRivnWQMgQC0O
	 g7hgA6w8EU7+Mrw0w/9eesEE8xA2YPdJQYJ70E6JAaFuBWlEPDfx8tj+hzsjPnCBz3whp
	 dVbiL5XGXswR8eQnSxJ4sAPwcYYBJiCQ8wlzMoWhDXmN7XHYRh40pEa9i3dFxdhQ9j1fq
	 /jdAxoNRERVPdcvdWKOuLvJWKjV1n5V/U5Cu1INMJl1or1/27ciU7OkYJYpJptBuKylEl
	 Kyn6ByQmZky2YKZDkDDlgN8J5QJeviFWTR00Apa6mZxQd2+xQae3BjF88Eg/mznUzJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cHV0N2xu;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A24606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8A24606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cHV0N2xu
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-56036ab118dso11248061cf.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:47:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378440; x=1797983240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=euuYPKRdJgJrHmIRVn27xP5AHV4OdvL7lyXVwrU9V0M=;
        b=cHV0N2xuveuadD84RYPYB1uJDURnUyNTydKnvil3tijSIycMgmu8cbcnInwZ/AGjPv
         luumSd16wv1f65ofKo2pZpNQHjQqUKhFf8k9BPgvjEOPN0tuLm7zeGcmFTy89YgSEwCK
         m14yPXdw/YRROBpth4uwx3NvQ3C4U99S2vx+4S7Lr+whwdpccAZK+58BmuvEqr4L6b9t
         Wg6MA2QOFPliIqE8VFKALziRG/+VYppKgro1emaq84q2XnDmsTBJR5+jBzXlO+uuTo5c
         YKsxSZ5Ikemh9kCH779SI/26O35ujCpKeqrXzmzjNUOi8vYEf0TwbOWaNYBdgOCEz9y+
         mSow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378440; x=1797983240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=euuYPKRdJgJrHmIRVn27xP5AHV4OdvL7lyXVwrU9V0M=;
        b=AZI46FfrG94WKPmAKOd3PVyO5BL4XG3WZWU6beVQV/tvGgtuB+LRF0B4e/Qs8F2iOB
         TxFMwf9OC22cahxUA2rpjTvSFxQCpkeJBZeMebhIoORZYzRLCxfQAaBaQi/99FHs9lji
         VZLlAyaP6ydhuba3zFWmrw8jUaR+Ws8BXCsPm51lQwoShCvz+EokJiLXYrjFainEAgS7
         D9joPWAGWVx7sLkOUxdngdw8RIEsSGMtG3nOcs/lk94a9vPuElODNTJCCTQI6D/4rGda
         rP7jW5espHi2zwZMTOlY5xD35b73HAIHAt5btPyAFUC6kogxooTplZd11Xo2qR7C7P84
         nAxQ==
X-Forwarded-Encrypted: i=1; AL+hErESb1O0WqWlddEAr61Mrt+FyQgB6PnOl7e9PBstv31H+ofO6yOOpAWJ7YwiI3rVQQk6PM+EdiY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlE+z9zYrWd58U2KrMuSPv5CFeVKfkWDRdCWYLOs2GXO7Qg7A7
	oSLVWDI0UO14D49USpNWusmlwh7b5hSoAZLrZmxemkCu9nFFsAzZMI+1
X-Gm-Gg: AZFdTZcyn8q1voN+9/P5H97d9iRoW2BmxxukqP19e1UHLi3zXADivVACViXWk8h4aRz
	HakN4zymojOd1wJh562Ff89t/FqUnqW5lfgqSwNv/KePIKCb4G6lHBFJQT/vwYM/f3o5WkYRG4m
	FQ1OBtK9GJEO8Es/6n4X8G6ItCPu9f2jKaa0ROnY+aZg0rM+EyKQ23dvfnnfFtczZP3IDPRWk67
	JrsW18dJ84CBwdnCl9DRzqeO7uWKDoGbHF3whUpu/CsLzWCfPdq8QEf/8DjEhjHBguV5XQDWWab
	CbVve+qNHEdnNbtehu8VY5y7MZvbi96zAoM8kR2HcHrDzmzA6uclmpoQxjvvmBjy2qiyk7G3bRQ
	sKlv27DNZ1pUlSD8iBj1al5XoJATE+ZQrz0otyr8mCwyJhRjG9djuRij4b5Z2z6cBqOxgd6GdRz
	4AVl1gICcgLthJyV8Gzfo/j4ws18fBrkw0mQuBDDkfCkpgLYUlz0wr58L8MP3I3dnx3E5aYK/xw
	HGlaP6j2TwphFVTfuNG+ofVEvkjpabbfSusHQOoQpT/xxuxsUA445tVOue3dVVGDdVKZhWJA0Ke
	lc40llBCB8PAkCPu0rBlA6AlTp4uDdn5YtkNITU8K4sscxlbFwhEG49sEnbHl0xghoZL9ai/izl
	FrA+nWWDYtxIPHo9ncYF1e/Io419iB4OFLCIT7+VdTJBIDMM=
X-Received: by 2002:a05:622a:a05:b0:535:a5f7:d598 with SMTP id d75a77b69052e-5603fe26f86mr5064781cf.39.1797378439666;
        Tue, 15 Dec 2026 15:47:19 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08702fsm6250101cf.7.2026.12.15.15.47.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:47:19 -0800 (PST)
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
Subject: [PATCH v2] uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()
Date: Wed, 16 Dec 2026 02:47:16 +0300
Message-ID: <20261215234716.26-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215221652.95-1-ndokutovich@gmail.com>
References: <20261215221652.95-1-ndokutovich@gmail.com>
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

Fixes: 1cc33161a83d ("uprobes: Support SDT markers having reference count (semaphore)")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
v2: Reject non-positive ref_ctr_offset values and compare page offsets in
    u64 instead of forming a byte address, avoiding the 64-bit shift
    overflow reported by Sashiko.

 kernel/events/uprobes.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 747c680b1f6e..ee544089842f 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -281,14 +281,21 @@ static void delayed_uprobe_remove(struct uprobe *uprobe, struct mm_struct *mm)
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
+	pgoff = vma_start_pgoff(vma);
+	return ref_pgoff >= pgoff &&
+	       ref_pgoff - pgoff < vma_pages(vma);
 }
 
 static struct vm_area_struct *
-- 
2.43.0

