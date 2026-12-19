Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686523;
	b=TasHG2ZKIkry1LBt/yYazZC7FKfxWRnmUyu82h3zXfrmctnVMx/f01GAxlh093hwFhpY
	 te5DQkMpJ3FhJB1IkPCTICMiX4JmvwUBDrpgKC/c75Mxuz5XTnx1EOr3J9t2IOiLB+AAs
	 zm5cWUXO2SRkl67HMD2BCRobrhfL3BgBWwKIJ5MjhFydCu4VnrD4XGDhe5COc4QnRm4ao
	 XAAUFLlSwL1Tsnwl4/11OgALUrOAVXBr+pxwHCr+gSLDt+ltaiAQTseJoRhuQmhjs/QwX
	 hJjYnU/6HQZ42xhKz5OUKBYW0BFxWxtw/PrkEjx0ANnQOBMfF3Vj7HZal/cv9q0REdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KB0f3gM8diD8TWuPNXHjZXMMvqz5GRdYg30QcR+/LqQ=;
	b=1T7o0AM1Vn2MSVaOiwr/0nLLonOHDxI4uJbArt6US+RYqxiXYD37S+mptGWaeMPSu0aT
	 QeI9XRSrhUnbT52kbsutS/Z6F6x70BzczUJvZR2ckYhJzd/7Df1IZAooYHdDgja3oaqo6
	 WPSiDdg6VBRlBrF73fimOaa1pZC5jkXIALVdR/6HOm5Ul+GFT0Gj5uThauRO2FzDd/77L
	 16Tt7HKND+L0PomkECPj1Cnv0MEu4IghjoM66pUvjBWzc+srQMVtBjVQazG+5fgQmQ63P
	 V0UhTldHAhI+R7xrG/ugWWhkwAZeNNnLGik47YeyeEy32P9olBqmICiHVqEsWKDPi0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2GOaD2M;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C5F0606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C5F0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2GOaD2M
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b965bdaf18so754606a91.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 05:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797686523; x=1798291323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KB0f3gM8diD8TWuPNXHjZXMMvqz5GRdYg30QcR+/LqQ=;
        b=b2GOaD2M293yXCuZK6XnKAMFf2w4qBEQKoiEEyYKVDIcvrwPVFfWyvnwu0DtCnXkVu
         8A7QaG3hedRB9/RYEE4FPH/ucbYdHgWY8z0UqFYiJLG9NiKCwP08D4Uxg4iRDjvFRlnn
         vaMNJbuXqcYqywPWNzRSixm4EYBJbZAuFBtObu3+AYC7v9SnSEb/jLErrEKS23Xsiei/
         gGQ0M3ZW5bnK2f2kvjSzsN6VAxLomwsdjMRtM/wgA+agrS2H7IXnj06kB0T+XE8qsA6/
         dNFBaq6AtHX8RLk6b8CgDDmBXI/6xxTuX410MQDfKKOqtvGkJ+n/7lQJH8+CCeYwYgiP
         dVXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797686523; x=1798291323;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KB0f3gM8diD8TWuPNXHjZXMMvqz5GRdYg30QcR+/LqQ=;
        b=e2R5yOhHrDvvSqVIDUmWDlju1j420V+fwQSQ3godUmafDyKoUKIJ4NfKXxXNkpaPwH
         /kZdSjHFMCpN5ERYIqCme/pTnPyZqHQZtHDAr3ebu3c3R2s3qcbMdLr2w0xpDj7S9dc1
         i8OJxxnSfujCxD04A1csZkbE2hiy+1vH0G+Mw4ehs7MJHCGPdSbSXSVekjwfuMAPldda
         GmwG+mSuP6joRyQnejPaX3sAeBp94vMOZ1c96CvHcpBcx5LvgJkivqXmzgJI7pXj+aVb
         7Zbo5OgYGt3rqDkofMPQLpclHAjoT102Cl82CNMYrx+WYjZL1o507OQxPU31DnKg4c1s
         q3Gg==
X-Forwarded-Encrypted: i=1; AL+hErHkXrMxFuptS4Mo9fRa3LRNoL1f64f+gxJwMBup6301ukjJMkTMzv5IxWVNUOYTt+FArjbRLIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEo8bAMQvsBBSnofmw97uKGRXVCt8RosThJB9/B87lFe5MyXZJP
	2dILUsze48mva6csUy+rT8S0gv/6qBc5nNBZ4NoutaxsnhwvmweJoipa
X-Gm-Gg: AZFdTZe6KFZK71mxhWt4cvuxIiufoCNE3TeIaq8OZX2oUjSAc9XoPtjTUymaTegbCtp
	6iKDGgCjD9IBGpaNT5XWt7R7HDV7pIIiztYkusNG3XapzrIhmpOWwYR9itX3jrseL69hdOwiVC8
	cP+ogKaVoavM29vKhxKP4Dc8bVebqbnvhrNhpCnBL18kM+gKs2RoFs3Rlurna6JS/sD5EwseeRD
	F7C35YXpPyhYLllfCVFvvbPGxjLtBkhFUUarisHihJEO0NmXzNi4iuLtGReD8WJNQ2piH23AQew
	JgPxAClucv1+ByAQn43Yh86Vk/ZVOao8jDu2Lg49j6uYwDe1fCcHYE/FfK03XPV/K0L1dxXCYVj
	sHyEpqnBJaVLjEOMhJI8HWeqEIT3NfVLwxaJP6xLvvrTRcpsZXGc184y0yH54/9Wp1dduFQAOH+
	G6Tsqq2bYFFrW11Cyc3IZ3xaUj0HCxUpD0ybRsBVAq9D1SQBHHsUvYDlgHQOuNC9TokAYh8Orri
	Y2tUAT9JyCF2vcYLYeP/DKKQvQcQKbbCYZNXYmp2qMH4CbtzNqaP/U6WrP7QF4cpUd8fonYh+l1
	2Rxl3c1yVFJX9RTRigo0U0gaWJGcASMZ07DkjAq6EyVwvYVOz/fL5Y72yKo=
X-Received: by 2002:a17:90b:5244:b0:3aa:6b5d:9fe4 with SMTP id 98e67ed59e1d1-3b9b3878afbmr1349542a91.12.1797686522712;
        Sat, 19 Dec 2026 05:22:02 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm4054448a91.16.2026.12.19.05.21.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:22:02 -0800 (PST)
From: l1za0.sec@gmail.com
To: axboe@kernel.dk
Cc: cachen@purestorage.com,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] block: count integrity segments across all cloned bios
Date: Sat, 19 Dec 2026 21:21:50 +0800
Message-Id: <20261219132150.2175111-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The integrity scatterlist mapper traverses all bios in the request.
Counting only the first bio underestimates the required entries and can
trigger the segment-count assertion. Sum each bio against the lower
queue limits and check the full count before storing it.

This issue was identified by a tool developed by our research group,
which combines static analysis with LLM-based analysis to identify
potential bugs in the Linux kernel.

The issue was identified through analysis only and has not been
triggered or reproduced at runtime. The described failure scenario
and impact are theoretical; we have no observed runtime symptoms or
corresponding kernel logs to report.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 2c6e6a18a37b ("block: recompute nr_integrity_segments in blk_insert_cloned_request")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---

diff --git a/block/blk-mq.c b/block/blk-mq.c
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -3301,14 +3301,18 @@
 	if (blk_integrity_rq(rq) && rq->bio) {
 		unsigned short max_int_segs = queue_max_integrity_segments(q);
 
-		rq->nr_integrity_segments =
-			blk_rq_count_integrity_sg(rq->q, rq->bio);
-		if (rq->nr_integrity_segments > max_int_segs) {
+		unsigned int segs = 0;
+		struct bio *bio;
+
+		__rq_for_each_bio(bio, rq)
+			segs += blk_rq_count_integrity_sg(rq->q, bio);
+		if (segs > max_int_segs) {
 			printk(KERN_ERR "%s: over max integrity segments limit. (%u > %u)\n",
-				__func__, rq->nr_integrity_segments,
+				__func__, segs,
 				max_int_segs);
 			return BLK_STS_IOERR;
 		}
+		rq->nr_integrity_segments = segs;
 	}
 
 	if (q->disk && should_fail_request(q->disk->part0, blk_rq_bytes(rq)))

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
