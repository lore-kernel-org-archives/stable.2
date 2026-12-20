Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784749;
	b=QKwjqvVbXwV6YLEnCHE/ZLvYm/CE8s03TDkjQRaL1JOnN1WQJ+qpjvOCtgh+YMqYudjs
	 jU/mRXMY5ZfvxPcvyBA505I8q0UB0A//iEXu1rQWQrDhLx/q45U9moRzP+a+zCaL8PRyF
	 ctdrj45Bl0kHgQz76lVVQ4yvA5TvW4I2h4yW8gJ75Ry5jOdTmFAwIK8LkYZUv+z2+pM5b
	 jL0jBmZmsHqwRGWlKz+d7YoK4CrBBXMGQ+tX16OuFfUFY0KK3WeAIHxa8TMsL3Lq58yMf
	 y4pxNq6JkyiB9xbp/JOYaDI1sAQdXKSRYoaVPHtlfeU1Bt8uqFJRDZqrGf7iHFUnuhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784749;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZJy02jezAcIsxaIVcDkQhRFrVzUmH5dADrpHrCzwJns=;
	b=Knsil3AjnzUqE4HBREH5A9+YfIFxRdTvgTdK5Mo8FbfRlhu6MXwbuvGjGNsN4hzN4lB+
	 oHyhgMoSqUjbHGCMuAymZvtX1RH5TxSUGBt5a50Xy30DHYlNHHG8MKgWjIRr0K+ezMq2r
	 74vBhBBZqsRgodPgtaQEppnVFWnHZxfub+5YlFbhmjebyC9zbtpU1oLykdah6Cg8JfVk/
	 V9brgKLcIarPsm+vCEjHuPji3Ua4D/e9t3h1QtV4q0DhPDhujlOll4V175xrQ1POPd3H6
	 TPzswe6MmlSUnwHy+cLXor/0DEuNFp2Wm6pbAhAxh4Fkl1pNls15fsG/fzwqcVVQ9uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y+5zuD9k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1159606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y+5zuD9k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE6CB1F000D9;
	Sun, 20 Dec 2026 16:39:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797784749;
	bh=ZJy02jezAcIsxaIVcDkQhRFrVzUmH5dADrpHrCzwJns=;
	h=Subject:To:Cc:From:Date;
	b=Y+5zuD9kDV0IXscU0DLbmB2GZh9xtCNmnMfG22X2XswbbdmwJG7Cyihna7pj0IJWK
	 7LEl4NBqXuowjgVdybCfugt2c+Qy/uqtWmAAkSaE8T0tgwvkQEWEXHjMEMr4iDooOg
	 q4slDExSJJ9IykItb/37effNqAWWwuH5GkW5FVfY=
Subject: FAILED: patch "[PATCH] i2c: imx: unmap the DMA buffer when a transfer is terminated" failed to apply to 6.18-stable tree
To: mehmet.fide@screeningeagle.com,Frank.Li@nxp.com,andi.shyti@kernel.org,stable@vger.kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:36:13 +0100
Message-ID: <2026122013-jawline-hangnail-874d@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 603d50c9660e3a1ea29c97183c4ea48e1582ac73
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122013-jawline-hangnail-874d@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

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

