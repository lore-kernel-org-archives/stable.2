Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638810;
	b=EFys1eCW3p9YSfaOyuMoLuGE+nfq5E0sUqO4y9McSpS94nyuwQiMQwODPcZgd/yhpQed
	 lANk3NtD7J4Pq+kPNXscaesEQWreAjtonsj93rQ/88PegjXcDVTh5y1lkuZ0bOby2RyKs
	 0PYtlfvEW3dPriAHF1Fra6HoX263AoPlETIWvGoldkL+tZNY8tHTC7GzUCxnhiVLR9o4e
	 XHtUAfO92nxsvI8mzaHE9QOpmn5Ao3uLCscYROWG0UVnEJUxBm/WBPc4jYdB1q1euabp+
	 Vlq14WV44ujQP1WUdjuXf2ZDUigowDVd9vl0dCJ4Ap8x21/lam+YFlEefBL6TLfFQVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638810;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=9bUlSZkFAylzP084nvuEJq5ZPbOtGc4Y+4hyKa9T/z0=;
	b=eazTykUVx+FARPF1GkE5YFNqmBSXl2yyf6CfGOY4nIQiWprgrobAoVPG5nnLUqDep/FK
	 Y6OhdNhi5dDN7idfDjVkpPSdIgc04M/woXH+eMaX5E44mLuw234AQCI2n/nnZEo18XcLh
	 uRltdOtmqY2yEs3C7EB+mIDW23hE6itgTrqukTfCNf/EwTX8IhI8x34lp9SIpBrMJA0UX
	 QT018uTE0NONe8fnVJlgoORtP5Jnl4PKy/sWQjJkkp0oVywBgmKiix+jrEfFKD+ck6key
	 ALxpdBmkGXBzIK6k7fhD7NxVdNvukqClokNbueuSpcRNuG1GagzN8fr3jDenJRPCZKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TTMZ7ltb;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56123606A31F;
	Wed, 30 Dec 2026 13:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56123606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TTMZ7ltb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=9b
	UlSZkFAylzP084nvuEJq5ZPbOtGc4Y+4hyKa9T/z0=; b=TTMZ7ltbasMZ9OqEvX
	R49qm9vMxT8VOJZspbxebLREcVEfB/RdULnwzNX9OP78lXjpSfHxzXiYJHE9QbXJ
	L6EwI9O6Uy2DO+csIvNGM2yvIPccmDKYXscUEv7bY+4soRY8KOx8xasFrqarJVZ1
	kuAVTYueQvh5XzjbJIXbFD9Es=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wAX386ZDDVrFXWCSA--.59937S2;
	Wed, 30 Dec 2026 21:52:26 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iommu/vt-d: avoid overwriting cap in alloc_iommu_pmu()
Date: Wed, 30 Dec 2026 21:52:23 +0800
Message-ID: <20261230135223.2650060-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wAX386ZDDVrFXWCSA--.59937S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cr1rWrWkXryfGw1DuryrXrb_yoW5JF15pF
	1UGayY9w4fJr4fu3ZxJ3W0vFyY934kZayqgFy3K3yDXF4UGry3uasxKryrtFy7C3y8J347
	tw15XFZrCa4DArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jKdgAUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC9xpR5Gs1DJrxMwAA3S

alloc_iommu_pmu() bounds its inner loop with iommu_cntrcap_egcnt(cap),
using CNTRCAP for counter i. Each iteration overwrites cap with that
entry's CNTREVCAP register. Both iommu_cntrcap_egcnt() and
iommu_event_group() read bits [31:28]. Later iterations compare j
against the previous entry's event group index instead of egcnt.

Even on spec-compliant hardware with egcnt >= 2, this breaks the loop
bound. It stops early and drops event capabilities when the group index
is <= j, or reads past the counter's CNTREVCAP registers when the index
exceeds egcnt.

Read CNTREVCAP into a separate local so cap keeps CNTRCAP across the
loop. Warn once and skip any entry with eg >= iommu_pmu->num_eg before
indexing cntr_evcap[i] and evcap.

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: a6a5006dad57 ("iommu/vt-d: Retrieve IOMMU perfmon capability information")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/iommu/intel/perfmon.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/iommu/intel/perfmon.c b/drivers/iommu/intel/perfmon.c
index e40ed25..8d8c380 100644
--- a/drivers/iommu/intel/perfmon.c
+++ b/drivers/iommu/intel/perfmon.c
@@ -675,15 +675,23 @@ int alloc_iommu_pmu(struct intel_iommu *iommu)
 
 		/* Override with per-counter event capabilities */
 		for (j = 0; j < iommu_cntrcap_egcnt(cap); j++) {
-			cap = readl(iommu_pmu->cfg_reg + i * IOMMU_PMU_CFG_OFFSET +
-				    IOMMU_PMU_CFG_CNTREVCAP_OFFSET +
-				    (j * IOMMU_PMU_OFF_REGS_STEP));
-			iommu_pmu->cntr_evcap[i][iommu_event_group(cap)] = iommu_event_select(cap);
+			u32 evcap, eg;
+
+			evcap = readl(iommu_pmu->cfg_reg + i * IOMMU_PMU_CFG_OFFSET +
+				      IOMMU_PMU_CFG_CNTREVCAP_OFFSET +
+				      (j * IOMMU_PMU_OFF_REGS_STEP));
+			eg = iommu_event_group(evcap);
+			if (eg >= iommu_pmu->num_eg) {
+				pr_warn_once("IOMMU PMU counter %d event group %u >= num_eg %u, ignoring\n",
+					     i, eg, iommu_pmu->num_eg);
+				continue;
+			}
+			iommu_pmu->cntr_evcap[i][eg] = iommu_event_select(evcap);
 			/*
 			 * Some events may only be supported by a specific counter.
 			 * Track them in the evcap as well.
 			 */
-			iommu_pmu->evcap[iommu_event_group(cap)] |= iommu_event_select(cap);
+			iommu_pmu->evcap[eg] |= iommu_event_select(evcap);
 		}
 	}
 
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3

