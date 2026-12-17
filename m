Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516819;
	b=I6mldud/5ZS+Vx7Y6EGSdV7ntMTbWl4kYcXllDAfZeWCSXv+e3PKjqmsdrc3qAeqB1EA
	 8S0JAXsFRga/+p/EKAUi06/90fQ1AlSCycvSnOhvWMaOQAPlGZGRs0fTFL2Bcq6KO6110
	 yE1gX3fiDoL+9S1DWqfBBf1oLXptfxxwx2AF37LRtQAAowbrGt4K4cJhKMSCv+fhnMZNy
	 mXiMJKb2SEHYVtbctx9exbfDEQ6hSXGGoZ/EFSTQbgpKvbWdLI488RyP/TX0bBimzVuM9
	 igqhBaARa99WlxgoyOkV3nfaCE/82TIyrTr158O+mk7ivjyEOIVXvhHLHsAChhNnFZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516819;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=I/EyDfF8ohiJ5kz2KPlgqrVawIfkRvoZlwZ79Qxg1yQ=;
	b=S++m+ddkZ08r3rnUsbewDKdAd9fXuXc/gHvev6EHPrD0b14VzL3fG+ZTPM2fduFcKnLd
	 hi1LVtYyw9tRn59Y8MF0ZGvWyV16xKLu1Wz4P0Yz96s4lcfQSbKd7b6DdYNPVeoL1EJT7
	 HHD5sULmMjmK908po6l4/wiMLY4gwz8BAE5MGucI/Gw9aXZVmBaVo5da1vqF3L7kN5hfj
	 ZJKraVA3i9Wk2xx3BFiUdkI9QG91LJsf7gcCJYv+RWUN7KkFEYEu6A/lwys/87tK+Z1/Y
	 MzYBQDGebZ5dpXmZntyMGuUzIttAlMuaTsRnrUK1D6EFLZeujBNnq1fJfuWDLQJ9zTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCryzkdT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04AF5606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:13:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCryzkdT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4845B1F00936;
	Thu, 17 Dec 2026 14:13:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516818;
	bh=I/EyDfF8ohiJ5kz2KPlgqrVawIfkRvoZlwZ79Qxg1yQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bCryzkdTA8W+QX5z+3OGg46dy0ZG+QFnYdZJ9133BSpLbIN2+cZ0HIWXUY0bLqszT
	 NSKUZUPvpxgR9keowMtZzyYH/hILWqaPE7Ydb6bZG2X4emJzqXo2Gwaa+UAMzlXlGm
	 xJgSD3Cqa6D25jOYaffv6g11cp705gAKmeOiQ4eHEwqumuuS5uFoC0VM77jk3ETRiw
	 BYAAI+6nx0MEapgAaFockr3QspGVzl60hjGgDRcbTBUhEtuYvR8EHtBatXSULEXTZ7
	 +zcJR3VbpiGl/DeYubjaYQ1AyBAOlH5OznBQduLQOWTxAQNPhNflq0NdFts+XhEtLz
	 EVHUBvTzqS/Xg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Myeonghun Pak <mhun512@gmail.com>,
	Ijae Kim <ae878000@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] memstick: r592: shut down the detect timer on removal
Date: Thu, 17 Dec 2026 09:13:37 -0500
Message-ID: <20261217141259.2909426-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121645-unlaced-pursuit-8a06@gregkh>
References: <2026121645-unlaced-pursuit-8a06@gregkh>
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
[ sashal: Replaced del_timer_sync() instead of timer_delete_sync(). ]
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

