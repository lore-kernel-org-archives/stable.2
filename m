Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272265;
	b=uM+fVc4YsjaO/kLL30MhfFDFrlcFSzO4olPUYD9j1aMZFGZgxM9UERbmw+bIfTF5oAUQ
	 D6Utf5P7gjY/tF4LNRJDI7hI2Y8pBMBq6CStjXN6z8AXNFMyV/IJXaz29AhOLdoiRJjK2
	 mQFbrsn+b7QoI+yEJ4BZKXnpVZxFfAgUdmyYF8nFVATpnFV7/dr/cYXMnji3S47GtzH6u
	 eGcYsjGIFx+Ht1YUWUw6NUHs1HEBEbMPj8Zfn3m2xA6RbCko/g6gTdsVVk8axm/h+0u5b
	 GztRuR0gmNkHqZnNwi8cMSxpaQoj8xv3XQ43U29caX2l1/P7v4h491mtChGEWX43axw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=s+tEa/0Jc7Dh06EWlwDLl3sF3KwDg3zl5p8MkoM2EuA=;
	b=ndofdDtn6ljeeK3NNfxCRISyC1jQkL2Up83RCStnNQeHVNwv/DZWb6ChOkMDpSq4iCVG
	 rsonP3LXxoPqMQgmgTZitLcFCMIgc0Rt/awkslezm8WljF2dY5KF9NDyGt5JaSV0Q49r2
	 iRruFoQxG5nweyAepC1YKCWAZadivRv3Bh8X/imQkFzQVw3Laj0ZHgt93fS0Ayi6dvUYC
	 YDuo9uVLTaVWJUfL7avR9aNYaRTKRgHDnyCWwzzu3f/GuU4ROsee9mIYWZMNdU86BgouU
	 1ypeSoclCtstbJDrkQ1t2hyp9vEFWEjid4aiT+zKps3xeqswVaXDggYBXzQWd++jilA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Q6EyoOrO;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22B8606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 08:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B22B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Q6EyoOrO
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6d9f4089debso757509a12.3
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 00:04:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798272263; x=1798877063; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s+tEa/0Jc7Dh06EWlwDLl3sF3KwDg3zl5p8MkoM2EuA=;
        b=Q6EyoOrOdSlypjCgGpl22W4blT2cyGRMlfzUhCBWM4H3CEPaM2RdBN8BaAn9N4FwUx
         bm3JQ8KX7zaiqhdM7auRzqxL9vVy5cqyltoKlk5DU1ni9+oYqWNMBqh6XDUC7rCyhMZE
         u1njEIzss3AoZl+ecK5S6KYAtM+UZL5CmjR7P4cc/eNaZou18HSs1TKZPGxhDvmOOrnm
         VWHmS7tCnFhxoSVnKLNKsASiOvkiBij6g+5Qj07Zs18ONj2vXxTKnRmq1T7DyAqjmhqP
         yhqvyMKPInUB/yjDsz/F8chQwrHjBCJTSB0Ix7yclCw5g/RgOdWpv164+q0aa1ACI1Dx
         niDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272263; x=1798877063;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s+tEa/0Jc7Dh06EWlwDLl3sF3KwDg3zl5p8MkoM2EuA=;
        b=NR96vImkY3OTRbGeV1dPsVkw/xCgrIu7qe4nbxEWAiwcYq48L2jOO6mLscGZGRbN1p
         H669CxseW4qxZVNLFANPc9pEuZUV5ELsiVmXJnihwp7NOXQWd9pj+FUOaC+PZUBC6Neo
         R11E7uS6aAvq+/MRrE5NMQerO/TCAGGuljrd1NH8Wm9BDI3kEodTRvGN6HCwYYsdTnod
         T7fyMyacvEwfFjHPx0KScVjUzDs5x/T9yx5+KxtP7fLMlFxzUDVdC0PXobj6rTJ8lNLy
         6jHZbpsbhYSMoFqLowggme2GByrItFPVimFlj+B3UsvPYuLpQuRXKYVYCNMfRWPvwAlL
         OICg==
X-Forwarded-Encrypted: i=1; AL+hErGfzmRR/QE5in+6xnCrkFWSZzsX3X423cxPM47LGboSDnNZm5gQy9b3hFOtKwAB0Q4U2oYaAc0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpUW4gtBVKhYEVqtXjxcSoUnHK2yFOLveX6ehi4NrI0tVr/HQi
	/4Q6p6Ou9qofepQVCX6r66q9s0E06S5lbD1II0P81qu+AGBHM1zZ5swYtzv+cq1TBMA=
X-Gm-Gg: AZFdTZdBeZpspKlZfF3khFi78fpFThM27sloIN6N8djHhuV5s6rQxSYv/rcYyeDdrCu
	dmyprJvMZNqdRjOHyqHk4lOr56nioSuJI61Et7a4jqWUvHK+LQoHMy6fQmCbZiXOcOAQ/cQlXc6
	zcXnMjIHmURrclYuyuvD7f1lM92NDmvT/y39Qu+PuByaum/LR99q4ZZQiSDQcXkpFZJeItNk9oN
	DUsi+oXPHItiLOovFhAroP7QgjURU1g8lyZLQvklg9CFx2dmot0AZayTSpJZ0fewt/B6sPAf+TC
	CHLrV03+oT4mSTOn+JG3Tx6pGQ4AhX2cQqCP1x5tLFQCXdfawGes53XfOMc7yR2YHP1k0+kA4FX
	d+/6E083O0j9fn9XzXvRBi+bU5dDrNU1CsL4D3eCerLRWyhX8FRx/TTpFVFwKIYKKuxbfjlW4ky
	w9fWht0Zkyu84nuUd1HWp6YdeaX5YbfwCi69fa6llLIakRtmUOctaUmLseFdIkyZLdZ2s3+8z38
	SYc7YaLp0156F9+9M1O8+ZBTmeDPPgv/rgVudqlLx7qQ5Rdar9ezEzWSR7vgfQBrRUchDf7FuOs
	oa1ORBnUBDGvI54c0LDqcOn+CnzA9EMw2u4jn2DA/gqRPiHIBpSLr/PIPVWJiKPUFli9Mthp9ZG
	hKuq8ZymOkjdLiyEFNZXbxAcYi9BvV2YjIOqGWK4=
X-Received: by 2002:a05:6402:4596:b0:6d1:f290:a8f6 with SMTP id 4fb4d7f45d1cf-6d2ff8cab69mr7308244a12.20.1798272263100;
        Sat, 26 Dec 2026 00:04:23 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2bf3afd00sm4175178a12.4.2026.12.26.00.04.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:04:22 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:04:14 +0000
Subject: [PATCH 4/4] scsi: ufs: mcq: include submitted UPIU IID in
 REG_SQCTI
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-b4-ufs-core-fixes-v1-4-489c59519a1e@linaro.org>
References: <20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org>
In-Reply-To: <20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Kiwoong Kim <kwmad.kim@samsung.com>, 
 Chanwoo Lee <cw9316.lee@samsung.com>, Dolev Raviv <draviv@codeaurora.org>, 
 Sahitya Tummala <quic_stummala@quicinc.com>, 
 Stanley Chu <stanley.chu@mediatek.com>, Can Guo <quic_cang@quicinc.com>, 
 "Bao D. Nguyen" <quic_nguyenb@quicinc.com>
Cc: linux-scsi@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

Cleaning up a timed-out raw BSG or Advanced RPMB request with a non-zero
initiator ID in MCQ mode targets the wrong I_T_L_Q nexus.

ufshcd_mcq_sq_cleanup() hardcodes IID to 0 in REG_SQCTI even though
ufshcd_issue_devman_upiu_cmd() and ufshcd_advanced_rpmb_req_handler()
preserve caller-supplied non-zero initiator IDs in the submitted UPIU
header.

Cache the submitted initiator ID in struct ufshcd_lrb (resetting it to
0 in __ufshcd_setup_cmd() and recording req_upiu->header.iid for raw
BSG and Advanced RPMB requests) and include lrbp->iid in REG_SQCTI in
ufshcd_mcq_sq_cleanup() without dereferencing lrbp->ucd_req_ptr.

Fixes: 8d7290348992 ("scsi: ufs: mcq: Add supporting functions for MCQ abort")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c | 2 +-
 drivers/ufs/core/ufshcd.c  | 3 +++
 include/ufs/ufshcd.h       | 2 ++
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 863e7b97d911..5d3b30a30b6d 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -603,7 +603,7 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag)
 		goto out;
 
 	/* SQCTI = EXT_IID, IID, LUN, Task Tag */
-	nexus = lrbp->lun << 8 | task_tag;
+	nexus = lrbp->iid << 16 | lrbp->lun << 8 | task_tag;
 	opr_sqd_base = mcq_opr_base(hba, OPR_SQD, id);
 	writel(nexus, opr_sqd_base + REG_SQCTI);
 
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 152d0ca3e9cb..76bfd0e8f3a0 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -3017,6 +3017,7 @@ static void __ufshcd_setup_cmd(struct ufs_hba *hba, struct scsi_cmnd *cmd,
 	memset(lrbp->ucd_req_ptr, 0, sizeof(*lrbp->ucd_req_ptr));
 
 	lrbp->lun = lun;
+	lrbp->iid = 0;
 	ufshcd_prepare_lrbp_crypto(ufshcd_is_scsi_cmd(cmd) ?
 				   scsi_cmd_to_rq(cmd) : NULL, lrbp);
 }
@@ -7780,6 +7781,7 @@ static int ufshcd_issue_devman_upiu_cmd(struct ufs_hba *hba,
 
 	/* update the task tag in the request upiu */
 	req_upiu->header.task_tag = tag;
+	lrbp->iid = req_upiu->header.iid;
 
 	/* just copy the upiu request as it is */
 	memcpy(lrbp->ucd_req_ptr, req_upiu, sizeof(*lrbp->ucd_req_ptr));
@@ -7943,6 +7945,7 @@ int ufshcd_advanced_rpmb_req_handler(struct ufs_hba *hba, struct utp_upiu_req *r
 
 	/* update the task tag */
 	req_upiu->header.task_tag = tag;
+	lrbp->iid = req_upiu->header.iid;
 
 	/* copy the UPIU(contains CDB) request as it is */
 	memcpy(lrbp->ucd_req_ptr, req_upiu, sizeof(*lrbp->ucd_req_ptr));
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index 507caab8316d..fda437491eaa 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -161,6 +161,7 @@ struct ufs_pm_lvl_states {
  * @scsi_status: SCSI status of the command
  * @command_type: SCSI, UFS, Query.
  * @lun: LUN of the command
+ * @iid: initiator ID of the command
  * @intr_cmd: Interrupt command (doesn't participate in interrupt aggregation)
  * @req_abort_skip: skip request abort task flag
  * @issue_time_stamp: time stamp for debug purposes (CLOCK_MONOTONIC)
@@ -180,6 +181,7 @@ struct ufshcd_lrb {
 
 	int command_type;
 	u8 lun; /* UPIU LUN id field is only 8-bit wide */
+	u8 iid;
 	bool intr_cmd;
 	bool req_abort_skip;
 	ktime_t issue_time_stamp;

-- 
2.98.0.rc2.307.g244b56dba8-goog

