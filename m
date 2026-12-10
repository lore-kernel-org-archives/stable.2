Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915273;
	b=q3fLxGcccPcNSHqHCd4n91IOHXhYjScKbCfJAlipaSEdZYqy4y40nb+owarDagRuoHi3
	 t9H5zGuCnmWTI494ocOBOT2h9mVB0l5TtpOBuXk1/4FUuzcHdBhaH1eHm/OI/cL5/mg3j
	 Pj+Wir7exk+ls7JzqReatk4um3XkKGhPXEVul9g1GI4Z1yHzZvQ9o1e91YkQQyvN3HPs4
	 iGRFT63rM+vNV5apA17HSJHEJrnSdId3poCLDi8Dx42OT0wOf5S2BJVujG8BYtnAwotMF
	 l9N9N01fYvW9s3Y51cQOneB9MGrljPTf4bHaFKpj4J3pWiFJmvn6MvCT5tlB91Z1Vtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IhuOl0zr0GZV34QxPisIgeL+HQLz5I/+TbZnQ5MBou8=;
	b=LCReYiOrrDOQdcJxe5FTJ1A/qaOm0QZoFROX1mJv6MuVZxA72PvBwyDjknSpU5jvuSDg
	 KufIPkOaFqJvpM0goZWPJZ8ELxS0hS79nq6pxwfa1SXO7QIMDgC+Qqyqbex6AMMIVBN91
	 s7F/O4QQgpzqrMe1g44hKoO2JVJRvcL2XNa1szC/adJaFM2yhz4XGrcHFxzb/lqaljEsY
	 O1fpGn7B4WE71YamiXi0UxJ+6T9Bz2gqblGmiTQMrGO9/wBOcILn84O13PtiSkNesA9c8
	 Xxy6VsCHgu/7Osmlg8ZqP1C8lSLGExNEYaKV/bnRBLROa/7U067hBSLjcdW/DimTS+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4Y2BA9V;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9D4606A32E
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC9D4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4Y2BA9V
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce14e15a4b4so984435a12.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 07:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796915272; x=1797520072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IhuOl0zr0GZV34QxPisIgeL+HQLz5I/+TbZnQ5MBou8=;
        b=N4Y2BA9VNhzvxZDyBhgq35bZkMGD4dtG7qckidwrrxZ5kAm5Zf8b/tGsqXxdI2OXio
         HhvNWNvcjRfBshpzMyNGz57JoU3zz0gLAWkbHeZCyY16xqwXunUbmfYhto3JI1gonBh9
         j1HtmjxQAb2jXiEXGewhvbe3yDr2Nq+FKo0EZDkmDB+eNl5O9KDU61sayAJ91JztE0l0
         1vn/Hs6yFn3VzzKZXPhQoz3Hgjweo3wA4zC6/m7MqNulb5H/U4r7UggmYwo782S1xJXp
         PrTQVKSV4UDzL2D0Fib1UPfdJNqbuXElhKBnDEh7fb0CoWOligurBnGuWq5DCcrb/7M9
         ugKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915272; x=1797520072;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhuOl0zr0GZV34QxPisIgeL+HQLz5I/+TbZnQ5MBou8=;
        b=VPIs9POkHVRBOYGtxs3lbU85D8oyA//hbsXryrYzZ3ETaeGsjmIH2KZ3PsD5xlD1Wi
         J7uhG8x003WzwrLxb1eejo37dXaVKvXaQae9A7TqedxrhNgKVYAAUoSOtuW3yVNPPfGA
         FQ7TVbKu/YWq9Wu7eDIV3pm5Qf9JNyUR5hfpKHPlIYzVyeEBgS/dq1MX9xomF9luEu+d
         APISd+2259SY8rzabG/xl7ISmr9nv6nuP6F8PrnjF5fgTnvx7JDgx1XHcO3HHrny1A2A
         Ear73UTiKg0BHdRiSXBermQCU3A5zi0/XUCLR90c+SkJTdPwZXEsRrakdytqEYBvHpsR
         bqQg==
X-Forwarded-Encrypted: i=1; AL+hErGigU1BgAcY9TlVVoRWH++yO2Q3Wgiky1AyIs2aPdyq34FnQscYwllASN66GEDuW0I/EbwYRWw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xcsPVaesALEY5gmT5u6xOQsyfnYUASlXvNeMiL2BVOPCisleu
	gIxP4koO6AT5kKd+wiExYSfSwWZGDuFsIK3cg/MswnA2Fuo3APtA5k28ObKShzLkWZY=
X-Gm-Gg: AZFdTZecN66pMvMJVfSvpPjnnjV29Z2RR8rLLP0nP3YqGCeIaceZrCbZ0gCTb/FziF2
	HvB0BPy087A4s20rekW/H3yGQLNiVeKMMpLFYNtFKeIXDUgi+GBmuPpNNiZomyMVwPDA/+xzA+u
	uhYCs8qT80DFxJv6GNq8Hl3MhZ71XybWwBbym/yYMeatl3aI/W7QJDZwjmSjElIgVyb1dZOFgfJ
	Wx2/TR7J5Z0tYL6BmQAtiTpYlT0H3yV31rIECqeg+mxwlJZi+2BEVF1enUt8MxGVswrJ3othWU1
	p7ADqtvqd/bVat1ufAPz04ZRgaQDJ15CBTg2imSK21vh+aEIlKPJxCQuxNue5jNpa0VxSPdgStI
	XOVqr9eih6jJCYRMGOScmTkVVGaWNAWITT27UyYXSj3ohoYKN4xUyuNeVOU3FNVrmFwkqdDhImR
	Y6INkztXXUQsw2f+A+mg8JvHlAzybtVU9O/GXdMhm4wZ5jodo21dEHa/getHi70BzWg/K8PB/T5
	I50hcg5P6NWO5mlubZDUGJH18QoUflx/Y9V/GvSLpUcZ19yRqyCm8XX/XmFvmm/ZzE81yEoD6TO
	p+3EJSKPqSHxIWs5kCs26HX92okDb3x3GrhXTnLpg+LimA==
X-Received: by 2002:a05:6a21:e01a:b0:3e1:fa57:1d4f with SMTP id adf61e73a8af0-41c5b6df871mr5283849637.59.1796915271747;
        Thu, 10 Dec 2026 07:07:51 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce172f7c087sm3919737a12.0.2026.12.10.07.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:07:51 -0800 (PST)
From: Vernon Yang <vernon2gm@gmail.com>
To: david@kernel.org,
	akpm@linux-foundation.org,
	muchun.song@linux.dev,
	osalvador@suse.de,
	manfred@colorfullife.com,
	dave@stgolabs.net,
	nao.horiguchi@gmail.com,
	hannes@cmpxchg.org
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Vernon Yang <yanglincheng@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2] ipc/shm: fix SHM_HUGETLB size overflow in newseg()
Date: Thu, 10 Dec 2026 23:07:43 +0800
Message-ID: <20261210150743.613959-1-vernon2gm@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Vernon Yang <yanglincheng@kylinos.cn>

Two missing size overflow checks on the SHM_HUGETLB path in newseg()
allow shmget() to create invalid shared memory segments:

1. hugesize = ALIGN(size, huge_page_size(hs)) can wrap to 0 when
   huge_page_size(hs) > 16 MiB (e.g. 1 GiB) and size is near SHMMAX.
   This creates an unattachable segment backed by a 0-byte inode with
   no reserved hugepages while charging ns->shm_tot.

2. hugesize is passed to hugetlb_file_setup() and assigned to signed
   loff_t inode->i_size without checking MAX_LFS_FILESIZE. With
   SHM_NORESERVE and hugesize > LLONG_MAX, hugetlb_reserve_pages()
   succeeds and leaves an inode with a negative i_size.

So check for ALIGN() wraparound and (u64)hugesize > MAX_LFS_FILESIZE in
newseg(), returning -EINVAL for both.

Fixes: af73e4d9506d ("hugetlbfs: fix mmap failure in unaligned size request")
Closes: https://sashiko.dev/#/bug/linux-839d5886-6759-40eb-860b-64bf7599f112
Cc: stable@vger.kernel.org
Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>
---
Changes in v2:
- Move the MAX_LFS_FILESIZE check from hugetlb_file_setup() into newseg()
  so oversized MAP_ANONYMOUS | MAP_HUGETLB mmap() calls preserve their
  existing error codes (e.g., -ENOMEM instead of -EINVAL on 64-bit).
- Cast hugesize to u64 before comparing against MAX_LFS_FILESIZE to avoid
  a -Wtautological-constant-out-of-range-compare warning on 32-bit W=1
  builds.
- https://lore.kernel.org/all/20261208130536.291507-1-vernon2gm@gmail.com/

 ipc/shm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/ipc/shm.c b/ipc/shm.c
index 83ac223352ba..2e31ce05715a 100644
--- a/ipc/shm.c
+++ b/ipc/shm.c
@@ -748,6 +748,10 @@ static int newseg(struct ipc_namespace *ns, struct ipc_params *params)
 			goto no_file;
 		}
 		hugesize = ALIGN(size, huge_page_size(hs));
+		if (hugesize < size || (u64)hugesize > MAX_LFS_FILESIZE) {
+			error = -EINVAL;
+			goto no_file;
+		}

 		/* hugetlb_file_setup applies strict accounting */
 		if (has_no_reserve)
--
2.56.0

