Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399470;
	b=Uu97ZxAryXHh9cm4FvBKdprpnkWZvhYrvjxrJq5jYh127nShOW5iFjcNBakr6wAWmUHp
	 bNoGMpJzwt0mwOrTT1OmCw4kwXqC1zLEXoKDojl25vHA6a/rgGEflS5qQD+n7zrc/neKY
	 AAmHzL5H6Giz6NBrWgk2iUCuGswYbxueypBlY3M2v7TUxMeVsdYO1D/UD3xVXReI1g41B
	 AxiteKrzjMQ8dIWKPcc05LfVllVc1BWq5nUyZg1UMvc9qbLRruz9++eGYIJSh19nF/D8i
	 2DwUybWxPffqpSX8UDKezqtL5HVuX3ic42O62YxDiOB73fthsE+3OB5ma9NJVqsZ7dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gbR+ujrKmWrm70X8Re3SnnS8S/tvRvAtur2j/qOvxNw=;
	b=GMPUwTeCsUw5VblEaB2v21Ah1kNmVtrugdN6r4Vh+Q+3SfQFbXAS5YT4Un2omkaKE/9+
	 SmTu2Bx3jGQWqs7VTl7/TQZiXgfPZxz4WI8IEy6SZa4uJDiRrVKpGNvLqo2takPvZHye5
	 lA4H6tDT07AjbBrblVmB8h8Bn7eyZ3JycbFu5hqTCDf540nyWddrJOtTk4MPhYRZHFdTt
	 6r29WUbU9+2Wzzz68Vw5AZCT9y62HkqMLhttAg2gJxAyIKsmRUfprdYR/sN0SloSEvkaE
	 6HHPv4uMofBq4M+T6bJwhTgqoxCAiSZHem78mzN9SDFtF4bTCJNR93RqA72vZwaKR2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdkqARCx;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCF1606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 05:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDCF1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdkqARCx
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso922175a12.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 21:37:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797399469; x=1798004269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gbR+ujrKmWrm70X8Re3SnnS8S/tvRvAtur2j/qOvxNw=;
        b=PdkqARCxAbx9mfQicf58stMNGosTDchpMdi6LZUGCLqXEQVJgXPItIoKV9PSOnI/T1
         BGtt1mJo9iclbNF9OfE3fX2HHBV+zufsCqW4E7HQYK1nvLgNcV+D4SzC82P2hh7jGkfk
         LDjokBlnsSqXzXRxxARj97NWXljoOKble69Ln6YnxIlyo8cQSXPiBbCtgf5/X7evwRh1
         ZciwsyzX0kUqgk4Uu02aX8V/EI6v36Y2WKk6gjdfBP77RKtxFAHcJmQnmyUOrbR8P6Dk
         Qb6gNtAGi6YipNpAeqg9cAzFBtO+yGJuRaFVIFHcZwqmG9lxo47NhoELvOek/Q/RWt7J
         NhSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399469; x=1798004269;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gbR+ujrKmWrm70X8Re3SnnS8S/tvRvAtur2j/qOvxNw=;
        b=OAxWQZvD7V0sqHrofsnzoVBouFqH966Hku5XdEIZUhRkNopq+dtxT71Cq/hC0zv1CM
         jio2MGHPXw75JAgKfyqGWpq04Wr5562ntRNxUHeeBiwBDfYDuvPn5SouBlKG1pzSMrVt
         wcSyVr/j/2xK0m1y+nRxRvbgPGubrdIkYDEpi103qwj44CsHrRnNiYrLxg4XuxPcFK/8
         7VpSfOpEMr3piq+BMN4b68xlPKX2VWIGJuAAIQTJOS378gc6s0XwfghEBBYtCPzOX3Bs
         aPwO4lqSNNO9hNmyBTYBhuYZRJQHET03OPEv/LRk5Fqn1a5ENAXuPNPai+3V3E6I9Naz
         NnNg==
X-Forwarded-Encrypted: i=1; AL+hErFQRnVA6KVS/FHPyx4F0kHxRWGtfZ1p9GPLrLs/dVORDbnSdR4xpS/DN2NDnd5hKHqTlZUjlDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOJRqRb/dwh3OM8I3FQwEyoT+TOhoKXBU0JUFDRMZnvEy0Yf0a
	+xaV+E7+Q13En6jn87csDWkQJKIEi4eE4ZhgM9xX4P/7Ld2Vzx14GrbX
X-Gm-Gg: AZFdTZdqXRiVfXQA5tP27fmvJ8TEL9OLmwrGZEhrf5wq0mxS8d+HplkUYeiMEE2mZ38
	7gRp71ls9TjPBVrrmQuBFghJeEOo2I3qsN8a15TPvdKROhIgj3OMYVoLcYWjy2omNlLJaI55YrR
	YhqLzNibaxvHI4O44A7sXA86rAxtnwA9HsvNHATW/ezYWBhOd3ZuMRdkkw1z8cdRas8MO/Onsca
	KTcbpsx0+Wia6BfRGAdY4DHDMiez5Yns2D6Ca+eFLhtR5vPLvrpcStpJB+xgYxQphoKNEyy+shy
	eg5r68svL98LMh2s+e9SpLko3pssvFP76ZdN/CSX9vridecfBi/OOzwBKZUzfpG1czWo8YO4VRd
	1jxPfLQbYtxs98WyqryGCwvX+OL9O5pJnWmtfDvBQ1ogVE1/VPRwRFxFsdgpTa3xgmrN6wbL2Cf
	xF8LstuywIixQS7ln1yGUazARaG+SP15Gjv/cFuh8A/qypVV0A9TQmm56YK01bMDKD0nxbduDpd
	ehypM0i94B5GzqU54rJ8EFNZUMZOP3MZUbBuhLmcY7FBXFq+WrbUodcyV6zlt/DcSN01teoCZdf
	SC+KUBQqO6AWjX5StCIcRo1mmymWTXURe+2k4+xyqnN07n53nvXp6hRKwP83hr/+RfhUqYTbbaj
	v
X-Received: by 2002:a05:6300:48:b0:423:d4eb:e777 with SMTP id adf61e73a8af0-4285f3b6253mr797208637.19.1797399469039;
        Tue, 15 Dec 2026 21:37:49 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8eb3dsm1225424a12.27.2026.12.15.21.37.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:37:48 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Muchun Song <muchun.song@linux.dev>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Donet Tom <donettom@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] powerpc/mm/radix: map only the requested vmemmap range with base pages
Date: Wed, 16 Dec 2026 11:07:38 +0530
Message-Id: <5d534d2b735518722e336f2129ba6b0b5412cb6c.1797398758.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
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

From: Andrew Morton <akpm@linux-foundation.org>

On powerpc64le (radix, 64K pages), a 1G-aligned device DAX namespace
failed to probe after a neighbouring fsdax namespace had its PMD_SIZE
vmemmap allocation fail, and kept failing after the fsdax namespace was
destroyed:

  WARNING: mm/sparse-vmemmap.c:268 at vmemmap_populate_basepages+0x42c/0x680, CPU#7: ndctl/470

If the PMD_SIZE allocation for a vmemmap block fails,
radix__vmemmap_populate() falls back to base pages, starting from the
PMD-aligned address rather than start.  That maps vmemmap pages outside
the requested range.  A later hotplug overlapping that PMD finds PTEs
already present and hits the WARN.  The device DAX namespace then fails to
probe.  Skip addresses below start in the base page loop.

This can also be reproduced with the following sequences
(with -m 2^N + 1G):
  ndctl create-namespace -r region0 -m raw              -s 1280M
  ndctl create-namespace -r region0 -m devdax -M dev -a 2M -s 256M
  ndctl create-namespace -r region0 -m devdax -M mem -a 2M -s 256M
  ndctl destroy-namespace -f namespace0.2
  ndctl destroy-namespace -f namespace0.1
  ndctl destroy-namespace -f namespace0.0
  ndctl create-namespace -r region0 -m devdax -M mem -a 1G # this causes the warn

The rounding came with f5164797284d, before "mm: Generalize HVO vmemmap
population", which makes the left-over entries fatal.

Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start alignment")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Co-developed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: Donet Tom <donettom@linux.ibm.com>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
Cc: <stable@vger.kernel.org>
---

Andrew originally reported and submitted the v1 fix. Since v2 addresses
Sashiko's review comments with minor changes, I have retained Andrew as the
original author and added a Co-developed-by tag to allow for further changes
based on review feedback or test results.

I have tested this on both v7.3 and the latest upstream kernel, with no issues
observed so far.

[v1]: https://lore.kernel.org/linuxppc-dev/cb2f9b2d852843179a1abcf644a6caa2.1@linux-foundation.org/

 arch/powerpc/mm/book3s64/radix_pgtable.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c b/arch/powerpc/mm/book3s64/radix_pgtable.c
index 4dc1e0940e7b..761f6c8a90e3 100644
--- a/arch/powerpc/mm/book3s64/radix_pgtable.c
+++ b/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -1069,6 +1069,7 @@ int __meminit radix__vmemmap_populate(unsigned long start, unsigned long end, in
 	pmd_t *pmd;
 	pte_t *pte;
 	unsigned long pfn = page_to_pfn((struct page *)start);
+	unsigned long base_start = ALIGN_DOWN(start, PAGE_SIZE);

 	if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
 		return vmemmap_populate_hugepages(start, end, node, NULL);
@@ -1148,6 +1149,14 @@ int __meminit radix__vmemmap_populate(unsigned long start, unsigned long end, in
 			continue;
 		}
 base_mapping:
+		/*
+		 * Base pages below the requested range would map the
+		 * vmemmap of other sections and would never be freed,
+		 * so start at the requested range.
+		 */
+		if (addr < base_start)
+			addr = base_start;
+
 		/*
 		 * Not able allocate higher order memory to back memmap
 		 * or we found a pointer to pte page. Allocate base page
--
2.39.5

