Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995549;
	b=VE9gM0TnuP6RiMPrRicYdZoCtXn4ZsMdPxf8a1uHkHjoWYPtroCfReQviMaKStxcunaO
	 NH/PWpWhiGeZTMbnYVKPgFS0ZqXO6886r984/FqtytXaHYiJ5PT049EBRgnVgypuR6O08
	 ieXn4fhJHjojqaEy6EIfXQnQ9R2/DSRPK5/LaiveHo5hph8xtmMPQ3Hr6c8jKaQ919OIe
	 JTBcTLW1Eq/sPvCZYZKyDlMSGK0CtTqKIA7vF4eZFZuFdPRtwU/OwqZLGiXe9TS0TRIau
	 Ble+3OPYqHllXEfGfoC1S8GwKFnTAqkGJ0gdeVExFFTx9ASGumFsKjR86eup7g3UX4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995549;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=VRXqMdnG98Banu0ifDGjr0DShf8OpFP0dUZNFfVPSoA=;
	b=40ucB893E2GPHLC0R1hvWicrA/CMaH+7BauSwMcV0jXQO40Y1lzwSprcaO6KFlw1+kRO
	 cGCaQQ+pWQDlJ74+caewN5k3tU7eO5Q6KUN8OMkQKPADhVJf9Gowvx0Aci/8iDu3BuP2m
	 gTq0eb/Tl6EFgGKScnJT5QheKcdcVubwlDvtgUPixQnjzDtLq91xDKnjhBJKvk9OoKwNy
	 Ri10YQtBVCZqavUSONGQTZiuOEI9HPqQg9R9rOm7gSlulu4kwSjvDK0wC5lbg2swhctfo
	 ohI3hKTkG2UBavbtPTc33FzTynFmJNXqCjuThSe/Ac2QXmZhdSCpcZ77jtWW7ZcXvpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=D3fpvZRh;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F775606A31A;
	Fri, 11 Dec 2026 13:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F775606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=D3fpvZRh
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709cf7a3f;
	Fri, 11 Dec 2026 21:25:35 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	dmaengine@vger.kernel.org
Cc: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: idxd: initialize perfmon before setting up interrupts
Date: Fri, 11 Dec 2026 21:25:33 +0800
Message-ID: <20261211132534.1369608-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26547d3f303a1kunm335a7577ded66
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQ05LVkxISUhMH0weTUwfQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=D3fpvZRhXYl1+b4vUfNvF4sQulVKi+GzDHATCajiTFdPBEY18WhI57FXzkotSxlkYO9mN53uv21ZyG/K/0XDgxqMNhFtdyP1ooK9F9qf1kPQROroTpatJH03L/cKeWxcl6gsEt4liJimUGPIoFOq5N21RiWPG1rSSnaOaAcsFHA=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=VRXqMdnG98Banu0ifDGjr0DShf8OpFP0dUZNFfVPSoA=;
	h=date:mime-version:subject:message-id:from;

idxd_probe() calls idxd_setup_interrupts() before perfmon_pmu_init().
The former registers the MSI-X handler with request_threaded_irq(),
which enables the interrupt immediately. idxd_misc_thread() calls
perfmon_counter_overflow() when a performance-monitor overflow
interrupt is reported, and that function dereferences idxd->idxd_pmu,
which is only assigned by perfmon_pmu_init(). A pending perfmon
overflow that survives a device reset, or any overflow reported
during probe, crashes the kernel with a NULL pointer dereference in
perfmon_counter_overflow().

Initialize the perfmon PMU before the interrupts are set up, and tear
it down on the error path after that point.

The crash seen when the interrupt arrives during the window:

 BUG: KASAN: null-ptr-deref in perfmon_counter_overflow+0xb1/0x240 [idxd]
 Read of size 4 at addr 0000000000000410 by task irq/24-idxd-mis/329
 Call Trace:
  <TASK>
  perfmon_counter_overflow+0xb1/0x240 [idxd]
  idxd_misc_thread+0x525/0xac0 [idxd]
  irq_thread_fn+0x45/0xb0
  irq_thread+0x275/0x470
  kthread+0x1dc/0x220
  ret_from_fork+0x3ca/0x530
  </TASK>

Fixes: 0bde4444ec44 ("dmaengine: idxd: Enable IDXD performance monitor support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/dma/idxd/init.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

Tested on a v7.3 kernel (x86_64, KASAN + LOCKDEP) with the unmodified
driver bound to a QEMU virtio-serial-pci device through a dynamically
added PCI ID and a stubbed register BAR. Injecting a perfmon overflow
interrupt right after request_threaded_irq() dereferences the NULL
idxd->idxd_pmu in perfmon_counter_overflow() (3/3 runs); with this
change applied the same injection produces no warning. Both the
unmodified and the patched module build with W=1 without new warnings;
checkpatch --strict is clean.

diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
index 4b827a329756..ed7727de97f3 100644
--- a/drivers/dma/idxd/init.c
+++ b/drivers/dma/idxd/init.c
@@ -730,20 +730,21 @@ static int idxd_probe(struct idxd_device *idxd)
 			goto err_config;
 	}
 
+	rc = perfmon_pmu_init(idxd);
+	if (rc < 0)
+		dev_warn(dev, "Failed to initialize perfmon. No PMU support: %d\n", rc);
+
 	rc = idxd_setup_interrupts(idxd);
 	if (rc)
 		goto err_config;
 
 	idxd->major = idxd_cdev_get_major(idxd);
 
-	rc = perfmon_pmu_init(idxd);
-	if (rc < 0)
-		dev_warn(dev, "Failed to initialize perfmon. No PMU support: %d\n", rc);
-
 	dev_dbg(dev, "IDXD device %d probed successfully\n", idxd->id);
 	return 0;
 
  err_config:
+	perfmon_pmu_remove(idxd);
 	idxd_cleanup_internals(idxd);
  err:
 	if (device_pasid_enabled(idxd))
