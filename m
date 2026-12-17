Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516617;
	b=U+Oq0VblI2nPv7B3KYtSU8esIbH8StprX4GWvemULKEmuQsUgmY13nfK2kfWrYffc0Ri
	 eRfqvsaPQ+wfKJ0aAD51TjqfonkHIOTmrdCdTWDFPfLeCu2E+zeZe5g5bKkbkN7pzFKRA
	 wIIH3etbLwXLEgzE3ZvR7onCQC0lVr5X9tqFVP2Z4oF9ycMZifMxNlaR/R6m/fzUTuaPJ
	 D6TFPxc+AYA0NLfOu20ubwmAFeCnfnLJEuMNhfNbwJJDEui7SNoPx+f5IFlIVUjlrW2br
	 NXtd7y0C60zU7gU7ZP+RK/PfLdcSr81+iGUdVnLFzzLnrciDoCAog5yPpgpXv5EXKoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516617;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yGCx8YXXifl4CfRM62NhIPTzkLSc/pFY8YxLivFNYbM=;
	b=NF/7Jmxnhcxb1E8DhbLUwUbi1MEUsUbw6avAJeooOkSnosr7cZ+udh+JQgn5GBecXaj1
	 gRMapwUnK3oYdeQqNbIOxOBb0cmLaBlwm75rPcfljz7Ju2jfrw5dNkERS3DXo9ecVUs0v
	 v6qRGO+M38C08bNjtNCjcmFVcr9hE4fmAWBXa5wKlroekjRAcJ/wyxkkGQLhXlzU4QaMD
	 1vWk3uL7mBjdGVT0GcGyRNouwKBaQMEdFxGUmnveLubEaDE2R4XbF1LKqLIKSnds+pMTA
	 PjnmWcJOZICWosucahFgO32vPCO3YPPPdRRTTjxorwnU7U/lk3cEI81+qqsYRcrYPqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2xnwsSs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA84606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2xnwsSs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A05961F00936;
	Thu, 17 Dec 2026 14:10:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516617;
	bh=yGCx8YXXifl4CfRM62NhIPTzkLSc/pFY8YxLivFNYbM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W2xnwsSsIHYTrBB3dYXfApka1IsK/YoD0AferG49SguZo7/fMh2zpWalQxJkxG9wt
	 VYA6JXh3veqG8MyeJyYvhfNChBm9Wq7RvNTHx27NDD9Bt8gQrLrbT2nEUAgNZHaZjO
	 PlRI+a1j189aAVV9ELBG2th/flMDXxDrr2Sv3k7R7M83M/TiOO774BVHevEWyANZ8a
	 FP8ibhtY43ymKVfdgVDxp4OlSj2vWyLBeQs9YGiMFXbFcWA+YrQpU92kvg7BrAm9wN
	 Cz/BWK+T+wUs9T0OzbUQKZC7N5v2NJbBXBurqApKaMAGBSLfWLCAsfj3TzdUVKvZFk
	 5I8wUXasWfxEg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Myeonghun Pak <mhun512@gmail.com>,
	Ijae Kim <ae878000@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] memstick: r592: shut down the detect timer on removal
Date: Thu, 17 Dec 2026 09:10:15 -0500
Message-ID: <20261217140941.2902915-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121644-waged-bagginess-f8ce@gregkh>
References: <2026121644-waged-bagginess-f8ce@gregkh>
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

From: Myeonghun Pak <mhun512@gmail.com>

[ Upstream commit 3552d128d3d31c2102061e11cdac3468cf3bb592 ]

r592_remove() deletes detect_timer before freeing the interrupt.
A card insertion or removal interrupt can re-arm it in between,
allowing r592_detect_timer() to access unmapped registers and queue
media_checker work on the freed host.

Use timer_shutdown_sync() to wait for the callback and prevent
re-arming. Keep timer_delete_sync() in r592_suspend(), since the
timer is needed again after resume.

Found by a static analysis tool under development.

Fixes: 632644227850 ("memstick: r592: Fix UAF bug in r592_remove due to race condition")
Cc: stable@vger.kernel.org
Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
[ sashal: Adjusted the removed call from timer_delete_sync() to del_timer_sync(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/memstick/host/r592.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/memstick/host/r592.c b/drivers/memstick/host/r592.c
index 461f5ffd02bc1..aab9d28bf47ff 100644
--- a/drivers/memstick/host/r592.c
+++ b/drivers/memstick/host/r592.c
@@ -827,7 +827,7 @@ static void r592_remove(struct pci_dev *pdev)
 	/* Stop the processing thread.
 	That ensures that we won't take any more requests */
 	kthread_stop(dev->io_thread);
-	del_timer_sync(&dev->detect_timer);
+	timer_shutdown_sync(&dev->detect_timer);
 	r592_enable_device(dev, false);
 
 	while (!error && dev->req) {
-- 
2.53.0

