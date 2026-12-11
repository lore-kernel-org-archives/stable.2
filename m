Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017216;
	b=4RuX4qhkGwQ8pLdiMCkxKDFdqosKO1u5beIfN4fXmB/2WKgUnMsm/YCmdkXebtm+EoCl
	 nJpIu6UEeQpySN1ZVZvwMTVCdh8j9678RvodNBQR0GsFL2XMhsYb3JahdTKVZoWWs8xs1
	 W543bTl0gtOluO/pNhnnAOKaz2lWi2jYhyGTKl+xxRJPRBEn20ATbo1VBnG7YKpzdt0rH
	 MoWuD3VAucZW5PPthrfnnuXR1xwfqxI3GqSgUNmTRH06hNj7mc7Xt78D27CrWwKNxEoru
	 O6/JvOfrODSHU/SFYoy2D1SYPaV3vtyq2zsILgwnyApLdkuai8oMYYEqiAYFTAi6yNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017216;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=7QplKlJCKmYeqOx6/HlrAj2N1k0J5YqIKoRIMMRyY7k=;
	b=uhSpWq7SGOTbGuXmmbi6IXw5JhZzFaooe7fYQDgN8geRczc5+NMZxQ/bMLCyDmStMsme
	 zsxr7hup1/YBmNvR40MNF+nW4szZXnBwsj/KAXX3VdaRIJwV2mJkzVRAoxUJo7JkbbC0F
	 lT8sNHQ3wFc+bgDLX61t5ykD932RDnAJwK1Te2mSR7O/gtoGpG6ltIYpj3gR8wTEkurSs
	 Yre5lirC8aBh/l0ZbWna12WlRhGuMBEjm9uP3WE8EwwABIqCQlgz4jPZnOEuFNsGsE5ov
	 d+uYHCGJXl+Q8gYdrcrBDdiqndcqpzvedd/EkKQ170phCfMB9ZrlTVoFLq3cHQBKTrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=MPM2y6zq;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9699606A68A;
	Fri, 11 Dec 2026 19:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9699606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=MPM2y6zq
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a2d5078;
	Sat, 12 Dec 2026 03:26:51 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Dmitry Osipenko <digetx@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: tegra-vde: init completion before requesting IRQ
Date: Sat, 12 Dec 2026 03:26:47 +0800
Message-ID: <20261211192648.2249975-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26692925403a1kunm015b41f9ecae1
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQkNLVkhIS0JDHhkdS0wZGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=MPM2y6zqY8POT+iBLdO+h0slRQPPdWF2dfT3jUcSgqtSHjw0jLz8oOci4XD7xsVpmgtHl0DD2qEdZBTysOzXP+LyfYm2TqRD8kVNwPqy2YA2gOc8BdJZ1pEZYjfKVghapyqEN3SvJCep3p/ip+cwRdwypHM7h06keRyGB7cVCsg=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=7QplKlJCKmYeqOx6/HlrAj2N1k0J5YqIKoRIMMRyY7k=;
	h=date:mime-version:subject:message-id:from;

tegra_vde_probe() calls devm_request_irq() for the sync-token interrupt
at drivers/media/platform/nvidia/tegra-vde/vde.c:307 and only calls
init_completion(&vde->decode_completion) at :337, with the OPP table and
the IRAM pool allocation in between.  vde comes from devm_kzalloc_obj(),
so until :337 decode_completion is all zero: done is 0, and wait.lock
and wait.task_list are uninitialized.

devm_request_irq() passes flags 0, so __setup_irq() auto-enables the
line before returning, and tegra_vde_isr() can run on another CPU in
that window.  The handler's only guard is completion_done(); it returns
false while done is 0, so the handler proceeds to complete(), which
takes the zeroed wait.lock and calls swake_up_locked().  On a zeroed
swait_queue_head list_empty() is false and list_first_entry() yields
NULL - offsetof(struct swait_queue, task_list), so the handler reads and
dereferences a near-NULL address.  The offset is 8 on the x86_64 test
guest and 4 on the 32-bit Tegra SoCs:

 INFO: trying to register non-static key.
 BUG: KASAN: out-of-bounds in complete+0x5f/0xe0
 Read of size 8 at addr fffffffffffffff8 by task kworker/1:0/27
 Call Trace:
  <TASK>
  complete+0x5f/0xe0
  tegra_vde_isr+0x77/0x90 [tegra_vde]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_simple_irq+0xdf/0x100
  </TASK>

Move init_completion() to just before the interrupt is requested.  It
only touches vde, which is already allocated, and the statements in
between do not touch decode_completion, so the completion is fully
initialized whenever the handler can run.  It acquires no resource, so
no failure path needs to undo it.

Fixes: cd6c56feb591 ("media: staging: media: Introduce NVIDIA Tegra video decoder driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/media/platform/nvidia/tegra-vde/vde.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

Tested in a QEMU guest on a 7.4-rc6 kernel with KASAN and lockdep, with
the tegra-vde module built out of tree from the unmodified 7.4-rc6
sources.  A kprobe test module held probe() for 1.5 s right after
request_threaded_irq(), and a second module raised the sync-token
interrupt from another CPU inside that window.  With the unmodified
module the run reported the trace above in 3/3 runs; with this patch
applied the same test produced no report in 1/1 run.  The natural width
of the OPP/IRAM interval was not measured.  The module builds at W=1
with no new warnings, and checkpatch --strict reports nothing except
the missing signature.  The order and the surrounding code are the same
on master b3b75d4f18c4, where this patch applies.

A reproducer is available privately on request.

diff --git a/drivers/media/platform/nvidia/tegra-vde/vde.c b/drivers/media/platform/nvidia/tegra-vde/vde.c
index 878a5b37846c..aa20d8aac526 100644
--- a/drivers/media/platform/nvidia/tegra-vde/vde.c
+++ b/drivers/media/platform/nvidia/tegra-vde/vde.c
@@ -300,6 +300,8 @@ static int tegra_vde_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(vde->pmc),
 				     "failed to get PMC\n");
 
+	init_completion(&vde->decode_completion);
+
 	irq = platform_get_irq_byname(pdev, "sync-token");
 	if (irq < 0)
 		return irq;
@@ -334,7 +336,6 @@ static int tegra_vde_probe(struct platform_device *pdev)
 	INIT_LIST_HEAD(&vde->map_list);
 	mutex_init(&vde->map_lock);
 	mutex_init(&vde->lock);
-	init_completion(&vde->decode_completion);
 
 	err = tegra_vde_iommu_init(vde);
 	if (err) {
-- 
2.43.0

