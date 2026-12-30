Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613639;
	b=1MWhVe8HE7j5HxspXrtz+5ORMhVpbWyLhqZkn1YemZ2xcmNXCYVPN9l44P8rGOJXi0Bt
	 DiGDX6ioJ9VRERMV5L5sER998SB82gWyrnT1HpW23pbqsFNzvncH9vqtxLKoMptzMR47C
	 p3GyPm8zVDSeI7PfC2iLT6GNipX6nBFsjIBN1Mzyms0qqWsLOk3isUB04kGdC4P5/iSua
	 IAfRx7qW2FM4JrJKQyqMVo+gT3xVBC7xGti9NVqdFhqiS83qhkFhjO+N8eq9A3BIC+OzD
	 sn4TBPrV4ZR/8a1mKXDPKw7KY5Ud3TnFnRG/9HwyB1L7+HQIbsG5gjiaM+W1AidGsaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613639;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Vvvb0SoWwvGQPglMhbO9/FrPmRrPeW0p9CM7IM6S/D4=;
	b=XWaHapAcFMwEWgrH1es6I/dBgAcYMLQJz57lUXYTybBZqSgKKBxSSuoUKhZZvbE/ryQH
	 iFfVdGB6Q8Y8781oH/8NwLngoWCV6Fvk29kVBF6AW9SfchARe6RpbXcbgep/X7KWW/AZb
	 +bUkjfEbirIQfiYS6Q2dwu9T11pAZfNZxOsER/68LsIBne2ZX+liO+hKWSxF0C8OmAFj3
	 Fpq7NaV4M+YHP9HPHiJA2s2IM3VIsy4ivQ7ibe8gUu5ELa9to1sMNCrFsM7xUdakl6mSx
	 w3eWFqwYxdi1qvkuPwkwN1XvasTBX1CDh+5z4WPN4lfzSy4fl9qLlIxqo0j+nxw5KfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bYLgtntu;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACAE2606A31F;
	Wed, 30 Dec 2026 06:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACAE2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bYLgtntu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Vv
	vb0SoWwvGQPglMhbO9/FrPmRrPeW0p9CM7IM6S/D4=; b=bYLgtntuh7MB9oMYmW
	YkONc9n3IRzsjDGn4cNWinSnOLUWPmlmA4jQzkvog/cA/rYVKytej0P72+w4fqq8
	qh5vtWXDJbgpgBQiFuEgyVnRqzfryZg8dGUiK9v54UX5r1OMSjvgU963LULEXl6/
	e49L517TlggMZLOF1M5w/5M1w=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3P0VqqjRrWjInTg--.51784S2;
	Wed, 30 Dec 2026 14:53:30 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Felix Kuehling <Felix.Kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/amdkfd: fix race freeing process_info on VM destroy
Date: Wed, 30 Dec 2026 14:53:29 +0800
Message-ID: <20261230065329.2567307-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3P0VqqjRrWjInTg--.51784S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxArWfAr17ZF15Jw4kJF4kXrb_yoW5GF1kpF
	1fZr1jyr48ua18Kr9rAa18XFy0yan7ua1fGr12g343uw15Ar9Yq343GFyj93s5Cr4Ska1a
	yrsrJ3yUJF42v3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jbwIDUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Qus-Gs0qmtI2wAA37

amdgpu_amdkfd_gpuvm_destroy_cb() decrements process_info->n_vms under
process_info->lock. It then drops the lock and reads
process_info->n_vms again to decide whether to free process_info.

On multi-GPU systems, two compute VMs sharing one amdkfd_process_info
can be destroyed at the same time (from amdgpu_vm_fini() on separate
render fds, or against the kfd_process_device_init_vm() error path).
Both threads decrement n_vms (2 -> 1 -> 0), drop the lock, and see
n_vms == 0. Both then tear down and free process_info, its eviction
fence, pid, and mutexes (double-free and use-after-free). One thread
can also read process_info->n_vms after the other frees process_info.

Capture (--process_info->n_vms == 0) in a local bool while holding
process_info->lock. Check that local variable after unlocking.

This bug started in amdgpu_amdkfd_gpuvm_destroy_process_vm(). Commit
ede0dd86f45a ("drm/amdgpu: Add kfd2kgd interface to acquire an existing
VM") moved it into amdgpu_amdkfd_gpuvm_destroy_cb().

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: a46a2cd103a8 ("drm/amdgpu: Add GPUVM memory management functions for KFD")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index 694ef0722ae6..ac5e8f026336 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -1619,20 +1619,21 @@ void amdgpu_amdkfd_gpuvm_destroy_cb(struct amdgpu_device *adev,
 				    struct amdgpu_vm *vm)
 {
 	struct amdkfd_process_info *process_info = vm->process_info;
+	bool last_vm;
 
 	if (!process_info)
 		return;
 
 	/* Update process info */
 	mutex_lock(&process_info->lock);
-	process_info->n_vms--;
+	last_vm = (--process_info->n_vms == 0);
 	list_del(&vm->vm_list_node);
 	mutex_unlock(&process_info->lock);
 
 	vm->process_info = NULL;
 
 	/* Release per-process resources when last compute VM is destroyed */
-	if (!process_info->n_vms) {
+	if (last_vm) {
 		WARN_ON(!list_empty(&process_info->kfd_bo_list));
 		WARN_ON(!list_empty(&process_info->userptr_valid_list));
 		WARN_ON(!list_empty(&process_info->userptr_inval_list));
-- 
2.54.0

base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde

