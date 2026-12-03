Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287943;
	b=ImfTAZue+iFi1i1jCI2WIyoV6gga32zu1gadmplysRrn5R9A9g1rwFRO/Fvo5m3V0V7b
	 nVdPx3bFRxZDtOTZKuthaoeKA3mTrwYuKrs2+LXROyfaUgKHNpsqlNJ4zZUC/aVVr+DhJ
	 hXdvK/6puieK+7Hhnb1jBSKCSCHm3qkEbT4dKGcgu5lGptFJHSihie7gum0Fr12aFDF/Z
	 UV0SWzLTpYyY7xVdvb3G3iXfMUthd2gvbULUsx7Xk9S1QXKcHdiKugwTFfwGJk4NyYOjA
	 q4oJnH5xenT8rZFsJe/q1mIjVlxvTr3S1cRvjVyVtKN6tBln3iV9TLD9JCKS98/p4oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=afSaqYRKpQpL/y4dJQvHbDav+qzCUaNjpzfyweArD0g=;
	b=aqPT0qNasPuB4ZfZCrgEv/bKa+R0rzTZTEijQKhvbPJOW9wBX2Hwde9SI34HM0Q7qXf/
	 9bTumbhTviYnlzuEoEj4sBBaQnt0qF62V9sdZYBEzIBMn0vObvWg5IMVpEYAlFdPMuhlq
	 n297pVj9kfI5p9GQh750wyGipaznwc1uAga279SBRBbX7BqsANl6GtHwiVcMTeMjmKbqq
	 3WhFdMZYnzcOTPjLMWd5r2fza5pvOEZ4iQ3jCh4IFbcMu+Mn7oyhjt4cGMv9ux8TzR+wm
	 zRVHBYiQBXD5zTlQt1hTVpttUTGMVQ4KEmeoTYisLjA7yB7vuATAyWbQeqQzJOG7NnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sK9D91IR;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE94606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 08:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECE94606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sK9D91IR
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a06e79e152so6830852b3a.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 00:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287942; x=1796892742; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=afSaqYRKpQpL/y4dJQvHbDav+qzCUaNjpzfyweArD0g=;
        b=sK9D91IR4vO7gBdQQ0NILYYBlnEZePEIOXs2pZ1AISx5iApjFEE9eBf+mgiITTOGU1
         KvMtpd1mjoQBTHdlNo69+Ex+8zytfIsAC680SZms9l9OlAusy28RYQ5NN04ePOMyw6Wa
         +fhuaHWV3wkW3OBcxgb2nZjYvHQPq4wiQpH87gn7zojlYaEo/8re/imDQosABZK1vxrQ
         vOTwK4b0UvZP556jjkIz1jeiXNP/x/muc7QXTCiRlBFZebGxTn+UwHkA2jsjFMHg+G6E
         ITSNqhAohyhq9exGFb0lmJGeGDdbDx0kd6Gm5lc8brhTDDxQfzjrlhtqvJYPN+gsfTPm
         gwUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287942; x=1796892742;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=afSaqYRKpQpL/y4dJQvHbDav+qzCUaNjpzfyweArD0g=;
        b=xl7Vh8K4InprFLABLYZAaRZUWWLvTbv1QDeg+Ld5QR0R4gfCulRUwCJHJb0LdX4oP2
         Kbi+OFhbIKgSDwIKVdJSgGHsYQD0jWj7p8hLgBiKgyqoZzlgppVrpBZAdZ+GIc91/Haj
         tFXaOO7IJSyDX77bkaXihCMKwn0vPWKPVJclJC7KVk0+RS2DSes43gZS2hp+IC0E8aPF
         L2LlHNxCLJXQZCP5xBc+e23NgezEVk4hC3bqxdT8FEeoz6pAPopA2dPITrpVQ4Q3q9XC
         AHqWm87LsjxQbidtJWm+yUYVfBvY00sRvdwKTkVBRMaLZcwUAwW7nPgG8BeYsvzGoJPE
         qb4g==
X-Gm-Message-State: APuU4Z+Z4RMWYa6SnCID3k3z+MwXUgPS5oZCpXLbEKGift6dX22B9xuO
	wUzIwr4Sw06yeHOxmVZ8Hukk9tQ33eyfb/rvUb387eSs7PGi7ulDcTrV/GAmn6IADZwR2w==
X-Gm-Gg: AZFdTZcgRsH+5vu7FDtPrZ0utBfdgGq4tuDTigipY3+cem/OdGl8VetCrCHGb+kDh7X
	ch/1VK59U5l2TeQoZ3SOWUZRLCVdYVXh73nTj/tslvXN5oHUmn2ihRXuoKOXHPDaUFk2dclg5Kf
	StgCPdb3pHrLnY639c0l/7Lzhe09QkaeLDSgd3ZXhLJwpJD09DWN2rICRtFkpewXv0TOx5HektU
	1+gDgImXRMd7/dx5hI3f5wNwzcxrAzZJMqZq6z+5dA821Zl53DyNYB8lH//pMjwiYBlfNSdRVbZ
	BKZKyMcJEQSvSSBfMrTyIoIWLprgqIBVkjPxnwDLulXwBLIUTwgbzhGSmu9+i0VPek6znGvlTv4
	PFEBp1tZFQBOylbN3Z3MZ2sXpqgcA2R/poA4iU3IHpYERl3UHhkoq7xSti5rnOmVBEzA0nCxCNj
	xfdIx+r8/CHDs7XPVeepLAV7bihdcCqBXvmD+jwsQu+7jnn0dFKIjnvst53E0mTubBx2JgoiQSR
	vGcQ2b4FB5TfOyBizswsReAYA4KU42kYQMQ5313mWSU7BL8DAf8xi/5CIlx2Cui7H1HILElvm+c
	LdM4h8YO+pWTQ6hwd0s5DKTUR4RdKw0RlwS+Dy6bcRTXuoTqS6Ns1dXJ3oENKkAli8cfeK2A3W7
	QrwqN1tFJtA71Lnd8U6Y1iJBEebmfi/CAMkWmOuVOFiH8s0ZQ30PRufuHvUPicVC5aI99CPPEAy
	1j2Iyy6X3N7ynSRU/E8LJ8NONE7DC6cfIp0wCvQAGlhUp6
X-Received: by 2002:a05:6a20:ce49:b0:3f9:9897:4ac with SMTP id adf61e73a8af0-4014d964b2amr41085960637.60.1796287942089;
        Thu, 03 Dec 2026 00:52:22 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net (ec2-52-12-158-62.us-west-2.compute.amazonaws.com. [52.12.158.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4d7basm22744688b3a.21.2026.12.03.00.52.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:52:21 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org
Subject: [PATCH 6.6.y] nvme: stop asynchronous event work before ANA teardown
Date: Thu,  3 Dec 2026 16:52:16 +0800
Message-Id: <20261203085216.2391532-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2026120251-gaming-frenzied-7095@gregkh>
References: <2026120251-gaming-frenzied-7095@gregkh>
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
 is not present in 6.6.y; nvme_stop_keep_alive() still runs earlier in
 nvme_stop_ctrl().]
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Hi Greg, Sasha,

Here is the manual backport for linux-6.6.y.  The only conflict was in
nvme_uninit_ctrl() because 6.6.y does not have commit a54a93d0e359
("nvme: move stopping keep-alive into nvme_uninit_ctrl()").

Build-tested and stress-tested on 6.6.163 (KASAN + PROVE_LOCKING) over
25 nvme-loop connect/disconnect rounds with concurrent ANA state
transitions (4,649 successful transitions, 0 KASAN/lockdep warnings).

 drivers/nvme/host/core.c      | 8 ++++++++
 drivers/nvme/host/multipath.c | 7 +++++++
 2 files changed, 15 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 17f511362..730476b37 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -4484,6 +4484,14 @@ EXPORT_SYMBOL_GPL(nvme_start_ctrl);
 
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
index 923c00c04..26af8a75b 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -1107,6 +1107,13 @@ int nvme_mpath_init_identify(struct nvme_ctrl *ctrl, struct nvme_id_ctrl *id)
 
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

