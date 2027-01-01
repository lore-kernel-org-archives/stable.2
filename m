Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806210;
	b=Y+YAKSEHeQ+xNfEbZ+aiuJ/KoX8yx9gygqUreIWItRu6MXshXsM38KG6sIc3hDuK2zSu
	 PziF51IWOagsHmo8It3sHyP2sV0vZGHtpmMlFx8CYyy68UyugviNbUPrViBWvUwNj6/FR
	 HcS4+ZoefDVgIHuA46A4VmVoe4oF5P+L5QMmChoPE/hd1b4gntRuYKWxhp4TvvOUwmMdC
	 g+1d3exYeR262LqwXH6QZlTis6tA6TR+AxCtHK9Xh5r9X1arMrGvbRt1ZNi1kidySvWT2
	 33dzd4MZLz3p46oSgEzDKq0xlWJA2sIW6CCdUiwL+5g/GESA4IWJM7nECq6rIS9pKtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YUO+ZLcdQEjNr10ZwHyyLzlnCjlSk/PXuNua2Pu35PE=;
	b=r/oIsznvSTlDyUcBMFHKU6n/r0eGIb069FSMSpGTH+nP71u+BIQSulQDTNaEss3nmhlp
	 lkgdI2RH6NnSEcKGfW4FXMOGJm1nofZyHxh0w0H6w35EsATUpOPkD+Bhij7V3x27Y7UZT
	 mPy3hvso8nPfttypp8sXL5kX59QzGpUcxmnC/0XoYZ4FMjr2yIRoP9fRJTbTZKcVSwcTG
	 yfccgWk5CmJczRRl5i8+AFcQ0vfaJhPGGW2A0RaQ5tnUk5VmiMURXSlW4DgRjPGp00XZe
	 g+dTEuZyzGeCr2WIUiUyPVIyrSGY3rqb7MV+nPsjxbMBTDQm5gp/4aHPWlcded/pPZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GF4X7qM2;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1978606A688
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 12:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1978606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GF4X7qM2
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso5714650b3a.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 04:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798806209; x=1799411009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YUO+ZLcdQEjNr10ZwHyyLzlnCjlSk/PXuNua2Pu35PE=;
        b=GF4X7qM2MxNudWD9OtsNOX2Y5gbsMyh1lVOFDG2spH8dihpPy50qRzVEgpHU20eWn1
         cH0swFm771/z3AGOKLM5Ix36M5dJ3++WmxUOXTJlm+04U1tx+cUC7afSRk7hfD5KNgeC
         0ir4RKQ0NyJBhI4Pv2lVAed4PUOFkRQNgvy6Qh5K756DN+h5CC0B25j4kSRIfTPsmMys
         qDD1Hbd5BDEkok55t8UnUrrCoo514pNZD2Gga4Bz9FWTOCl8NJpR/Er3vrSba3QecKrB
         NsZdZ2accue45RH2EtSfdL1zFgy8fKvxZBfmgAlvFrEPeZyWiir2mwCpMFaXiSQZRYRz
         PV0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798806209; x=1799411009;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YUO+ZLcdQEjNr10ZwHyyLzlnCjlSk/PXuNua2Pu35PE=;
        b=dF1+r2rmQAm0QYDgadMBRxo8qZUaaAuarqvP6yuRAOCHW0UXA5w4A6kdHU0x4V/X6Y
         EzPtDX5x1vyp8nHa0PIA4KnXIprOR5wrCtD2u6WdAEwVO+lohKVNJ/uJlfvwXw0mU4Xv
         TT9RaXqkpgLUBs/zJovIG0Un+II+cC5FO17N5rsCDfqCWcZ7kU+Cqm4cukS350EH9rSn
         R5QuzMVxgcCXey1vNwlZ+HPvUM1++MBH8P3hv2nwUuqOgGzV6IIuKADpYfR7mjau2cfN
         xFkSiDK48CPvppcsHrm8FwFEBGHG+LJN5GrAHKI2ubNst1cNXHzIRhsS+xTRNS/pw2Tb
         SGvA==
X-Forwarded-Encrypted: i=1; AL+hErFxSdlSD6qmRPSC7WCm4FVa4y4Mvvp79V5BFB2qkUA5YoJuCj9Xc8E5n+u72NbSs/MaZzlNjdw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHahevaFO9r7flEYD3jp+wMUxgirdY8/3//g0tItpmN2YNFHxxF
	06PkNKWgaIXqmyiBNyiEWmOgZnu1g17kteob5LIcim7fCYuc8zdv5D8=
X-Gm-Gg: AZFdTZf36MIVhrIs/kc37GRITUDd787wF4boQY/zUs5l5Db29dtLn10D3rLq8tpMV86
	dq50qeLrDUXqM+jwtoYQQfOlZ/Jv+o80gpd5n4Wcmbg7qT5iSRyuDwmWZCwBuR3h4euz7CkzXey
	XPtWqetiopXbRUZ7bJYUfmo2OsvKesBj4yrt815bxoAWya2pq77Lgp5oyLY2p8AHGylFdE4c5BT
	N6pgsIo0Sk7HkaXHxHjWe/t9azjNRMNYSM8+/fxHwI031W1zLIAUtTNDNEJxubzKNbLOEWOkfgL
	TyApH9fH6yodUChvDj5tyRriy7hQEDRYDdMfka1GdlrBuoUbL64+1WEJEH09NjMr21RbCvfvW20
	IlKgOdo59ZXZdOwN4DNE01U6r+UXpy6lMFur+AtJTkpuBOxU6vSOJ9AFVzdFR/30wZkBVomauKr
	xNl+3I477SyXZaJiyVWZyTXjQr2KnanOzl9cNSWalvjSZW13s2gJHoD9vpCgSQgTQ6MJI0+Y49S
	ikY2rkHDDxDc3Ic7KKkwe9vpWbBnXwKJgtC20cQdm0EPh7QekjJCADdYeq1OKvy+vqhyGN7ACBk
	k/+w6j4K1J2Jj7qCWX2YSOR7B1p6WljNULqVUpVwTpxsk2rAON6KGF1kapU4cg==
X-Received: by 2002:a05:6a00:2c86:b0:8e2:4cf:d44c with SMTP id d2e1a72fcca58-8f274da3718mr25261730b3a.17.1798806209156;
        Fri, 01 Jan 2027 04:23:29 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm29075211b3a.21.2027.01.01.04.23.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:23:28 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: robh@kernel.org,
	tomeu@tomeuvizoso.net
Cc: ogabbay@kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] accel: ethosu: Fix race between job timeout and completion
Date: Fri,  1 Jan 2027 19:23:21 +0700
Message-ID: <20270101122322.637080-2-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
In-Reply-To: <20270101122322.637080-1-congthanh.ml.2509@gmail.com>
References: <20270101122322.637080-1-congthanh.ml.2509@gmail.com>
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

If a job completes while ethosu_job_timedout() runs, the next job starts
and gets cancelled instead, even if it belongs to another process.

Disable the IRQ and return early if the job has already completed.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
---
 drivers/accel/ethosu/ethosu_job.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/ethosu_job.c
index 820d9761f3ca..9d9542021456 100644
--- a/drivers/accel/ethosu/ethosu_job.c
+++ b/drivers/accel/ethosu/ethosu_job.c
@@ -298,6 +298,13 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(struct drm_sched_job *bad)
 			return DRM_GPU_SCHED_STAT_NO_HANG;
 	}
 
+	/* The job may have completed by now, and the next one started. */
+	disable_irq(dev->irq);
+	if (dma_fence_is_signaled(&bad->s_fence->finished)) {
+		enable_irq(dev->irq);
+		return DRM_GPU_SCHED_STAT_NO_HANG;
+	}
+
 	dev_err(dev->base.dev, "NPU sched timed out: NPU %s, cmdstream offset 0x%x: 0x%x\n",
 		running ? "running" : "stopped",
 		cmdaddr, bocmds[cmdaddr / 4]);
@@ -309,6 +316,7 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(struct drm_sched_job *bad)
 	/* Proceed with reset now. */
 	pm_runtime_force_suspend(dev->base.dev);
 	pm_runtime_force_resume(dev->base.dev);
+	enable_irq(dev->irq);
 
 	/* Restart the scheduler */
 	drm_sched_start(&dev->sched, 0);
-- 
2.34.1

