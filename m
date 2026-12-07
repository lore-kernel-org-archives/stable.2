Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671215;
	b=taErHUEzcRal7Vj50oZzOD7Nsv9pUwOqpwZjBoloacDJqCoeiRfhLsHry0BjW0k8SiQy
	 NqzqyFf8CCw8H4W3e794L6KNVMVmLozE6gEK6oqax+Iec43LQ9HsG8OI2yosb8srnh4mX
	 6qHumLGoPD/OB7f2zVTIsehvq3OVgL4YMO1VNe1dGPQjUl7al05vkVNiCdXBj2/0ioaTy
	 oMqWziqz93sCQBVgwGmRG1xi0FOf9u3W+mnJBB4dCVERqP1dNAvWIohZPQ/duYG4WOQoX
	 f7hOOX2bHeDN0XsOjJLOACsyPFFBSPIePAOvf+NrfJPR4T73WA4wBFT0P1irtxin8cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671215;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zkE4Vi/nc5pMUjCWG2PSE3Rsd0SQLbJI2CGUNz/01e0=;
	b=ya8ciHej4L1CLYFo7F3rd14G8hakl3rl/DX3a/UZT/cbTu7/fZlO/x/JAN821pDDKVHm
	 rhqKnPPKgVGdQaA1t2VsaPdMpos/tMiybCaYFqQ+ALqBH/HuETZz1cbKeHWajjr1ZKhS1
	 7gwQ4Fnq5V/bfeDbxQLyO1LX5mA0cWPad3J9e2dLggzgPqm1EHvEGx7+HiWJmmUtFEGFj
	 qLHv0ruG4y8lnRwJ3dfZF/MCvBGwwGAF0HQg8vSO8m1G389YrpJWUik0NHnBSJYQDY7+t
	 HbmBCDU++vOfjQ3v2g8O16kyVI8/EKrxj15iU36peHXzOm3PYA0TZmrMGImqQ4QBI6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pd47g2JX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFF5606A31D;
	Mon,  7 Dec 2026 19:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pd47g2JX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 122E41F00A07;
	Mon,  7 Dec 2026 19:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671215;
	bh=zkE4Vi/nc5pMUjCWG2PSE3Rsd0SQLbJI2CGUNz/01e0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pd47g2JXwRd/cubW5bPfWwGL30NMJpTPFHjxS9ydgVOiBXXV7eqPsn077xU/eS882
	 IoAl3ePvtjDjd9EhyEBUKIWIw7xUyEb++6Yr2kwAITYo6KT80XO7CjJ7MTNg1lm/jm
	 ctb9SHZS/fjnKFcu0ALTtWoa6xfaZ8wLs4RAuc/vW9BmiTnR/imYvZQMmVvYIhbWPg
	 g0wTwgRDgUDmtVGhYQ4eSDvXQZsdItoKVUeH+Oa0yArnrqtfTwPEchuiTXnBPWRTTv
	 0NltKVSymmOqJJrtJwe++Vr7YTO3f1qxbW6VW6RwHKTycI6sbND5VqHvmoZZTdX1Pe
	 eSi7NIHeIp8Hw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>,
	linux-edac@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 10/14] EDAC/versalnet: Avoid NULL cdx->rpdev dereference in mcdi_request()
Date: Mon,  7 Dec 2026 19:17:22 +0000
Message-ID: <20261207191843.1919506-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207191843.1919506-1-lee@kernel.org>
References: <20261207191843.1919506-1-lee@kernel.org>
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

setup_mcdi() allocates amd_mcdi with kzalloc_obj() and sets
amd_mcdi->ept, but never populates amd_mcdi->rpdev.  If rpmsg_send()
fails inside mcdi_request(), dev_err(&cdx->rpdev->dev, ...) dereferences
a NULL cdx->rpdev pointer.

Use edac_printk() in mcdi_request() instead of dereferencing
cdx->rpdev, avoiding both the NULL pointer dereference and any lifetime
dependency on the RPMsg device during removal.

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Closes: https://sashiko.dev/#/bug/linux-15d57e34-8abb-40c3-8cd6-ffd6ade86012
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/edac/versalnet_edac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index 0ae896eff719..6f2ade444019 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -531,7 +531,7 @@ static void mcdi_request(struct cdx_mcdi *cdx,
 
 	ret = rpmsg_send(cdx->ept, send_buf, hdr_len + sdu_len);
 	if (ret)
-		dev_err(&cdx->rpdev->dev, "Failed to send rpmsg data: %d\n", ret);
+		edac_printk(KERN_ERR, EDAC_MC, "Failed to send rpmsg data: %d\n", ret);
 
 	kfree(send_buf);
 }
-- 
2.56.1.915.g69d5ec7298-goog

