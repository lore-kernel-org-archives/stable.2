Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235378;
	b=oCf4pDEp5PMcp85HUiY7nf/xkmfjM3GP/Yta3sP417Z9Ql9avyQqznK9jP5TlEEPxKQI
	 y3vRkHSeqDShrk8zBRsyNE7FdWCO/PrlbPz2drGFV1g+Kc+tmMruhSBEhzevC1nPa0U1D
	 wwxAWiBAh6OectBdNkzHixHwGiuLMJpKPL1p5lYnr7WvdmlRF+t2dGsKlOKFU8U44TCG2
	 93oCGavS6tZyGXAaZyBUjys+AOGvTGmEKmEnD/9E6DI3lbyQ/NOLmGbWU2ipK8mPayfAM
	 XPJvOAWMj2qvEUZ9JXQjlH/7KqP11T8uQzwIujp5D/UAHc0o/A7BZT7ZXlasozWulKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qMeQDqfLN1FyWwIPokMTZC1op8178GaWgJJRh2Vf8Yw=;
	b=PXZpXzSbVC7cWKzThGK7Ar7lg4OW1XwEKEf85m4+TjivKsgD0pyLR4pzk2Qkq8npHUOk
	 AWrf/qB3TXopFyaQyAQsz7EJp7aRREG5Hg/mmiTAflni8sCMvTylVFSaMIZ47aEtz6YwY
	 qTUPLFJhDahxL2yUCYJa0HLRgUMsrlOSv4MSU2nNuEyqPgTd7dQmeMNxydei0pNceDu+8
	 Dhx++s0WoAbwuq/2Ipo900xzj+5MN7AaIa92AIn7tEq0YZa3+xvIjGA77lKHwXAyjueJ8
	 Wojag65VdlJRg0Rmk5nei1IBGEfRQ5wKdVkTwmVVwtXCktWgRKme4JT569hiW9dP3PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=ZIeq7guy;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFBD606A327
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 21:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FFBD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=ZIeq7guy
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-56078cd1033so56141581cf.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 13:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1798235377; x=1798840177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qMeQDqfLN1FyWwIPokMTZC1op8178GaWgJJRh2Vf8Yw=;
        b=ZIeq7guyDZvshUlW7x5ytgCn/z8GW9YCHdE6z+gMXO9rn01pg4QPBhLyqztuLFr66R
         uJH0zKpubmom1X4mVYdRkmsUH//UbVuIRqMRmEdLpJYSrqWnW4W8VPKSeB57l7jgVhkQ
         MGFaRhEnayiY8NGe221haABaNP8uBdDDE0olPp4AMMiz4WFtlZZYNjyVfRAsG/JpsKh5
         NPjVtW5Kbfg/8nCZMPSZ9T+SYM8aqh2m2OyuNSEwE/dNgx2wBaky54qAU2owVCOOZx1v
         20pCHeUPc4NIp990kgFwT041LT8Dy6wTJUhUqVeFSaHZWfLcMzYLrOt/hjZZtzl1+C9Z
         WxmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235377; x=1798840177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qMeQDqfLN1FyWwIPokMTZC1op8178GaWgJJRh2Vf8Yw=;
        b=LUAcagidJM30AU4cANayVDZRg1cw/OGhdFEieElLUxhkYBzgl7Wz/Anhua5t70d1AH
         2a2erkr37klGeaJBMveYkql9DzOu25wWwF/omyh2PSW8buUmKaWD1VLrnk8sc543Q03W
         JUIQQPY0EtEP86fXQTm5c5DNZewiuFuTBMlOLhIEWveMFaTIQnxwlnFaZg0cImMMuJp/
         pcekNJIxzHmvuTtdtW9hOEm330nzPGD+jZ+1ctvtvPJy8pQlobIcgK28OnHK/zbuGd0v
         EIDAiftnjhhXH7OnKyfc3MdgXwz3y7hz8f92zfwAStmjo/gx9z4ojOn96d0xl7xIVyEl
         ioOA==
X-Forwarded-Encrypted: i=1; AL+hErE2wJ40BvzqtvBcbzpUjOewUGKQypt09TNcJsqkCBfn6vyeGp9QT8wRgQJkxuOPTTCMyWlKQ9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2yXGAFxdGGWcOurwBlPrd/S6G26io9tC3PEwqIWPv1OXinqtr
	CUtCySqs6IFpoW7ryT+eEy3AOrCDXr4LICepNkYUW8hNlbuQxaw+Bx8a0giIopt4ZBo=
X-Gm-Gg: AZFdTZcSzrJ/aVCUgJLgyZxFU+QQ0BuS2sUQ76DzO7QEIEqf3dOqjzcNwCno9e13gCB
	es8fT5Aa4rzss28uftaT+Zq8Lzk47Fd5S1SUPDCuOW52EQbL+UOAQwBpycdlNDDp7EhMcS0GIhW
	ZASiy3WkEXtedqjwppqDo8J44mNdTXWLMcYmAIgoEe0+52hUZtLe1qGDKUGuSk3H+XJEhO0KVIV
	6/1K9IuRyTKoSV9yMCOpz8y064uFIQokbnQPFGYyG4u2Ry4Vkb6QPfU6LkigyvtLEdtM/Rm0smu
	qYeJbS3N9+61LxISO/cSrI3CtlCTbcKNFjmDDFVjVMmxUHQYd20ZXKDBCtdiiUDKTLsllPlCtKB
	1QwebMT81Vz8AO0k35929QU+B4nFad40N8HWK0OByO3rp48uzfUSMalnkj+zy6anBQVOE3zhG4q
	C4xyh2b1D3Svw9nD0Ig8xIWga0bvsZ5sMMGWVDQtDAi2JCvt3BbtuTGtz21w1w88tkAu40hJMwt
	N6n2ZcpYkJP38tJqQ1N8i4xXajrHRSOWELlsKGIs+BigQ/W/tYdc1r4/5gLMwEsIPKULTHXlMvf
	2nr+WmalfeVAACWWSkyYvoZfo0jeLop7MjwDXGcx/wSxpIQ3tp3zojKR0QV2/sRFp5qx4p5nSt8
	rycOHRX2i5OmgCVPVJOhTV/zllJK3FVzHiDuTkP8=
X-Received: by 2002:ac8:5987:0:b0:560:3be7:b4ff with SMTP id d75a77b69052e-5608f4a0c16mr192818211cf.61.1798235376993;
        Fri, 25 Dec 2026 13:49:36 -0800 (PST)
Received: from devbox-amit-63ec.ec2.internal (ec2-44-214-141-241.compute-1.amazonaws.com. [44.214.141.241])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264d17a024sm92901536d6.34.2026.12.25.13.49.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:49:36 -0800 (PST)
From: Amit Prasad <amit@modal.com>
To: apopple@nvidia.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk
Cc: jack@suse.cz,
	willy@infradead.org,
	djwong@kernel.org,
	alison.schofield@intel.com,
	nvdimm@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	Amit Prasad <amit@modal.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] fsdax: check the mapped length for all dax_iomap_direct_access() callers
Date: Fri, 25 Dec 2026 21:49:05 +0000
Message-ID: <20261225214906.860966-2-amit@modal.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225214906.860966-1-amit@modal.com>
References: <20261225214906.860966-1-amit@modal.com>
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

dax_direct_access() may map fewer pages than asked for, e.g. when a
device-mapper target ends the range early. dax_iomap_direct_access()
checks the length only for callers that also ask for a pfn, so the
dax_iomap_copy_around(), dax_unshare_iter(), and
dax_range_compare_iter() methods may use memory outside the device's
returned range. Additionally, dax_iomap_iter() passes
dax_iomap_copy_around() the remaining length of the write instead of the
length the device mapped.

Thus, unshare, dedupe, and copy-on-write writes which cross these
boundaries can read/write to out-of-range data and corrupt it.

Check the length in dax_iomap_direct_access() for every caller, and
limit the length that dax_iomap_iter() passes to dax_iomap_copy_around()
to the mapped range, so that these out-of-range operations fail with an
error instead.

Also, if dax_iomap_copy_around() fails in a CoW fault,
dax_fault_iter() has already inserted the new entry, and a PMD fault
still reports the range as written. This results in XFS remapping file
ranges to unfilled blocks.

Copy before inserting the entry, and fall back to PTEs if a PMD copy
fails. Unmap the range before the copy, as dax_insert_entry() did, so
that stores through other mappings are not lost.

Fixes: e28cd3e50f30 ("fsdax: output address in dax_iomap_pfn() and rename it")
Fixes: ff17b8df224b ("fsdax: introduce dax_iomap_cow_copy()")
Cc: stable@vger.kernel.org
Suggested-by: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Amit Prasad <amit@modal.com>
---
 fs/dax.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7ef3ef..cd8c2969d9db 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -1281,11 +1281,13 @@ static int dax_iomap_direct_access(const struct iomap *iomap, loff_t pos,
 		rc = length;
 		goto out;
 	}
-	if (!pfnp)
-		goto out_check_addr;
 	rc = -EINVAL;
 	if (PFN_PHYS(length) < size)
 		goto out;
+	if (!pfnp) {
+		rc = 0;
+		goto out_check_addr;
+	}
 	if (*pfnp & (PHYS_PFN(size)-1))
 		goto out;
 
@@ -1688,18 +1690,19 @@ static int dax_iomap_iter(struct iomap_iter *iomi, struct iov_iter *iter)
 			break;
 		}
 
+		map_len = PFN_PHYS(map_len);
+		map_len -= offset;
+		if (map_len > end - pos)
+			map_len = end - pos;
+
 		if (cow) {
-			ret = dax_iomap_copy_around(pos, length, PAGE_SIZE,
+			ret = dax_iomap_copy_around(pos, map_len, PAGE_SIZE,
 						    srcmap, kaddr);
 			if (ret)
 				break;
 		}
 
-		map_len = PFN_PHYS(map_len);
 		kaddr += offset;
-		map_len -= offset;
-		if (map_len > end - pos)
-			map_len = end - pos;
 
 		if (recovery)
 			xfer = dax_recovery_write(dax_dev, pgoff, kaddr,
@@ -1868,14 +1871,17 @@ static vm_fault_t dax_fault_iter(struct vm_fault *vmf,
 	if (err)
 		return pmd ? VM_FAULT_FALLBACK : dax_fault_return(err);
 
-	*entry = dax_insert_entry(xas, vmf, iter, *entry, pfn, entry_flags);
-
 	if (write && iomap->flags & IOMAP_F_SHARED) {
+		/* Stop stores to the source through other mappings. */
+		unmap_mapping_pages(vmf->vma->vm_file->f_mapping, xas->xa_index,
+				    size >> PAGE_SHIFT, false);
 		err = dax_iomap_copy_around(pos, size, size, srcmap, kaddr);
 		if (err)
-			return dax_fault_return(err);
+			return pmd ? VM_FAULT_FALLBACK : dax_fault_return(err);
 	}
 
+	*entry = dax_insert_entry(xas, vmf, iter, *entry, pfn, entry_flags);
+
 	folio = dax_to_folio(*entry);
 	if (dax_fault_is_synchronous(iter, vmf->vma))
 		return dax_fault_synchronous_pfnp(pfnp, pfn);

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.54.0

