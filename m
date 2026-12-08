Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701503;
	b=qjl/WHpznMeiL7ppDjFVudK3PMOxzlPDV2inJ/2DFkQUpPPUerKMKls8oOzct1HzFwD8
	 AOqRsoAndPjLZY68Q0Vvtztv48fQf016WJHl6U/uWhYvRr5qsZDN2nNHwT3VP7x51lZ5C
	 qJ2NeMSXsVlZdOmGCvaZYG6uRgKnqkEZV5wMt2cpLzzpW325aHY8GL5H1sQT1pKQO5VDf
	 UCYZYp30xTr7MSBnjMUOEOdJvGk5Oic+2TzbgwhicvCDWgTudltKu4hUN5j6i4kNqoqC+
	 ZW0RfZGBaEU7M8HwVW9QuYB3p5UW34miqP0y4WET276xkPh7fzTiI/eu8wczU76txXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=s2I1Nt5O+2lcrG7WZSQRgVK7UE+zXpf+tAUzOrGajQk=;
	b=W8RPOMb0IKoVVFN2OFyzNOUxS8ax24c/BPj1bMf3hXSSUSW2y/XxdTw68dl6zz+5E7rp
	 m58ZMAyHz2gajCWlRe2g3p3r1naTCL/1n+6z0YyAzVuHrf5xL4o4UGhPI++tGq60wejdB
	 Bq65KFYkJeHYzoYUxsNmogc5hlaFU40fT0DGJhN7av6NbuZ6ALACDuRo+cyRTughx/S75
	 zTllA18A2JdbLANwVsQx0QXtJzWDHm0Q9wYuMUI7ASfSwvfJhWbDdqL+xa/y4dzOlA3dl
	 nw/QcNXoOQECi+dqFc4LhJ1RSKEaQR8cn3l66dwx9EkCSbeiyIS78YsBqhGjCjT3iTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EZ8F0p9q;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 263FE606A335
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 03:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 263FE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EZ8F0p9q
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f040056fd0so3268325ad.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 19:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796701502; x=1797306302; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s2I1Nt5O+2lcrG7WZSQRgVK7UE+zXpf+tAUzOrGajQk=;
        b=EZ8F0p9qsVOSQ8rYH5cZeOfEhbpMvz7dNjL9+ilQZOvxbLKU54V/kFNzkQuKASTId2
         BFKYWdiwhHfk1EsMFgHUc4YLDwiQ78/5up+v0zEX/ZGvJJf6DaK5iz2yoNb8FblG0yPT
         7brapE77dq8ck9o2G5hCx8rDdxc21/gXXeHiCVf6Q8jSZloV7xmtDmrbESTI21ZpgW4/
         /SwHsIZZDDJqM0pKS7cyXmgRZjgyGZ1Wa4EWnzmh4WZ841LQYhL7uKpCbQCtQ9mEqY3o
         jR9iEp/nn4DJk00u6Ejxuff+qlSNCTL89C6pFoqpj2OAWzEV4LXyoNwZH3uvU+RSZj4b
         iqZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701502; x=1797306302;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s2I1Nt5O+2lcrG7WZSQRgVK7UE+zXpf+tAUzOrGajQk=;
        b=QJvmx0HAVoNO0TC8Og7ZYewvai4gLOyn5tj9Ox/WtaXOJpaZ46wOIWbDyrH+kl9QeX
         06vhht84yhuxzKaV8rejZzIZujYnrlF//gwMPVeU8E1pcM3YQPR3lMXVwQ8+6fwBPTpV
         pfFs1O82fZVMeOXn52LnlhAeo1idAB2ximGw+v86dKlYVp+QftvIwKFomyblAtkXuS75
         E0b9Xh12LmaNgonDPVkO+mO/Kr9AQ3gZzbavJ8cmhKGS+7jc5t1+l96KsjqKogwoAC5/
         jroS4i/TTU8CYBai9ERhVo8sVMZnIDeT5zBCikUyhMeveT3N41pPzDyMUKAZQpjdW20Z
         c+WA==
X-Forwarded-Encrypted: i=1; AL+hErEl6amt9eUfuKjxUR2pJghE+bOUVMund5CHAgvzh04ZukKwpScqZJOhW2HDSxY5yvFQz66FWMw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGdPO4lvrUz/Ew9IEUFHQbQGUaa5uSbHca4yF1cN8EW4oIQTS1
	neGI4BoXMvShmrPXkKG040+sPQQG1a6K+4EAE3qZTWBmips0ILGa9kgISJ5/TPF0rivuf5RulhA
	fFlmBgR8mb8IV+g==
X-Received: from plfn18.prod.google.com ([2002:a17:902:e552:b0:2f0:6ed0:f7e3])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:984:b0:2f0:3dc0:9bbb with SMTP id d9443c01a7336-2f3fe582167mr9794495ad.34.1796701502125;
 Mon, 07 Dec 2026 19:45:02 -0800 (PST)
Date: Tue,  8 Dec 2026 11:44:42 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208034459.2086771-1-powenkao@google.com>
Subject: [PATCH] scsi: ufs: core: Validate CQE_UCD_BA before completing CQE
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
	vamshi gajjela <vamshigajjela@google.com>, Chanwoo Lee <cw9316.lee@samsung.com>, 
	Kiwoong Kim <kwmad.kim@samsung.com>, Hyeoncheol Jeong <hyenc.jeong@samsung.com>, 
	Stanley Chu <stanley.chu@mediatek.com>, "Bao D. Nguyen" <quic_nguyenb@quicinc.com>, 
	Can Guo <quic_cang@quicinc.com>, open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

In MCQ completion queue entries, command_desc_base_addr packs the UCD
base address in bits [63:7] as CQE_UCD_BA and the SQID in bits [4:0].

Both ufshcd_mcq_process_cqe() and ufshcd_mcq_compl_all_cqes_lock() test
the unmasked field to check whether a CQE is valid. This misses a
malformed CQE with a null UCD base address and a non-zero SQID. On
UFSHCI 4.0 or pre-v7.1 kernels, subtracting hba->ucdl_dma_addr from 0
underflows in ufshcd_mcq_get_tag(), causing an out-of-bounds LRB access
on v6.5-v6.18 or a WARN_ONCE() on v6.19+. On UFSHCI 4.1+ from v7.1
onward, it can spuriously complete cqe->task_tag.

Mask command_desc_base_addr with CQE_UCD_BA in both paths so only
entries with a non-zero UCD base address are completed.

Fixes: ab248643d3d6 ("scsi: ufs: core: Add error handling for MCQ mode")
Cc: stable@vger.kernel.org # v6.5+
Signed-off-by: Brian Kao <powenkao@google.com>
---
 drivers/ufs/core/ufs-mcq.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 005a70462473..10b0b084dde3 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -326,7 +326,7 @@ static void ufshcd_mcq_process_cqe(struct ufs_hba *hba,
 {
 	struct cq_entry *cqe = ufshcd_mcq_cur_cqe(hwq);
 
-	if (cqe->command_desc_base_addr)
+	if (le64_to_cpu(cqe->command_desc_base_addr) & CQE_UCD_BA)
 		ufshcd_mcq_compl_cqe(hba, cqe);
 	else
 		dev_err(hba->dev, "Abnormal CQ entry!\n");
@@ -350,7 +350,7 @@ void ufshcd_mcq_compl_all_cqes_lock(struct ufs_hba *hba,
 	while (entries > 0) {
 		struct cq_entry *cqe = ufshcd_mcq_cur_cqe(hwq);
 
-		if (cqe->command_desc_base_addr)
+		if (le64_to_cpu(cqe->command_desc_base_addr) & CQE_UCD_BA)
 			ufshcd_mcq_compl_cqe(hba, cqe);
 		ufshcd_mcq_inc_cq_head_slot(hwq);
 		entries--;

base-commit: aa4c3f7f1c683cbe2da332774e439376d651faa0
-- 
2.56.1.987.g2ec0ab4260-goog

