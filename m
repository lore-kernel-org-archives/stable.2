Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457941;
	b=OCZjUE2MHbPv86cDstvbNZdGS3mTDtQSpY7dta2mWb8hBTiAkL9uc5R72FwS8aXo7LVq
	 3eQZ8rSarHu8OEGG3Rc2aXJRZvt1/gORUUU87QeBCVRbPt/KGMdU0DF+cZAjG+tWBi/Hd
	 g1PTVgfOxVepZkHycUtYn1T/vajxiXNogC2VMbeKaVxdQFJc4vtyuGrYleodVlyDjsCHa
	 QmAuQJyMCMQtorDfuaAQnkyWkJFG+1H5lIGGwtYXGubq2phkvcu8vDYXyCfOGQkHNhBZ2
	 veW6hxUBsXpkB9cWicYuvCMW97fJuCwvqWXkCOwsGPSkdRYgTEuS2qNeN+XPUPp4m1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457941;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZMNkw8bY4jeHNLQr8VoPuw5JoKSt5IGt1dzZJHgUSqg=;
	b=Uj7IegXoBAPSI/PE4b4qfNWKgK7/DEUDrpjSKXSmi9Xkxnb37kvQK4a3d+QiS6VgJKI9
	 Lb1S8PKzzNtayHG4tZdX7RuII+HqMf4q5q2BoMwA+uAZgypeXzos1yGkNAh0vIhALn4Fy
	 7nq5UPrvd1Dvifk3M4HPHzs+mtWflRbfdjMuc5Z1q7qTPxBXqWNLp3j8SN0aZ7tgVHiQd
	 dOpUH0p94nnTSxq62I+WVIDR/h5jFSsIgFbUIYWOPSytakqc3a7CyCrDe3eftHHUidGhh
	 slID157UKYrfzCIrfxn812vBzdeZFJJplsElXHFGDJf9KOoK4cxsEQXyCfMbP4eUw4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMrBQUOp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C39606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMrBQUOp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15D781F00936;
	Wed, 16 Dec 2026 21:52:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457940;
	bh=ZMNkw8bY4jeHNLQr8VoPuw5JoKSt5IGt1dzZJHgUSqg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OMrBQUOp8VXaDtmMxVLQgHp5XgXuLtrkZECDthGssvBWuOdxWDSfh/8z0Uw9GLKk9
	 vX/+PvR7ouJFhv10eRJgG9YhcdMVMuWP+ZNWtdn3YtgJElpMB1Iw8ZfKq9/OXx8Mm4
	 ackcKAQGdvnm09hLv5SE8KlyZWbGa5i+npg5+OGhkSXZL5Nh9yOcAJa3AstB1lm6jL
	 pyG0ooqTtztrko4McemQ7YinsbuTvH0Wcd1S3nPhnJprHCtZtWtn4Qo6aRF0XiHE0q
	 RNBbmjG/dDAE5btfd2j7MxG2VtEoKxEkeKwt2ZzY8WpCSzIdCSXYpRLtANv1+CwwbN
	 4YvJhdChPguyQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	stable@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] EDAC/versalnet: Fix use-after-free in remove_one_mc()
Date: Wed, 16 Dec 2026 16:52:18 -0500
Message-ID: <20261216215157.2084774-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121513-visa-spotless-a8e0@gregkh>
References: <2026121513-visa-spotless-a8e0@gregkh>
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

From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>

[ Upstream commit a95cfe28d0d96b68826498aab90e494b9f6bd22c ]

device_unregister() drops the last reference on the device and invokes
versal_edac_release() which calls kfree(dev). The subsequent call to
edac_mc_del_mc(mci->pdev) then dereferences the freed pointer.

Save the device pointer, call edac_mc_del_mc() and edac_mc_free() first, then
device_unregister() last so the device is freed only after all users are done
with it.

  [ bp: Massage commit message. ]

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Cc: <stable@kernel.org>
Link: https://patch.msgid.link/20261118142213.100581-4-shubhrajyoti.datta@amd.com
[ sashal: Applied the change directly in init_versalnet() and remove_versalnet() because remove_one_mc() is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/edac/versalnet_edac.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index 9c886bf06a098..552840d08b88e 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -841,12 +841,13 @@ static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
 		if (!mci)
 			continue;
 
-		if (mci->pdev) {
-			device_unregister(mci->pdev);
-			edac_mc_del_mc(mci->pdev);
-		}
+		dev = mci->pdev;
+		if (dev)
+			edac_mc_del_mc(dev);
 
 		edac_mc_free(mci);
+		if (dev)
+			device_unregister(dev);
 	}
 
 	return rc;
@@ -855,15 +856,19 @@ static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
 static void remove_versalnet(struct mc_priv *priv)
 {
 	struct mem_ctl_info *mci;
+	struct device *dev;
 	int i;
 
 	for (i = 0; i < NUM_CONTROLLERS; i++) {
-		device_unregister(priv->mci[i]->pdev);
-		mci = edac_mc_del_mc(priv->mci[i]->pdev);
-		if (!mci)
+		dev = priv->mci[i]->pdev;
+		mci = edac_mc_del_mc(dev);
+		if (!mci) {
+			device_unregister(dev);
 			return;
+		}
 
 		edac_mc_free(mci);
+		device_unregister(dev);
 	}
 }
 
-- 
2.53.0

