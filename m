Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784755;
	b=putsHGlHrkIAubMXW+1Hxg+AqecuyW8yBDowP/njrxVJuKDZC7SB1RdYK9wevHOwUeL1
	 qZsclYwuQFIMBu4m5fIwknCt2n6oy8lJpBAOEVzJlA0kWAkJzhA7jEguzMYXd7w3aOx6V
	 WUeXzBEhsTp4QtmhG65yZgfsd9eBErm6THK7JUvR51oVcAe/g1nNByTpnNEWgHlInqL/n
	 CRtfJgoWNVhnbojaYzJF1cwLYv7ijRkVAY60EsPIkxA/fL/35Y9HZlbs3Sj2BVwEKV8QO
	 WCIBnJkyY/ilTIY7cGIaesXEMVcs4OIl8P9faXm4d760OKGFYR7QRzR/GXbKx87Dfdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784755;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=L0oASXXXsxTf4l7LhtS+LvJ/r4Cz8GBtS8W+DZQ0YUk=;
	b=v4W2wDf04DoZj+pDqgXenz/3o1XG2UOySC2ZRVtfZ3jEN2dj8wB/0ktIeE5R06qdEntq
	 brbslEmHUqZGCy/u6DF5Z0Ge+sn1A46bjO21ahPYwfuHGEHO4FP6QGIHf6N/fSEaOalHp
	 Eb23KRAFMz2DpfX/MDPVMj3VpkcQB4UslqdStNsUPmCShV0LAGEn0k78VDUE6W8D67i0r
	 sLrgMYwIF7rd2BpJu6ifs/0G/P8bvKBs8/uZUHzCIxi/T7t0kxKeKOlOSddsYwYBakyzE
	 gWcJoN7s6NSku0GKMB3rRkxuwaxJeRN3ovbTGbsmSkEWom657JGdxOBbeGEBym7g8Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2kdskzZC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178DB606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2kdskzZC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FB981F000D9;
	Sun, 20 Dec 2026 16:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797784754;
	bh=L0oASXXXsxTf4l7LhtS+LvJ/r4Cz8GBtS8W+DZQ0YUk=;
	h=Subject:To:Cc:From:Date;
	b=2kdskzZCFsGT7dTVZkS5X9Cbk7H3bqF/O1wEBzDc29hViwiY4cbr0/391nf1mhTTR
	 ZfKzqrc82/Qj/NieMVmpnQ0QbuK9N0zF5UAx21ZNgYKq/HlmFOSfi8vdh4z0ibnFuB
	 Yo/BxZ2WI29PlBcPl5jB8VLE2ThXHKgz6vEa+gTs=
Subject: FAILED: patch "[PATCH] i2c: imx: unmap the DMA buffer when a transfer is terminated" failed to apply to 6.6-stable tree
To: mehmet.fide@screeningeagle.com,Frank.Li@nxp.com,andi.shyti@kernel.org,stable@vger.kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:36:14 +0100
Message-ID: <2026122014-smoky-twiddling-36da@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 603d50c9660e3a1ea29c97183c4ea48e1582ac73
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122014-smoky-twiddling-36da@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

