Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798462349;
	b=zNcUk69DluYEsscv1zcWeTpZdg9nuAMSUuZ6Q2WZaGaP/IjOszSGmdqHiwNX/gDo6e+J
	 bntYIDjyeT5O062awfom18i1qNUVn9dsJ2bK7Z+QEOqUF9tQnuy4rioRl3Pm34XH44ZWz
	 MMxcRGYUGCGE/8N1rMR8+6MAknyuLRzSzu4MgPhri9rCJSkOV2NtNIljKwYE/4oAy48bl
	 ZeUN6P8y9/olFdK1XikFSrSHg+BPKFs1G1pTwIloqqv/kH9KUiCQTva3cRiu/q2K/qGAP
	 FLtC0BXMgyGWQi2P49RrYvK5FvwxLcn4hMF1kjK7OAWJ9UXR6xJsA2bxowDmmQvKwzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=XUkJiy9oA5aaqxu3jxze/pSn/z0TrcE2KykaH//zr/Q=;
	b=2IvpmOW9gPwzfpWM8ma27425FSb5Ddl0dnubcuHBM4T0UYr7I6u0PQbAno6YuPTg2aPp
	 td5w9JDlzizITiaBYZEZzH9uZBET6m/qlLS4EHAbwxUSnIUm4iYa8/1PnZ2VTlYybh417
	 0rgvA54ufK543UVdryMJhFdFFz6voJ5ci3E5NhR9KO1b6EJPbkvEQXzZ6raFkIoPqeluD
	 41hbPGbLowqx1olg1JkUP54FJD9wud+n4/G3PFg5JdGj6NT/Wp+upaiA2xmrc8hRtygc2
	 oqHM8B7byuz0mcpXkUMKeKPD44w3bDn1G5nEfTQC6gMGTFUvX0Nia0c6sTwa89RCyNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wl6i9P+9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3E7606A6A8
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 12:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A3E7606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wl6i9P+9
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-5848dfa446cso2965378b6e.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 04:52:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798462348; cv=none;
        d=google.com; s=arc-20260327;
        b=MNiZyBLjfdOGK7AiJQ2XW3QHq1MfDKm0wUBTeEf2oP/RL+ixLUTNquaAm5pKraC0Uf
         DqFFz+uP7vSZnTFLKDCwCu3e/zIMwyvuaTybTbrKcbcPvjJZwg9L5EGjmczB/pqUXCR5
         29VDJaTt/7SJsFaHEaRzAAsab7FDiy+2rEjox70ncLnGoOKA5DUlIs5HSVlVnaBfT2vz
         FJmkn4ssRpzbOt/SoyY6ppAzlAN1aYxW6JdCztpqne3RYTkzJPqOUOvQszSdz2MmHVwl
         52VWpQJR9mbxR9X+5Os5GUS+9JhRadM3qGC11zLwLjYxjQavll8iJeZeP7h+rHhvHsFt
         d7ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=XUkJiy9oA5aaqxu3jxze/pSn/z0TrcE2KykaH//zr/Q=;
        fh=jtucWB2M+z1ZmGiJCicRJMeTXOIF1plWr95oFq9qLVM=;
        b=gpikU2qxmQhVKNY+oKiUqrM858aFoPPDRWxrUtJ6VdxPntVNjN06gdvS1z2xg+ZCCg
         UcWHYDJgs6onfwPCfOxjyRCS4LakJVU3yELyZrcxGaYJahvJGR+PwwTaoG9ZX2txovBV
         Jzr5HgrZx9DAD/5sZ1m4WiiGSSDg4wvG/G1r0gjpOpRZtQbRZZYBnSxcvFe3Jj0D/T10
         s7tW2vy//kJf+y5f9kCsn45/qvs5/vR1XC57KZm7slIxzEsHG1Kt1YJUWOww8BBbMbVi
         Zyy8tc28vbjT14ctBdO01cfiuGKULB2aqPKtNtyyYwopHQUgoDLAcSB6inMyHmwXJMKS
         OQgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462348; x=1799067148; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XUkJiy9oA5aaqxu3jxze/pSn/z0TrcE2KykaH//zr/Q=;
        b=wl6i9P+99ExjSlRz0E72zhGQxq4kWt5KS0xXltLXEvajpXLxfiBLjUJW7ZKRvNHKx6
         0FPQqho7ZNAM29lTh8nG40h9trh2dEC6ElQQS/nF9Q1yOr+IJdSlVLvM0ynCMZB1/5mX
         wEym8SkEngBAtNsjduiZ6FkO8lykn4KhcCwzKVdtDTkVcQ4FIGHTX4XZser2YWeevE3N
         vx2JF74Ed+nDh4Rn1crxxqWCNqed16jAKzARkqRAqgqcA6P3p7P/nt07vyWgdG+1TIqb
         1bvXlIaHFFuJpfbrnft4u1Hlt9fqRgRngTf1khIQT1RvDZ9/dVlWWsr9jcp9I+Eo9EyT
         nLNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462348; x=1799067148;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XUkJiy9oA5aaqxu3jxze/pSn/z0TrcE2KykaH//zr/Q=;
        b=G59iTt//SJZBQBKf7vmlOUWCuINEUQkBIc37604caFojvALoLNMv8WPeDH/CeC9xY5
         bnZ1Kjwfqmkik/69yaix2ovDTrSYHePMYNMrKpxIux+QjONfgjp1mM+N7dd9Kk0Ntv+8
         2MW9RVCprviP6+c/f3ijiiaCQYjk8oreHHi8q1BcDZWtX8a2kt7f+4wYSEdVI2Z4X/ki
         WZF7/ffc3XII+U5Qi8Se3C4tEIN9AZza3BnKJ1xZ5HsEVwGUlV13wawuTVBw+X228ztD
         dmkyyFpOt6IUstSy2DDSe03BYOFtmP23LpvhPHNBI1f9n/+zmxc18ClZVEM78v9Euut6
         mCSg==
X-Forwarded-Encrypted: i=1; AL+hErFO6884omcfx67fcov9L2ejn3lUgy3wGsYy/z9AIrzzt07tb+LQXMr3T8/o78iNhyxffMOY8fk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxq/iM/pnNQDgXfgwd7cIbHNgbLSy6Jsiban+tz/ET0oBX/Tu+
	y1LpGThDcK6fVD3ykRFGMtl6u/lw5cHsr7RLGJ0FMGxm7C7B20cso9ABv+lHGTZJ2O9fYmRDfUl
	LrDsOcAwgKPbNz/VWCs7DLGp6sklKs+s=
X-Gm-Gg: AZFdTZf2zawy/d2wdgn/u9fvAtxHSKcvXz5gft64gjR9tzNZoxA5AxCBJlP24nBX9eu
	SkkJgcZrhenQ5YwVFs9N6fDROmVRcxIY2YaZKs69hXDUk6X4dZHuXthwRFc3JO+ofw0gX84Lrui
	IAFebIuyEwxnCzxhDczSmfMeuCmiMSneh8CEzfMUsjvmI7+Pp3qwXXdDeuDcEiRoqOuHPbV2aEO
	qDM/Wq0SBQg/2/eUoACnYPYvbqX6/4m5j01kAqjmOS6w/wlrcMLtJ4CBf/xwvzJL9UauDH8LgbC
	R9qbJxEDjLYcR/WU5d19TWBScp6/wkjWQVKcSjBFl8Aczud0p32S973Si47brqsrTOMxkVBLQoo
	dS/y+kX6GF9JPaejJEAvBtPuGzvLZbCAxaSS5xQZn/hJ+ontv+4wfzienqbsJ/OS2qYpSZ/teEs
	uW7GerA+QS8ndlvlk6rFFl23blaNLEs7+/mzP0
X-Received: by 2002:a05:6808:1246:b0:580:34f2:7f77 with SMTP id
 5614622812f47-5899c7baed4mr15717594b6e.10.1798462348323; Mon, 28 Dec 2026
 04:52:28 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 07:52:27 -0500
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Michael Latman <mlatman@gmail.com>
Date: Mon, 28 Dec 2026 07:52:27 -0500
X-Gm-Features: Aa3M54q2_1iOSPXij2zfN56G3gLp_Ygzx3l9vdaX4Y0LYP619SIJYopBfrwY8g0
Message-ID: <CAM6z+4LoV=yDCzetR394DWNJsf+gBdhiJEN0ChgbC1er1=1XVw@mail.gmail.com>
Subject: [PATCH v2] ocfs2: skip reclaim for discontiguous suballocator groups
To: ocfs2-devel@lists.linux.dev, Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>, 
	Heming Zhao <heming.zhao@suse.com>, Su Yue <glass.su@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

_ocfs2_reclaim_suballoc_to_main() returns a single range of clusters
to the global bitmap starting at the group descriptor.  For a
discontiguous group, c_total includes blocks from all its extents.
Reclaim can therefore free live clusters between extents and leave
later extents allocated.  If the range crosses a bitmap group
boundary, the bounds check fails after the group has been detached
and OCFS2 can go read-only.

Skip discontiguous groups in _ocfs2_free_suballoc_bits() so the
suballocator can reuse them without queuing reclaim work.

Check the descriptor again in ocfs2_do_suballoc_reclaim().  A stale
work item identifies the group by block number, which may have been
reused for a discontiguous group in the same allocator.

OpenAI Codex assisted with log analysis, code, testing and the
changelog.

Fixes: 4a54331616b3 ("ocfs2: give ocfs2 the ability to reclaim
suballocator free bg")
Cc: stable@vger.kernel.org
Signed-off-by: Michael Latman <mlatman@gmail.com>
---
Changes in v2:
- Skip discontiguous groups before queuing reclaim, as Heming Zhao
  suggested.  Keep the worker check for stale work items.
- Shorten the diff hunk headers to avoid the line wrap seen in v1.

Tested in x86-64 QEMU guests on mainline a79543c10b20 and with a
backport to Ubuntu 7.0.0-1021-gcp, which reclaims synchronously.

On each kernel, fsck.ocfs2 reported 1024 CLUSTER_ALLOC_BIT errors in
each of three unpatched runs and none in three patched runs.  A
separate boundary test on each unpatched kernel left the file system
read-only with 1024 errors.  Both patched kernels stayed writable
with no bitmap errors.

 fs/ocfs2/suballoc.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
index 8c7e7b5..653e148 100644
--- a/fs/ocfs2/suballoc.c
+++ b/fs/ocfs2/suballoc.c
@@ -2955,6 +2955,10 @@ ocfs2_do_suballoc_reclaim()
 	if (status < 0)
 		goto out_alloc_unlock;

+	/* A stale work item may refer to a reused descriptor block. */
+	if (ocfs2_gd_is_discontig((struct ocfs2_group_desc *)group_bh->b_data))
+		goto out_group;
+
 	main_bm_inode = ocfs2_get_system_file_inode(osb,
 						    GLOBAL_BITMAP_SYSTEM_INODE,
 						    OCFS2_INVALID_SLOT);
@@ -3119,11 +3123,9 @@ _ocfs2_free_suballoc_bits()
 	fe->id1.bitmap1.i_used = cpu_to_le32(tmp_used - count);
 	ocfs2_journal_dirty(handle, alloc_bh);

-	/*
-	 * Reclaim suballocator free space.
-	 * Bypass: global_bitmap, non empty rec, first rec in cl_recs[]
-	 */
+	/* Reclaim can only return a single contiguous range. */
 	if (ocfs2_is_cluster_bitmap(alloc_inode) ||
+	    ocfs2_gd_is_discontig(group) ||
 	    (le32_to_cpu(rec->c_free) != (le32_to_cpu(rec->c_total) - 1)) ||
 	    (le16_to_cpu(cl->cl_next_free_rec) == 1)) {
 		goto bail;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0
