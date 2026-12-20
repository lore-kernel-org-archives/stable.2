Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804799;
	b=02z9HkJw7qwQYWXlayMSt6F5yc5lb9syKmrYw2Wy3wsbdUBGF+L9NMYlsMyQyAQvK4Fn
	 dQHxW9HQHO51lq60fh2HpqwwtRnneojto2RFmFkoSHskb9Y0Hn79/pa1S77RZBUk2kSO3
	 p75JstYAz1+XtYfpyB1BhN4ys955yn0Kn+gDqwpipWLV/KVQ3b0q6AKD0n0ycq0kk+Cyf
	 7WD+7mV3Q388qh9uwU7hMm0+DfIN09VdJsozSAKGF+0CbsTHPtAyC5R0bujalAt6JPQUQ
	 sPAflZnrlCAE3WKf+xhiMUpvr1u5MNyHW7EbF0zKNheQXIo2TGfakJgWUe2R0+srr4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=UnwQBKiQdf7/UGFKhmnkgglEtEfRsUHrVtRohgERBdQ=;
	b=gjupFo1ft5R2Fv7790Wf7+Q58CG1IWSmOpIfsmj3Q7WQ3KUhjUOMQ8jwamCtswe63/XK
	 5CQW3CIKcCxTcA12nDtJM8W45eCUKrPQVtMcjcr5PMGFapM/ns2q/BcQdIL/Ph12NiTwv
	 aa6s7gk9M5BYgxVs36nf3S6+FFGbz4I2hf9H1aJ9AMgc3OGrGaJt3eeasUT90D/V+gIqQ
	 7MWbZRIu+0Q4SN42cA+Ckmdld+Kdzz7+spZdKaI6CGqBnMesQrJRimgwTyVJtq6fR1wH1
	 4JJvwD2EuoDhttwse46aDi9PDKIizBikq8wbM8sM44ueF0KGil/l4suAvMlbytjYcDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6MHVjCe;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD837606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 22:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD837606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6MHVjCe
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1556145f8f.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 14:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797804797; x=1798409597; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UnwQBKiQdf7/UGFKhmnkgglEtEfRsUHrVtRohgERBdQ=;
        b=x6MHVjCe9tBHa95oqYRHMBP+RLP+xo0SkyEhxjOizgL8KSYEVnDVFK2vu26rlQClHc
         BDnB15lElM2d2RSK7iayrJi15pwymIKIbSIYNFEDzQSQemY08jRggUNq/4ObufImcosD
         43pk/sSyJTi47ilDgEazWnb2zgqep+n/ZC20g+/ebXnnHTPg99MDXgaLBkLb42lyWMbT
         cLWrrmn4Jv/iSUzsTcSXsUWUOD6QkZ9my/qcHrDmqbfSoBvssjrOotN841ob4muWoIsO
         MLjodVS66YuRIGVAW+ZhKogItibu2Xuh65cZUvetze22KXkmbxUL0jA9EsgSHFbQvSb0
         vceA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797804797; x=1798409597;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UnwQBKiQdf7/UGFKhmnkgglEtEfRsUHrVtRohgERBdQ=;
        b=R2sqv+ubs5TJjYu+5J/Mhw2jpvUGfoR6V4h40PdIhE9xvkOh1EIBT3Ajdxq2DThoJ0
         c698Cw3u9fxXaH5wdvdXLLzvTDM6XbtEC5oZF4iZiwSjXaX0tahbNlYSZ0cOOBV4eg9/
         oJU1pofL3kIbpd1PuNUmO9Vwco72j/NZlS26LzPirX0CcYhD6yPxmbefEgt7gKzCrc+u
         o/yRWDI2eBLUmtLGFAv1Z6GwEbI+EoPOCtMwuFhl+/48OyVZbHfKPCkTbfsDdRddut2K
         IGUJ/Ddh37NeDsEVyACyfdXt8pXhTzU0VFK459Vxspig7Ho46XBGlQ2Iblk9ZewVaaJp
         +hYg==
X-Forwarded-Encrypted: i=1; AL+hErFGE1DjpiGxmZKXSuiglI5+sh8Zzo0WQeCk065o+FSfEpf9wzF7I5/Kw1SKDVZG3nRwnu4rP9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXHLRsjCDJx7cqYD8+7dPG22ZPz+yVkfHgAnkprpg+mXCVa1C+
	17TEZoDt8g8L/AtMfhA8P9sFCEbU0lcTvIZtDf1gQbFDY4TaosYn3QQb
X-Gm-Gg: AZFdTZehTDF+OqjwePoQjzF6Gk9r4hVmNkBlE3khRxZqpkij8/cVWUiCwdepLzLILGo
	2tU87OLnGWm3fXhf6UxgqCwiSwszL0TYeewRQ/My6Sy/9znUvFwCCwpCVayFu4V2zpueZiP2z2/
	S4K0ijr0PJxf68wfxeDcx1ZW+FWR/Jsv7AThxH9JuJ/VmQYppSyK3DaV09bq/I55R1zTskeHIfc
	NZHJW3Xs11Pt9JnKn4f+dt3aOVK3bofIyyZsIfu8H5ucRoorSJu4qEZcvkMoCoz9hIZE0On0OYQ
	V/iAqVrMqp9w4N9RCamfEwjuqVHmi2llIyNuIv2PIfcDEgawsoVF+NxN3WTAWP5vQgIrMRmp3le
	ZOAp7Z/NbRO5BlNFbv+r+VHVMjPBQRI483C784fX7/iT4zXdx7Z9FAnhahX34dwAqfCfgqPg5iX
	EaVIJ84xBXF42tlXu0oU0zTLmdZNY9malKwjYg5PAIgPs1vt4/Zw6Qovvj0/fMLAOteVHlZWUqz
	tbN+Ia/RAbu0hAt2VWsjQhLkMYfAYaBEz4ZpmHdeLwSUxfy1TozA0l4a/2k7Wr/Zu+ks418sIN2
	TOPtW4OtJTXNDYbKkc4cAuTW92J269VxZEN+d0+nUj09cl7kTdqeE677zAV1/Ji3hOw1XOzv4cX
	5mjxGRT2c9U/DQNwq/vGNZNNfBxXESWuk21YRvmS0Ymgc8UvHw/lRq3Hmm1aLObwGUp8V2qos
X-Received: by 2002:a05:6000:4509:b0:4ef:d34c:b815 with SMTP id ffacd0b85a97d-4efd34cb9f3mr1265891f8f.31.1797804796945;
        Sun, 20 Dec 2026 14:13:16 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:13:14 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Subject: [PATCH v3 0/9] drm/etnaviv: Report GPU clock changes to userspace
Date: Sun, 20 Dec 2026 23:13:10 +0100
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XOTQ6CMBAF4KuQrq2hw1905T2Mi9JOYRIFbEujI
 dzdgibEBcs3mfneTMyhJXTsnEzMYiBHfRdDdkiYamXXICcdM4MUSiFEydF3MlDgzTByY/HJvZU
 KeQGYg6gzU4Fm8XiwaOi1wtfbN8flMfp+G7bkfG/fa3kQy/TXA+leTxA85XleGFWiVFqbCzXyT
 vKo+gdbzACbA+K060B0MlVLjE8XooI/Z57nD3+bLjkaAQAA
X-Change-ID: 20261116-etnaviv-gpu-freq-trace-52e421b3f72d
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Christian Gmeiner <cgmeiner@igalia.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3

Userspace that converts GPU cycle counts to time, like Mesa, needs the
core clock rate a job ran at. The thermal cooling device can change
this rate at any time, and userspace has no way to learn about it.

This series adds a JOB_HISTORY ioctl that returns the last jobs of a
file that are done, each with its fence and the core clock rate it ran
at. A trace event reports the clock changes.

For this a job must run at a single rate. Today the cooling device
changes the clock while a job is running, which can also hang the GPU.
On a GC7000 rev 6009 I toggled the cooling state every 200 ms during
glmark2 runs and got 25 hang recoveries in 24 runs. So the first
patches fix the event handling and the cooling device:

- Patches 1 and 2 fix the error path of the event allocation and stop
  the IRQ handler and the sync point worker during hang recovery.
- Patch 3 fixes the GPU state after a failed init and after unbind.
  Patch 6 uses this state to decide if the clock can be changed.
- Patches 4-6 change the order of the cooling device registration,
  skip requests that keep the clock and close a race with runtime
  suspend.
- Patch 7 changes the clock of a running GPU in a sync point between
  jobs.
- Patch 8 adds the trace event.
- Patch 9 keeps the last 256 jobs of a file and pipe in a ring buffer
  and adds the ioctl to read them.

Tested on GC7000 rev 6214 (i.MX8MQ), and with backports to 6.6 on
GC7000 rev 6009 (i.MX8QM) and to 6.12 on GC2000 rev 5108 (i.MX6Q,
FSCALE path).

Link to the Mesa MR implementing the userspace side:
https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46538

Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
Changes in v3:
- New patches 1, 2: fix the error path of the event allocation, stop
  the IRQ handler and the sync point worker during hang recovery
  (Sashiko)
- Patch 7: the cooling device only stores the new scale, the next submit
  queues the sync point (Sashiko)
- Patch 8: compute the FSCALE rate without rounding (Sashiko)
- Patch 9: limit record_size to 4096, always return the oldest record to
  a reader that fell behind, document the order of jobs done in one
  interrupt (Sashiko)
- Link to v2: https://lore.kernel.org/r/20261219-etnaviv-gpu-freq-trace-v2-0-3cbae1b35172@igalia.com

Changes in v2:
- Patch 1: treat the GPU as in an unknown state after a failed init,
  compare the states with > (Lucas)
- Patches 2, 3: add the R-b of Lucas
- Patch 4: take gpu->lock for the whole init, for the hardware suspend
  in the runtime suspend and for the unbind after the runtime suspend
  (Lucas)
- Patch 5: change the clock in a sync point instead of holding back
  submits (Lucas)
- Patch 5: the perfmon sync points drop their own submit reference
- Patch 6: drop ETNA_CLOCK_BUSY, move the flags out of the uAPI header
- Patch 7: replace the clock history with a per-file job history
  (Lucas)
- Link to v1: https://lore.kernel.org/r/20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com

---
Christian Gmeiner (9):
      drm/etnaviv: Fix the event_alloc(..) error path on a failed runtime resume
      drm/etnaviv: Stop the IRQ handler and the sync point worker for hang recovery
      drm/etnaviv: Don't set up a GPU on resume that is not initialized
      drm/etnaviv: Register the cooling device last and unregister it first
      drm/etnaviv: Skip cooling requests that keep the clock
      drm/etnaviv: Don't change the clock of a suspended GPU
      drm/etnaviv: Change the GPU clock between jobs
      drm/etnaviv: Add a GPU clock change trace event
      drm/etnaviv: Add an ioctl to read back the clock rate of jobs

 drivers/gpu/drm/etnaviv/Makefile               |   6 +-
 drivers/gpu/drm/etnaviv/etnaviv_drv.c          |  21 ++-
 drivers/gpu/drm/etnaviv/etnaviv_drv.h          |   2 +
 drivers/gpu/drm/etnaviv/etnaviv_gem.h          |   1 +
 drivers/gpu/drm/etnaviv/etnaviv_gem_submit.c   |   4 +
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c          | 209 ++++++++++++++++++++-----
 drivers/gpu/drm/etnaviv/etnaviv_gpu.h          |   6 +
 drivers/gpu/drm/etnaviv/etnaviv_job_history.c  | 158 +++++++++++++++++++
 drivers/gpu/drm/etnaviv/etnaviv_job_history.h  |  24 +++
 drivers/gpu/drm/etnaviv/etnaviv_trace.h        |  67 ++++++++
 drivers/gpu/drm/etnaviv/etnaviv_trace_points.c |   9 ++
 include/uapi/drm/etnaviv_drm.h                 |  49 +++++-
 12 files changed, 511 insertions(+), 45 deletions(-)
---
base-commit: 078561e859fc2ad49dd792a5e8a96606664dd236
change-id: 20261116-etnaviv-gpu-freq-trace-52e421b3f72d

Best regards,
-- 
Christian Gmeiner <cgmeiner@igalia.com>

