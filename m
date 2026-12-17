Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497271;
	b=LsaH+rLYX6KSHtiqfoIalFxPrRloJBHnKs8z9Lqlya3in+kt9Yl7SyddYCTuJr4ibjh+
	 dJEjK3R3hz0ZFPV+oZhIkQK0ylC/I7jy/qa9BOPDSMSrh3HY3oSo0f/GPvL+ySCeHXe+Z
	 M12u+O9S8bT4Gkx2xtrkZIMyjqRK7LOqhQhkFiBoDAuzrxESETbjT10eLqcxYV5ZMpm7Z
	 u+lJ4eFqTrEYZZGy8g/kg41PRQ9k3UXTSPkKsTLQVG0R2oHPPS3DMSuLpeBgEplphj1vG
	 215kCmMofJtbV1MZgGgIOCzFvGDox0hB/nS58boQ+MyevbtaAmhu9AsHY9jtA6TlCeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=MakI1RhT1GFkggwZKeM5N+NrI9hMqHeYiNUbAGaaxcQ=;
	b=5Rs9RXWZIqgyKaFaPS96QJwYZTmEm2kN17JMsuzGlfgmPUHsiAn5w9GpVkY3Pf7wTj1i
	 6H+Sjg+aZvSMjMSygU2lUxZejGYa/R9RdJITX5HkjYavQ4rEkf8yHy7ee2bOejerEcTgg
	 5XjXWtgGptla3cpU7mRNTCzLbGhCWJkx3QrrE5OSCKu+a/yC43KjCv/QYJEujAlBi4Dm1
	 Q65PareVfmyVgqYigpASpva8sg9Qlrbl3MLzYt7aLFhZDqA8o3CgS4ymEneTYehvD6dqm
	 eKAu0g2gbs5P/hu0nael7PC0gmk+hkiA+r2Q8iDhBY39GKnc0DcVWex5QNWRm1SSfHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QHxUA81I;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4291606A33D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4291606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QHxUA81I
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so494193a91.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 00:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797497270; x=1798102070; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MakI1RhT1GFkggwZKeM5N+NrI9hMqHeYiNUbAGaaxcQ=;
        b=QHxUA81IoDegOh/wBmp7U+WivEApxhZ+MB4Ez9mPUz2GmruoQX+qxptCg53lAlFu0Z
         H0WMzwICwncCw9jInH1bt/w7AY3w7+BDN3ukP9MeaC7qom2Zs//sN9dE8kFrc9X8iwOp
         4KPNiBYTOplUBsIi6joiYqep3rikhihg+ikreJt00V7qeTdz+0tFplCXiKfdO/pReGq9
         /eU7hxhsA0xexHb394m+0A7rvgBd+H3HO1ZoSkyPnSyXXu97gyYGzrlRcaKOOFwHn5EE
         JK5ADTOlnM+UJiVDnanCAQKG5hvJKVs/TuV4nvKzr4ygDlBfCii+Baw86GZ3MQZbQD9u
         fvIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497270; x=1798102070;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MakI1RhT1GFkggwZKeM5N+NrI9hMqHeYiNUbAGaaxcQ=;
        b=zQ9+fXcr8ak2Bc8UfiL2lVHRdmDPJzR7LFtdz1JVioO9SNa9kMKBTM/fRqoA8PEQON
         uaw/zZWEyJCs+GSbqr99pzDJmRdCE4rm/aPVuceI3c+qtYPtArfqpzHHSw2TlQnyY568
         xG9g+iEscA/aqYZamgsfvTOdEosarzGPSpg9i0KG1UDBmosldDIoOSOghjOMq2j0aZ+m
         /Ij+IVXVwrAdD3qJFCM9BWBK48aJ8HByKJ5AUz/NVVEgeaV/DmVpn/B+wAHvjldZNnPd
         3uOxtrdSncdn1IhSWaa5BY6rXqryaUmPhbiLoIThsqPHKj0CrGjoMBp79X8Or15Bu0oU
         nsbQ==
X-Forwarded-Encrypted: i=1; AL+hErHPKg8T2vWgEIrcuFatAMibiCCXQLG5LDjxLHj5Mk8jWBbGmdyX34YhxyXIMBblRN85H42KVsU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6uijZk/CqFAaf03ZZGeG7UajP8vf/XY5B3UR8HuADpd53hEdT
	4+JGiQ/fhOTe8RaHhJqMTq/7RlMgNx0+NbHv8oXnOjA839eCMVYRNL9kJ6hFwxFGh5wkYUxfjLv
	szSQAPKrA4EcfoQ==
X-Received: from pfbfu15.prod.google.com ([2002:a05:6a00:610f:b0:8a0:ecf:f0fa])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:5247:b0:3b8:b7c8:a857 with SMTP id 98e67ed59e1d1-3b96fe83523mr848398a91.1.1797497269841;
 Thu, 17 Dec 2026 00:47:49 -0800 (PST)
Date: Thu, 17 Dec 2026 16:47:01 +0800
In-Reply-To: <cover.1797408126.git.powenkao@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797408126.git.powenkao@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <628677859a671cde550a479fdad27e8a99df5801.1797408126.git.powenkao@google.com>
Subject: [PATCH 1/5] scsi: ufs: core: Cancel flush recheck in PM error recovery
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Peter Wang <peter.wang@mediatek.com>, Can Guo <can.guo@oss.qualcomm.com>, 
	John Garry <john.garry@linux.dev>, Hyeoncheol Jeong <hyenc.jeong@samsung.com>, 
	Asutosh Das <quic_asutoshd@quicinc.com>, open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

When ufshcd_recover_pm_error() activates a suspended device via
pm_runtime_set_active(), it bypasses __ufshcd_wl_resume(). If the prior
runtime suspend set b_rpm_dev_flush_capable and scheduled
rpm_dev_flush_recheck_work, both remain stale:

- A later system suspend does not recompute b_rpm_dev_flush_capable
  (updated only for UFS_RUNTIME_PM) and skips ufshcd_set_dev_pwr_mode(),
  leaving the device active.
- A later clean runtime suspend can clear b_rpm_dev_flush_capable
  without cancelling the pending work, so __ufshcd_wl_resume() skips
  cancellation and the work can fire during ufshcd_remove() after
  hba->ufs_device_wlun is cleared.

Clear b_rpm_dev_flush_capable and call cancel_delayed_work() in
ufshcd_recover_pm_error() when the W-LUN is not suspended, matching
__ufshcd_wl_resume(). Cancel asynchronously so error handling cannot
deadlock waiting on a worker blocked in ufshcd_rpm_get_sync().

Fixes: c72e79c0ad2b ("scsi: ufs: Recover HBA runtime PM error in error handler")
Cc: stable@vger.kernel.org # v5.10+
Signed-off-by: Brian Kao <powenkao@google.com>
---
Note: On v7.3+, failed runtime resumes leave runtime_error == 0, so this
triggers on pre-v7.3 kernels and again once patch 5 lands.

 drivers/ufs/core/ufshcd.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 50476ef31160..ea5454b2eaf6 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -6954,6 +6954,13 @@ static void ufshcd_recover_pm_error(struct ufs_hba *hba)
 		resume_sdev_queues = true;
 	}
 
+	if (!pm_runtime_status_suspended(&hba->ufs_device_wlun->sdev_gendev)) {
+		if (hba->dev_info.b_rpm_dev_flush_capable) {
+			hba->dev_info.b_rpm_dev_flush_capable = false;
+			cancel_delayed_work(&hba->rpm_dev_flush_recheck_work);
+		}
+	}
+
 	/*
 	 * If wlun device had runtime error, we also need to resume those
 	 * consumer scsi devices in case any of them has failed to be
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

