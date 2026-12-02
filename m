Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220882;
	b=bE4Cbqrzfq3wnDHupLx9Hi6mWhrAaaNDTJltdZvRtu/44vONyWlyRMb58RVhVETh5q8l
	 B9A7J8gm8jG37wyIo+UCPVXwtzGqECv2L82josOfEp5r8ReAPtS9pIKSHvgJldejAGQUq
	 3i1JG/PprnnTIaU8a1bU1JaymVG/jwoveNj+cZhV3YiZfCmHbFUTT6jntqHIgT/iKfLkQ
	 pI9VPsyrgVPjrJUmkh4id+q5UMYKWu9kClYL6kqS5Hu21CK9TX/MmFzWs0LLREQ0t14gd
	 thvAv/UoGMZYybdZ5WIYHcJ1FNNfXSmHh5AYJ4ToqswMI5YuUHj4WbrwxdLNTI9n/XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220882;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uurjttnh5+JD53v7lThZHasnkra6QDaAzAh1SzcBaXY=;
	b=ZrLxm8lMT2HRGHHFCiPHkDYUDInK0WJbeRvoK4yaH/4Ztw7qMhS0Cg/PSZT3rcwUFzia
	 lEaeKRVs+OW1iNH4OMkUxYkilOlNFk8bJFiAsQE2dUpV2YX0V8u/JA48dSvhOZVyvQUeB
	 90lPR6H3l1m5LOROKFTI2309FWEwrg+ZnzDtJH/GjCOtsWAqwPmNWVMqYqnqhr85mFGGy
	 OJisTybUpkawacChtan9xF8cGjztxcw8g2F9eW1sOPPrnGBxOfBtHIGHMxMhG7ZYA2WOP
	 A56gZmMkx5/okSFM8oKvLcrQ3nu3RFOzgvupw7kn1bScvehu/VyClUiE+u8In//eGiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=baolIfpk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55035606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=baolIfpk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 503A11F000C1;
	Wed,  2 Dec 2026 14:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796220882;
	bh=uurjttnh5+JD53v7lThZHasnkra6QDaAzAh1SzcBaXY=;
	h=Subject:To:Cc:From:Date;
	b=baolIfpk24qp02P7zsuQzhi2VGnlE21CjuVoc43WVBbfTd6Luwibl6LaJgdd1duLY
	 V1BuYGmwt4WZCGR8AMaEMDMOUk0XuFqaU7BZmtALqxt/lC96A0XzOy2Lyi1xn/Gb4J
	 N3x68TiuptSTA+kELl+dZ1l/tfj4PCVetcwkz+Do=
Subject: FAILED: patch "[PATCH] drm/vmwgfx: bound MKSSTAT lengths before rounding to pages" failed to apply to 6.1-stable tree
To: zack.rusin@broadcom.com,maaz.mombasawala@broadcom.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 13:50:36 +0100
Message-ID: <2026120236-drool-cupbearer-6389@gregkh>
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
git cherry-pick -x 9725b0454e65f15ae76788f2004a7ba8b493362a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120236-drool-cupbearer-6389@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 9725b0454e65f15ae76788f2004a7ba8b493362a Mon Sep 17 00:00:00 2001
From: Zack Rusin <zack.rusin@broadcom.com>
Date: Thu, 29 Oct 2026 10:45:07 -0400
Subject: [PATCH] drm/vmwgfx: bound MKSSTAT lengths before rounding to pages

vmw_mksstat_add_ioctl rounds the user-supplied 64bit lengths to page
counts before comparing them with the descriptors page arrays. PFN_UP
can wrap for lengths near U64_MAX. On 32bit kernels, storing a large page
count in size_t can also truncate it to a value that passes the checks.

A render-node client can therefore register a descriptor with lengths
that exceed its pinned page arrays, including nonzero lengths with no
backing pages.

Compare each byte length with its page array's capacity before rounding
or narrowing it. Compute those capacities in 64 bits and calculate the
page counts only after all three lengths have passed validation.

Sashiko reported this while reviewing the i386 hypercall changes.

Fixes: 7a7a933edd6c ("drm/vmwgfx: Introduce VMware mks-guest-stats")
Cc: stable@vger.kernel.org
Closes: https://sashiko.dev/#/patchset/4ab10678a8f50053934b62b56af81f881c1d3798.1788414669.git.zack.rusin%40broadcom.com
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
Reviewed-by: Maaz Mombasawala <maaz.mombasawala@broadcom.com>
Link: https://patch.msgid.link/20261029215738.3010276-2-zack.rusin@broadcom.com

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_msg.c b/drivers/gpu/drm/vmwgfx/vmwgfx_msg.c
index 49e04a50c6ed..58da332486bd 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_msg.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_msg.c
@@ -939,9 +939,12 @@ int vmw_mksstat_add_ioctl(struct drm_device *dev, void *data,
 
 	struct vmw_private *const dev_priv = vmw_priv(dev);
 
-	const size_t num_pages_stat = PFN_UP(arg->stat_len);
-	const size_t num_pages_info = PFN_UP(arg->info_len);
-	const size_t num_pages_strs = PFN_UP(arg->strs_len);
+	const u64 max_stat_len = (u64)MKS_GUEST_STAT_INSTANCE_MAX_STAT_PPNS * PAGE_SIZE;
+	const u64 max_info_len = (u64)MKS_GUEST_STAT_INSTANCE_MAX_INFO_PPNS * PAGE_SIZE;
+	const u64 max_strs_len = (u64)MKS_GUEST_STAT_INSTANCE_MAX_STRS_PPNS * PAGE_SIZE;
+	size_t num_pages_stat;
+	size_t num_pages_info;
+	size_t num_pages_strs;
 	long desc_len;
 	long nr_pinned_stat;
 	long nr_pinned_info;
@@ -965,11 +968,15 @@ int vmw_mksstat_add_ioctl(struct drm_device *dev, void *data,
 	if (!arg->description)
 		return -EINVAL;
 
-	if (num_pages_stat > ARRAY_SIZE(pdesc->statPPNs) ||
-		num_pages_info > ARRAY_SIZE(pdesc->infoPPNs) ||
-		num_pages_strs > ARRAY_SIZE(pdesc->strsPPNs))
+	if (arg->stat_len > max_stat_len ||
+	    arg->info_len > max_info_len ||
+	    arg->strs_len > max_strs_len)
 		return -EINVAL;
 
+	num_pages_stat = PFN_UP(arg->stat_len);
+	num_pages_info = PFN_UP(arg->info_len);
+	num_pages_strs = PFN_UP(arg->strs_len);
+
 	/* Find an available slot in the mksGuestStats user array and reserve it */
 	for (slot = 0; slot < ARRAY_SIZE(dev_priv->mksstat_user_pids); ++slot)
 		if (!atomic_cmpxchg(&dev_priv->mksstat_user_pids[slot], 0, MKSSTAT_PID_RESERVED))

