Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441403;
	b=3eOq4WyNjLGe6qSd4RvQj0IQfudtBlv79Me/38E/wcaue9BQlraNZE1WWTH4JBr4mXsr
	 33wbwb+xpyWpnHxjL6VpCW2bb28/okoR35DCsAz10YgQNuZpZ6m/lzy0pUJTq69SqXgqu
	 LXRhyiHcC27HeaqJdU142uAHSX+xkj7zorOWBFYeFbZ1NEGRKQo8rvexUMYSEQWUMxKXp
	 RB56he9gpYWPaOOKmHWPf/YLs/L/JR6ydyMlh4ehQpYwcqoDWAe6HLU6qfeOvj6bGAhzZ
	 VOJ4F/Nr8APDCFOEAvxjPHzqFGT18oGMprcPiyudry30GyW2DZtcKvh+gg3icjvI2Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441403;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SiGZqqQ0PnECZuV02sp3rxFGtXdRSUYE7vBZS1u9KyY=;
	b=ZKET0H7XBMQwLz/9LmmK9w7Luzlchtyhr4gTo5uOQjtgri28iie4fV7j3GTQXaCKtpot
	 4A5XvQL8l7sykNNqJnmpeUFHXkKr3s0cnoJy5D3MYf8VH2JbDznJKR/Ed7Fyk9hXM1401
	 P1meWPs7Pj05TiYF27YiTqgbbo2fUiWqiZxyivI+jkrEWxmoNOX5o47KPNFiYtwcCMPLn
	 MoeXoVE+iCFn4bg8d4GbxROt8xSQ9ocTFzBdsiMeQo6y3dFGDnRd3QF5gjFQgAQvnxgRo
	 PZQ27YZ28G3FEQ50HRtx2/HMw1oBXyCv07iIvf1Zi2qaudzfmu3dSR2bAPUGIt2JuNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=FHIeevIs;
	arc=none smtp.remote-ip=203.205.221.242
Received: from out203-205-221-242.mail.qq.com (out203-205-221-242.mail.qq.com [203.205.221.242])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A72F606A686;
	Mon, 28 Dec 2026 07:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A72F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=FHIeevIs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798441394; bh=SiGZqqQ0PnECZuV02sp3rxFGtXdRSUYE7vBZS1u9KyY=;
	h=From:To:Cc:Subject:Date;
	b=FHIeevIsTCqr9xx4ttG4bWEieGLcYc1ZKVk4Mm2u5tjlqCc9RcLpeDvm4qouo1SqE
	 OXIMOlRFAkO+tMi78JgW3Yi0SNKoN7Y5bU92SKfAijQaxjihCJ+G5Ww+acIrTbj9kX
	 CTMT2wTx8FIUP/ui9grahBoz/zGIJljiRu9HcaTk=
Received: from LAPTOP-CMUBEGLT ([121.249.15.193])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id CC38AE3; Mon, 28 Dec 2026 15:03:12 +0800
X-QQ-mid: xmsmtpt1798441392txnl8jwsd
Message-ID: <tencent_1B2F027D3732F58CF8C6D4145AF075A22C0A@qq.com>
X-QQ-XMAILINFO: OKm+IaUOOLVaneE4Uv6IJjYpyvM7c6WiXrdGGspQ8qZYM4ILsQ/aqfXdpo6ev4
	 faCaE8LvP1YP/nPS64rnNcNWRJ+1/aNvRFYypVjg2ZncU3t1W2FC2bT35INSNh0TWyRGppNlRqqo
	 Dp5b7uLh4Lrnwt32ubfgLx7jCTOimbwccB2Z1v8R80Ip5fNqlr3LzekAgpcLw8FGmYufmEWM8fTi
	 F/AOJMw5Zf9imvdYEjfex/tVsxNfaKcFdvjUBFxu9Gh1XJ2amO7XyUJMYw+myUQk5FpK2aLK6kKc
	 tG2B23JOQ4LMZq1pJmdZCE4xMDlkh5YyiqvD8y4/JeXsHHCkjUrSwS//KFFx62e1PDzBLtBe6yzL
	 UqzjOJszGumu75qsVoURg4XwFWUWpWHyemjRWIzthRJZHKQyTSgntgHizOdPcUvXOQYT9jWM9hrS
	 99E6bxiObErv7mekbVPqknW/QoWvY4nMWXDJZVw8Qw4v9lxX4dJbMCN8xQ5AI6MgDtVQ2VnRpv/l
	 r6m/H6Xkg0vU1u+yEgvW4XxG2qfJ0UMsaS2uf7v3UXncpADVArdng49c/BIcL+nwxiJmQ6gAWymF
	 lvj/lvkn9JRITTbEZsBmQsjLir9urbf1gUvZziZ3mGZGLoEFqMkvh8onuck/B7W1SrAy5lps55k2
	 CuSRnJbY3yABGRMvuZP8zwF20MCeev0REPDYuatAgrqqMpA/XAl1NHQDHORM0ofdBg3+0HV3vST7
	 l8YL+tcwdr+z3eBgQVKHN6e+jOuaI+a7grHSqgavLiVM/14637P5ZWMkjeemOeWJuU9ZIewU+iUw
	 XORSy5IM6OkN75ccWmp1qYhFw0s2P2qkd7f4dliC4QxbGZngyXGPI2CzpVkCg2G+OmiO0mC3UWK4
	 032cHIQ6Ql9+BnO51L/G3U5TA4KJZLiCrzmcj4bey75Ui5L7DVxZgc8k+Ly40ufLpGdoOqGelbzz
	 R097voGuA8puDSYhRN73Cplskf8h50aXcL08841VovI4N2pyY/42YO2hlk3gF3sAqfMfWVgc6azf
	 affWsjmh/drm/72dyPMfqqkH7VQj2XnaB3cGbGCsldd9S/ETGJLmMMQUnr30YA43Mbkp0eovvwhS
	 6iqsOLNX0Ga5e6NCz06l2YPdMsKfSwqIgPDuva
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Xiang Wang <2502644103@qq.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Xiang Wang <2502644103@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] accel/rocket: Fix iommu_map_sgtable() return handling and leak on short map
Date: Mon, 28 Dec 2026 15:03:11 +0800
X-OQ-MSGID: <20261228070311.1284-1-2502644103@qq.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

iommu_map_sgtable() returns ssize_t, but rocket_ioctl_create_bo() stores
the return value in a 32-bit int. Because args->size is __u32, mapping a
buffer of 2 GiB or larger succeeds in iommu_map_sgtable() and returns a
positive ssize_t that truncates to a negative int, causing the driver to
treat a successful mapping as an error and jump to err_remove_node
without calling iommu_unmap(). This leaks the IOMMU page-table mappings
while releasing the IOVA range back to vm->mm.

Similarly, if iommu_map_sgtable() returns a positive mapped size smaller
than args->size, iommu_map_sg() does not unmap it on return, so jumping
to err_remove_node also leaks those mappings.

Store the return value in a ssize_t variable, compare using (size_t)
after checking mapped < 0 to avoid signed/unsigned comparison issues on
32-bit COMPILE_TEST builds, unmap any positive partial mapping before
removing the drm_mm node, and propagate negative error codes from
iommu_map_sgtable().

Fixes: 658ebeac3351 ("accel/rocket: Add IOCTL for BO creation")
Cc: stable@vger.kernel.org
Signed-off-by: Xiang Wang <2502644103@qq.com>
---
Testing notes:
- Build-tested on arm64 (W=1, zero warnings) and 32-bit arm
  (COMPILE_TEST, W=1 with -Wsign-compare, zero warnings in rocket_gem.c).
- Verified boundary cases (mapped == size, 0 < mapped < size,
  mapped < 0, and >= 2 GiB sizes) with a host-side ASan/UBSan model.
- No Rocket hardware available locally for runtime testing.

 drivers/accel/rocket/rocket_gem.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df..2e3a305 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -66,6 +66,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct drm_gem_object *gem_obj;
 	struct rocket_vm *vm;
 	struct sg_table *sgt;
+	ssize_t mapped;
 	int ret;
 
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
@@ -94,19 +95,21 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (ret)
 		goto err;
 
-	ret = iommu_map_sgtable(vm->domain,
-				rkt_obj->mm.start,
-				shmem_obj->sgt,
-				IOMMU_READ | IOMMU_WRITE);
-	if (ret < 0 || ret < args->size) {
-		drm_err(dev, "failed to map buffer: size=%d request_size=%u\n",
-			ret, args->size);
-		ret = -ENOMEM;
+	mapped = iommu_map_sgtable(vm->domain,
+				   rkt_obj->mm.start,
+				   shmem_obj->sgt,
+				   IOMMU_READ | IOMMU_WRITE);
+	if (mapped < 0 || (size_t)mapped < args->size) {
+		drm_err(dev, "failed to map buffer: size=%zd request_size=%u\n",
+			mapped, args->size);
+		if (mapped > 0)
+			iommu_unmap(vm->domain, rkt_obj->mm.start, mapped);
+		ret = mapped < 0 ? mapped : -ENOMEM;
 		goto err_remove_node;
 	}
 
 	/* iommu_map_sgtable might have aligned the size */
-	rkt_obj->size = ret;
+	rkt_obj->size = mapped;
 	args->offset = drm_vma_node_offset_addr(&gem_obj->vma_node);
 	args->dma_address = rkt_obj->mm.start;
 
-- 
2.43.0

