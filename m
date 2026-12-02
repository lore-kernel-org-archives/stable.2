Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212762;
	b=uNkQXviYwi9es3e2NMuUGvKbwrxZfJZnC2nb7daX0Kov2iK4m4TbQqOEeYRE9FPQFJfl
	 3tK9QiCPIVkclKxjwl5JuNou7f4eHp19Es1T4EGTu5XoY8tVYhPtoNdQQrYfIjdtwzOX1
	 iI+2GxHdvQ//qfq6X605nLJAzu2u4/hNO1fTBnGnb623p6atJdQPS2laqktGIVm7uCfn7
	 UR6w139prsd/R7KuQNXHza7pmkZw97e1T0Y6GLy8KDTA5PLkMsXkDSF8TKbUjggb2FHBb
	 S+Q81EY7O0roLqaMN7gcesARHdz5tkB7RkrWPAAlwW7s9QzVnyB2Zbrx4zRhlwsoylA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4cRncnlYcsrmwZlsYFuytt92AfjapdUAP2suCpmT+UI=;
	b=iJEBKqQt+9UgRELlpdgjMan5ltV69eg903BQdRXLDZlu2OeRgMcnnj4CpJf/IyCpQRtq
	 ZHYPuQ/iOLBPnOlYotOkhpsbOt7zM1qlGJ+SiAlT5FmW6Zy2H6yg0SOzcGiJCya+bANSm
	 8rfURd4PmcND/sLUONDLoYv1sK8/Mt1ThNvj5pCZOdJqdHhefqNwNWKPUBaWdjGpkU4Jq
	 BvYupYl2Z9E8X/Q1XGULaRVl20onXZFwwD+7Ld73E2xTfac9Zm/3CvlYF+291UVC4RJby
	 b0y0jqrwuo3uSMxsEId8tqxm2TCghR26caswqeN9miJKhcxTl3xYiI/SSYE4YEzBzig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsuUUFsA;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F2D606A325
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 11:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F2D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsuUUFsA
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso7239740b3a.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 03:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796212761; x=1796817561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4cRncnlYcsrmwZlsYFuytt92AfjapdUAP2suCpmT+UI=;
        b=DsuUUFsA8pCJ74ANTkvsVC4a5oXMgfjkXMGMf3L2lrLoBVDswtEt5iQ/BqsBpl1Hwf
         spKuNjzuDR9kd9cEKMvWtuWO/dfFTOKt+zPixihkEzO2lljM+YAvzCutr2xY4TXlEYE7
         HeUVXf9IL+Z0v1PUSKSEafsoY8BgZxX7guIfjrBac51anzDQHqSJRxq6nq10fNL0P/Pt
         Qr0ks0bgULjr4M2CSzNsuqOtqo0Af7q/HO6rOdInxOcb1VjkQjw6aolyG1IH8EEpWcen
         y+3o1fipnUbsiGyXniE7fvRcUgvB29QqBfgYCCzwxNWQvL+rblJk+kCG3nh0xxJCTdzc
         l/Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212761; x=1796817561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4cRncnlYcsrmwZlsYFuytt92AfjapdUAP2suCpmT+UI=;
        b=w72MiJEjbSivK+d/2BNk+nT741v9uZwqpHYv4blPQdB5i4lnn1GjpLt9srp1l59b+m
         VCy+kxHiM80rrvHrJd01sAwnptIriTwyLJAVohyB6u1HM3kEdb4D57y3hZ5Nj743t5ut
         O+1kWQDrbTDAf7bIbsCbyer2Z7a6xcXKqeWvicSsOh4+TpwSfIMIJPy72XIBMRWsOzaZ
         R0RjMB8npBU0wTmoGzmDogefs7t/Hl3t1wlxvA45dJtV2A+Oz88SpRjzp7qaKxsJZVfm
         Rg3rTClE8lKCw4O2yDyYG1w1o8Tbj52228xEsEEsaWKdm340BYogq73gwvVY7IWTCk+k
         SIOg==
X-Forwarded-Encrypted: i=1; AL+hErE3TXPb9vsgmNkUqU72BbHHKyldtxQ/G87JL95qreWaMmF8ld/1WRiyPjfLV0Ezv0o4aOUn0tE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FyPfuInCsNHX8PTIv1yaYMGUlDjttjh9dEggMXWjTbRB9AKS/
	X1CKVSKXex4XFghhIDE80Qgiw1U7gJEj6WhsooYLlyWNjL89qilFNdHh
X-Gm-Gg: AZFdTZfVe0Pq5iCrn2BYe/dyagJcWuyqJLks1NeCCg6sNRdATXUN71mhxynVtQUV2i+
	ZEvZzl3SN9GTUrHraL08v7dto31NRHWNVYgjacKsbhym/zdjqIvDMM/QDNHr24XJq7jfvFb8sfA
	SDUPDjCOiy6WF3AxWxc1D+PXGWtyopjuVsHQRNuL9qHIDuUr+Tv8fpDDZS8QlnGMROl+/CifnOJ
	vyd6jpHNN2Tm/5SvMdxMis9tEWKNWjd66t0at7FPipEfQ4AR+IclSiKVJG8T4RCV2d5mIUxXt+8
	fyrzbTWLicBQG5hcba3HcQLbRbxkvmLGYbutJokg5dbOQ24lf9630tPDJEhagKsB5e0BCBgW6gR
	fbmxbGCggyJqxQAdlVbWigtvOV58C92NiR0NLvdZIZFCZgWYUXrqhptnTRUB3iugxUrKAjuI2h6
	kN/mJUaEqZmqTIK6XpUKZzX6v6G+fafO+td8vrdDIlIi8n1UacSCvB90ZlqgBzg0Ra8GisFW1Jz
	pSdq4fTO/NcLxp29/Pov1r4f0LBFtZH0kQVloPNUkM7tlYENK+0KoY5xulFWV1V32DskVgxprxp
	Ee5U8ZTi3/4aOR3IEkn120CNFhdlkhLBG0iOc/rgXK31X5IYP4qV+K8/
X-Received: by 2002:a05:6a21:62ca:b0:3e1:9071:acb2 with SMTP id adf61e73a8af0-4014e35c5a5mr31186547637.33.1796212761296;
        Wed, 02 Dec 2026 03:59:21 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d03adafsm22410362a12.23.2026.12.02.03.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:59:19 -0800 (PST)
From: JunYoung Lee <ljyoung04@gmail.com>
To: peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org
Cc: mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	JunYoung Lee <ljyoung04@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] perf/core: Don't loop forever on a bad pmd in perf_get_pgtable_size()
Date: Wed,  2 Dec 2026 20:59:02 +0900
Message-ID: <20261202115902.586760-3-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202115902.586760-1-ljyoung04@gmail.com>
References: <20261202115902.586760-1-ljyoung04@gmail.com>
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

perf_get_pgtable_size() hands pte_offset_map() a copy of the pmd. For a
bad pmd, such as an x86-64 espfix entry, pte_offset_map() fails and only
clears the copy, so the walk reads the same entry again and retries
forever with interrupts disabled. A PERF_SAMPLE_CODE_PAGE_SIZE sample
with an IP in the espfix area hangs the CPU this way.

Return 0 for a bad pmd instead.

Fixes: a92cbb82c8d3 ("perf/core: allow pte_offset_map() to fail")
Cc: stable@vger.kernel.org
Signed-off-by: JunYoung Lee <ljyoung04@gmail.com>
---
Changes in v2:
- Split out of v1 into its own patch (Peter).

Tested on 693c2e04e3f1 (kernelCTF LTS config, KVM guest, AMD host) with
a root exclude_kernel=0 breakpoint event probing the 128 espfix slots:
- With 1/2 only: the probe of the populated slot never returns, the
  console fills with "bad pmd" messages and the guest stops answering.
- With 1/2 and 2/2: all probes return with code_page_size=0 and no
  "bad pmd" message appears.

 kernel/events/core.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4c7f173d7..dbede0eab 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -8710,6 +8710,14 @@ static u64 perf_get_pgtable_size(struct mm_struct *mm, unsigned long addr)
 	if (pmd_leaf(pmd))
 		return pmd_leaf_size(pmd);
 
+	/*
+	 * pte_offset_map() fails on a bad pmd and only clears our local
+	 * copy, so retrying would read the same entry again and loop
+	 * forever with interrupts disabled.
+	 */
+	if (pmd_bad(pmd))
+		return 0;
+
 	ptep = pte_offset_map(&pmd, addr);
 	if (!ptep)
 		goto again;

-- 
2.56.1
