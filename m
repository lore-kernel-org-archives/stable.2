Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574977;
	b=x5EvEcCiGfDVoBEhEzQC8QaUstYk14C6BId1DTFlvy+eqz95nP0bxT6DAm3rDbRZVP2l
	 EziJKap4TKdh7qr0dhrsJ4IsNZRm2PSgYLp8z1syTzyaPGKei1zlX9jGjFoBi/yDalYiW
	 lYzIMot8g2u5onjlCb36LOjhff6tuu7WELTNwJ2W4hTWSVepn2SOGUB1g6LPccWazlerR
	 iNoVoj4ynnm30EzpzaW+gR3sXTpm6xK8abjiJhz4kmMQWu6KIXwrYHt2yDFii7ncn2bME
	 CAevMmhOivGEc20+LGKz1NJ5S1Zps1S/B8zjRlRGLPhbCI74cNDpMMRWITQ8gXQj2yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574977;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fkmlLKGeMD0W8Q1gWzQCZhajwNVSwePH+OgK3NP+Sbk=;
	b=uc/l55+tatXFaXI6/LXKY39QdCRmAn/ZBkfczZCWdIzxLRxgn3skEE2QAg5PDH0sOqf+
	 KBqgBT7NuMkkR+3cQ93cimjVjx0CqTXQCdhKMRjGPI0faX+VV1rvp7FLKJcRIi/yCSAun
	 C4zuMxLqBl6XwjYEjeyLwbMjLc3b9lY9KOTMEj4KQ2mjnLUoRy0WEwyQZykJkux5z0BYp
	 +oLUO0ub92tDZachQBU2soTcMmpcJRN8UbhsheJsp1XRv2/1U9oMzQIddj2vQ7f62OH+p
	 IVOh5PkA7c+Q97lRtC7v7bloMaqkc+j6rpssUpr3kxS0XiXxGh3LOTDc/UdBRZdE54Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F5gV4PYx;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60E4606A33C;
	Fri, 18 Dec 2026 06:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D60E4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F5gV4PYx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797574978; x=1829110978;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=fkmlLKGeMD0W8Q1gWzQCZhajwNVSwePH+OgK3NP+Sbk=;
  b=F5gV4PYxQPh64XS1TqWZ3WU7FYacXIsCRCPFUHXu7QEm/aTNIHHj8rmr
   NvI1F7zKhMuKfJedwK5SM00NLxlex28ziHZJ5/fjuWkRBb/iu7t14rTTx
   ggTiQmWKzTX9AG6R8YmWVwW9ljBNlZNs4EMAu3gcyCcU0wJYWQMrkvXAI
   3XaEoqSDJYnRbJBgrQB2DLDZ1PZfG4kSqf6crRIZq0Lygs5nUlotJRY7l
   2/APaZnbBVEc9ax+rQQpja0OX9PUAoLbG16QaONP8c3sQuuTJs4Lpk7iG
   afpDbf1fQhcrQC6vSjJE+QETXXQC8Ciu2D1oPqxfwJ80RJHTE9GxaZNQ8
   g==;
X-CSE-ConnectionGUID: iTM9m39tSbaSAPbUpAXvYw==
X-CSE-MsgGUID: 6WguM3BMQ1CwBf9cqK5l4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6629307"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6629307"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:22:57 -0800
X-CSE-ConnectionGUID: qDPL25v8RESkSjOoDGw6Aw==
X-CSE-MsgGUID: bi7oUfWdQ0icLhVydqrsYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18066577"
Received: from emr-371.sh.intel.com ([10.112.106.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:22:52 -0800
From: Baoli Zhang <baoli.zhang@linux.intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	matthew.brost@intel.com,
	thomas.hellstrom@linux.intel.com,
	matthew.auld@intel.com,
	rodrigo.vivi@intel.com,
	himal.prasad.ghimiray@intel.com,
	honghuan@amd.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	baoli.zhang@linux.intel.com,
	stable@vger.kernel.org
Subject: [PATCH v2 1/5] drm/xe: Reject binding a VM-private BO into another VM
Date: Fri, 18 Dec 2026 14:22:39 +0800
Message-ID: <20261218062243.106482-2-baoli.zhang@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218062243.106482-1-baoli.zhang@linux.intel.com>
References: <20261218062243.106482-1-baoli.zhang@linux.intel.com>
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

Syzkaller hit a series of warnings when closing a DRM file:

  WARNING: drivers/gpu/drm/xe/xe_bo.h:210 at xe_vma_destroy+0x727/0xd10 drivers/gpu/drm/xe/xe_vm.c:1271 [xe], CPU#4: syz.0.9641/58278
  ...
   xe_vm_close_and_put+0x821/0x1640 drivers/gpu/drm/xe/xe_vm.c:1967 [xe]
   xe_file_close+0x249/0x350 [xe]
  ...
  WARNING: drivers/gpu/drm/drm_gpuvm.c:2143 at drm_gpuva_unlink+0x29b/0x390 drivers/gpu/drm/drm_gpuvm.c:2143 [drm_gpuvm], CPU#4: syz.0.9641/58278
  WARNING: drivers/gpu/drm/drm_gpuvm.c:1661 at drm_gpuvm_bo_destroy+0x241/0x4d0 drivers/gpu/drm/drm_gpuvm.c:1661 [drm_gpuvm], CPU#4: syz.0.9641/58278

A BO created with a vm_id shares the dma-resv of that VM, and the uAPI
says such a BO must only ever be bound to that VM. But xe_vm_bind_ioctl()
does not check this, so the BO can be bound into any other VM of the
same file. The driver treats a BO with bo->vm set as private to the VM
it is mapped in, and assumes the VM lock also covers the BO. For
example, xe_vm_close_and_put() destroys such VMAs holding only the lock
of the VM being closed. It then unlinks the VMA from the BO and updates
the BO's VMA counts without holding the BO's dma-resv, which belongs to
the other VM. Those updates can race with operations on the BO done
under its own dma-resv, such as binds in the BO's VM or eviction.

Fix this by rejecting the bind with -EINVAL when the BO is private to
another VM.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Cc: stable@vger.kernel.org
Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
---
 drivers/gpu/drm/xe/xe_vm.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index c774804ca5567..d23874a403e7c 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -4180,6 +4180,12 @@ int xe_vm_bind_ioctl(struct drm_device *dev, void *data, struct drm_file *file)
 		}
 		bos[i] = gem_to_xe_bo(gem_obj);
 
+		/* A BO created with a vm_id shares that VM's dma-resv */
+		if (XE_IOCTL_DBG(xe, bos[i]->vm && bos[i]->vm != vm)) {
+			err = -EINVAL;
+			goto put_obj;
+		}
+
 		err = xe_vm_bind_ioctl_validate_bo(xe, bos[i], addr, range,
 						   obj_offset, pat_index, op,
 						   bind_flags);
-- 
2.43.0

