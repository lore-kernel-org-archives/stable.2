Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751224;
	b=Ttsz7mwO7xe+yic1mjFN2hQdiA97BwEi1ltCY/kDkw6L4TbbfM2xHtiMKShX9bLBYzgf
	 jaxe0IE9dpVYYMdFsatQ/WP2zjjeAsw6xlQfOP9JJcFFCUkDWnb0Y2JSmaGbQos4GSfr/
	 xrwroA/I9uQAT5dTaCv3yuN9m9Z8BcaJW7IIPyzOQB8jGHFRoQDLCOeKF7BosyDmoeXcT
	 aA6NCba2a3Y4zxcnhP/VWROTg/Okc3mxnurAcmx1EBwwBk0Ryvz6BcnfQXF5/5X3CB6c4
	 D2HGAQB66wDpkthaJha0hP0fx5fG2+hkHKP7FkufRkJ5b8yZc8Q30PP3qZIL3OQRuWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751224;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BB7hr3DA3+5Mc/nl/Yf+6btvJ2b/iH4ouRh7q31h56s=;
	b=nBLXrEBcNbMjeZDuGM4DJVVtv/Z9+IKV7Bj6JA5LeCFXk0hfrVKLNO+sb6IX1tSE0JTd
	 Lemti+UvkR4gvGzm+DVOIJDXhQUfde49iAJHq9W8Gqc/Aq7m45yCVeQ6Uo5drTuyOsB6T
	 6S0yu1sgb28scP0Gj6HKWTYfO57YOV0d3ub480mJlmIIg4neNOZrY67BZcCy5Rg6Gv1K0
	 p8zM2gwRvHsuN4xXIWZe9Mg2pM9xEZLZJrIYdGKdfPwVzexcbdIeL/LfhZayrBhTVkrsL
	 5ezCaeBR0aMVljRgGsIU4XJMS+O2DVxY6xu4oLLCy44EOgJlwVVIKXUQe85GcIp6HEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gVXs/azh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F19A606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVXs/azh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C59B1F0092B;
	Tue,  8 Dec 2026 17:33:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796751224;
	bh=BB7hr3DA3+5Mc/nl/Yf+6btvJ2b/iH4ouRh7q31h56s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gVXs/azhGNz2H5Z8xtvvw7FQOwdq7sBdmAwUm/lWR/ZoXNpK/9SzFQEnSZ0N2DIU1
	 NszLUuuo3Gyb6sLKbcG3XEdIhvm/2cxeMJVTCAnpy7NKI4A6ytB0hMRDSRthd4nd/p
	 vn2uRhkF+j3r6tjdU8qfr+6I0lMTBKzrdV6HqsVR9ku4q5prGHWdh4ib57N42DPvWQ
	 G9RgjrFV3GgiMp2Bl0Aj5SM8aSenu+RI8AbzPlLZSGxChz97l+sbCQBMqHVHMUkVaw
	 9z1OyF/JqgrIN14yM86zVSXzcEEK6ize8ZWzc7iIzB4u+FGFLFK3abrt4EhtJFlggV
	 IxfAX5T9rDnBw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	"Gregory Price (Meta)" <gourry@gourry.net>,
	Balbir Singh <balbirs@nvidia.com>,
	Alistair Popple <apopple@nvidia.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] mm/migrate_device: fix ksmd oops on a migrated KSM page
Date: Tue,  8 Dec 2026 12:33:42 -0500
Message-ID: <20261208173322.3187189-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120729-stump-graves-060c@gregkh>
References: <2026120729-stump-graves-060c@gregkh>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 0f41c57aae7fb679e77e8a36f22acc34bc097fe8 ]

After a KSM page is migrated to device private memory, ksmd can oops,
and KSM then stops until reboot. A process that maps the page can also
loop in page faults when it next accesses the page.

The problem arises because KSM doesn't know not to try to look at device
private memory that does not exist in the direct map.

In addition, ksmd skips all device pages when it scans, so it drops its
rmap of a KSM page which was migrated to device private or device
coherent memory.

Disallow migrating a KSM page to either by explicitly testing for this
in __migrate_device_pages().

Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ ljs: tweak commit message, comment, also refuse device coherent ]
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Acked-by: Balbir Singh <balbirs@nvidia.com>
Reviewed-by: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261113-mason-migrate-et-al-fixes-v2-8-50a2ed382b61@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Adapted the KSM check to the per-page loop by replacing folio_test_ksm(folio) with PageKsm(page) and goto next with continue. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/migrate_device.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index cd7248a2c8c23..a38893f3e3077 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -751,6 +751,11 @@ static void __migrate_device_pages(unsigned long *src_pfns,
 
 		if (is_device_private_page(newpage) ||
 		    is_device_coherent_page(newpage)) {
+			/* KSM does not scan or track device pages. */
+			if (PageKsm(page)) {
+				src_pfns[i] &= ~MIGRATE_PFN_MIGRATE;
+				continue;
+			}
 			/*
 			 * For now only support anonymous memory migrating to
 			 * device private or coherent memory.
-- 
2.53.0

