Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346082;
	b=yRxZzNTssrHtZfRRPso2WP0Rv7nYnfgI8rE8n5PfiMIuqMg6V844gfnseJhIfHTZQDol
	 R20LbJmYiyccZ5J9DNWt0svblah3GB4c7vk/gKKmZgdRsp9Yjo3PrNhapT0pBHut9EVMQ
	 L6wT4wTP18lt35Wmow3s+hkcgIXwL88GJXgi7YDxxPeRezctOaUYHlDDzmzBQNUcCdYWr
	 UtCboh4hJ5iD1ATsXaRUW+66A1D/dD50WChvYqDK6+yyRSFhMtYcvTn/yIZbsAqZSvy2Y
	 BE3+u7zP7AB+xHnqSyDdS7civyTRMf+sXMatkTe5DMWH6wub7M4+6PsIwFccApEawEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346082;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6t69dmrmDaX6fRANthJ5716qg5H/pjsjhDTYu0sHwbI=;
	b=Ql25UoRd84toIdUJMNKjC4lRFWUbWO34xgUFbGpEYvZOCGQ/ZQXRp9I1bkTbGtXpO8XR
	 fgjL9aX0jFTratr0X4QIYXU9p+BrHyN0568wdbErqZ/c9yHDB5KpF8dxAsVNUKwgLhkkf
	 d9tuEMhFJypDPQwQhOFfNrP8OL4en7DlwCVvr4+gFi5ZJQxeXSjJeqYFybkxoWLfjq8pZ
	 GE6JEZBgoJ7x27Djw6aoik7QYtzpeaxmvnlsfuKbOEujYhqAbMcRCcsL3KgxrAWU1zBS3
	 XIDRmpkz93JAUdiswbh201LsIrh09R8do2ttu5HlHfhDPDzfcB4XdZPtdG121nANFmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zxjLBRPH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520F9606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:48:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zxjLBRPH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9644E1F01564;
	Tue, 15 Dec 2026 14:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797346082;
	bh=6t69dmrmDaX6fRANthJ5716qg5H/pjsjhDTYu0sHwbI=;
	h=Subject:To:Cc:From:Date;
	b=zxjLBRPHYw3dmmunrsNMBpQsboi/n1B1G822jaDHVlu41tAyt6NWwDIGYYXFO5RD6
	 W9Lge9FEpL5Mduu/d/zKiV18PD0/JqEeS5rwtNOY1y8jxSyAnwcE0yJi1yx4/xBXWp
	 7/CyLpOlQl/t3SPjsniHobh9BtOSS6EivOqBBXhM=
Subject: FAILED: patch "[PATCH] drm/amdkfd: Check ownership of device pages for DMA mapping" failed to apply to 6.1-stable tree
To: felix.kuehling@amd.com,alexander.deucher@amd.com,philip.yang@amd.com,william.palacek@amd.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:45:47 +0100
Message-ID: <2026121547-splicing-educated-1fa8@gregkh>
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
git cherry-pick -x 4f29c96e9f07f62aaf2656c62629b39ed569b2cc
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121547-splicing-educated-1fa8@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 4f29c96e9f07f62aaf2656c62629b39ed569b2cc Mon Sep 17 00:00:00 2001
From: Felix Kuehling <felix.kuehling@amd.com>
Date: Thu, 5 Nov 2026 12:58:19 -0500
Subject: [PATCH] drm/amdkfd: Check ownership of device pages for DMA mapping

This issue was raised independently in two contexts: pages from DAX
devices and pages from other GPU hives or inherited from other
processed. This patch addresses both concerns together along with
Sashiko comments raised for one of the previous reviews:
https://sashiko.dev/#/patchset/20261103-kfd-svm-foreign-vram-20261103-v1-1-d6282053cad3@gmail.com?part=1

Before treating a page as a zone device page belonging to the SVM range,
check that it actually belongs to that range based on the
zone_device_data. Non-private pages belonging to other devices or ranges
can be treated like system memory for the purpose of DMA mapping.

Cc: matthewkrebs8@gmail.com
Cc: jm5905938@gmail.com
Fixes: 1d5dbfe6c06a ("drm/amdkfd: classify and map mixed svm range pages in GPU")
Signed-off-by: Felix Kuehling <felix.kuehling@amd.com>
Tested-by: William Palacek <william.palacek@amd.com>
Reviewed-by: Philip Yang <philip.yang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 643d58cf4b021a3db2edeb402190be2cb432a778)
Cc: stable@vger.kernel.org

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index dcba91db3bb1..acc7689ecbd1 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -164,6 +164,7 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, struct svm_range *prange,
 	enum dma_data_direction dir = DMA_BIDIRECTIONAL;
 	dma_addr_t *addr = prange->dma_addr[gpuidx];
 	struct device *dev = adev->dev;
+	void *zone_device_data;
 	struct page *page;
 	int i, r;
 
@@ -174,13 +175,23 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, struct svm_range *prange,
 		prange->dma_addr[gpuidx] = addr;
 	}
 
+	mutex_lock(&prange->lock);
+	zone_device_data = prange->ttm_res ? prange->svm_bo : NULL;
+	mutex_unlock(&prange->lock);
+	/* prange->svm_bo may change after this. If that happens, it implies
+	 * some kind of migration and invalidation that would be detected by
+	 * an HMM range sequence number change before the page tables are
+	 * updated
+	 */
+
 	addr += offset;
 	for (i = 0; i < npages; i++) {
 		if (svm_is_valid_dma_mapping_addr(dev, addr[i]))
 			dma_unmap_page(dev, addr[i], PAGE_SIZE, dir);
 
 		page = hmm_pfn_to_page(hmm_pfns[i]);
-		if (is_zone_device_page(page)) {
+		if (zone_device_data && is_zone_device_page(page) &&
+		    page->zone_device_data == zone_device_data) {
 			struct amdgpu_device *bo_adev = prange->svm_bo->node->adev;
 
 			addr[i] = (hmm_pfns[i] << PAGE_SHIFT) +
@@ -189,6 +200,16 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, struct svm_range *prange,
 			addr[i] |= SVM_RANGE_VRAM_DOMAIN;
 			pr_debug_ratelimited("vram address: 0x%llx\n", addr[i]);
 			continue;
+		} else if (is_device_private_page(page)) {
+			/* Device private memory from another driver or range.
+			 * This should never happen in practice but it's
+			 * theoretically possible after a process forks,
+			 * creates a new KFD context and, maps the same page
+			 * after the parent got a new COW page.
+			 */
+			pr_debug("Trying to map device private page from another device or range\n");
+			addr[i] = 0;
+			return -EINVAL;
 		}
 		addr[i] = dma_map_page(dev, page, 0, PAGE_SIZE, dir);
 		r = dma_mapping_error(dev, addr[i]);

