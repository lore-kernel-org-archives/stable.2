Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942153;
	b=QHu1pjeh+om82bh6uW+U+Yee/BeA+75Af0hNq+v/0I40j9E4pHMRF/PhMlWX/M8tu0sp
	 arnEw09dryIRwWMTkr9s7zPSPBZgshRBJEW3hutFJPh1YnsDVr2tKzjnlB831/B1Ldeaw
	 p2yXbx7/74BcP8/r+vMTBEqrnIJ+6Ku/SMaIBZJq0ndxpeukHzCJSyPm/Mwj961NA8CLo
	 lHy9Robi6kLgVh/8SKMzKwEOcPI5N52e8tPmRluVJFUdAts1QHBnyEUcRSclLRltlaPBX
	 kSRgP1n7j6wE3ECgZr8Hx9pmjoa09rqJwWoThh6MYu9p3HhddV9Vuqa5/e84fHuc/Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=D5PGNDrDI4MSqhtLh1VjrBDCL2awSN2chEtVWAQm/Ic=;
	b=ieO6X1akzBAL6TTRZnL8yB3yx2bQl8SbZi+dPwsDDpC9kc8AVubSAPI3VvPFHfCGCYOK
	 wCdc3S51W/MT6tcOHa92H7hQrPRp9YM/NekAKDTGXPejwezr4vmLmMQ7AVum+WRHMkadV
	 qPcTovHtCO3h6xsnI/t3fRBoj9mX3wFU/V+LyufceYMOsAvQcM8gAqd/8kR1OlY9WRnBo
	 VcIhRF3NLze0UzTB4W0mLgRNhjr64KYWZZ/Ri2X5/FhWzD1MxCv3Swe5z6ceNfsNVZ6uQ
	 95K3cfr5BlvRUSCXSRv1YAmRtnSEDZgGM2f87lNvDlkEL1gRlgM1evzhT+tJRGPG8Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LY3ja9h1;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88C0606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A88C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LY3ja9h1
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f4d184de76so7529195ad.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 04:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797942152; x=1798546952; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D5PGNDrDI4MSqhtLh1VjrBDCL2awSN2chEtVWAQm/Ic=;
        b=LY3ja9h1BktP3kUfylclZvx96PGOTYVVSxI5GP6caEkeeVCpp6dDM0huMlYvXOSrro
         Sait1+XreHb4xW/W03hg8Cai74JmZUgP9UXCth5K2y1VtffKeMnlbWPeupzNNwVOqcMu
         uepozkswaA/WXTHdvb6vbS8EHMFN/dyJFdfi33796hBW5LPBwjOp8DGb72qKbx7EFHzl
         liMcHHgoR0mcuXGH62eCYuV+MDd0JQ9hGVGVs0pzmB7OuOugxekm1CpQ0Yzoh9aMOC6u
         CzpfMF7Wt5dZoEAiUyc8YpCBPV3e/yg8PoamVJT6WRJJQKeoHGE4OWJkNZjscqqZCYHs
         JTLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942152; x=1798546952;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D5PGNDrDI4MSqhtLh1VjrBDCL2awSN2chEtVWAQm/Ic=;
        b=Kw50byhENZYavocBPwml5S6vPCoBMJOFPjNvtQ11f9+oX3W4KfZ2+6aA53jemNEADw
         UxUpHYbJHAIKNc8dbbwt3KWEFnnHW1+pA1XRXCtzA/c5Ul2v0hrtUhSV/wCZL+Bi2bdp
         xkVN8658XgXnJsiWcSzxpNZ3EFU1BwTY4Bg02B0cwEGH3z94a+tReN4n2kwE9P1gM8UR
         fg1kQZ/SGur34M6RwXqeCdc2EKGudDydQKDQw2M8cYIqiX0ztM3ueiFJONnqTPtI+LIj
         IZTZOowg+/8dC1p8iWf5aD1gK5wBbCPRpPIuVBA62PbMLJfn4owvK0GjmmSHnREBYSZL
         lrPw==
X-Forwarded-Encrypted: i=1; AL+hErH4b8yJ7Tma591c+pKPQzBPx0epV1goA/6ABunCexjCZ5kJcqqrei+PrzVzOmn2rSHESKkOF7Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwwrmF5NbQ1vkgZb5qg5Ko+xlOdgmZiOJaE0lQtfzKcDOqYhCZ
	1LxnwW0uE5jfsAeEeqThmciBympF1ysHJ6+tpUuU0ST+ukZxD5VhugU52no6CyUXXUlXusdy2q6
	KHBbohPQ2nkAUqg==
X-Received: from pfuu4.prod.google.com ([2002:a05:6a00:6f84:b0:8e2:69c6:10e])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:fc86:b0:2f7:4ed9:3bbb with SMTP id d9443c01a7336-2f772110a99mr13087015ad.4.1797942151941;
 Tue, 22 Dec 2026 04:22:31 -0800 (PST)
Date: Tue, 22 Dec 2026 20:19:59 +0800
In-Reply-To: <20261222122110.689729-1-powenkao@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222122110.689729-1-powenkao@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222122110.689729-8-powenkao@google.com>
Subject: [PATCH v2 7/9] scsi: ufs: core: Disable W-LUN runtime PM during error handling
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Bart Van Assche <bvanassche@acm.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
	Can Guo <can.guo@oss.qualcomm.com>, John Garry <john.garry@linux.dev>, 
	Hyeoncheol Jeong <hyenc.jeong@samsung.com>, "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, 
	Praveen Talari <praveen.talari@oss.qualcomm.com>, open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

Since commit eef1d74bf88f ("PM: runtime: Only set runtime_error on
suspend callback failures"), a failed W-LUN runtime resume leaves
ufs_device_wlun in RPM_SUSPENDED with runtime_error == 0. Because
runtime PM remains enabled, a concurrent runtime resume can run
__ufshcd_wl_resume() while ufshcd_err_handler() is resetting and
restoring the host controller.

Disable W-LUN runtime PM in ufshcd_err_handling_prepare() with
__pm_runtime_disable(..., false) and re-enable it in
ufshcd_err_handling_unprepare(). Leave hba->dev runtime PM enabled
because host drivers with firmware-managed recovery rely on
pm_runtime_resume_and_get(hba->dev) during reset.

Fixes: eef1d74bf88f ("PM: runtime: Only set runtime_error on suspend callback failures")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Brian Kao <powenkao@google.com>
---
 drivers/ufs/core/ufshcd.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index dbebe78e3163..aa920939e1df 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -6896,6 +6896,8 @@ static void ufshcd_err_handling_prepare(struct ufs_hba *hba)
 	 */
 	pm_runtime_get_sync(hba->dev);
 	ufshcd_rpm_get_sync(hba);
+	/* Block concurrent W-LUN runtime resume until unprepare(). */
+	__pm_runtime_disable(&hba->ufs_device_wlun->sdev_gendev, false);
 	if (pm_runtime_status_suspended(&hba->ufs_device_wlun->sdev_gendev) ||
 	    hba->is_sys_suspended) {
 		enum ufs_pm_op pm_op;
@@ -6939,6 +6941,7 @@ static void ufshcd_err_handling_unprepare(struct ufs_hba *hba)
 	ufshcd_release(hba);
 	if (ufshcd_is_clkscaling_supported(hba))
 		ufshcd_clk_scaling_suspend(hba, false);
+	pm_runtime_enable(&hba->ufs_device_wlun->sdev_gendev);
 	ufshcd_rpm_put(hba);
 	pm_runtime_put(hba->dev);
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

