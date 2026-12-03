Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287953;
	b=jlNVLBU87MvI4rkkkYy9SwcVmVfAdzqP1yzrjlkxu+dS/w2mSNRJrcpBitAmiZSnLhRz
	 +FlHxi/T9KGSbZ77LiAVKcOeSnh1k4Mg8/9vblF3paaoH5VeuXiFo0g/YPra00JvlmwFU
	 Mc9CXXIySByNNh17I4QfpxytToZ2YMzjOo73IVucB6x7gvllX7PG00ELjaatnek1oXXxG
	 FNaMGS03N9wHR17CZpUeNY52LjIw9UjOnPWkz/+nA+lo7OXRRTkT4DyEwsggex9IgYuDA
	 AkVsSI7GIfERKQPTMllZc3qCMH0Uo2G2cxriLQvusRi9UmWhPCwqZCVeRe19gIaTLKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y0RjZ+WCCyUT+4CKDOZKvz+ya5OXncQfA0ZQ6+Vo7X8=;
	b=MdBnkJnyH8KwZFbCrZzqRemZtd6RJ1i9RQDLL4pf7CSSU6nTCBcNpTFeH4l7ZXHdFd0b
	 MF390UpmkDXXxsw4aL/r9E6jW4bwxk2bBLGL6Jy9uzweyk7W1hR4P/xOvPSM7D2Jjwv48
	 spN1+66U5AzplEPVqxHtO4+SACtMEVSooDH1511RvsA2mOn9FUMZhma4w7lKETBST6IXN
	 BmRxgLDb3E1u+hwXET41QvAVFHIqvrH2kaiPq9D19DOx0sjLFwroWPHcasVuyws0ZRyaH
	 ByCwqCLAY9iCrZUH922IZ1MaAMKLgfpNh+8JJUMFq3cccqjziyD9ETL41LAXO5vcdlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQutGLnt;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C59FE606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 08:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C59FE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQutGLnt
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso9435057a12.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 00:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287952; x=1796892752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0RjZ+WCCyUT+4CKDOZKvz+ya5OXncQfA0ZQ6+Vo7X8=;
        b=tQutGLntTNtPEteLa4YguzWXNhY6zQd2f2Z6IeuFjOYE2XxKR4MdEqimfyCdw07/fQ
         3gRa8t/u+hNbpw1zCo6vcJgTjJEFy5LufL5Jk3cEglK2JoVBBjH6c2LFgRNEf3m7kKfz
         avfqngnlgM4RHQNYMTM29rP0UJDpNy2hbiKqQenlaOFIN1jK9nMfs+wXxf2IClxB3ESN
         kbnhKmYBv432EXi9miyGCeLX8g+19JiJjCAZOAHYPVf7t/bQR7RcU2j5RarPUjMvTzXQ
         u9Nq1GxqQ89iIlkAv1zwhukdFsJCPY8njK7cEDxZoCkNPNQVkBY7BAM7fhLGdc9gT3iy
         Whtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287952; x=1796892752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y0RjZ+WCCyUT+4CKDOZKvz+ya5OXncQfA0ZQ6+Vo7X8=;
        b=0gK871sOJSCrp3d+LA/mrK2/+s5xR0B4A/X9MFRROKyy64CLRzoxZkEfYGrJDugjXr
         hDllWk2bfh+4R5p7mHYMPrN5RQBXZeMaApEBXm0aZiEJhC50DT+FJYzB8hpMlfHX3Fx4
         MFSCsR6N81ecVpJx9k9Dptp+DSeMknEswe0/UZDX+y4Dtq62xolk4Aan+O7TwYq3OBDq
         FzwSHAn6GZMiJl7ipW65NV1CE986Zrmh+vEzZjZOR3OKJKgEtNQ4XKZbgklg8rQtkhyF
         ud1/1Z5u11RpkE96WXKWtSElIe4l7zUVLEmtUML17WaPKypL4Xc9T0g2oVxnkL42nbaQ
         5Tpw==
X-Gm-Message-State: APuU4Z+L9vNG1MOwY3yKkiwahZ2QX/OeEPlO0rKuAAwIhaK8BKZp6Yok
	lyawD+nlHFfk5Jg6smp19S/NXioKtpMAjpsf1PTmwElapAckA6/TnvGyHAHJBhvqnuWDPg==
X-Gm-Gg: AZFdTZdtDPxpH7K63KGS8XYILnv/dwm2a9wHdm/WlWplZydgkSDipEa88RhxD0/iRIR
	URqTAcDkP4aACZ3KIuJhtd9Sde0B7PTg0HhRlyQMzONExXiXA6XFmwoPjvSbBMwUJ8T6z8T01SV
	sJ5QdmRjBg5oCnmKJVmvz6lcVXLYp4WuT+BxKgYAlTOSByoSAG6cTsWuqteXOCGECpskM/xEFEP
	JE32ddJ0UqDnuiZSn41WlWyWBqoUh552qqb6F8H4rSaZFqwO4AqLShaPO6TiI/5SX9VGb52X4RI
	gz7KiOTwzDr31OEMq575CQBQWGAIYWU6hQVdFoWRbuTUyIqDehF2Og2ltFqXyuOwUl1ufQYoWrG
	ZO0ISWIyeeUEdmxLxoeK1IwjYqg22fnqyoV+7asMyDlBu+FTZZlRtLDIz5k4hyfibnY6OZC+785
	2oHii5YweQ3gTEO64wLEa7+5S+NJVg2P7SGQaKZGjQH/Poe2iiABKeS7LTbSUFrvSdsIY0DhuxE
	+GVjDXWVF5r34A0rUCzHRNEsp63l9HEXMtkqVkA/FG6IX2rBn6ElIFI9r7BINfyL6hAl0SoDWXz
	IjHPCfffkHtRBhWH4PE69udAk+O4xrRJGnboD1PJVx5UnjVLabiKF6REt/M9wnBGvuq6Tx+VYVQ
	wMCb01PKzefBHwSeIGT2k3FfFybyn9PKd3blctkwLZ8geoCAXCw9L2K2q9z4gVxzawNEJF5jgPM
	u1qdS4vDSbgCftCfRN7ENJVOc=
X-Received: by 2002:a05:6a21:7113:b0:3e1:8890:8400 with SMTP id adf61e73a8af0-4014b65cce7mr51758665637.15.1796287951936;
        Thu, 03 Dec 2026 00:52:31 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net (ec2-52-12-158-62.us-west-2.compute.amazonaws.com. [52.12.158.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c228sm23220398b3a.10.2026.12.03.00.52.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:52:31 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org
Subject: [PATCH 6.1.y] nvme: stop asynchronous event work before ANA teardown
Date: Thu,  3 Dec 2026 16:52:26 +0800
Message-Id: <20261203085226.2391725-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2026120251-paramedic-gauntlet-fe36@gregkh>
References: <2026120251-paramedic-gauntlet-fe36@gregkh>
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

commit 9b657c565984f28976b1e471e3ce2f81cc269238 upstream.

NVMe ANA work has several producers, including ANA AER completion,
namespace scanning and failover processing.

An AER completion can queue ana_work for an ANA notice and can
separately queue async_event_work, which sends the AEN uevent and
submits the next asynchronous event request.  These work items access
controller-owned state during asynchronous processing.

This issue was investigated and the fix was developed with AI
assistance (ZCode/GLM-4).

Fixes: 0d0b660f214dc ("nvme: add ANA support")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
[Yaohan: resolved context conflict in nvme_uninit_ctrl() because commit
 a54a93d0e359 ("nvme: move stopping keep-alive into nvme_uninit_ctrl()")
 is not present in 6.1.y; nvme_stop_keep_alive() still runs earlier in
 nvme_stop_ctrl().]
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Hi Greg, Sasha,

Here is the manual backport for linux-6.1.y.  The only conflict was in
nvme_uninit_ctrl() because 6.1.y does not have commit a54a93d0e359
("nvme: move stopping keep-alive into nvme_uninit_ctrl()").

Build-tested and stress-tested on 6.1.193 (KASAN + PROVE_LOCKING) over
25 nvme-loop connect/disconnect rounds with concurrent ANA state
transitions (4,684 successful transitions, 0 KASAN/lockdep warnings).

 drivers/nvme/host/core.c      | 8 ++++++++
 drivers/nvme/host/multipath.c | 7 +++++++
 2 files changed, 15 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index d3f4fd67a..8d5d7ec10 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -5173,6 +5173,14 @@ EXPORT_SYMBOL_GPL(nvme_start_ctrl);
 
 void nvme_uninit_ctrl(struct nvme_ctrl *ctrl)
 {
+	/*
+	 * An AER completion can queue async_event_work; drain it before the
+	 * controller's final release.  Note that ana_work has additional
+	 * producers (namespace scanning via nvme_scan_work, and the failover
+	 * path in nvme_failover_req), which is why nvme_mpath_uninit()
+	 * separately cancels ana_work after this point.
+	 */
+	cancel_work_sync(&ctrl->async_event_work);
 	nvme_hwmon_exit(ctrl);
 	nvme_fault_inject_fini(&ctrl->fault_inject);
 	dev_pm_qos_hide_latency_tolerance(ctrl->device);
diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index 3ed604c8e..98d2aa5fb 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -965,6 +965,13 @@ int nvme_mpath_init_identify(struct nvme_ctrl *ctrl, struct nvme_id_ctrl *id)
 
 void nvme_mpath_uninit(struct nvme_ctrl *ctrl)
 {
+	/*
+	 * ANA work can be queued by nvme_handle_aen_notice, nvme_scan_work,
+	 * and nvme_failover_req. Drain remaining work before releasing the ANA
+	 * resources.
+	 */
+	cancel_work_sync(&ctrl->ana_work);
+
 	kvfree(ctrl->ana_log_buf);
 	ctrl->ana_log_buf = NULL;
 	ctrl->ana_log_size = 0;
-- 
2.34.1

