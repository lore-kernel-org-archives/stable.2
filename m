Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342262;
	b=K2g2Rhv9GQ8baYRiA1v8pSIK/P16saBJBnoPFbZ7UdpoZZkdxpH4DdKa+zKhNI9BsxkV
	 NPffvy48M/4im0t8lVj2Buyo3r+HgY7FW/H2amLc5SoMmtkl8uwcuPqOhdQgtsZiuTgN4
	 MIOzKSm2CJKSwNwULgJKVx6oiooSXQ1lXM9MS7JZ4cZwbxVC39Y0ooB7wfXyReZcE93Ix
	 yeMZ5RGf3V9soZqiVRRA1q5iBXBQbIBk5jJMrsCzoE8bNp/hUu1Um3RMngz/sehfXU3cr
	 RyHuwoUg6eEmNXCF33nmEp6zPNKHVqQ9F6U8NUE7lbEuM3MDJq04JRScztaLlWA03/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342262;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fnX4xg9LgG9VT8rjeJik+LN5eHNLNwC/e9YAjT9aZYw=;
	b=v37EB/zNTHNttaXRy7VnTiqyQKHa7f36vx7mhWi9msFgxCcTjx7w7YFSldAdzl1mytLE
	 o71hsGx0vtJ7bQGVpqBwTH3A4KRPElKiAAL84p5A09IG5pYUfoQRhvXRUCvbD01Luxv+c
	 MUt8T1sgJq2sE2w43sZBi+3SFfZHIkRMeZEaVNsBq3LAqJvfvIGICeDAePgXhgDPUQXlN
	 +qdNSf46xdvHMG662llRgQ15ZAX8KieHBDRT7HnfJJ5dUNNp6JKENtU6d+gYXBt/hOP74
	 Xn/2qZh6BZeDF+mpFe0jzLv5NdAXMWXDArNTL9YMGa4JTjC83BX6UDvUZ6Hzbm1exbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W4q1pMyp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A459606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W4q1pMyp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF2581F00936;
	Tue, 15 Dec 2026 13:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797342262;
	bh=fnX4xg9LgG9VT8rjeJik+LN5eHNLNwC/e9YAjT9aZYw=;
	h=Subject:To:Cc:From:Date;
	b=W4q1pMypmWwjfWZ8G/PSyQqZ9YeL5duSxNQK0vFVJij0fGVwi3sqbmOw0DGp4eb8O
	 OhFb152tDgrcwpHS3F4pF3qgDeJWUfbeZu6tpn7Mm+tpPeGivwzyxCoQ8OyiYuXtKy
	 axMdv7BS58sl8dEM2aUOhTnbAHcV7UlKI76cGawg=
Subject: FAILED: patch "[PATCH] tee: shm: sync DMA memory for the device before it is lent" failed to apply to 6.18-stable tree
To: tyler.baker@oss.qualcomm.com,jens.wiklander@oss.qualcomm.com,sumit.garg@oss.qualcomm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:40:13 +0100
Message-ID: <2026121513-gullible-crane-7f86@gregkh>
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
git cherry-pick -x 6a03553ffeb58e618b8938b11f59b8c8729f278c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121513-gullible-crane-7f86@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 6a03553ffeb58e618b8938b11f59b8c8729f278c Mon Sep 17 00:00:00 2001
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
Date: Fri, 13 Nov 2026 08:22:46 -0500
Subject: [PATCH] tee: shm: sync DMA memory for the device before it is lent

tee_shm_alloc_dma_mem() returns dma_alloc_pages() memory without the
dma_sync_single_for_device() that the DMA API requires before a device
uses it. dma_alloc_pages() zeroes the pages through the cacheable
linear map, so the zeroes can still be dirty in the cache when the
optee protected memory pool lends the pages and a Secure Data Path TA
writes them through its secure mapping. A later eviction of those
lines overwrites the TA's data.

On an Eliza EVK with OP-TEE as the FF-A SPMC, a TA decrypts into a
protected buffer, a read of all RAM through /proc/kcore evicts the
lines, and the TA's digest of the buffer no longer matches:

  frame 0: 0e534d8c..., reference d98ddba1...

Sync the allocation for the device before returning it.

Fixes: ab09dd6d9201 ("tee: add tee_shm_alloc_dma_mem()")
Cc: stable@vger.kernel.org
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

diff --git a/drivers/tee/tee_shm.c b/drivers/tee/tee_shm.c
index daa4af1e089e..73f977e25e71 100644
--- a/drivers/tee/tee_shm.c
+++ b/drivers/tee/tee_shm.c
@@ -297,6 +297,9 @@ struct tee_shm *tee_shm_alloc_dma_mem(struct tee_context *ctx,
 	if (!page)
 		goto err_put_teedev;
 
+	dma_sync_single_for_device(&teedev->dev, dma_addr,
+				   page_count * PAGE_SIZE, DMA_BIDIRECTIONAL);
+
 	dma_mem = kzalloc_obj(*dma_mem);
 	if (!dma_mem)
 		goto err_free_pages;

