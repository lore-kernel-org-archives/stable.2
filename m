Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626701;
	b=mk9j/IPUWSASnudvXJAUEEY55nMfdaoTPBL+LeaYnanwt5U/Z90zjgoWeR01Bgpm0rDz
	 jsGm7ECHdMhOVkGAGJrcXKqPC0B9S+BGQ4wMYagBX5sCi+iBFdayOveVYrqZijyoKuKNi
	 iUDPGgu24iGOLQPjIaokR92iO/EgLooCUaTQj7Us9ZqP8Y9yXXJtxYAvmG2AzWPwmbR3N
	 c2Dp++fZSubIcNm/os/Etl+681ssB48fFYhRsBzaKe0F9SowZFSbq96ztZJVUR0XbSVzD
	 Gcc7/I+Gi9Ye5XTGivAOQbZJi6b40z+/1bmMz6TXPbos+TO9+JXkUxBhYxU11e5CHQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ILzflBiGxQiHX9wB5s6SuvaKCwgNxK57uY7pH7QJ/io=;
	b=seCY8xp+WIFGTPC4vEZMefdurDPyZso3TvKYBXEDa/RiUS+nkh9Vo/WlwCsWTQE3uimr
	 +wfZHHUmbly8AX79d4B7POerP403xwuqHdCqRmIepAeh8fEcZ+oY6s9l2YVuSDh5OD58n
	 ujlFwI016PraKevNTpmA+QGLehkbSycg6fzlbf04R0IXROd1dWPw2QRvnEOt7XcECxh0y
	 SPWRepWc3ISaZ3QvWbBjathQgFrZtmhMfhAGmfVqwM7LIga7kqoq6YGDqdmi5zJNeimPS
	 l/A+gkDJHE8d5Ok9Q+KaDmj83FjdH4RobBb2kfwSMbC+TZaFyoeSUVich7Bl+IxMNJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LFV1r4n7;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5865C606A68E
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 10:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5865C606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LFV1r4n7
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6de3e5774a8so2684117a12.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 02:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798626699; x=1799231499; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ILzflBiGxQiHX9wB5s6SuvaKCwgNxK57uY7pH7QJ/io=;
        b=LFV1r4n7ZQ6yHeg/XAASnI/qAvfU21SWZNv6kibiviO/cpTOLKd6xXqjft6Ti49SI6
         tyNl+iycY3RpPnjnu4lqBuQC/LtSpSCYjgUcOYe/GmUrczPk1Y+d/1+vQ0yYwtCvroOf
         vDdKpkYilAzpxB0FOMraaOPqQ1+rFhCpuHTcDhN6rg6S5iJV797eQu+g79eGV7oOhu/0
         EaJD4NtaAe30zgPqxMC54bFN8Stdspj5Q3Lkl3tR+43xEvafkMSa7NILbYY3dX0xAzyX
         QIWYPmv7pBax2bHc3TZvJzl8aymHW2JzBwhaAXpdthtDiSTUJ/LlnTFZ1myJq+txQNXk
         DN0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798626699; x=1799231499;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ILzflBiGxQiHX9wB5s6SuvaKCwgNxK57uY7pH7QJ/io=;
        b=bh3q+1jbjJt3gAjne5UCznq4AyE17swQXhxrSoy82DTp1DVC6QmQtZkYcWb5IVG+2f
         UzVf3v6K3ZRYxhKP40dn4aEKJRccgPtbpwniJbxNoTcukwmmYAE1FpOdiNqPZRlnlEz6
         E7YUKgg0lMJfmMEw3kOLrjlsFpvx69KL33B9b6TssT4QCrMAu2WeSNSyEsytCe+5APmc
         Hj1r9w5G482uB+zd9FUNsM3DtzZWAZ470gptFdaKxZ5/ntWTk6Gkx331TRbD3eY5rhdD
         JlCjr4jEpQ3O6VHsypJDbKTSCG1JiDXJrnhAaukiFzBT0mqHkTKFfjVwlxTPkhtIjixY
         cWXA==
X-Forwarded-Encrypted: i=1; AL+hErFhwC9XkV7BhqcoucdIbJePdUyw3+15oRm4EWi9PI2hfsBvH43HVVFc91kzAWD7LzYUsbFDzK0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEifmSpli/Ejbtw/knSEGdZJLYKPUjQNbA04UTidzcJw4pTn1k8
	la3iGatqMeU8WF2P6bPqp7EQFCyV8mFE160xtaqA2tCqbuQatBxx/+rHJzJdHsoDgp0=
X-Gm-Gg: AZFdTZdmqkSQpUpE4OThB7+LxshUyExN9eEc7WYhTH6l+si+Tjd/mEZDYboyb8vIAA/
	ygUeDmsAHUN4wJ1LGWPyJr8lbx0NdOp4adaY+5dHEdQeyo0eIh3NpF6TOydnPVKj6sHdl2zUXHb
	/Rzos+WJHdqjlYJDrYNsVtN6rYvGpf9GTk3pjjU7C0mrKJOSrAYF9eb1RUAkKgP3MwQfQw5kJ15
	ULsc2Aj9dPc9iRyzrg6BknXaiB4FNTSyjt1uau+z/zduh5v0JwGsJj7C3kXeVWsGLPQFTIhIZbb
	78DFtCK4mwA0DlynEOt3Ll14YC0uBKoUCkJHb5wgDJAqhr5KYW2lylvRp5WqCD3sxc1kfY3aUIh
	/tYg0sn4b7jz4l0c4CaWZuxJS3qcqPbn0FsHJL+qIqKbI7HmQE57+4abhXlx8wRypX7CFzxXVa6
	kEnPCwsi2x0Unia5Sfqtjg7MmKLXA+57AKGVlXKXB1fYUoQdCtspVX5yhqDKBO17i4FGrk2RGb9
	5jatY4Z8ddHqgzP39E2V82AXnZwtcGnA5YMx4MDrysrswPlCP4kc6xZoXjHJQe1RkogknlxmVIj
	hLN67xfGGZUc/5e3CZs/vvDGT7RLZvPAWbYT8zqIuz9+tUrRtqrpWifgiemvKpafTnCg2EJl7Fq
	k2AsASjFL3nz81QaLqI755qNbTQba6zM55nizgYg=
X-Received: by 2002:a17:907:72d6:b0:c55:92bb:2368 with SMTP id a640c23a62f3a-c59ea5e3040mr1464697666b.1.1798626698678;
        Wed, 30 Dec 2026 02:31:38 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb191sm975822366b.30.2026.12.30.02.31.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:31:38 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:26:34 +0000
Subject: [PATCH v2 4/4] scsi: ufs: core: enable clocks before IRQ in EH
 prepare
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
Message-Id: <20261230-b4-ufs-core-fixes-v2-4-7be11f7743e8@linaro.org>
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

On hosts with a shared hba->irq, ufshcd_err_handling_prepare() can
trigger unclocked controller MMIO reads in ufshcd_intr() while host
clocks are still gated.

This happens because ufshcd_err_handling_prepare() calls
ufshcd_enable_irq(hba) before sleeping regulator calls and before
ufshcd_hold() and ufshcd_setup_clocks(hba, true), allowing a shared
interrupt to read REG_INTERRUPT_STATUS before the controller clocks are
ungated.

Move ufshcd_enable_irq(hba) to right after ufshcd_setup_clocks(hba,
true), matching ufshcd_resume(), and skip enabling the IRQ if
ufshcd_setup_clocks(hba, true) fails and rolls clocks back, while
keeping it ahead of ufshcd_vops_resume() (which ufs_intel_resume() needs
for ufshcd_uic_hibern8_exit()).

Fixes: c72e79c0ad2b ("scsi: ufs: Recover HBA runtime PM error in error handler")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 98fdf072d76f..24a2b8f14ccf 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -6870,6 +6870,7 @@ static void ufshcd_err_handling_prepare(struct ufs_hba *hba)
 	if (pm_runtime_status_suspended(&hba->ufs_device_wlun->sdev_gendev) ||
 	    hba->is_sys_suspended) {
 		enum ufs_pm_op pm_op;
+		int err = 0;
 
 		/*
 		 * Don't assume anything of resume, if
@@ -6877,13 +6878,14 @@ static void ufshcd_err_handling_prepare(struct ufs_hba *hba)
 		 * can be OFF or in LPM.
 		 */
 		ufshcd_setup_hba_vreg(hba, true);
-		ufshcd_enable_irq(hba);
 		ufshcd_setup_vreg(hba, true);
 		ufshcd_config_vreg_hpm(hba, hba->vreg_info.vccq);
 		ufshcd_config_vreg_hpm(hba, hba->vreg_info.vccq2);
 		ufshcd_hold(hba);
 		if (!ufshcd_is_clkgating_allowed(hba))
-			ufshcd_setup_clocks(hba, true);
+			err = ufshcd_setup_clocks(hba, true);
+		if (!err)
+			ufshcd_enable_irq(hba);
 		pm_op = hba->is_sys_suspended ? UFS_SYSTEM_PM : UFS_RUNTIME_PM;
 		ufshcd_vops_resume(hba, pm_op);
 	} else {

-- 
2.98.0.rc2.307.g244b56dba8-goog

