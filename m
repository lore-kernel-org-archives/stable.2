Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626700;
	b=oxkcRfynAnnL89lc/wjgtbhSuwBWMvwZzn/DEr55BMWIXgLEeyJT1dyJ0EnU1l1hEqVv
	 Ynfpu/LHjnNi6n+LLkjPgQTtCkaJjwMETPOfonyxSV+EkPfYOKVKCMhQEfkMdWYZL8FGs
	 nNOTeQItVsEw+Az02eKJ8qYJoNMVSHUVe2s02A2Uwn3H6bBIg0Dm8Ec5pD69J+6WyG/NM
	 tam/k4/lHOzoKr7b0ZGHeWjzYmPnRtseK7ID1Dr8tuzqDuwjjoej6jO7rJqoSq7WRuh9Z
	 8WldidIhmE08PiICBSUQfIrPpO5n9+MwpChG2ryUbOLhft9BYKMA3Cc4nXp9Kx4LrLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=NbvcyHnfBh1PzVyfNr5mVq+nYfvld/O8DeH8jVNlMz8=;
	b=ESuCsJO1cSzpGi/ckQPFDVNDJ4GhJExIAocXXSaskpKeNTMoJgomssHHWBZBzZVy0U2l
	 12rLbegWqNIZLmbrfMtsrNU3apC0AjMcehkuqWhbbTzf+m00T4B4NwFWzwCF81ct3uFRv
	 nTvIAX451O1aF/DFM5UpEBRsg3aKDpaIJcAx5sbAP7mFY/LpjGpuzDxxMrLSciZYPb98f
	 cqvdrFE2TQmAPvMEuVZs72BHq/SCi6WuMJL/9l2+izTYh8Z1NpNaZ0Z5fkbyjGElITWDL
	 cOkkkt2BURMJ6o7tHvQRvEvmFdxJO/ZYn1UpydHdciYmy1E2SY7/XKIkgKkZI/qvAFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WpcoM1MA;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB762606A690
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 10:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB762606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WpcoM1MA
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c598e3634b5so1209704266b.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 02:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798626698; x=1799231498; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NbvcyHnfBh1PzVyfNr5mVq+nYfvld/O8DeH8jVNlMz8=;
        b=WpcoM1MAMhkn7SRX9ouI/diq7gnbcaqRsQw00i7fPyIcfPo7ukBINVa0yUzqEJiCmk
         LCXkAALO7dxiOX31zJi2Tcs6scrG+lOamJyu7v5F4Jt2DJscbSvlFprgsYdFtKdMVqa0
         sMnJCLH7WFfwa1x6Z8d4VU0pEtKYzvkTEB4lpGsBKgSbL+PDBlv285gwaP5V44zkad4v
         DnQZN3RLNlemxjuGlABsHEBOi3RWYXfZxLhGczreMyDXNBOljB1g/MP/lE8mAtbbSf4E
         MYAIINjeBwsUUlvY/WX1FGAp+gUdmYf+/wUPQ7APgeEdfcj3uy61jCLvXRfsnCtCOtlK
         OeiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798626698; x=1799231498;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NbvcyHnfBh1PzVyfNr5mVq+nYfvld/O8DeH8jVNlMz8=;
        b=N2Z4Zb9ra2dluwhaw1bBDvZQqz9SfgmfC2jqjHne7se0YE8Bh/3RYsQg3GNe4fWPAm
         cIRZopjagGoNmu6nwN3GG8d/Rf6W8/wt3cj+ugxLb3h2qMDLq+wNzeck4SGjj0nEmGv5
         OhYJL9tGTrh7pUSm/eD21nkvgjr/5lVdrRdFDC2zmVJ3uuV4qe3YQ3qrPAbb5+mJwdPt
         uCmVvEmcXN1uyG3apTO1+sktDKzoY6Cq2bbPHG1xDOtTRxUINNO4QyXDexkuAjbB571f
         ARfoJs8y0FJmWg3imhCCkVM2+fn5dfrDSN2QGvE39ZIFhHqs9eajuXocYvFGwKRQZOMM
         yhqw==
X-Forwarded-Encrypted: i=1; AL+hErHD/Xaj4+Xhu3SdhiW1G/H9eMGQQnZkxSyMrVtFL1B+DIujnC0TBzxDC/i+3n4M5o7lbG2jrk0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQAnGZwrKhXAhPoFWpKhAfTFxrKzson2e5unGeth3ozLEykpkM
	/viNm9K6AcLlOhBSTkDB+2MPs4wRzSmnogKjivYpYFePsSIXemJTr23sqhDweWWxq9Q=
X-Gm-Gg: AZFdTZcjtAlDJUqj2ATLdbZ+oTvSThJ2b+gkl+Ucx6vTZOtddF/Qf8tAIsaZd/Anuwm
	vA89mB8irFOeUrybx5oOSqS/FEm/2OOP1eM7LNf0neNLnBCLnEEo3UwvUCC6GUBFq+N5MB1H09h
	Q3XHU6iCXR6qRnGW7PQtiXuAW1zCGPbq/MMnZ7YPLwVxncr4aQuLCYfuG7wM5fwtyZ4ODr/P6wX
	7D0wh6VCzGaVEIE5uyqkneEuXFZ8KvnLSuaG00Z2Jox/idtTsf6Lgoi22iu4a85gn1nXf/zni0Y
	4ISpwbmryXFWfY/wfRhif/gT16dOmgVuiU7HirhdMxutIVoH3OFt7jAwWknKBA5irAevSybXkky
	dq+1VPPOtCxQussGy7/CJletTGf1ng7V4p8X5Zab0Vm2VlXudzHwS1Z/fXX4+sUtKxqlcIjD9GS
	GKCzvp9urpxC5HYuAfNbTi/Q6L6sd0+wMBbsH79FLQb6kXNlEIdxu+xyJ8HIbcmYftvQg6oX2MD
	hF91R7TmMZhziKYP/L0r2/T5hqBUYhGLL2z4X/+oC1sTlrvAGDdn9A4evPnc7FfSuPywM7SnxpR
	7twpiAxCmv0oJ4/tdefDp4Oe9BbGLN/1cQdK1NOVhiLd/9CEedDLxq8lNVMNch7b2MDmcSbciJ/
	ySmyabLTwjnMimD8wH+3YKympGs1J3pXInC87a1s=
X-Received: by 2002:a17:907:3e84:b0:c58:7560:6909 with SMTP id a640c23a62f3a-c59ea5fc8f8mr1483363366b.2.1798626698269;
        Wed, 30 Dec 2026 02:31:38 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb191sm975822366b.30.2026.12.30.02.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:31:38 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:26:33 +0000
Subject: [PATCH v2 3/4] scsi: ufs: mcq: include submitted UPIU IID in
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
Message-Id: <20261230-b4-ufs-core-fixes-v2-3-7be11f7743e8@linaro.org>
References: <20261230-b4-ufs-core-fixes-v2-0-7be11f7743e8@linaro.org>
In-Reply-To: <20261230-b4-ufs-core-fixes-v2-0-7be11f7743e8@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Kiwoong Kim <kwmad.kim@samsung.com>, 
 Chanwoo Lee <cw9316.lee@samsung.com>, 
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
index b64bfbd289b9..2b3de774474b 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -605,7 +605,7 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag)
 	}
 
 	/* SQCTI = EXT_IID, IID, LUN, Task Tag */
-	nexus = lrbp->lun << 8 | task_tag;
+	nexus = lrbp->iid << 16 | lrbp->lun << 8 | task_tag;
 	opr_sqd_base = mcq_opr_base(hba, OPR_SQD, id);
 	writel(nexus, opr_sqd_base + REG_SQCTI);
 
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index c0665a1f83b1..98fdf072d76f 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -3014,6 +3014,7 @@ static void __ufshcd_setup_cmd(struct ufs_hba *hba, struct scsi_cmnd *cmd,
 	memset(lrbp->ucd_req_ptr, 0, sizeof(*lrbp->ucd_req_ptr));
 
 	lrbp->lun = lun;
+	lrbp->iid = 0;
 	ufshcd_prepare_lrbp_crypto(ufshcd_is_scsi_cmd(cmd) ?
 				   scsi_cmd_to_rq(cmd) : NULL, lrbp);
 }
@@ -7777,6 +7778,7 @@ static int ufshcd_issue_devman_upiu_cmd(struct ufs_hba *hba,
 
 	/* update the task tag in the request upiu */
 	req_upiu->header.task_tag = tag;
+	lrbp->iid = req_upiu->header.iid;
 
 	/* just copy the upiu request as it is */
 	memcpy(lrbp->ucd_req_ptr, req_upiu, sizeof(*lrbp->ucd_req_ptr));
@@ -7940,6 +7942,7 @@ int ufshcd_advanced_rpmb_req_handler(struct ufs_hba *hba, struct utp_upiu_req *r
 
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

