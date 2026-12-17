Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516427;
	b=pVG+8+tzIsVJBkyCRKKW8dPxFbbkBUGPXyWPE9+iJD9mRDNfFV7m3rXeq+k74gFjOnFn
	 aqwzo5dp4Nm5dopzT/MzdqPD1HS4fC+Zw75uZsW8LJow0LVer7el+RdfhzKDHb9mphzHr
	 qj90Ko4SlpHNIGieir1naMjsWSd4V9rQ63KNQXogZaeq+BLFSu4UliBXyixBycHaG2iTB
	 BIvoNL7OPVsExurWSdUDuE3/Vk2XOi/P72jClJWZnbuw4xMxb7i/VEQoj5hSnvGuealR+
	 c/fZBpphEmJ1x6LsE1oUvDUdRL/xhTIxNSClo47hFhT7BzuMzpXEe+wp5s4glinacUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516427;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MY8EmDliGKDkJhPVPzF9A/jvsbWXvN7oXHd9fJsT+lw=;
	b=tghT5LajQv8A1cJhECDJvZmb1m+tqRTwKtvCUOpzW6OZORDp22r7/ZNPIJRCk3aNIxGz
	 J93e823kknNPj+w0RAMVD9IO5RGse4QTzausdke7puDZiZpEp54guEdjw0QO2BfYUZwx8
	 eI6pVFcpfRotL8b1Vhrtz4UQ3HfdCOdQVTM+haWJsVfQcuDaiq8JRHWDfDXhCpg0CkKsy
	 StyrK4Tu6susk8R5Rm0SHxuLNwtgIlN0D9Xst3Dqb3Ywtib9xfem9+xekwDoMGB4eeCzk
	 8B+IwbZg3XYerCXx60fTrwMl6KpDlumS8skEyosGcNKjKzXtDRxBa4/FZcVyCdIqQ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lm0zHIaB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F92606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lm0zHIaB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22F181F00936;
	Thu, 17 Dec 2026 14:07:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516427;
	bh=MY8EmDliGKDkJhPVPzF9A/jvsbWXvN7oXHd9fJsT+lw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lm0zHIaBLPOaNswIhJk3pk1fSVSroNnvGsKw5ulv78l56ZB/cW0VbYtBrynaJos4B
	 RFDlCYUq/fgZW4W629PiY/KcBwGY+cKCDS/K1k1jD/97Atx0704QM39168/hqqFNhj
	 +hdm3qSXnUnYGbqNq0ky9fzNsbqsnutvmgUVp00kDRjp/ZKJiUImvkFP7TA2hwEypH
	 DLapXdCsQvCxyGflH95rJl8CskUcPtX1eD3K90IFZwK+47+y9727sUxCJX4QWxRuWA
	 XtPQnW5dUZKB8Y2nIPeR2BacKpqiRid1ZzB7Tvi+wLXC6XKoctCnks2cudflQlMl64
	 5xFq3aFBt2DeA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Myeonghun Pak <mhun512@gmail.com>,
	Ijae Kim <ae878000@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] memstick: r592: shut down the detect timer on removal
Date: Thu, 17 Dec 2026 09:07:06 -0500
Message-ID: <20261217140634.2883046-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121644-delirious-basket-161a@gregkh>
References: <2026121644-delirious-basket-161a@gregkh>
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
[ sashal: Adjusted the patch to replace del_timer_sync() instead of timer_delete_sync(). ]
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

