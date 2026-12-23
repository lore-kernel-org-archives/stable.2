Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.180.142.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029406;
	b=k3W+oPRjHcajrFS3+kuEJ7J+sE9ZVQRXLMVxxjIRQHGfZFV9IhjcELyaaHg0y+/URQHC
	 3WF0xsc6BSVtrrPJzXBIQP9WmTucmZGGmVFD0GXWi8jLtcChy9hE49JmJ6QfR3w73HuLJ
	 sAzzqq9vcRaDpbda57epGJsY9zrNNcNPv4iV8w7eNEDq3RE99+eF+7UpZNdiz/VXZW1DS
	 NjOoJ3bs32PwRX73q50iNXP8LJ/EW/yzYQiF9eVb3uXjULG6CiMYobSb+fr4tNux0fHgH
	 n+QDFMJh9h18Icb5fCyb4nmwgqRLtGL+VNk9ZxIt9RjlnMa59nIOAC3J398/1YcXCGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029406;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:Thread-Index:Content-Language;
	bh=bkz7hwHfYcERDldNWMkVFIk2Imtwc8zIQ/2H0MxDf1E=;
	b=RygFSSG8RFnLPMSkDx06fiTy/BTcWTjqW99U/IXw5mOseMmXqsqgnE55e7FNN4ycvCaO
	 d0OTu/DR9oWil3A//YO3WEpYFqfGeUVqGaI5FIgGM6vGe8dPqN9vY+Kw9MbUWicTIAYMb
	 hugw/CaoBzjnfPnYDC+JhdDPgYZTdf/LikPdw04HNvF9pk5ZNVjVKDAM2Ye7yU/M5T8gX
	 h07XRRv+0W1ily6THC5HDoR04FNKc/zzf1o+H0h/5YFYiWYKFjJtreDhhw80c2nDT3qfJ
	 pi1xsaEoQsS2UHoGYEQ+Jb5EMdSIAeVOD16Y8P3gs+3I4yrosK77iTnhwjot4eW2BRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=onet.pl;
	spf=pass smtp.mailfrom=onet.pl;
	dkim=pass header.d=onet.pl header.i=@onet.pl header.a=rsa-sha256 header.s=2011 header.b=pepxNjg5;
	arc=none smtp.remote-ip=213.180.142.42
Received: from smtpa42.poczta.onet.pl (smtpa42.poczta.onet.pl [213.180.142.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E45E606A31A;
	Wed, 23 Dec 2026 12:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E45E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=onet.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=onet.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=onet.pl header.i=@onet.pl header.a=rsa-sha256 header.s=2011 header.b=pepxNjg5
Received: from DESKTOP (83.29.53.156.ipv4.supernova.orange.pl [83.29.53.156])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	(Authenticated sender: lukasz.michalski@onet.pl)
	by smtp.poczta.onet.pl (Onet) with ESMTPSA id 4jvWhB05WPzkQw;
	Wed, 23 Dec 2026 13:36:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onet.pl; s=2011;
	t=1798029393; x=1798374993;
	bh=bkz7hwHfYcERDldNWMkVFIk2Imtwc8zIQ/2H0MxDf1E=;
	h=From:To:Cc:Subject:Date:From:To:Cc:Subject:Reply-To:Date;
	b=pepxNjg5dlVwFO1YvtOzx/ElXfHb56T2US6uvb4Z6UFpuBuTMQXd0Ysy+HtawWz37
	 lk6aNdiFbe7zHI//HBuFR9k7dLTs6KThMoATuFFD5xhkxBO1F8pKmHroPSnoi1i4PD
	 S3mMh5kk6UWv8sV/szJaXWzJVksLMz+PylZ43hWY=
From: =?iso-8859-2?Q?=A3ukasz_Michalski?= <lukasz.michalski@onet.pl>
To: "'Qiang Yu'" <yuq825@gmail.com>
Cc: "'Maarten Lankhorst'" <maarten.lankhorst@linux.intel.com>,
	"'Maxime Ripard'" <mripard@kernel.org>,
	"'Thomas Zimmermann'" <tzimmermann@suse.de>,
	"'David Airlie'" <airlied@gmail.com>,
	"'Simona Vetter'" <simona@ffwll.ch>,
	<dri-devel@lists.freedesktop.org>,
	<lima@lists.freedesktop.org>,
	<linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
Subject: [PATCH] drm/lima: tear down the PP entity before the GP entity
Date: Wed, 23 Dec 2026 13:36:24 +0100
Message-ID: <000401dd92da$3dae1e90$b90a5bb0$@onet.pl>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-2"
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Outlook 16.0
Thread-Index: Ad2S2fXJIi4DnrXkR8qc7uIukuAGUw==
Content-Language: pl

From: Lukasz Michalski <lukasz.michalski@onet.pl>

When a client goes away with work still queued, its contexts are
released with the GP entity first and the PP entity second.

When the process is exiting, drm_sched_entity_destroy() gives the GP
entity up to one second to drain and then kills it. That signals the
finished fences of all GP jobs that are still queued, with an error but
without running them. The PP entity is still alive at this point, so
the PP jobs that depend on those fences become ready and get scheduled.
They read tile lists that were never written, and each of them ends in
an MMU page fault:

  lima f9200000.gpu: ppmmu0 page fault at 0x302b800 from bus id 0 of type read
  lima f9200000.gpu: ppmmu1 page fault at 0x302b800 from bus id 0 of type read
  lima f9200000.gpu: pp0 task error 0 int_state=0 status=1

It takes a second client that keeps the GPU busy, otherwise the queue
usually drains in time. It first showed up on Android, when a client was
killed while the launcher was drawing.

Release the entities in the opposite order. The PP jobs are then
cancelled while their GP jobs are still pending, and nothing is left
that depends on a GP job when the GP entity is killed.

With five clients killed while another one was rendering, the
gpu_scheduler trace events show 50 PP jobs that ran although their GP
job never did, matching the 50 page faults in the log. With this change
both numbers are zero.

The bug was found, analysed and fixed with the help of an AI assistant,
which also wrote the reproducer and this changelog.

Fixes: a1d2a6339961 ("drm/lima: driver for ARM Mali4xx GPUs")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Lukasz Michalski <lukasz.michalski@onet.pl>
---
Tested on real hardware (Mali-450 MP2) on v6.18.39. Not tested
on mainline, where the code involved is the same. The reproducer needs
nothing but EGL and GLES2, I can send it if it is useful.

 drivers/gpu/drm/lima/lima_ctx.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/lima/lima_ctx.c b/drivers/gpu/drm/lima/lima_ctx.c
index 68ede7a..ac4bc86 100644
--- a/drivers/gpu/drm/lima/lima_ctx.c
+++ b/drivers/gpu/drm/lima/lima_ctx.c
@@ -45,7 +45,12 @@ static void lima_ctx_do_release(struct kref *ref)
 	struct lima_ctx *ctx = container_of(ref, struct lima_ctx, refcnt);
 	int i;
 
-	for (i = 0; i < lima_pipe_num; i++)
+	/*
+	 * Tear down PP before GP: killing the GP entity signals the fences
+	 * of jobs that never ran, and a PP job waiting for one of them would
+	 * then run without its tile lists.
+	 */
+	for (i = lima_pipe_num - 1; i >= 0; i--)
 		lima_sched_context_fini(ctx->dev->pipe + i, ctx->context + i);
 	kfree(ctx);
 }

base-commit: e51ed5144bffe60cda785c4f4cf1538450211eda
-- 
2.53.0


