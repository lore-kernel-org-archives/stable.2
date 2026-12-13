Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136664;
	b=XjwxRybnEPUE2eM0wfEG+myYgr7ZYiTM+gHqa9ugoL32+mAhRVUmBj+725vzkTZb/nJ3
	 PabEaTQuWtqSRbLEmKuSU18Q2e1z2wU6Cwm+z/y/Y01lUhbGQZRK8a5MMqSt8PvPLFgXY
	 x9YHknZXPnzCoYCB1mQ4h/kjUon4fMvfBQfXnprr+L9MI37drc4EFtZlHHmDlfq0ni+L6
	 /Y5YpzpqDIEyN63w5BZosP8+ohApTXIlldsH+WP3TGdDq4vS2OI0aC4uVF0eaFXfwMw4r
	 38OXhFlgfjVovR13shw7FQLoMNXWlTXJzehQGYrjc+e/xiH4lut80OfoAWcwTetiXag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136664;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=PDT5s2Nwjw1ka9qkeaFW7/vCUFyC2eiPFktqYvCZxXI=;
	b=B6TgG4uOoHOYdkFO2+pydvEcawmZTow/PUORA2ie7HZ57p9iAIl6l/MyMAcBdYWWT+Cx
	 ZtOSaYEvkhcwWTNG54ojERVhDkLnzOwJ+I19zwRz2XAkuU4CNSxTW9AEUn2Bw/iB/nYxL
	 9pP7US4Yo7vQoNooEkLimwVhrGEdtONjqgIimcAL+RhxynTC+j+03Spbheaig0xtv4WJB
	 RIb182fz5RJyJXd6zsWZFN+kOUyMkSAjAZkaX0kpRIueTGLjrZ3Do2A3LnzKLgO+e8RTr
	 izF45J0vGUo2fHK9w7rlSTS4Go3jGne1EC5y9C2YgXmicBIK0Jc056nHJvlIYOOhqHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=smail.nju.edu.cn;
	spf=pass smtp.mailfrom=smail.nju.edu.cn;
	dkim=pass header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=BCZ5WGHK;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91EC606A31D;
	Sun, 13 Dec 2026 04:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E91EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=BCZ5WGHK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=smail.nju.edu.cn;
	s=iohv2404; t=1797136633;
	bh=PDT5s2Nwjw1ka9qkeaFW7/vCUFyC2eiPFktqYvCZxXI=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=BCZ5WGHKRa3ehdLOgZWMcLvWnjGl0Fe5fK3Hrx9IgKuqQ05R+1WPZ5UuL+nxm+xl0
	 BZyN6R8z27LEdPRrM2ibfNdv62pddSoiGdKyE0wadhQWyFtWlkahuuwyfkfR9q8AMb
	 kBbY80jEy7X3rhfDrKdUu7boV0/g7rEZ66RVy/dk=
X-QQ-mid: esmtpgz14t1797136620t3c7957be
X-QQ-Originating-IP: Zq79HjFRpYqa4lAf0QyAQC5b6W0gpNN4g9Mqag3PrSc=
Received: from hepeiyang-vm.wu.lxd ( [36.152.24.145])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sun, 13 Dec 2026 12:36:56 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 4288684177962097812
EX-QQ-RecipientCnt: 15
From: Peiyang He <peiyang_he@smail.nju.edu.cn>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Mary Guillemard <mary@mary.zone>,
	Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>,
	James Jones <jajones@nvidia.com>,
	nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Peiyang He <peiyang_he@smail.nju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] drm/nouveau/vmm: fix nouveau_mem OOB read in nouveau_vma_new
Date: Sun, 13 Dec 2026 12:36:49 +0800
Message-ID: <261CA08244DF814A+20261213043649.2957865-1-peiyang_he@smail.nju.edu.cn>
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:smail.nju.edu.cn:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: MACXe2l6e7j9UDhcArcCEfG1untC9HwJ85SAOGe/OZReH95ifsTQAM1P
	Xj9QaAq6iOsOPBNs3erQcPk1TILns6xhwMkHH/EDTwFFLL8ZgivO9viN/V/seib6dx9aGSf
	//Su14YQPci95RwhihI2vnZ0MR/X7G3d0Rf7cDu+qPQiu1m22avYCdUq//j4M9nkn5qKWl9
	cWhfZt5IoMIF1CuBroFqYzoNFY+3iHXiLmrbtbFy7EXNtlHmu56hedd1mpybHu53Dt4D9hF
	D27Urkv6k2w5MsTHXAPkX7nNbVPYWTueeTfA2yGYuu0QJG4YBUhPa3E/RJhwiygj6uhBnCp
	GWzqJhpyTnZZuZ+EoZks3jc4i/zUqCDql6ia7hHyPQhc1rxsloeVpJLBSyGtN8dCUxNMigl
	5I4MvkjPX+KgOnW3otgX/fVGRs8BgdGRaxP07VfSkPoGoUSUTXr7oDz9GSjM4CPU8BZ81PS
	MbqdGXZzZGqcNjcO+iUw2K0Olerj3SPjAeGfYdC2Zw5Y6krvZGAIqEmL8v6VZp2pOdWNSzZ
	NcobiJ/nzBUNdUb4Vwm0RnqHidl7+Mjsw8MOMvE5VmjRhCQocCaFd1FpZWpaX6zHkyuYkNA
	KRj53Ne5TmyCj6EZcMMkzspqPmTmvVvE7Y7DSTY+zOItRp9qxKN7Zz6hwjcJuqmo12/wCii
	0HUuDAI6hB6up8adI36jfECkkzLmzur/2EBWAuk5Gswl0yTCrXCfwg9avR7zEFOaXGykZRA
	7KvC0AxQ6NO7Pk/sXcvrkru2p4xK42U57cNNZDrt59iEow7eFHWuDCHciHxRiqWzj8a5gK0
	xRyhB4DjZN5+s/Nhu/eCZ0fovHOfDPq19kUxDQ7xwsdGyid10pbJMaOdpcZZX15tPA54BQw
	Y3D/nBP1OmeHtTSq3nbAfzJWXdy5es0lxc6Ygo+BFgD84umJNlkLJada1yEhpahDWD56hOB
	ZmbB07s6qjYyXRhkMXaRtiuF1Yq+BBVIbe+EBmby02vp6JnqSpqwGR9bd06oPrN3MlNpkJR
	jtdZFOsTmP3NKh3KspQqE44w229BBIyJ362bn0bkJbRfCVJOBgZFlT5sw6nlw6kyciQ4oJ1
	A==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

In nouveau_vma_new(), nvbo->bo.resource is cast via nouveau_mem()
*unconditionally*. When a BO is in TTM_PL_SYSTEM (e.g. a legacy GEM BO
created without VRAM/GART domains, or an evicted BO opened by another
client), the if check skips the immediate map, but the else branch still
reads mem->mem.page and mem->mem.size. Since TTM_PL_SYSTEM is backed
only by a struct ttm_resource rather than struct nouveau_mem, this reads
past the resource and triggers OOB or UAF reports.

Only cast nvbo->bo.resource with nouveau_mem() when bo.resource is
non-NULL and mem_type != TTM_PL_SYSTEM, and pass nvbo->page and
nvbo->bo.base.size to nvif_vmm_get(..., PTES, ...) in the else branch.
This matches nouveau_bo_vma_add() before 24e8375b1bfd, where VMA
allocation always used nvbo->page and the BO size, touching mem
only when mem_type != TTM_PL_SYSTEM and mem->mem.page == nvbo->page.

Fixes: 24e8375b1bfd ("drm/nouveau: separate constant-va tracking from nvkm vma structure")
Cc: stable@vger.kernel.org
Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>
---
Found during fuzzing with a tool built on top of Syzkaller.
We mannually wrote PoC and tested the bug is still present
in the latest nouveau code and confirmed the fix is valid.

BUG: KASAN: use-after-free in nouveau_vma_new+0x9da/0xa40 drivers/gpu/drm/nouveau/nouveau_vmm.c:109
Read of size 1 at addr ffff88812039a021 by task syz.0.39/9775

CPU: 0 UID: 0 PID: 9775 Comm: syz.0.39 Not tainted 7.1.0 #47 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_address_description+0x55/0x1e0 mm/kasan/report.c:378
 print_report+0x58/0x70 mm/kasan/report.c:482
 kasan_report+0xa2/0xe0 mm/kasan/report.c:595
 nouveau_vma_new+0x9da/0xa40 drivers/gpu/drm/nouveau/nouveau_vmm.c:109
 nouveau_gem_object_open+0x49a/0x620 drivers/gpu/drm/nouveau/nouveau_gem.c:127
 drm_gem_handle_create_tail+0x2d1/0x490 drivers/gpu/drm/drm_gem.c:515
 nouveau_gem_ioctl_new+0x1cb/0x3a0 drivers/gpu/drm/nouveau/nouveau_gem.c:358
 drm_ioctl_kernel+0x2cc/0x380 drivers/gpu/drm/drm_ioctl.c:805
 drm_ioctl+0x6cf/0xba0 drivers/gpu/drm/drm_ioctl.c:902
 nouveau_drm_ioctl+0x146/0x210 drivers/gpu/drm/nouveau/nouveau_drm.c:1338
 vfs_ioctl fs/ioctl.c:51 [inline]
 __do_sys_ioctl fs/ioctl.c:597 [inline]
 __se_sys_ioctl+0x101/0x170 fs/ioctl.c:583
 do_syscall_x64 arch/x86/entry/syscall_64.c:63 [inline]
 do_syscall_64+0x136/0x4c0 arch/x86/entry/syscall_64.c:94
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f2f6a9a710d
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 90 f3 0f 1e fa 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 b0 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f2f6b8f2018 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 00007f2f6ac35fa0 RCX: 00007f2f6a9a710d
RDX: 0000200000000340 RSI: 00000000c0306480 RDI: 0000000000000003
RBP: 00007f2f6aa4ecaf R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f2f6ac36038 R14: 00007f2f6ac35fa0 R15: 00007ffc02097ab0
 </TASK>

 drivers/gpu/drm/nouveau/nouveau_vmm.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_vmm.c b/drivers/gpu/drm/nouveau/nouveau_vmm.c
index 5812f27bfecf..12775515ef24 100644
--- a/drivers/gpu/drm/nouveau/nouveau_vmm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_vmm.c
@@ -77,7 +77,7 @@ int
 nouveau_vma_new(struct nouveau_bo *nvbo, struct nouveau_vmm *vmm,
 		struct nouveau_vma **pvma)
 {
-	struct nouveau_mem *mem = nouveau_mem(nvbo->bo.resource);
+	struct nouveau_mem *mem = NULL;
 	struct nouveau_vma *vma;
 	struct nvif_vma tmp;
 	int ret;
@@ -96,8 +96,11 @@ nouveau_vma_new(struct nouveau_bo *nvbo, struct nouveau_vmm *vmm,
 	vma->fence = NULL;
 	list_add_tail(&vma->head, &nvbo->vma_list);
 
-	if (nvbo->bo.resource->mem_type != TTM_PL_SYSTEM &&
-	    mem->mem.page == nvbo->page) {
+	if (nvbo->bo.resource &&
+	    nvbo->bo.resource->mem_type != TTM_PL_SYSTEM)
+		mem = nouveau_mem(nvbo->bo.resource);
+
+	if (mem && mem->mem.page == nvbo->page) {
 		ret = nvif_vmm_get(&vmm->vmm, LAZY, false, mem->mem.page, 0,
 				   mem->mem.size, &tmp);
 		if (ret)
@@ -106,8 +109,8 @@ nouveau_vma_new(struct nouveau_bo *nvbo, struct nouveau_vmm *vmm,
 		vma->addr = tmp.addr;
 		ret = nouveau_vma_map(vma, mem);
 	} else {
-		ret = nvif_vmm_get(&vmm->vmm, PTES, false, mem->mem.page, 0,
-				   mem->mem.size, &tmp);
+		ret = nvif_vmm_get(&vmm->vmm, PTES, false, nvbo->page, 0,
+				   nvbo->bo.base.size, &tmp);
 		if (ret)
 			goto done;
 
-- 
2.43.0
