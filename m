Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784752;
	b=TOx4oEcJ+svMrtiggUfLQX4UAotuwTF5V8gBJx8W7kpOICQBQIgL3xApc/rnYdl02P48
	 HOocHp4HpnZqVHls8d263LSSluBwDY7L5y9dma87aWOW3XuleXR4HKgEYl1qMvWw4EXRB
	 wgcjNWYMsZqQtEiu0H54o6jMd63nfr7oZRReqmfnT6ac8zi2U9Pqs+Ju7YWn37bg3iFGJ
	 I3gzDdzPn74H3g55k+gd9hGs3UFF+13DNIGqxQ7jiTNr+vt7sdqXgiYal0Ogd23CG7lMl
	 J5pUejgEmpGExX3gjT7oo+Ph4nYJY0YOSXapUDVdxqIHOVEjSyLgY5nduz7vLx5ZWsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784752;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jAs1yIU0W04hhklXqthCeNll84E4XoETQgSpagRqXcc=;
	b=yacfuac8piz1NAYuSvMpslqyzL/SBI3f8d95kevBupAV4RXgZ5wyERBTLY+Gr/tWXt2K
	 vNH1jmK2DsFiaHvj8c38Shyn3nIjAkYSwugKeQCHGWBDD1oGX0EBG5otoR+yuU+Kaxidk
	 SN/rmdJ6EmZTA9VQD/yBCyn3iY6hsfumVxMPTSGFB4MpsnLwkdhAn01dLbrZFUjdoX0YJ
	 /p2OM7pLFTokjNoAsM0paMo9MZ1ELL1Nxw/inxirl4id3a3W/zwtfIxdzql2mHNb4OESD
	 c5a0U3QnOax6rpcKmuo0bQaDXnOyszi1tsy1k5oqSr0PqHG65nATfqjrITdRdBstoUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YsgphitB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E802606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YsgphitB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 809091F000D9;
	Sun, 20 Dec 2026 16:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797784752;
	bh=jAs1yIU0W04hhklXqthCeNll84E4XoETQgSpagRqXcc=;
	h=Subject:To:Cc:From:Date;
	b=YsgphitBIm+gfw42ok6n+evkvwlr4I4ulw6kfM/QsI7Kp3uf1OeKCd/TdcnDU2uwn
	 Patkq6EFpXVV4sU7iNggJbIRb/UVjBCXNFc/MAMXDJ98MwqqzVq14mVMlEyb3ztTJH
	 UbGEVYFNRHLJiUNdOIGn9zPhmnMcS/7FSHbkeCaA=
Subject: FAILED: patch "[PATCH] i2c: imx: unmap the DMA buffer when a transfer is terminated" failed to apply to 6.1-stable tree
To: mehmet.fide@screeningeagle.com,Frank.Li@nxp.com,andi.shyti@kernel.org,stable@vger.kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:36:14 +0100
Message-ID: <2026122014-mashing-esophagus-7c9c@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 603d50c9660e3a1ea29c97183c4ea48e1582ac73
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122014-mashing-esophagus-7c9c@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 603d50c9660e3a1ea29c97183c4ea48e1582ac73 Mon Sep 17 00:00:00 2001
From: Mehmet Fide <mehmet.fide@screeningeagle.com>
Date: Tue, 8 Dec 2026 19:10:35 +0100
Subject: [PATCH] i2c: imx: unmap the DMA buffer when a transfer is terminated

The buffer of a DMA transfer is unmapped in the DMA completion callback
only. When the wait for the completion times out the transfer is
terminated, the callback does not run and the mapping is never released.

Unmap the buffer in i2c_imx_dma_wait(), after the transfer has completed
or has been terminated.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Requires: 2c5dc3ef342c ("i2c: imx: wait for a DMA transfer in one helper")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Cc: <stable@vger.kernel.org> # v3.19+
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261208181036.1795541-4-mehmet.fide@gmail.com

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index d8b4b1df2fa8..fbfabceb29ac 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -469,8 +469,6 @@ static void i2c_imx_dma_callback(void *arg)
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
@@ -485,6 +483,8 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
 
 	return result;
 }

