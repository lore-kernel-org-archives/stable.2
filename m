Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533141;
	b=12G/TD8qiT9/Knc8hbSVZJakPXvmVJAdiXlrBXKcEE9EeRdsBiIFQq+xtk9fDLRz8Z61
	 uPesD8gEYcWAQTbE94dHIUyIZk1GiRFxGEwDU8oSpeGY1AZucesrCknsabId4kuwS8gx8
	 WTwTxjeI7IKlIbNMl5nP5t40+mtPOhols1nYuRlyxIDWJXyQeEC98zwHokK+osQVQ1nFD
	 ncdi/qgb09I1nGEWyJNTpnzElk1smaeoNW+4Tc0+cfdLeQKMzjdCATgKu5RJPlF0o452W
	 Ys6HV8+PXWBtOflRJ/e11ewSIh1vL7INHRUQT22/mmJqFtxEfaVxVWWPPclJUdG77pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TsQagf9RdehTswxhu3KnpYAQuxKh2C41HoXlb9GdXTw=;
	b=WUUeIR+IpNtSbZiNBKvnpXJpGCs71DQ8A5zbj7tDqsfgT1JmM0xBiHO6XglHhWtGA6Wr
	 2tQK9c0uSJtCO8wra/WC63sxLM+9tL82/KgyJ5JkkM3xrqu5clFnq8LF6Y4uG27gh2LPe
	 E+GNdYTlMvxwHwVFB8725Tb04zruo3g/hipLRcImQpBiLFrj8WzJ6azDFybHL6CmKySnQ
	 mbiYnaCb8CcSiq0XN0CeNz36DFD65SBayXjCyh0BAdbt8K2kRkfivIp1Ei/Ro4N/4wja2
	 3OLFPo7CqXXtOrpXClxSX3nDCfhGBXiewwG6DL9SeKCc5wqC0+CHfqn6YifpVXEfF8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BsVIn5kV;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45A0606A339
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B45A0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BsVIn5kV
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a2dca7d39so1654621eec.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:45:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533140; x=1798137940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TsQagf9RdehTswxhu3KnpYAQuxKh2C41HoXlb9GdXTw=;
        b=BsVIn5kVTs5wBrRrYyKQLQpc3omnRNGEEkP5MuUVjVtGV6ZWBaWuJa+by0crWKdP/2
         V5vySPYx0bzrwDjyfvUTjYZNQ6FGMuEL9Kw8+jm2PircZv/p8uC4Hv+xQx8LJxc/7wZw
         H6E8DCfp+bu6XqEITRyQbs4+5DGZDeYLEnZm713SrKKhEsPqLEuIaJwJIoSrIraYA6fJ
         L2ft/TUNixj8PZTK6gaupyOUDD0zzYOi/JFEPc3rB3Vw5sx1vAsDLK5qnLULj/OQmK8d
         JBoxEvKMYeBPzQLOivALmca3TemOB9RDdqRbrZRz5ZV7pIAcXvZND6d+n5YtHjBQnXO3
         +3Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533140; x=1798137940;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TsQagf9RdehTswxhu3KnpYAQuxKh2C41HoXlb9GdXTw=;
        b=BIMUAO5n20v7Ov5DKP5fcAL591FK2m/oW0FT7OAHcLBxmcoSnJgP4jmXAXsnle8cEP
         6wmKQNOHPfQ/v02MU3Js3K/nE6mvN28gvTpuvQw51+/QGOIVS1mI2M84u6LwKf4rkaUo
         cUj2QQW6vJf19ofB8KHu2KDJSeUgx85aSPMCISpV766hwCSRnrnDWcJtbkdJEhStr8Lj
         4FetWdk8PjnGhswNqg/561rDtEVTb3XxiP1cX7KvpRkn26Js0SO17SJQwcUbjVbg/buj
         4Ba2/CWKyji12avpmeBQJJRxJfmti1pdpQAmnwWKvPX+uF9pn4hNHDjt1a7Zs6U4Mds9
         ta4w==
X-Forwarded-Encrypted: i=1; AL+hErEN/dHJupJqfnO3cKBqU33bibcjj63hM05gcBeORdCnQ6s67l3cyoN3+nDbxxCM31l5qwIG3dw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGomPsHYGc6DOJoBoVUpk+R+XhgZIOEPuc+7emjDqofbfAZ5EiY
	5xwVrNJ4JHUa6IQ9AgGkdNRTztLJUjzJnUnQak1jPsEzEacE2io8pC82
X-Gm-Gg: AZFdTZcIrLq6lmUF2lzBWhph4hnz7dVekHdbulCGnjmQArt2KLRhZjQIeeUI0tTFZtv
	ODxuI+leQMS8mBRd0AUUp0m8Zhj4O+pJFeD9g75YALzo59mGsO4Dx0M2K/0Lpp1Vwt+n4yHS4TK
	WJuFAbNr8H926EPrLvQGbSoRaLm5y8v04ezoFxBXoOFomIBhGDQRr+Tr7ivW6RG7SpIC6tCbV3t
	kB159XPsqEOhWDMC93OdSgYCfaBft2i0SWB2NYUndCIhw43YBjaBAmIvWzLOyzzQCoApQ6erf1o
	Qg/QlUlkdEWllsmyadpwVB173j2hQBZcIBUDbrs38Z34YBs79n/ul0HVzLO3RLYUFaHORlv7ux9
	qngTdkq8hqNGKyICkQ6P/jX6/sAjqiD29fGQ74OAeCTgaqg9u7Jgx5WAlD0GFMYUThwWHHSi9gl
	4rRx38YMFiBk7JwpE0f17xis00X7nmeVy5rdniDMcjUAxRwok2I0TKN30z//eGoiOEEuUSqfAHM
	zwZB1ficPCjjkyS4UU1LAmvJ8BctAlyz5uavfVPxtAXaLIiHK6e15ynbbBxbf2zuzOnQAInP/HK
	JxCPJq2+RVGqnd/DP7x0+MmXrXJYity4R1JWFmF+ZhBLFKKlVde/g0M3ofIoee8WxETc4NpU2Kb
	Z8Ocv8mgMuWI4NxmG5hi65g0=
X-Received: by 2002:a05:7300:d4c3:b0:389:a992:beeb with SMTP id 5a478bee46e88-38a725c2023mr3409160eec.14.1797533139701;
        Thu, 17 Dec 2026 10:45:39 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm14941618eec.18.2026.12.17.10.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:45:39 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Peter Huewe <peterhuewe@gmx.de>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linux-integrity@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	co+f1852cd9e7afa305@bugs.sh,
	stable@vger.kernel.org
Subject: [PATCH] tpm: ibmvtpm: Initialize waitqueue before enabling CRQ interrupts
Date: Thu, 17 Dec 2026 10:45:06 -0800
Message-ID: <20261217184504.3315792-3-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

tpm_ibmvtpm_probe() registers the CRQ, installs ibmvtpm_interrupt(), and
calls vio_enable_interrupts() before initializing ibmvtpm->wq. A
VTPM_TPM_COMMAND_RES entry arriving in that window (such as a stale
completion after ibmvtpm_reset_crq() re-registers the queue across
kexec) makes ibmvtpm_crq_process() wake the zeroed waitqueue:

  BUG: Kernel NULL pointer dereference on read at 0x00000000
  Oops: Kernel access of bad area, sig: 11 [#1]
  NIP: __wake_up (kernel/sched/wait.c:106 kernel/sched/wait.c:132 kernel/sched/wait.c:153)
  Call Trace:
   ibmvtpm_interrupt (drivers/char/tpm/tpm_ibmvtpm.c:551 drivers/char/tpm/tpm_ibmvtpm.c:579)
   __handle_irq_event_percpu (kernel/irq/handle.c:209)
   handle_irq_event (kernel/irq/handle.c:246 kernel/irq/handle.c:263)
   handle_fasteoi_irq (kernel/irq/chip.c:768)
   generic_handle_irq (include/linux/irqdesc.h:188 kernel/irq/irqdesc.c:687 kernel/irq/irqdesc.c:702)
   __do_irq (arch/powerpc/kernel/irq.c:259)
   do_IRQ (arch/powerpc/kernel/irq.c:269 arch/powerpc/kernel/irq.c:308 arch/powerpc/kernel/irq.c:315 arch/powerpc/kernel/irq.c:313)
   hardware_interrupt_common_virt (arch/powerpc/kernel/exceptions-64s.S:1652)
   ---- interrupt: 500 at plpar_hcall_norets (arch/powerpc/platforms/pseries/hvCall.S:126)
   LR: vio_enable_interrupts (arch/powerpc/platforms/pseries/vio.c:1712)
   tpm_ibmvtpm_probe (drivers/char/tpm/tpm_ibmvtpm.c:655)
   vio_bus_probe (arch/powerpc/platforms/pseries/vio.c:1240)
   really_probe (drivers/base/dd.c:707)
   __driver_probe_device (drivers/base/dd.c:869)
   device_driver_attach (drivers/base/dd.c:1211)
   bind_store (drivers/base/bus.c:267)
   drv_attr_store (drivers/base/bus.c:125)
   sysfs_kf_write (fs/sysfs/file.c:145)
   kernfs_fop_write_iter (fs/kernfs/file.c:351)
   vfs_write (fs/read_write.c:575 fs/read_write.c:667)
   ksys_write (fs/read_write.c:719)
   system_call_exception (arch/powerpc/kernel/syscall.c:42)
   system_call_common (arch/powerpc/kernel/interrupt_64.S:289)
  Kernel panic - not syncing: Aiee, killing interrupt handler!

Initialize ibmvtpm->wq and crq_q->index alongside crq_q->wq before
registering the CRQ, which also avoids resetting crq_q->index after an
early interrupt advances it.

This change was developed with assistance from an LLM.

Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to support IBM vTPM")
Fixes: b56665027008 ("drivers/char/tpm: remove tasklet and cleanup")
Reported-by: <co+f1852cd9e7afa305@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Cc: stable@vger.kernel.org
---
 drivers/char/tpm/tpm_ibmvtpm.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/char/tpm/tpm_ibmvtpm.c b/drivers/char/tpm/tpm_ibmvtpm.c
index 51c7e2add3d2..08efc48a5a5c 100644
--- a/drivers/char/tpm/tpm_ibmvtpm.c
+++ b/drivers/char/tpm/tpm_ibmvtpm.c
@@ -625,7 +625,9 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 	}
 
 	crq_q->num_entry = CRQ_RES_BUF_SIZE / sizeof(*crq_q->crq_addr);
+	crq_q->index = 0;
 	init_waitqueue_head(&crq_q->wq);
+	init_waitqueue_head(&ibmvtpm->wq);
 	ibmvtpm->crq_dma_handle = dma_map_single(dev, crq_q->crq_addr,
 						 CRQ_RES_BUF_SIZE,
 						 DMA_BIDIRECTIONAL);
@@ -658,10 +660,6 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 		goto init_irq_cleanup;
 	}
 
-	init_waitqueue_head(&ibmvtpm->wq);
-
-	crq_q->index = 0;
-
 	dev_set_drvdata(&chip->dev, ibmvtpm);
 
 	spin_lock_init(&ibmvtpm->rtce_lock);

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

