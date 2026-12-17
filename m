Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511080;
	b=fr4/JEiSccMFHizalEgaMd4PFhrOmuJrO0Zgmiw00qcgaBYbLMk62cfMNcs9BcMBpoHi
	 7/uqvMi330Zu8eyF2NkqRDBAnmokyxwNutyVeswhgSpn1zh6pO4q+ppFa/uqR1heEzMy7
	 pob2Lj92knIerKu5+BpOT3CATZMsxE57g1JHQ96hfNg15dM/lRVcSIidpwbWQ1ZGtIq13
	 wRg2OwHJiTPrXgcPAzCHoz30fFh8F1bHnk5gYOqLepHohLH0UDHGxzfFz+CC3eSALUdvp
	 xskDFA79tobIFNSwnm1LA/U4DJQKkO5Ks8cDWvtQkgFJyUCfP1uiIK/aAFjAxOPTHeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511080;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Af1wKFTiShNfAbUxMFVnJvqG7edMGcoZlEWs2guP8GU=;
	b=EN/PhG+hzztll2ExzHJQM7uqmgNZvpXbwS++JnctgjV+i1/Eg3GbGanPagSPrR2ppAYs
	 IaLQLqqha/qhJ3qfnM+dQIioJaAM5YjL/fTBV4du2atd4gjDRwCcsEgOJSyDiMyBOZ3hF
	 hSMznLIDRfgIZCqj0C8Oti206D3nnjcXYOpxbX2oLqTcZdq61n+DEeSyhogN+z2q5S4LA
	 MrWaaxCPrMIJkg7XD4qoZ4QqHzcltMhI7t/D/wURKt+bmstP2oyG9GMCr9uTAmeDB1y8E
	 wIc+rqLUdnXoAET2qkJBACn0JZvrpmeCEGXoDaQeQs6rXN2yESjoJ9chb74WJbhZuuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeC8dXBP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B25A3606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeC8dXBP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 175F91F01564;
	Thu, 17 Dec 2026 12:37:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511079;
	bh=Af1wKFTiShNfAbUxMFVnJvqG7edMGcoZlEWs2guP8GU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VeC8dXBPV2v1esM5B/ZY9ZpNSW2EKr5AVOVXa2IoKS75dcXSsGwrceIUePs71cgAV
	 pQPkpj+S97a7jaHnX3jBn4k2LEI1OaytTb2+QGzJ5mGTrDoWaTCueIYSWfBkobzvK6
	 QZbzEqQ26U7pEke+Uubwx7O6isn086I9JrmXoaEu966kvMc7+8KClsy3oepTfRBf8c
	 5uKJm+I/tthNAWlGoqVA17TglBhtmdDGgaNFLiDXSWzae7LLw97man/Ia9+BQa8tk8
	 OYoMwjKZdv4RPeACap/3ACZbKHkHxShFx6S8fS6+wG2/u0jGwNwrxRGCeQ5ystp1ta
	 WhSiRaBv7lF2Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Aveline Noir <jm5905938@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	=?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Francois Dugast <francois.dugast@intel.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Patchwork <patchwork@emeril.freedesktop.org>,
	SJ Park <sj@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Alistair Popple <apopple@nvidia.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Zi Yan <ziy@nvidia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] mm/hmm: account for subpage offsets in device-private PMDs
Date: Thu, 17 Dec 2026 07:37:57 -0500
Message-ID: <20261217123625.1747443-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121558-crushable-barricade-eb91@gregkh>
References: <2026121558-crushable-barricade-eb91@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Aveline Noir <jm5905938@gmail.com>

[ Upstream commit 66553146ef02aecf683bdca922a92e5471f8ffdd ]

When a query starts inside a device-private PMD owned by
range->dev_private_owner, hmm_vma_handle_absent_pmd() still fills the PFN
array from the folio's first page.  The returned PFNs therefore refer to
earlier pages rather than the requested subrange.

Nouveau's GPU fault path can query one page of a device-private PMD at a
time.  Xe's SVM fault, prefetch and userptr mapping paths can also query
subranges of their own device-private PMDs.  An unprivileged process with
access to the GPU render node can reach these paths on hardware supporting
device-private THP migration.  Xe can read the wrong application data or
silently overwrite earlier pages of the same process's device-private
folio.

Nouveau aligns a one-page GPU fault to the PMD head by subtracting the
fault offset from the returned page.  The faulty HMM PFN already refers to
the head, so this subtraction can select a page before the folio.  If the
preceding page belongs to another allocation, GPU access can expose or
overwrite unrelated userspace data; an invalid page can also fault the
kernel during its address conversion.  This worst case follows from the
source, but has not been demonstrated on a real GPU.

Add the query's PMD-relative page offset to the initial PFN, as the
present PMD path already does.

The device-private PMD migration machinery first shipped in 6.19.
Backport this fix to the maintained 7.3.y stable series; the HMM path
exists in 6.18.y but cannot be reached through an in-tree PMD-producing
device-private migration path there.

Link: https://patch.msgid.link/179342234355.4.16705453209886955762@gmail.com
Fixes: 10b9feee2d0d ("mm/hmm: populate PFNs from PMD swap entry")
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
  Link: https://lore.kernel.org/20261121160037.1a479f3c8b4e860bc23c106d@linux-foundation.org
Reviewed-by: Mika Penttilä <mpenttil@redhat.com>
Reviewed-by: Balbir Singh <balbirs@nvidia.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: Francois Dugast <francois.dugast@intel.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Patchwork <patchwork@emeril.freedesktop.org>
Cc: SJ Park <sj@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: David Airlie <airlied@gmail.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Christian König <christian.koenig@amd.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: <stable@vger.kernel.org>

 mm/hmm.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

[ sashal: Replaced softleaf_to_pfn() with swp_offset_pfn(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/hmm.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/hmm.c b/mm/hmm.c
index df9b11e1d8ed0..2cc34403faee2 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -343,7 +343,8 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
 	    range->dev_private_owner) {
 		unsigned long cpu_flags = HMM_PFN_VALID |
 			hmm_pfn_flags_order(PMD_SHIFT - PAGE_SHIFT);
-		unsigned long pfn = swp_offset_pfn(entry);
+		unsigned long pfn = swp_offset_pfn(entry) +
+			((start & ~PMD_MASK) >> PAGE_SHIFT);
 		unsigned long i;
 
 		if (is_writable_device_private_entry(entry))
-- 
2.53.0

