Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797133382;
	b=HGhLE27L2sT52/MGGCAvHB1TpydtZQtQtIdxOTs7YnmJ0i9DzmrQ07ZjyIODzpBjlKZb
	 kQjiZtRwIkU7QF0eZFDfuOtggOM7a57jNTA3//rfEFcM2M/xLKFx7y0CDXV1Qthn8F0RN
	 Sefmwrd7xN1JI11nS3zEhOW1ErikXuftTgiifadeXHQePJbSAoXNdb6I5wCeRLr2wRnUD
	 xH/hADhmq5UrzD6iU42E/EjFMJgCUq/GktDWmB7h25q/DFwiTM80IWQvSQ+uIVPvYI4SK
	 ayRKagiAJPppaD/+qOXyO+SfnS5YNrsHAwgzQXEI3yaMCIrlAd1vn0F+hmHt5n09FeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133382;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GPSovLZqkSWMzWOIEbtIX3DuXBAieQ4PXE2BNmVhTw4=;
	b=cQYBmbiyKXHxdME61Yb6HiYs12QUareBAfx8ky6Zba43gir1Z2/J6sGd2GJhdXNml1vi
	 WINlv12hds5I69Y2rJnAy96oYVHrW8lfUCv9q8JfmBfULXo72U5R3gpgJwDQQKGuRGC/2
	 PHeZur/Ga5jaiW1PKxgrhKbUT65vaOw5Ona3nm50dJHHEQlhaFQEve4h3bj+MyG2g5/K3
	 TkRounoMguxE0yZXlmcqLe0PlRMgwVG94YnrNVfvq4aA1CZ3S4ZqdF8MBB3Msz22wmV91
	 za47AP3hFhfU6KYaucK+tuArgH0h6CRkXcTiSRBaHL/1ufxXBpgns4I4RTlkT8FnlyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=pzEPoIFS;
	arc=none smtp.remote-ip=203.205.221.191
Received: from out203-205-221-191.mail.qq.com (out203-205-221-191.mail.qq.com [203.205.221.191])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5950606A31D;
	Sun, 13 Dec 2026 03:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5950606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=pzEPoIFS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797133377;
	bh=GPSovLZqkSWMzWOIEbtIX3DuXBAieQ4PXE2BNmVhTw4=;
	h=From:To:Cc:Subject:Date;
	b=pzEPoIFSffXy+ebjDsRwrcIXtBRosu6D0oyFkKLLUolA1ouZDTHn9HnUduSzx0P5C
	 RdY8By8skFW0R3VTz5NDPuJmS8Ldj1Yt7kkkDgb9Ls+j0b8obdjsYekj8Qm863ehZx
	 qvKB2QCNzrk4+bwS5/emmi5c48X/J/V6ZK+2su/Y=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id AB68028D; Sun, 13 Dec 2026 11:42:54 +0800
X-QQ-mid: xmsmtpt1797133374tofgkqhg6
Message-ID: <tencent_71681D09515E6C3E9E9338AA9F264829B007@qq.com>
X-QQ-XMAILINFO: OATpkVjS499u7R9i1eM4LC3Peht00UOIE8uNgyYIres1ei+UT5OHHmk0ZvSIF3
	 bPqiw0fM9Ob9CzTiWn5eOiOgzJtjy+JReYWIFxV2o8h4WL9k1oYw7hq3hr3KcGXQBd/1X0InaT5X
	 FHBZas38PWMNFRv6YqepEH500UNRJV0n0UqYwx7Wca4yBzIgO5M3srehQ2wkCeRL+LuVSoYubSKy
	 +F8jH4isGvdRHV6eoSgXHuFj1wIefPECv84bpA8qs+yoFlK7L2/Sdm4u+hebScU+/Yn71Gvo6KTG
	 HAbOqlAhlEdzhvG7OkCt0Bt+vaF9Ulquf82+ujObwQZOmrBANjTfm3G/BXttaT0rSNdzZJK8SxvG
	 UFA9N4AVbEe3oTvroSoUnLIToR4FFCDYBPJ/4MUQHF608G87PEFXxqOzaZje8XC+Kmfs/Ztbg4a8
	 xOEadgHWeWscXdyo4zia1Z5GnqGYCMc9xhstR8Cai8KzkLuMlvM3jxl6pzA63den+krf5W1SL6RW
	 VpewoV3KOCLquL1bGgzkkurjVYGHq9VLtMK70xYbRGMj51z1oR64yeVyWw7aIJYbpXRYeVvXYbVU
	 SR35WP/OSAg0GzNhTQPB7oTly/dJ5LfuO2BuOvIXTBP+wCWA9jgIuc99FwZVzEXC6qaufW80+Vtl
	 k1gdCMhaPG6FOvOIcoam8/tn8S75AB/diNrnyrBVoNX0l1Af2chAorEblkw7qvvB0ybwJrKB/5RM
	 G9liqtUnaY4IgKhB0TulZd8DyycKiam/+ZTmqjU5Lb0NTPPHAYD1r/QTVZXmNXgxAwtvnxvNwhlG
	 x4iY3r/AdW5S//8WcsCD+EMNSNEPdvSWJupv45enr75TaeAQBl363hQr1+jPaW0qNYLcR4ttPb/u
	 mj2gz0P0HeLsD3T/R9BFpU/8IalIVoRX0UUVwWCTe0rWak705BItixLNwVsSyJraFRpPFsbWvgzz
	 sRCKrF3XG5iHmK2R/cmIX6H8h0m/ov/DHT2xmchp4meBmU7mTeYBEETSbcj5BaG9ZNtmIMLUpqH0
	 beHFjGmMJ69M1HjbHpfTbR7z90E95ZReE6zskOOxyibXra3DEulB4ovzmFPM4D6rO52ixQCAafgO
	 U3A6E97ax0fJ8zkgd4N2n9PQ5fHQ==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Lingfei Cheng <chenglingfei@foxmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: mv_xor_v2: drain IRQ and tasklet before freeing descriptors
Date: Sun, 13 Dec 2026 03:42:52 +0000
X-OQ-MSGID: <20261213034252.3780623-1-chenglingfei@foxmail.com>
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

mv_xor_v2_remove() frees the coherent descriptor queue before
releasing the IRQ and killing the tasklet. The free_hw_desq error
path in mv_xor_v2_probe() leaves IRQ cleanup to devres and never
kills the tasklet.

In either path, a pending interrupt or an already scheduled tasklet
can lead to a use-after-free in mv_xor_v2_tasklet().

KASAN reported a two-byte read from the freed queue during removal
of a synthetic platform device.

  BUG: KASAN: use-after-free in mv_xor_v2_tasklet+0x27b/0x4c0 [mv_xor_v2]
  Call Trace:
   kasan_report+0x117/0x180
   __asan_load2+0x87/0x100
   mv_xor_v2_tasklet+0x27b/0x4c0 [mv_xor_v2]
   tasklet_action_common+0x1fa/0x2c0
   tasklet_action+0x4f/0x80
   handle_softirqs+0x1ab/0x880

Release the IRQ to prevent the interrupt handler from scheduling the
tasklet again, then kill the tasklet before freeing the queue.

Fixes: 19a340b1a820 ("dmaengine: mv_xor_v2: new driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
 drivers/dma/mv_xor_v2.c |   10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

Tested on Linux 7.4-rc6 (292ac9b693fa) with the driver built as an
out-of-tree module and a synthetic platform device with a virtual IRQ.
The forced probe-failure runs used a blocked tasklet.

Before the fix, KASAN reported a use-after-free in mv_xor_v2_tasklet()
in all three remove runs and all three forced probe-failure runs.
With the fix, all three remove runs and all four forced probe-failure
runs completed without KASAN reports.

No physical Marvell hardware was tested.

diff --git a/drivers/dma/mv_xor_v2.c b/drivers/dma/mv_xor_v2.c
--- a/drivers/dma/mv_xor_v2.c
+++ b/drivers/dma/mv_xor_v2.c
@@ -846,6 +846,8 @@
 	return 0;
 
 free_hw_desq:
+	devm_free_irq(&pdev->dev, xor_dev->irq, xor_dev);
+	tasklet_kill(&xor_dev->irq_tasklet);
 	dma_free_coherent(&pdev->dev,
 			  xor_dev->desc_size * MV_XOR_V2_DESC_NUM,
 			  xor_dev->hw_desq_virt, xor_dev->hw_desq);
@@ -860,15 +862,15 @@
 
 	dma_async_device_unregister(&xor_dev->dmadev);
 
-	dma_free_coherent(&pdev->dev,
-			  xor_dev->desc_size * MV_XOR_V2_DESC_NUM,
-			  xor_dev->hw_desq_virt, xor_dev->hw_desq);
-
 	devm_free_irq(&pdev->dev, xor_dev->irq, xor_dev);
 
 	platform_device_msi_free_irqs_all(&pdev->dev);
 
 	tasklet_kill(&xor_dev->irq_tasklet);
+
+	dma_free_coherent(&pdev->dev,
+			  xor_dev->desc_size * MV_XOR_V2_DESC_NUM,
+			  xor_dev->hw_desq_virt, xor_dev->hw_desq);
 }
 
 #ifdef CONFIG_OF

