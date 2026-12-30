Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626699;
	b=EzwCoEA07QvR/bz4e19aNMW3BDLOspKiZlg+bFQt32sQh+dL5MSay+cLGQHnI6WfhDlP
	 PxQWBnJZf3cCB/mhQKEFuHQQMc+QQtK3hz9ba2HsQZQrEvy5Fxn9pV53UHgz0jbdUMfW8
	 f58j4kEpos1VGYYTL2NjfNszcRWCIDSIHVBFFUx9aTQPaM06aOnXwVHCWmM+kP2OPXP5f
	 iTrGbzZNT51sBsGhASPgA4VqTuWz42+Gg43bl0Dyf+TQ2+xTBHo0x+thYqHF4/RGYykmH
	 nu7Z89wL/rRMNvk83S2QkLy+4bO6vqXxJaS1ChKBL3874ywnTOam93pu+LvvLUvWpUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=k1o6MMvpdzoQJSu0szed3/V0Eu5elI7/Jud8aN+ysMA=;
	b=QrkzeAWJgSUk6TUp7lMjiJlRxctN9cLiZuzpRzg6rJyrOtLUaWgMCP9BkxRaOZJZoZ2t
	 GuC3LPuP+GcSgihyhMsC9PWegZoT29Ep2nmsooh41sNjNZJ2WfSvK1MPTOC81Kir8UpZZ
	 72MQcds0ZQqYBWURHh6TBnDrBnn1brHsm0J5TqbKsoTZ4DHfOw8XIkv1t7utLnE1yusvr
	 snSKcUgI/8H5uj3wIPvdbos+rhh3KCh4ziHVchsgYM2fFo1nTVh+hGqPP+R6MuukZeofx
	 Dqdz2d/OdR8mU7XFKTwRMyz9X9hBqSjPRQYqQE/b1M+PKfkKAYp5UBDAHVvZrDpGEjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TqXm0uqX;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB9F5606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 10:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB9F5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TqXm0uqX
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5a4df40fd7so406519366b.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 02:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798626697; x=1799231497; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k1o6MMvpdzoQJSu0szed3/V0Eu5elI7/Jud8aN+ysMA=;
        b=TqXm0uqXvCkr4LRtG6qflnMXwiRGW2ZSTe8yFpdpciwEnoJTBb3VS6buXYUeTaIrXK
         uX8vkbqXm/RsBHCXwZO+7sEMc+l1k2HXw4yTS1NNyiwuIev7ezIfViBISI5CptDx09sN
         pwgG6k8X7NT1BGrAt2zrVfU6gr+UVaSE6Y0auLR7IGXOP6oNMkCg7v4i2K7V6dezSFNX
         oh9K0aj4dxVkCeA87ZWc5+Amgl6+2tud0aOmWJCunjY6wcT/8B0qgdaRXzv5WvckqjY4
         1cWGgf0w3A8wRAaKsqEIY62GYDydaj63WsMTxNHDLxwp0I3rLeqr+Z+g47Gqdr7pVWwu
         Y9pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798626697; x=1799231497;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k1o6MMvpdzoQJSu0szed3/V0Eu5elI7/Jud8aN+ysMA=;
        b=YjsLKBDv5d1f84KFOAW52OYLHTK9NpHV1A+3U6G2+cydZ9nAXnpyNgs4kFiHIVhuQw
         3fsZaPh6pwEz3SavacnFgIOAhEbfqMeuYQwhojVFfUlXz7LBjyBTS2PNYhwjCn07uxFX
         8EHjXgew3wDOvvAXpYoJOEMDYLvuyJpuG8mb3HKaegRwSIeM/qCkT9Xqt8iHaBDfVoec
         C3DxlRStCYqPmRkdxFk+o9czlCGl6m033KIegdlYdUP2bsAU6FU4QtuRwEZst1LFQd8Q
         kYc50IqjvI7Q1sqrua6J+qYSQSW5BYB6FgusDRL7FbX36coc0gtCAGurkr46kluFmAvf
         mUhA==
X-Forwarded-Encrypted: i=1; AL+hErFe68mNT9akKpe9Fnhv+6ysZVqUk2A9VKRiy4O9xOwm2Gu6DVOlesJA6Vg7GNFMKZbnZIJAEck=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9g8JrQNJQ44jsDuYj/NSDg4Rml9xmEp6F7FjfMsFtYcYUu7PR
	+jHxSTfwuwet3XGn6uApZufYkyK+kBjr9iLe7YsZox6Ye69O3eNusks4dtUGFuxmpzU=
X-Gm-Gg: AZFdTZdFczVbj80lPMTQU0bG2329XSPJAhCU3mrKmg5fNakH3Bjq0kpawMYZ8sFTxTA
	PvnnFF0EpwVnrJ2L59WKzLulnX9ePbmMsB9dEoZbhog846TRi0LVGJjjgxwsbJRqRMRvS24+ZBC
	oRDFl3u4TklZksUAKh8tX3p+be6fSOhX3IokkcxGUi0mMiX6ehcMM3xxIrUkj2fxiNLfFFuUvUF
	Y60V+gjOu6MHk/SGw3KYpDubkgEE2lwXvS/jmyM6hdURJto0W1w66ZQeL7wNoV4Erl3fDZSvTNY
	8ondM7tX3NDPzcORprENKYMsC8pB8ZEZBBlwVdbsykCt3SjRgL+7s1GBChM1e7IvhdGYl2Lzo3+
	8qY/xQ6mq/J8CPZPEb1qeHX2h2EN4QDjBEFt9tjHnFSK//uo/k4VhHlrfYYY+Uq3KnqbEQ5Q3co
	AKXGQ5xMvxnxrGNx/CcqSuM/P/NgBBLoVCNPZj6QsOZG5spyrfg4qgGxbtv2OiRh8Q0R5ougP9Y
	OmO5ks1goseLl67Arpdwj6NK0zxBWZR4w35eFWqCcYMVbxEVrlYzcnUg2/t0KbmFaqfDC8GTbFC
	kcpCw/0x+8CS8Mvehvlf+g4Efnx1IKNF4Ct4wbUUgkhjR/lNYjLmCVuEBhpL/AqDw8jlC+Tap/8
	GGelSLL2IapQzB35zj7e8qLS2ko5hAoIPJf/4QRs=
X-Received: by 2002:a17:907:7b91:b0:c55:9069:319c with SMTP id a640c23a62f3a-c59ea829848mr1506987366b.31.1798626697335;
        Wed, 30 Dec 2026 02:31:37 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb191sm975822366b.30.2026.12.30.02.31.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:31:37 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:26:31 +0000
Subject: [PATCH v2 1/4] scsi: ufs: core: hold clocks in device reset
 handler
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
Message-Id: <20261230-b4-ufs-core-fixes-v2-1-7be11f7743e8@linaro.org>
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

On hosts with UFSHCD_CAP_CLK_GATING, clocks can gate off while
ufshcd_eh_device_reset_handler() clears commands via
SG_SCSI_RESET_DEVICE, causing unclocked controller MMIO in
ufshcd_clear_cmd() or ufshcd_mcq_poll_cqe_lock().

ufshcd_issue_tm_cmd() holds and releases clocks internally, leaving
blk_mq_tagset_busy_iter() and ufshcd_clear_lu_cmds() without a
clock-gating reference of their own.

Active SCSI commands normally hold ufshcd_hold() and keep
scsi_host_busy() non-zero, but if the last in-flight command completes
on its own after blk_mq_tagset_busy_iter() enters
ufshcd_clear_lu_cmds(), ufshcd_gate_work() can run and gate clocks
before ufshcd_clear_cmd() or ufshcd_mcq_poll_cqe_lock() finishes its
register accesses.

Call ufshcd_hold() before ufshcd_issue_tm_cmd() and ufshcd_release()
after blk_mq_tagset_busy_iter() in ufshcd_eh_device_reset_handler(),
matching ufshcd_abort().

Fixes: 1ab27c9cf8b6 ("ufs: Add support for clock gating")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index ff3a2bc49d86..c0665a1f83b1 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -8032,6 +8032,8 @@ static int ufshcd_eh_device_reset_handler(struct scsi_cmnd *cmd)
 	host = cmd->device->host;
 	hba = shost_priv(host);
 
+	ufshcd_hold(hba);
+
 	lun = ufshcd_scsi_to_upiu_lun(cmd->device->lun);
 	err = ufshcd_issue_tm_cmd(hba, lun, 0, UFS_LOGICAL_RESET, &resp);
 	if (err) {
@@ -8044,6 +8046,8 @@ static int ufshcd_eh_device_reset_handler(struct scsi_cmnd *cmd)
 					&cmd->device->lun);
 	}
 
+	ufshcd_release(hba);
+
 	hba->req_abort_count = 0;
 	ufshcd_update_evt_hist(hba, UFS_EVT_DEV_RESET, (u32)err);
 	if (!err) {

-- 
2.98.0.rc2.307.g244b56dba8-goog

