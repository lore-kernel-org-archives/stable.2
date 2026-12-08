Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750338;
	b=HHpvBPdJ6gS/QWHhy9fiisQ2UUOCTFCD7BTAiER4gJzg4CxbA+QQb4iLcsC08b6S6xYP
	 /AYYs6WtFBRyvvgGSIvsEXbMtI6s+JKtOawSviGBCKx1lTQQOUl02iNm6N8rw+hNbOK1l
	 mDZtB3m16XkKKabh8fMHC1x2/b+032Ul3Dqu5co2OWgS2bjSiq1WneIKmuyiTk9CyVNzU
	 8G3FDr6GSmfWESfaAqldjDBqIyqmtfIUKhpBhhFpOe0Z53a9FIky3FN+jiRbiirz4F224
	 MnBBAlH8RCamV8CCBpxVjBQukLs3Kg0MB5Mat+WEXWRyJ5+h9cOG6+ne4Yp8n2Pd8Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750338;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ifEVKfSGI5Urq6iyYInT5F9hngNWZ0LvmhZxwgW+Jx4=;
	b=Ix0JkQMz/5q6jaEJMNWV/6+8yo9IhZHK22G7BSCk8VaeWdm7MdlPCIR3LAJt4Ils6lWe
	 VIr/raAJOgUL8AZEA1CC4aDmw4giyhCK3vURobWP4tvqdanz8p4EpEpdLP6qJ/CJw5yew
	 nO1kESuyl3lKCZnFXQfL8fxadKMxdgtb3SFoV2TCuBmRLrwZy8NQ22PUMNz+yqkRtyOT5
	 Vv2JPusg7Rz4WJqI8x+wu00KjlhxVatJCydmE68cnhZiPvTUodol8a6icacfbwGxCmJlp
	 x9QE7Qg6Ta9b1i8oXYlnQ42XcjBuR6IhYuXsplJ4Y7iiOwJqxpvtGlp1ZgmTKnvY3Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWCvWt3B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C260606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWCvWt3B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11D731F0092B;
	Tue,  8 Dec 2026 17:18:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796750338;
	bh=ifEVKfSGI5Urq6iyYInT5F9hngNWZ0LvmhZxwgW+Jx4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aWCvWt3B1nt93O2V4T5X3uhNHuYSQFCellPylKvVFYabetXsP9VpIL5Lho81FEpe7
	 1iFmvyOlof5A5rttWOyK6BuGYfM24ry1nttqcI43Luqe4wSlBYhb8aFWvNdVnNzLyM
	 iDoN5pJzy1HV7K9xuwASQX3ZA4ruHuhEOkAoCuR5J7VS48pJKvXjHwaGj84kw8VJmq
	 lOrVnTn9h7kJ0ZTXjMQG55tKWrwYQe6vj5SFch0oP1DxQ3LlgKI6nkJbYFNaiU3+VB
	 FwMBGdAIherDYCtl8OLf1k7+U+p0R8gwZ3BKHQ/iiOugMbWJf8eifhxm+8IhiiZIWr
	 bUIYZWp603qgw==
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
Subject: [PATCH 6.18.y] mm/migrate_device: fix ksmd oops on a migrated KSM page
Date: Tue,  8 Dec 2026 12:18:55 -0500
Message-ID: <20261208171837.3095021-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120706-ooze-mutual-b0fe@gregkh>
References: <2026120706-ooze-mutual-b0fe@gregkh>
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
index 6ae954ec01108..9e117cb98cdc8 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -753,6 +753,11 @@ static void __migrate_device_pages(unsigned long *src_pfns,
 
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

