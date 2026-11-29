Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.2.82.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982506;
	b=1O9xwUcD8XlxwGcaSMqv9SHI4wDpGQxu/76v/M+8OlGiwDDG4W1ZnoZmvVgMPBR9DVVf
	 r/61ontve3syJzVXldkobdsTXMvWVf/0q1xSeNJHgiTs6yaFJ6j2GzkdS9eaz4M5bBH1p
	 HP6bWg4d2oFljyLIxvf/9+ktJKZAqleCvYiiFSp1erny1JpmUKbucytK2aagS7NbP8/ur
	 aIqdhDPSEKT/OzLce1OzfbE3LcWrAOm4TJszlaEC9NDy7x91bcdm8+e9MuXPCne7aMBwU
	 2aomDkKFksJh1jx/ZZuZ3bdkcMlhk2AWaCwlhgNWdfUmN1kd1jPLukGbDvoxaf63l6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982506;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=sT2ti6/rOIYC3lZWbW3W0ZWcOOb6CATQY6as4VVrAVA=;
	b=ENrGtlEsv2B9oRqerWsdbBkdzwCrX3Zz82miuwk56QBxs4oH4/aaN/o/kzKYhuv6GwVx
	 N1RcGA7Ceej9qthCBXYEhVdA2UUJSJGs5mnyZeayR6kspOFoaS7tEVknMiXE2S2F8ROT+
	 Jo0fNwaDkytuhKjNtdAu4JXSr1P83hrnOxJ9gZETkuqN0AdgLGCPjbmV0OpJGt7Lnzx2H
	 zpkBtHjmTJiMdao2Hm8YJ3mNbeP4xYD/S2zqbw7O1el4RrQ8xd95wCVbhxtFuc8/4ZbFg
	 65tO2kVjQoNfvzY35FNAOva8cuEr+hejv3PQJkDaB3TOEUDan1xoRxkbORlNxH93WUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.pl;
	spf=pass smtp.mailfrom=yahoo.pl;
	dkim=pass header.d=yahoo.pl header.i=@yahoo.pl header.a=rsa-sha256 header.s=s2048 header.b=bypsFwMt;
	arc=none smtp.remote-ip=34.2.82.16
Received: from sonic.asd.mail.yahoo.com (sonic-euwe1-0017.asd.mail.yahoo.com [34.2.82.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86DEA606A334
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 20:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86DEA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.pl header.i=@yahoo.pl header.a=rsa-sha256 header.s=s2048 header.b=bypsFwMt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.pl; s=s2048; t=1795982503; bh=sT2ti6/rOIYC3lZWbW3W0ZWcOOb6CATQY6as4VVrAVA=; h=From:To:Cc:Subject:Date:In-Reply-To:References:Content-Type:From:Subject:Reply-To:Content-Type; b=bypsFwMtoozltnprx7ckmNbNFWWCNhPgQBQokQLQvVAQwuVnIMfsDp2rgwEZ9kK/U+6/FcmgqaY6jqAECyLAc78wZglB5e8mXUu9dbUAJ5/wxfZJORllafUSieaq3qMizWTdV0T01yONE8362naEeh0jT3DBHAKK8IhLagoZFekwL8kcmPUqmiBbaOGNIvmsjhAdyEi3yFusRsW+Gose/OjiUm8SRSEff+Kyw6Fe/kYHwjXMIvaEGIXEXDIzInGOUG8h7y9M+DyGDUYf4wYv0vCg7qnEzGWXSWIru8kREM+RL8GppnouPu0sqIrnx/30Ltdd6WT9pgSyFPjp4tXeYg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795982503; bh=AW+170qbIvfrVu9eJs7XmJeh3Ft1jpGbhutddIvx9uO=; h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=jSwS5xii6axZCCOjmvV2SYSPCkBEAnKqs5Eb/4bb69V5HXNnGdnXjeF7Q6elFIUAHQ8xGy+Miu/5W8r5CwuLH7OGohq1i9kqnpjSLKkjEGg8D8PUily+2mOHZmg7zeRjdRccE08SXBWakqLgnPJklVmIOsmDMXg1v6kNtEyX2wG6+Zc4f4QnSGELiZj9DFcR7W4zRDUFr8oEedAF/KQu1S+iw5+KJbx2W2RyXiF0t7sJEohi8LXc4dadgEZc5+CA0wZfyXfF5/Cv38LxPpJ1HL+5oLd6qCQsf6QYnKZ0CcbSCs6ni5/XgYUouOQpzcG+GCTLSRg4ynyV9/FlhUDnuQ==
X-YMail-OSG: spWlwCEVM1lTCZ5GNEkK.Hj2abhLRMm9mYJvn5eWPXGVpNlcZnQimNdeWlCZHBf
 QRJCxqbi347HFsuXec0YWrhMogEXnXWth.I9xgbGAbjZQ36zLs46vQMG7JiL9IXKfLB6Lt19Hgw3
 RGh3QxV_V2WI_F_ntNmknJSYRGC3yApNtWH6oNOxsLCZW5yCm3J7OS0H5yuPjfSV4.94eHdNX3Ly
 AewL_zzM1738rviikFiK8aR25fsinJ780RRRAOSmqxkSeL7mozm.U1QbELL.umTQilMX5pf7M9v2
 PXjRrUgSE6wU8JX824kdMtAobWMud0ZVIQEO3hMMyh2m1b2qEIDtdr2OkOttUschCPtMlqgrJiD7
 OSysq3rwrYruRJdr4etnJd_9Z8VvpJ3JCKFeOHFCBOBakxmyBrY71UhyCOMmwZo7z3uIP5rh865u
 4v8GfdSeluRRjeUeU7BwLM4eXbG3eA_xFDJrdc6iFaYBSOfKByzXz5VJVq1NZqmahrgB08Ppqnqg
 0pqmh9ALxj4S5l0DBp_f5AqoKGJ7cmz5gEZ1n7cukI3Po3H3dQijRXWrFCp00lINWMewoKo0f49u
 K49OuvRscJPVxE0.Zn4TqCy7_LNaTseiyPlTS9E4f.QNs973MNwkTvNHQ3Z8QmQzbQy1ZXgWoe2B
 8tV3wXID0N8R8t2KqnSzBhFF1llwJ4YnhH3qJfJpZlXdOxbx_JPTg.YWAB5868Ep_Pz4GM7Z3cMg
 cW9D6t_YCc5zslTMbS9uBkkGnRLq.BR8IDcFYCp3gzjKKVVyw1iz5KM6AS68qNrendwoP6AWlDi6
 1_x_cQwPUFSCZbXOOl4NBT3sQgPHr1SUqokLkDI2mXljskQ87VImv0JsjSZQ9XORyadxr4JdOeIE
 tel0zsNK.0v5Zm3U21GCjiXckEVs3qEBPAnqnHGPoCUzMpWjm1QdCf2Ir0ukUllhpEV0eQaIa6vC
 _xtpcVff3CqIxkcm2ECF8qCmadZDITjPVpTbrXVmJedaQhLzDzUqzbjhMyKw4nBVvEy71ESbkpWR
 BUoR1WZofkuTiqDmV3LYckWTXdZnatuBxZH0Csf2SFOwZxbkSCwuvNfyUiBD8kG5UFcg2lbdK0ry
 gIt5EWu1q7d3yqTL873BCjZfwSyW6pROosiFAX7WO7TI9NYOfrJNF4kSWRgR2c3AtP3ZjbJEZ7R0
 XJ3XB.7OK6hDpOuJQHjsgQDNXf5dus9SB4svpFQ9Pot_6kyAPWIETsP7CNFGD.._lPtzhxAiSIbX
 FBtVq2uxm.hE20Z3HBUCRJnmVnyCxZmb_hr.Jz3tnYPQ1hKFzZgiSIQ._8ippvzuZJjtdHzsdz2S
 S8X4nPdLPHh.bz478mDx9f0xMzRQ0pWVSOH7SDWuJ_1MDrLUGk2Cjm7Oz4f.hfeLnKDkp.e8ZTdV
 qrfOT8SShDzzzFFChy33.6k_sAA3LiKC1bQxoUHCkVkZrnra08Fm1c2lx8qXJ1mNHs578dWaZW.M
 hbD2b_WdaaKzpMeHW.Z.Va.I0aep6AWPi8l9KLxZTgjhqFoggI4DDjpw0vUVwn8LRDnqyqI_g8aH
 a3U1fioQm9Y_T2QjHDLhvIdIRQJ8vT_Uc6RzlbvXSeES5sau.xoW7DcdzJlqPvtYgxVlH5eHcFlK
 nLszLFgr9QsVJGmHmasuWcVkiZO_OA4iD_S6nBpZzNugY5F5Y2rJEAht8xTvKDmAUNcoexYicKf8
 Nbs1FY9byqBVlJXmS3GENXOC_IFCKJK17VJgVpdTLcEdJXzb_QtkiA4NiQ2yr4qd.CXUq94MUCOQ
 OdZJbEBRZhk_XM7CwTFD7UYYEl3ruKoJ5l__34ESB_xZdAwW1UvXQdH.uDoOzZ.mBHv1h5OwXTOB
 k3LRX..BW9fks73u.z_rPLeSDdqYwarSKgu9b9auqiP4v7TzoDcl0sdBeA19HIaLsUklJctRoP_f
 N5n9czRUG4ycAnYuLxC4cUFBRG6t0f96K1YlsiKRGRntAxGUEbEujz4u2bBzG7sS_6Ubk6MFehlK
 oQAex_XQKyyxe2STkXSHzfit3pEomgw9BUf_RW1luGZd73A--
X-Sonic-MF: <tomasz.unger@yahoo.pl>
X-Sonic-ID: 76fd2c4c-f3b0-4163-96a7-c3b8fef1be77
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-euwe1-prod-sonicconsumer-svc-105 with HTTP; Sun, 29 Nov 2026 20:01:43 +0000
Received: from dip37.lsn.ir2.yahoo.com ([87.248.99.46])
          by hello (SMTP) with SMTP ID d120bdd147bdc346f49ed47f1a497ef4;
          Sun, 29 Nov 2026 20:01:42 +0000 (UTC)
From: tomasz.unger@yahoo.pl
To: Vinod Koul <vkoul@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Tomasz Unger <tomasz.unger@yahoo.pl>,
	Frank Li <Frank.Li@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	dmaengine@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] dmaengine: bcm2835-dma: Add missing of_dma_controller_free()
Date: Sun, 29 Nov 2026 21:01:40 +0100
Message-ID: <20261129-bcm2835-dma-of-dma-free-v3-1-cdb1c9a32b55@yahoo.pl>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129-bcm2835-dma-of-dma-free-v3-0-cdb1c9a32b55@yahoo.pl>
References: <20261129-bcm2835-dma-of-dma-free-v3-0-cdb1c9a32b55@yahoo.pl>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795982479; l=2510; i=tomasz.unger@yahoo.pl; s=20260311; h=from:subject:message-id; bh=J1+P0kZjneB/QtwP2XTA1XwbFADFxKH+iGEHEqVunO4=; b=6/YDUv8/e+Pu3U+UyoNnSMATtnT9Fe65kUwgGAAtpw+wim3oQAKGAYJwsFEUgCDm5B8BEd6Z0 j9LtI8CYudaAA86ZLCvkXg4bsd70kaoNbjS7FNCsiT8KY+a7fj+VAQX
X-Developer-Key: i=tomasz.unger@yahoo.pl; a=ed25519; pk=EPPsO91uz/0J2cTQ6ol+dgxYaieEc9dKSXWUb51n46c=
Content-Transfer-Encoding: 8bit

From: Tomasz Unger <tomasz.unger@yahoo.pl>

bcm2835_dma_probe() registers the controller with
of_dma_controller_register(), but of_dma_controller_free() is never
called, neither when dma_async_device_register() fails nor in
bcm2835_dma_remove().

The entry stays on the global of_dma_list and keeps a pointer to the
driver data, which is devm-allocated and freed when the device is
unbound. The next DMA channel request for this node is passed to
bcm2835_dma_xlate() with the freed structure and, depending on what
that memory holds by then, either fails or crashes. As the stale entry
is found first, this still happens after the controller has been bound
again.

On a Raspberry Pi 4 Model B, unbinding vc4 and the DMA controller and
then binding vc4 again results in:

  Unable to handle kernel NULL pointer dereference at virtual address
  0000000000000018
  Call trace:
   find_candidate+0x64/0x210 (P)
   dma_get_any_slave_channel+0x64/0xd0
   bcm2835_dma_xlate+0x24/0x48
   of_dma_request_slave_channel+0x178/0x2a8
   dma_request_chan+0x20c/0x380
   snd_dmaengine_pcm_register+0xa4/0x2a0 [snd_soc_core]
   devm_snd_dmaengine_pcm_register+0x60/0xc0 [snd_soc_core]
   vc4_hdmi_bind+0x4d4/0x8e8 [vc4]

Free the controller on the probe error path and in remove. In remove,
do it before unregistering the DMA device, so that no channel can be
requested through the node while the device is going away.

Fixes: 96286b576690 ("dmaengine: Add support for BCM2835")
Cc: stable@vger.kernel.org
Signed-off-by: Tomasz Unger <tomasz.unger@yahoo.pl>
---
 drivers/dma/bcm2835-dma.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
index 06d830d36882..cf29d897450e 100644
--- a/drivers/dma/bcm2835-dma.c
+++ b/drivers/dma/bcm2835-dma.c
@@ -1011,13 +1011,15 @@ static int bcm2835_dma_probe(struct platform_device *pdev)
 	if (rc) {
 		dev_err(&pdev->dev,
 			"Failed to register slave DMA engine device: %d\n", rc);
-		goto err_no_dma;
+		goto err_of_dma;
 	}
 
 	dev_dbg(&pdev->dev, "Load BCM2835 DMA engine driver\n");
 
 	return 0;
 
+err_of_dma:
+	of_dma_controller_free(pdev->dev.of_node);
 err_no_dma:
 	bcm2835_dma_free(od);
 	return rc;
@@ -1027,6 +1029,7 @@ static void bcm2835_dma_remove(struct platform_device *pdev)
 {
 	struct bcm2835_dmadev *od = platform_get_drvdata(pdev);
 
+	of_dma_controller_free(pdev->dev.of_node);
 	dma_async_device_unregister(&od->ddev);
 	bcm2835_dma_free(od);
 }

-- 
2.56.1

