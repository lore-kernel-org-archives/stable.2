Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750637;
	b=vca/tQLopGHHMnP3Ae7vaOFP/jlYDkdyP2e1ruh2aCAoezNMLBD0aB6SyOjDUwdQFwzB
	 YaDdoJ5pUCRVWxIR4EVClS8Yuv1fPeDhlpshrK/T+6XRsaTyEzA1VlECFrjpNmF2Un9dq
	 as+rKmvtbAdJDMyjA5ft8AFKGUAfrBwgDznCt8rysnU6Y8GNBkCxQECEdvmhH+2/FPxh8
	 AlI+SFAHQsayxGIO2WTNk5xmyEE51MGsl973Kw35MI7bQ1zJTQjAN5m/QevWcTsxQaRaK
	 vBT5YF41Ka4GLniK/Z4wlw7xo99e0O9qwtmHdwvdmqAXo8klL0SzNU2oLKFsuZ5n/1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750637;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TVJZXjEx/X7bR8+pPl7KPNeADpjhCgJ7s3sTvPftUwo=;
	b=y1TYxqLv+bnF7l+1Oarpzt0bU8pn0WNo15XT7TIRMtGk/0ToL4wGX3C3SrLBO/FZF7v4
	 Y3z5L1+6H5nRs+W/RTuxsVvKkviKVKlILhlv8VimSU5u4CodR+5BEGSiUZIm6+Hvrl7uT
	 nRVeoEMvIwWWrTPZrsJpXwgSH8W2sh1zy0gc1CzyE10hNjul+cdQ8JEI84ebsk6bnYQEL
	 lgp1PIkg91CfSiVNhLr1Hgjgy+r4mwju4YRNEFxLvOxbCHXr/zcbw5Eq09RAjzKjKSZpz
	 B+mDAkPF+m5nuAVAVCDJEpEF3+sbWRoarJJzcYBrhFQ39WAa+XSZcg/ur7CnIXSn7nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCf07E2S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683A6606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCf07E2S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A84AA1F0092B;
	Tue,  8 Dec 2026 17:23:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796750636;
	bh=TVJZXjEx/X7bR8+pPl7KPNeADpjhCgJ7s3sTvPftUwo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TCf07E2Sf+r/wX6G4c1kCgLXnwieK9Nk9+/oQ85B85DCaFih354pVRE+3mKXYjNrQ
	 LwltVTQPLg4EhRjS1vtala9xQxSJX+xAs47iJ6SsGFpfa1fSPrTYFoymzbs3+0RAjq
	 7P76OcrRIsnP1Lk7+QSM6DM/x1EWjvmhUtvrxyj8LKaD14BCkHJoEVlNpFa1z6cvJA
	 ygCUXTjSjmmiodkxem5665zwA8PB13beXlDiSxTkbw/8WjvwQoI3lZi32UiqM6mI8V
	 LW224AS06mmwLR7vuppkH1bpu897OTDgvlPjbFN2ejYFB+kyv4e8DbCfwbrxT9qWVs
	 2ue7okoW4g1CA==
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
Subject: [PATCH 6.12.y] mm/migrate_device: fix ksmd oops on a migrated KSM page
Date: Tue,  8 Dec 2026 12:23:54 -0500
Message-ID: <20261208172335.3142585-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120707-unshaven-antsy-165c@gregkh>
References: <2026120707-unshaven-antsy-165c@gregkh>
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
[ sashal: Replaced goto next with continue because the loop advances one page per iteration. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/migrate_device.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index d655f3c0f3e76..01212a0c2126a 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -734,6 +734,11 @@ static void __migrate_device_pages(unsigned long *src_pfns,
 
 		if (folio_is_device_private(newfolio) ||
 		    folio_is_device_coherent(newfolio)) {
+			/* KSM does not scan or track device pages. */
+			if (folio_test_ksm(folio)) {
+				src_pfns[i] &= ~MIGRATE_PFN_MIGRATE;
+				continue;
+			}
 			if (mapping) {
 				/*
 				 * For now only support anonymous memory migrating to
-- 
2.53.0

