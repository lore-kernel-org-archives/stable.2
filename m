Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798439597;
	b=jSpOVYM7EbrgQyzu9GhpuUACCyM5e40ktaPLXO9g7KJMPQzYPnjHRbYkkinIqMRP+xm/
	 bDIKGpmY8fyDAQfAz7lehogFWXAZ4NJD7ef9Icj1kRkMLanQptIHcJFBR5FSgzBt2uYYK
	 mM1Bouw7AV0eesIEJPvW6z1AQFNb0yMTCGp+75JLGpUIRV6ttQ/EUoBJygiCEQ4T8WWYx
	 CpY7vf+FhzN9KSWPT4rfoDod8b65+Rx9/VhPUR9tQY5B5rINcR/w+3B8xsrBgUE2AvlYw
	 m6Gr+k6up1CB7bU7WQtkKPSKHIK1eX25jC/GDjvnKkSqGcNiEeyG036MIAQHIGA4dCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=/WSr7C8EcdWhapnXgmFvgXg9Nf4xeGDcKXoqkVpaDjE=;
	b=wuEuUhThL/e5s0g/vP7pzdD+fV9vBcKYbFtfdMdnaQ4+fvT5HyLDMFUj7zUKz+OmbfuL
	 ZIGFcCuHLDY4+dslfamUr7SqYgTtKIrwP+JHKYaqkFjUXGNGYtdTfR1n5+eYlB+i1f4hR
	 EB49COGmH4g1PMAR4XxsCZzaQL3ugk4jFtPVp66GI0sSdLqmjTZ1c75+AqTfXjADLDRRj
	 llNsfuw3DpQBj8vDR5NN+RR6mdW/qkeW7jUm2MP7fmbvIdmDA6p0JKoKedQ/MAzPfmuq8
	 RJpLvlP7uIkdYzouGG4FqC0OmKpo93YcFhLkUIyWjXOoNESO/RCpK8o7Ef51u6erUGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SEegwOoZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0954606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 06:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0954606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SEegwOoZ
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-5848dfa446cso2836282b6e.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 22:33:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798439596; cv=none;
        d=google.com; s=arc-20260327;
        b=ffVzoNzchFEYvGc/4iC1pcb/U504ecdjIGjd8Zx+Ftvuvl03MrlRiXLJVpD79g4w+O
         Nq/4pt1YiHemcZE9H9Euj+mYzFRuLeX/6CXwPVZtGUF2TgsFApTjD8zD2TZjo4Ut5Bca
         oyYCQFuqalooXoQqiOO/8wAtxLE5AVKWbI8XdViFjowMqo0xbQGZ0ahSHPqql1KGJYCj
         +M8J6Mfrw8g9VZ5kLbVVAi74ZwP/VQTQSFDmwTyniIMNSV/1Jd53MbmSx02wvMx8JAvG
         ajV62X+jrMSdIUq9cBwszmIH6dkKm2jNulT4K1p39Kc38GK14iarK3mOG989x5BWJCNd
         0g/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=/WSr7C8EcdWhapnXgmFvgXg9Nf4xeGDcKXoqkVpaDjE=;
        fh=/6ac8KWBRCLvzjR1oaXaboRvDLEoyq5Fq8ZfpyIl88o=;
        b=lZxD5z+5VcIFNBfmtRRhAvrXo1bhHgWa8cA3AbPFVQnqNhIiNsUCDFG4aVF3JS+Kc6
         x3Ilb4EMM6uy7GHEG9erE3UAiG+gCStiRayQD7XHs2Hf1Gew32gqRhfQ55CvkLXYEAWj
         P1d0a25G9itZWME7VLl/NxqQ4fhY9y86bPOifesrHtS7kJoM9ZjEr7knHkEbUGK4Cvpi
         8hP7DRAcYsXyk442kzgF4P6Q7fN411+u/8ddGibfl+gp+f16OK+k31PRsJP8PA52oBnF
         97r1uAq37SjWDoUn/nuwtYgtYwIGIK2QE6cV3dVZvKMofXgo5Io2QwD2H3ejQbfFiGAj
         L8Ag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798439596; x=1799044396; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/WSr7C8EcdWhapnXgmFvgXg9Nf4xeGDcKXoqkVpaDjE=;
        b=SEegwOoZAheTb6x4mdZPsKj9Wufh0aPYhmrsw+Rol9xgddwyb1iLRWn9g3h8uiyCjU
         VbivD7aX6O1Yq5M0UraDYZ1a6KYLIc20Vv4aEyLwEyGYBw5i+Uocb1y9fCxoEU7RpnIQ
         JA6xH6VQsH4qqKmWJTSD1drxZcFAZ4dN1JZ/u08/boUuO1HhHwdt4K2lX5mWuQTr2Iwv
         JNBCdoacWw3YX6MXZ5iVZmAF0zhvEwbWAk+sFO52IjjNm+QChq/u877Y7GkL9QHdmOp3
         yKbsn1+XbT+EmU0zSe0YcPZxmuZ++PymWYloqk/dWR3iGixaYA0U6BfpKaazfUafwGtp
         O0Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798439596; x=1799044396;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/WSr7C8EcdWhapnXgmFvgXg9Nf4xeGDcKXoqkVpaDjE=;
        b=P8qAtMBrf0CocsniWyOxSeSQVvzfDN9qAd0y5o2oOyWmTwHyvciWZ9r4DSPBhTigjr
         AH/8km9KZuFaHnXYGY1hwK7bSB+W1PhLnPDlC0uPaiY8t7YlbKiOASVNIXvqXBYcNAwv
         OaFg7+nRxG1cBcynjD1AmLAg0vPqQhmkjsaGftd7fh3Y/HgkEqhk8RjpmnF8DyC8g1mT
         nSAoE2YzaMRYV68ZNgsf7RRlCfWCFwb9gx4k4vgBwDsJ/8crtheMUUBRN0zyVQp+5ynH
         GwOC1t7wChaCYh6eTaznpDENEPHF34jsK2U3bJ3NYG9bB28KrtNj5xgYwETl2Mc5n7AY
         XImA==
X-Forwarded-Encrypted: i=1; AL+hErGCmAl/DOf5QM7Tct87I60yvLRR0gDqlZVhXLuW16cOidrU3iK9df41Wch3zduT4sgK2TtrX7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8A2xP3heMIAPw5AyGyWAU5ypoUTqDbKdvLaK6N/TgD4lkGLtC
	TEqzLdgc2FB4UOjk3xCwj0n5yFg7EEMsSBgADiafSVzolVsVRrZIl6PKXbsmb1euSYmNALPASfZ
	LkqGQZ2YOEAKf5KN+v3qL5Iq8siFodFQ=
X-Gm-Gg: AZFdTZe1zDODy0Vr+5Isyt8sKxI7ndicoPjVVcnK52O9KW1yB95ygM7d2epv5jBJZnS
	Tx332EWepPSH3Y2M2HwDUble3Uve17lmqdBmglWWJ4xhqOD5YafLyR37p4QpyjqwFoKH0wk1Z6k
	xnjXb4zlcCAaBneJ3gYIqH5tLaGFj/9KX0QhCYncIxHGeqs7CX8HDDh6xg8f7c8i46fk0jS5Uj0
	9pcW+Y0eiM7CM0HX8ZHF0WC/NzGYSkAlxVt3ueHO8pP8Ij9Cp+aqES/HaxPksUG73+EQ92OjEz7
	kNqY4ll0B0UiL5FvOj+Y/jiW1ioCNEZ7+H1qKtQ0WkMK5SBTZKRtsaFQqZTq9ECl4RF0RH8wqSs
	e88QsNA6qdJ9NNXoalb4mYsm3+HYMHBIadgtbV/bFjYK9YwOAmJBwhtEqecmZ1KevBzOfY9T+2C
	/2SGZbulpmRIVAdEG8oK53kb8XgyEfw7DBPNgs
X-Received: by 2002:a05:6808:6616:b0:586:429a:9e4a with SMTP id
 5614622812f47-5899d3b313dmr14714246b6e.49.1798439595936; Sun, 27 Dec 2026
 22:33:15 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 01:33:15 -0500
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
Date: Mon, 28 Dec 2026 01:33:15 -0500
X-Gm-Features: Aa3M54rFHhz_j2AU8epr9FFPt5S0vIjqGDmLmc9t2uQoU_A-Za0e_9gS_1tzaMQ
Message-ID: <CAM6z+4KxoDQ6Jc4SPkT6LGwanNbOgw5dRGrFGrvxbhrbh2iy7w@mail.gmail.com>
Subject: [PATCH] ocfs2: skip reclaim for discontiguous suballocator groups
To: ocfs2-devel@lists.linux.dev, Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>, 
	Heming Zhao <heming.zhao@suse.com>, Su Yue <glass.su@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

_ocfs2_reclaim_suballoc_to_main() clears a single range of bits in
the global bitmap starting at the group descriptor.  It computes the
length from c_total, which counts blocks in all extents of the group.

For a discontiguous group, this can mark clusters in use between
extents as free and leave clusters in later extents allocated.  If the
range crosses a global bitmap group boundary, the bounds check fails
after the group has been detached and OCFS2 can go read-only.

Skip discontiguous groups in ocfs2_do_suballoc_reclaim() before
removing the group from the chain.  The suballocator can reuse the
free blocks in place.

OpenAI Codex helped analyze the logs, develop and test the fix, and
write this changelog.

Fixes: 4a54331616b3 ("ocfs2: give ocfs2 the ability to reclaim
suballocator free bg")
Cc: stable@vger.kernel.org
Signed-off-by: Michael Latman <mlatman@gmail.com>
---
Tested in disposable VMs running Ubuntu GCP 7.0.0-1021.  fsck.ocfs2
reported 1024 CLUSTER_ALLOC_BIT discrepancies in each of three stock
runs and none in any of three patched runs.

In a separate boundary test, the stock module reported a reclaim
length of 32538 against a bitmap group length of 32256.  The file
system went read-only and fsck.ocfs2 reported 1024 CLUSTER_ALLOC_BIT
discrepancies.  With the patched module, the same workload left the
file system writable with no discrepancies.

Mainline was build-tested only.

 fs/ocfs2/suballoc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
index 8c7e7b50e..79cfa987f 100644
--- a/fs/ocfs2/suballoc.c
+++ b/fs/ocfs2/suballoc.c
@@ -2955,6 +2955,10 @@ static void ocfs2_do_suballoc_reclaim(struct
ocfs2_super *osb,
 	if (status < 0)
 		goto out_alloc_unlock;

+	/* Reclaim frees a single physical range starting at the descriptor. */
+	if (ocfs2_gd_is_discontig((struct ocfs2_group_desc *)group_bh->b_data))
+		goto out_group;
+
 	main_bm_inode = ocfs2_get_system_file_inode(osb,
 						    GLOBAL_BITMAP_SYSTEM_INODE,
 						    OCFS2_INVALID_SLOT);
-- 
2.43.0
