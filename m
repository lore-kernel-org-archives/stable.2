Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.19.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964742;
	b=0ZeV15WLCXpgjY1ExKOvZQNgMSa/Ve6rVGN/tqbbjySWEPLCH7nVC5Z1YlD4n/Wn2yzo
	 wFoZGR0s2cG+uVn2LipezJekYCPpcg6alInH/Br7Sm/SOKxf6eP5fBad+hbkjkRtwrlgB
	 RVRbtokBIsUyXJxA2ymy8jDwFsY58JXX4FxTAzYYDNVYFac+0gmz6EIeX+2zHA+YFdYuu
	 mT1QO6IGxdkHuUWUfn2W+Y99tG9H/YQqIudT7gFIRXDI31WUdK0NNwgiR7lvoV2mM47wM
	 4cPGQ6lGkLu6rN1v61uP42v4PJsAINPlCWacPNc7KpPHnCVVxTlw7W3YY9wXEbxmtYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964742;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=QUQTFYZnc9o0PKVmcytr1F4R6zrTSlTj2dMJhFRgXqw=;
	b=tCGXhW25Js++EWbPB6DsDpknGttTUPEXPkE6OVih7YhpMUkbr7Jfp/eU+hq8sAgIyAgX
	 Gqv9CirC8oIjbhdWlUsovjA8PDQ9Xj3Ss0hvrEMlBDyhAdeQf/dLQMr32/dPEmZ5JvDEk
	 r9bfIww4FNaSq+x3X0/pJCFARepzlGv8QKdfeyoVMbhoAEMtzFAWxMt/SiXn2SiHlgspV
	 vmKfGE2tlo7GYoxKek5hLlNaiTFwysuPqxCb1umxLWtYxWGi4LWTI6/CyHo2TT8vzmJbw
	 59NasHt+aUwQjOv4X0hpAWfw/zJq+C1pkB3Gx1cs83zXKorfyjj6BIy332xzyEntLSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=smail.nju.edu.cn;
	spf=pass smtp.mailfrom=smail.nju.edu.cn;
	dkim=pass header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=IItt14nl;
	arc=none smtp.remote-ip=54.207.19.206
Received: from smtpbgbr1.qq.com (smtpbgbr1.qq.com [54.207.19.206])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 787B6606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 04:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 787B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=IItt14nl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=smail.nju.edu.cn;
	s=iohv2404; t=1796964733;
	bh=QUQTFYZnc9o0PKVmcytr1F4R6zrTSlTj2dMJhFRgXqw=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=IItt14nl9Tq0s5Kb2uCoboDVbGRowTUFUVTnBcpE4zWg5weN+vWuQQMtcggB2e4xk
	 mY8Ezb50YFbhAeJmPDW3aGd54vwB1tsrofxSVkq1njXL9ZOhKgIdOwr/5Z+x8x/1F1
	 gohQM/MSRPfv3zXrgFcMOLvERV8SY4a36eZK9zsc=
X-QQ-mid: esmtpsz18t1796964729t8fd577d5
X-QQ-Originating-IP: fTqulPf5pxTcQqLYZJDUC/y3x/9SC5QCLb/s2KgG+4I=
Received: from hepeiyang-vm.wu.lxd ( [114.212.83.113])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 12:52:07 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 11983653415504330521
EX-QQ-RecipientCnt: 12
From: Peiyang He <peiyang_he@smail.nju.edu.cn>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	stable@vger.kernel.org,
	Simona Vetter <simona@ffwll.ch>,
	nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Peiyang He <peiyang_he@smail.nju.edu.cn>
Subject: [PATCH] drm/nouveau/uvmm: reject OP_MAP_SPARSE overlapping same-job OP_UNMAP
Date: Fri, 11 Dec 2026 12:51:37 +0800
Message-ID: <9AFF213AF8BB1CEC+20261211045137.2865420-1-peiyang_he@smail.nju.edu.cn>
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
Feedback-ID: esmtpsz:smail.nju.edu.cn:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: NYaClDVrQHFLY8mqBAA4FYAUo9KoB7AACJMPRBCOzeWfk15E9sKed194
	XFxP+R4nnc2ybw8ovwwi+qQoGyYE17SwER9IccnD7TdTC/Gy7JFzxJ2w58KC98tPxi+Vu0o
	PFr26u1Hf4ikRxvo0J+rgEJFjV9oL1BWvjcZ1q2gCiRs6wbQVVXWA/M5GPHM+AwgwsPDw8i
	Vz7peB0ZqCn0ndqUpc8kA7Nr/BxC1hFRgGv4RPhKfnzTaYvqwDge6otRVZlWthvBwCF3DQi
	n4cyXEb1edPPuFHACJ49JaWDUgqFR2389sO7o6Je1VzUj6pJLBE2vw4obfY/mAK5ybCi5lu
	1w3ZcNcRVDMoq/l1hE1vNM3ftuRAPlK4FIu+YRhOIzHedSQrkpnW2wlavAcc65h93EmRJoY
	Pe2pIay2APCwbMqYrIoLKD1MoMTW338pKD3gNcHAoa9sWeXeUQFIDCqP88KmqxuTO/PdOSj
	/EDL3jlTVA4f83blkIC3A3NVM9JkbR7OxmacnYibExlAfbx3WFnssqYBcJtNxAPkETAcQ3N
	jqH61uwBNPvhANnnt9ogDj+7b4P90BW4NQm0ITaTt0X63Jp2TqE0lOb2RIi4fE5FcW5MHPQ
	kbiter2BwOOxewogExst8zhQKCeA8N1LQt9mnY06ezwHd4SE+5t8tEsxxFNFzSV0zYaCG5X
	p0Tz9jKARqsCWtqnyWfCtBlMF0VKLqEgAD+i31UqvENxM/Or85L71p3K7JXQfTCbGg4mVO6
	cRF5Tmw7QTuKi8YL1jCU2MVFH754PbY7IXYO5kBlVVPcg6cav9Ijd2nq0NBEOaT3SEQ3r2u
	701jP+kOEHcFRSkVreXYscaEm/9Nxddx8nvmEMzHcldsKb8Iu82eOQCiLiJNmRdZq2lqJDY
	CaZc9xypXCToiHi4QFXSlNl/VYGNpKBHETbNs8IuphZFjnZkbgXpJR7HGLCFbxzlUIAJdYu
	Aq+AbII3ea3lWFp7CNxZrb0RCNYgX0wbFFpA3WsVgPTV6LNzbtPFsN8ImnlE4csA7Nqz0Ka
	XUe6j3GERWIO0Ud1+Q
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0

In nouveau_uvmm_bind_job_submit(), OP_UNMAP removes the target GPUVA
from drm_gpuvm immediately, while deferring the raw hardware unmap
nvif_vmm_raw_unmap() to run() and page table teardown
nvif_vmm_raw_put() to cleanup(). In contrast, OP_MAP_SPARSE
synchronously marks the range sparse via nouveau_uvmm_vmm_sparse_ref()
during submit().

When a single VM_BIND job contains an OP_UNMAP followed by an
overlapping OP_MAP_SPARSE, drm_gpuvm_interval_empty() already sees an
empty range, allowing OP_MAP_SPARSE to overwrite a covering PDE with
NVKM_VMM_PDE_SPARSE (ERR_PTR(-EBUSY)). When run() subsequently executes
the deferred OP_UNMAP, nvkm_vmm_iter() dereferences that sentinel PDE
as a struct nvkm_vmm_pt and causes a general protection fault.

Across separate jobs, bind_validate_map_sparse() already prevents this
by waiting for any in-flight job with an overlapping OP_UNMAP to
complete. However, it does not check preceding ops in the *current* job,
which is not yet on sched->job.list.head and cannot wait on itself.

Check preceding ops in the same job inside bind_validate_map_sparse()
and return -EINVAL if an OP_MAP_SPARSE overlaps an earlier OP_UNMAP.
This mirrors both the VA-range overlap check already used for cross-job
OP_UNMAP in bind_validate_map_sparse() and the existing handling of
dirty sparse regions, which waits across jobs in
bind_validate_map_common() and returns -EINVAL within the same job in
nouveau_uvmm_bind_job_submit().

Fixes: b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI")
Cc: stable@vger.kernel.org
Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>
---
Found during fuzzing with a tool built on top of Syzkaller.
We mannually wrote PoC and tested the bug is still present
in the latest nouveau code and confirmed the fix is valid.

Oops: general protection fault, probably for non-canonical address 0xdffffc0000000002: 0000 [#1] SMP KASAN NOPTI
KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
CPU: 0 UID: 0 PID: 9526 Comm: kworker/0:4 Not tainted 7.1.0 #47 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Workqueue: nouveau_sched_wq_9865 drm_sched_run_job_work
RIP: 0010:nvkm_vmm_iter+0x7b5/0x21b0 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c:572
Code: df e8 3f 1e 38 fc 4c 89 3b eb 0c e8 f5 7a c9 fb eb 0d e8 ee 7a c9 fb 4c 8b b4 24 98 00 00 00 49 8d 5e 20 49 89 df 49 c1 ef 03 <43> 80 3c 2f 00 74 08 48 89 df e8 1c 1d 38 fc 48 8b 84 24 e0 00 00
RSP: 0018:ffffc9000a82f1e0 EFLAGS: 00010202
RAX: ffffffff85f8562b RBX: 0000000000000010 RCX: ffff888123d30000
RDX: 0000000000000000 RSI: 0000000000000001 RDI: 0000000000000006
RBP: ffffc9000a82f428 R08: 0000000000000000 R09: 0000000000000000
R10: dffffc0000000000 R11: fffffbfff1f7cc7f R12: ffffc9000a82f324
R13: dffffc0000000000 R14: fffffffffffffff0 R15: 0000000000000002
FS:  0000000000000000(0000) GS:ffff88826273e000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f3b78a20d58 CR3: 000000011ccb4000 CR4: 0000000000752ef0
PKRU: 55555554
Call Trace:
 <TASK>
 nvkm_vmm_ptes_unmap drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c:710 [inline]
 nvkm_vmm_raw_unmap+0x12b/0x150 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c:1878
 nvkm_uvmm_mthd_raw_unmap drivers/gpu/drm/nouveau/nvkm/subdev/mmu/uvmm.c:444 [inline]
 nvkm_uvmm_mthd_raw drivers/gpu/drm/nouveau/nvkm/subdev/mmu/uvmm.c:483 [inline]
 nvkm_uvmm_mthd+0x2fb9/0x43e0 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/uvmm.c:503
 nvkm_ioctl_path drivers/gpu/drm/nouveau/nvkm/core/ioctl.c:278 [inline]
 nvkm_ioctl+0x341/0x810 drivers/gpu/drm/nouveau/nvkm/core/ioctl.c:300
 nvif_object_ioctl drivers/gpu/drm/nouveau/nvif/object.c:46 [inline]
 nvif_object_mthd+0x2fb/0x420 drivers/gpu/drm/nouveau/nvif/object.c:127
 nvif_vmm_raw_unmap+0xf4/0x130 drivers/gpu/drm/nouveau/nvif/vmm.c:172
 nouveau_uvmm_sm+0x6a6/0x830 drivers/gpu/drm/nouveau/nouveau_uvmm.c:-1
 nouveau_uvmm_bind_job_run+0xbf/0x130 drivers/gpu/drm/nouveau/nouveau_uvmm.c:-1
 nouveau_job_run drivers/gpu/drm/nouveau/nouveau_sched.c:350 [inline]
 nouveau_sched_run_job+0x67/0xc0 drivers/gpu/drm/nouveau/nouveau_sched.c:364
 drm_sched_run_job_work+0x905/0xd00 drivers/gpu/drm/scheduler/sched_main.c:1268
 process_one_work kernel/workqueue.c:3314 [inline]
 process_scheduled_works+0xa83/0x14c0 kernel/workqueue.c:3397
 worker_thread+0x932/0xe20 kernel/workqueue.c:3478
 kthread+0x38d/0x480 kernel/kthread.c:436
 ret_from_fork+0x4f9/0xb50 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>

 drivers/gpu/drm/nouveau/nouveau_uvmm.c | 32 ++++++++++++++++++++++----
 1 file changed, 28 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_uvmm.c b/drivers/gpu/drm/nouveau/nouveau_uvmm.c
index 2026fe6b48c6..760a73bb2ee3 100644
--- a/drivers/gpu/drm/nouveau/nouveau_uvmm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_uvmm.c
@@ -1081,13 +1081,33 @@ bind_validate_op(struct nouveau_job *job,
 	return nouveau_uvmm_validate_range(uvmm, op->va.addr, op->va.range);
 }
 
-static void
-bind_validate_map_sparse(struct nouveau_job *job, u64 addr, u64 range)
+static int
+bind_validate_map_sparse(struct nouveau_job *job, struct bind_job_op *cur_op)
 {
+	struct nouveau_uvmm_bind_job *cur_job = to_uvmm_bind_job(job);
 	struct nouveau_sched *sched = job->sched;
 	struct nouveau_job *__job;
 	struct bind_job_op *op;
-	u64 end = addr + range;
+	u64 addr = cur_op->va.addr;
+	u64 end = addr + cur_op->va.range;
+
+	/* Reject creating a sparse region overlapping a preceding OP_UNMAP in
+	 * the same job: OP_UNMAP defers raw page table teardown to run() and
+	 * cleanup(), while OP_MAP_SPARSE synchronously marks PDEs/PTEs sparse
+	 * during submit().
+	 */
+	list_for_each_op(op, &cur_job->ops) {
+		if (op == cur_op)
+			break;
+
+		if (op->op == OP_UNMAP) {
+			u64 op_addr = op->va.addr;
+			u64 op_end = op_addr + op->va.range;
+
+			if (!(end <= op_addr || addr >= op_end))
+				return -EINVAL;
+		}
+	}
 
 again:
 	spin_lock(&sched->job.list.lock);
@@ -1110,6 +1130,8 @@ bind_validate_map_sparse(struct nouveau_job *job, u64 addr, u64 range)
 		}
 	}
 	spin_unlock(&sched->job.list.lock);
+
+	return 0;
 }
 
 static int
@@ -1171,7 +1193,9 @@ bind_validate_region(struct nouveau_job *job)
 		switch (op->op) {
 		case OP_MAP_SPARSE:
 			sparse = true;
-			bind_validate_map_sparse(job, op_addr, op_range);
+			ret = bind_validate_map_sparse(job, op);
+			if (ret)
+				return ret;
 			fallthrough;
 		case OP_MAP:
 			ret = bind_validate_map_common(job, op_addr, op_range,
-- 
2.43.0


