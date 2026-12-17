Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531601;
	b=ATeTioeH60NvQ3bL6A6a94kIAcBXt1ucO9ja+eoTkkpTt2STkuJ5FGBPlfO+wA6+2CcK
	 rm5oFvx2DjI0BEqE0unYU5tlvZ80INavEjDIQYVPnGlJWJ7SkaAZJ9FYLS2d4dVH3+PWx
	 fzbCHhjuV+lN96xorcsijwNvRRagYWq/ssskhR/Pp+MSPutTLvMhfYmZBYsE7qeLz/Vnl
	 EAZ+ik50GKAGahX93h72ZxA7JMNGllt/QnVcKS5RCnbeIjN5A4xjIdXZwVo8Sa5D/yqCp
	 cWtCqnMOe/hniD1Q5CnTFiiQBkIpbJl7zwxTj1Jm790FJZp37DdPYPnqu7ReyWqOrPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531601;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uTA89zIPcqPS1NynpvfiKwdClqwiAIY3ALw6rOHyYuc=;
	b=jl5QkS2j+x7AVlRutiU0eie+g3y5/3TqsUu1/g6cYp4KrTolLUWrRjiV9FBbbBjmxRbd
	 c/L82OvuqveeCxIcKiA8azABTbLQJOnemvbAqb/Awv1522vAedxjC46OPFNzXs1qq4YVP
	 RPlbDrDPdBKkUAcgv8DyfDbos2kiIT7HtuDA4hITWFmfJuKMaxYR7xrCbuO1G08k126aV
	 Umm02RpcdutMAw39JC83YJfv1JJm390xLeJ1dCZw4X4C08VHg0ay3HInIx0Dormkl36JQ
	 QUBNFdcLXOlIs6zA3K9t6gYp5zB1nlrKRowfywDeMJnOoUxrvi7/wgOOyi/tlK42G6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XN6p6TKR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DA3606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XN6p6TKR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 035631F000D9;
	Thu, 17 Dec 2026 18:20:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531601;
	bh=uTA89zIPcqPS1NynpvfiKwdClqwiAIY3ALw6rOHyYuc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XN6p6TKR67eatiNa4EmGNum4IcYKwq77hnc7Z1Ep22OgavU87YkJAbkpglRcHHoy1
	 7Jjt6srezB5QED26hNU9N8avFWAl96m0fReD/Jj4AJLrVl0N1WssStbmYJ2+Ss0qpq
	 o95hXi4l+F0nt/12p7B1C3oIemsmKvPD0TPYetA/Gyn2zSmu6V3iUVUF6TAtHXHBVG
	 IU2NV/hdZedN6QL+33FrJLiupDq3auzinNuXXHL7zAjQP/nnzVTKR6Qx6dXJ+U3+c4
	 WDeZPwpgZbxRS7SOt/Q2w97K5TOY7jqRQBb40xYlEkqVUcBqMYTzZrIUv7/x4lBsXu
	 TuOBDk/1ioN4g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Abel Vesa <abel.vesa@linaro.org>,
	Srinivas Kandagatla <srinivas.kandagatla@linaro.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] misc: fastrpc: Safekeep mmaps on interrupted invoke
Date: Thu, 17 Dec 2026 13:19:58 -0500
Message-ID: <20261217181940.3393483-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121642-emcee-upright-62c7@gregkh>
References: <2026121642-emcee-upright-62c7@gregkh>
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

From: Abel Vesa <abel.vesa@linaro.org>

[ Upstream commit 76e8e4ace1ed2c97dba3b1370e0e105e07c572bc ]

If the userspace daemon is killed in the middle of an invoke (e.g.
audiopd listerner invoke), we need to skip the unmapping on device
release, otherwise the DSP will crash. So lets safekeep all the maps
only if there is in invoke interrupted, by attaching them to the channel
context (which is resident until RPMSG driver is removed), and free them
on RPMSG driver remove.

Signed-off-by: Abel Vesa <abel.vesa@linaro.org>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@linaro.org>
Link: https://lore.kernel.org/r/20221125071405.148786-9-srinivas.kandagatla@linaro.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

Transfer the mappings only when the wait for a DSP reply is
interrupted. Hold the channel lock before the user lock, as in the
removal path, so the transfer cannot race with unmap or add buffers
after channel shutdown. Publish each buffer only after the mmap
request has finished using it, including any rollback on copy failure.

Free the saved DMA buffers before removing the child devices. Just
unlinking the buffers would lose the last pointer to each allocation.

Stable-dep-of: 85f055e32e9f ("misc: fastrpc: fix NULL rpdev dereference when session alloc fails")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/misc/fastrpc.c | 43 +++++++++++++++++++++++++++++-------------
 1 file changed, 30 insertions(+), 13 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 777511d597008..69c96603a183c 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -260,6 +260,7 @@ struct fastrpc_channel_ctx {
 	u32 dsp_attributes[FASTRPC_MAX_DSP_ATTRIBUTES];
 	struct fastrpc_device *secure_fdevice;
 	struct fastrpc_device *fdevice;
+	struct list_head invoke_interrupted_mmaps;
 	bool secure;
 	bool unsigned_support;
 	u64 dma_mask;
@@ -1152,12 +1153,14 @@ static int fastrpc_internal_invoke(struct fastrpc_user *fl,  u32 kernel,
 				   struct fastrpc_invoke_args *args)
 {
 	struct fastrpc_invoke_ctx *ctx = NULL;
+	struct fastrpc_channel_ctx *cctx = fl->cctx;
+	unsigned long flags;
 	int err = 0;
 
 	if (!fl->sctx)
 		return -EINVAL;
 
-	if (!fl->cctx->rpdev)
+	if (!cctx->rpdev)
 		return -EPIPE;
 
 	if (handle == FASTRPC_INIT_HANDLE && !kernel) {
@@ -1187,6 +1190,17 @@ static int fastrpc_internal_invoke(struct fastrpc_user *fl,  u32 kernel,
 		err = wait_for_completion_interruptible(&ctx->work);
 	}
 
+	if (err == -ERESTARTSYS) {
+		/* The DSP may still be using these mappings until removal. */
+		spin_lock_irqsave(&cctx->lock, flags);
+		if (cctx->rpdev) {
+			spin_lock(&fl->lock);
+			list_splice_tail_init(&fl->mmaps, &cctx->invoke_interrupted_mmaps);
+			spin_unlock(&fl->lock);
+		}
+		spin_unlock_irqrestore(&cctx->lock, flags);
+	}
+
 	if (err)
 		goto bail;
 
@@ -1784,22 +1798,19 @@ static int fastrpc_req_mmap(struct fastrpc_user *fl, char __user *argp)
 	/* let the client know the address to use */
 	req.vaddrout = rsp_msg.vaddr;
 
-	spin_lock(&fl->lock);
-	list_add_tail(&buf->node, &fl->mmaps);
-	spin_unlock(&fl->lock);
-
 	if (copy_to_user((void __user *)argp, &req, sizeof(req))) {
+		if (!fastrpc_req_munmap_impl(fl, buf))
+			return -EFAULT;
 		err = -EFAULT;
-		goto err_assign;
+	} else {
+		dev_dbg(dev, "mmap\t\tpt 0x%09lx OK [len 0x%08llx]\n",
+			buf->raddr, buf->size);
 	}
 
-	dev_dbg(dev, "mmap\t\tpt 0x%09lx OK [len 0x%08llx]\n",
-		buf->raddr, buf->size);
-
-	return 0;
-
-err_assign:
-	fastrpc_req_munmap_impl(fl, buf);
+	/* An interrupted invoke can transfer ownership as soon as we link it. */
+	spin_lock(&fl->lock);
+	list_add_tail(&buf->node, &fl->mmaps);
+	spin_unlock(&fl->lock);
 
 	return err;
 }
@@ -2183,6 +2194,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	rdev->dma_mask = &data->dma_mask;
 	dma_set_mask_and_coherent(rdev, DMA_BIT_MASK(32));
 	INIT_LIST_HEAD(&data->users);
+	INIT_LIST_HEAD(&data->invoke_interrupted_mmaps);
 	spin_lock_init(&data->lock);
 	idr_init(&data->ctx_idr);
 	data->domain_id = domain_id;
@@ -2228,6 +2240,7 @@ static void fastrpc_notify_users(struct fastrpc_user *user)
 static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 {
 	struct fastrpc_channel_ctx *cctx = dev_get_drvdata(&rpdev->dev);
+	struct fastrpc_buf *buf, *b;
 	struct fastrpc_user *user;
 	unsigned long flags;
 
@@ -2244,6 +2257,10 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 	if (cctx->secure_fdevice)
 		misc_deregister(&cctx->secure_fdevice->miscdev);
 
+	list_for_each_entry_safe(buf, b, &cctx->invoke_interrupted_mmaps, node)
+		fastrpc_buf_free(buf);
+	INIT_LIST_HEAD(&cctx->invoke_interrupted_mmaps);
+
 	of_platform_depopulate(&rpdev->dev);
 
 	fastrpc_channel_ctx_put(cctx);
-- 
2.53.0

