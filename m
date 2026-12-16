Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436368;
	b=GcxmDmvY2suNwmB/SlHTGFM+CIRr2McEBcu7Tglh8/lAbGgdiYhZDPHXHDmAZSkfSuZU
	 yQF1Wz4eYDVYe+H+VTJFEzOTz61E7LUpROWqX4qPlq0UI+trnAhaLlIgnvxqqJYkXxwNG
	 qdARuEvaKc/AkcW7Hm+XJoA+HqXtUtUpBL/OUpJEou7Px4TrP4JiFYBRA62UPgZ/xp0xb
	 DisOT0D9rTtp4tk5cf23fEtZWphFnoHlSFEBWvVe0LSm3lXqs9x39FUhbSvU+cFd3J5iT
	 omm77xKQxV3/upy3IB3Uy+7mII954JR2sFZ3tsozJ8zFRiWrVL4q5ugmfzF9CP3RjhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436368;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=0IrTjD+wK24pGEMZdhO1hZZriAmhZ25vxqCx3Nf6fPc=;
	b=5jNlKDewwsQoLCjx6NNpHkdfd/aXasH2Tb2hX4xHqMYlzPk+TIuovZ7fUEr90nI0PYpj
	 RtrUlCDVidu6Ddq2Cxv93QuFDdyeZxJiwYKJK/n9p1EaP1GEWRNSoyPAJootKNB1rMJj+
	 y5PQhI0jATwzJEGIDFXDDsPi+9VPjCz7H3laqMmBPxqWNHcfcr8bEEKqQe894CZjhKsyI
	 0WmazCn3y6AhLIXcxxIpbEPCacPITl5FLh7PSUQIlf0sUb16czeqD0+xWNI1FUmPkVI5K
	 Q9L1mI521olcnmIgNPvIFfr7/QJeg+ARUM1rFr32DWfL1fdtfC0F7F5Nqh+aAqLuiGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=e3Zbqazn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD08606A320;
	Wed, 16 Dec 2026 15:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD08606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=e3Zbqazn
ARC-Seal: i=1; a=rsa-sha256; t=1797436345; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=dWp6pT8yr5yqeZt+uxCRAc15RujahlR89PoIrxc+1xDTbjQ2bk/7UM15mx6GTai/nakRvODrXWebFBDcHcZT6IeeiG2pA+FJXET4E1XI5IqUJb/pp7y9+SGhmiJcDlAnkgWC9s3vf3HWNSQ+sliw+jlG/IbeHI04QM65qZscGmc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797436345; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=0IrTjD+wK24pGEMZdhO1hZZriAmhZ25vxqCx3Nf6fPc=; 
	b=jASINRg2WejuauiKS7ZcjDVGJ2p3NWDJikKPakveHx7xxY389IGlyk9PG2UhENuHpkqyJCuo/PjW9TSHwi608bKZadJO39TfMkyOjTtehW/jIly+1xWQxgRlfooRvZr0Ukd23QYB79B56zmglk+/vRu5bzYAVrdl+Fhgo7t9Vb8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
	dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256; b=e3ZbqaznfnIopqy8H38Ikj4a7oF8JJFzzfHH6HYrPzcy9ednzeBK4ArJyM7sD1VxrQAFajaHlQDBdUcqkcAAC0edqrQSJ59HaRTwTOZfThVRn9NR8KPPQfemVFVUo2f71sedooA0WI0plFJpN1zz7X9zrfAVAw5i6FqqQvTOiTA=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=0IrTjD+wK24pGEMZdhO1hZZriAmhZ25vxqCx3Nf6fPc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797436343771823.1616362486625;
	Wed, 16 Dec 2026 07:52:23 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Subject: [PATCH v2 0/2] Fix drm_sched_fini wqueue stop race
Date: Wed, 16 Dec 2026 16:51:55 +0100
Message-Id: <20261216-drm-sched-fini-race-v2-0-ca8319d70f99@collabora.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22OwQ6CMBBEf4Xs2TVsMYqe/A/joS2LrBGqbSUaw
 7/bgkePk8y8eR8I7IUDHIoPeB4liBtSUKsCbKeHC6M0KYMq1ZZIVdj4HoPtuMFWBkGvLePeUqN
 0bYzZbSEt755bec3U03nJ4WmubGNG/RqeH890F5caGB0Yret7iYcin/QSLM4YzOdICokg4zoJ0
 fn37DzSvP7p1X/1RkLCfV1WzLVOmpujdbebNs7rdXqE8zRNX6osdnkJAQAA
X-Change-ID: 20261123-drm-sched-fini-race-9c1d2a8bbb76
To: Matthew Brost <matthew.brost@intel.com>, 
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 kernel@collabora.com, intel-xe@lists.freedesktop.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

We've been told of a NULL pointer deref stack trace in
drm_sched_run_job_work() on systems running panthor during teardown of a
GPU context. The affected customer reported that by disabling the work
items in drm_sched_fini(), rather than cancelling them through
drm_sched_wqueue_stop(), the crash would go away. The reason was that a
job could persist beyond the wqueue_stop, since they can be re-armed by
one of the other work items being processed on a different CPU.

Upon looking at the code I realised that drm_sched_wqueue_stop() was
actually broken in several subtle ways that go beyond just changing
which function of the workqueue APIs should be used.

Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
---
Changes in v2:
- Get rid of flawed pause_lock mutex
- Use SRCU to define and sync with a critical section, and turn
  pause_submit into an atomic tristate for running/stopped/teardown that
  prevents starts during teardown
- Add patch to fix up the only other pause_submit user, which is Xe.
- Link to v1: https://patch.msgid.link/20261128-drm-sched-fini-race-v1-1-9803ee8aa8b4@collabora.com

To: Matthew Brost <matthew.brost@intel.com>
To: Danilo Krummrich <dakr@kernel.org>
To: Philipp Stanner <phasta@kernel.org>
To: Christian König <ckoenig.leichtzumerken@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Boris Brezillon <boris.brezillon@collabora.com>
To: Thomas Hellström <thomas.hellstrom@linux.intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org
Cc: kernel@collabora.com
Cc: intel-xe@lists.freedesktop.org

---
Nicolas Frattaroli (2):
      drm/sched: Prevent wqueue from restarting during teardown
      drm/xe/guc: Replace direct pause_submit access

 drivers/gpu/drm/scheduler/sched_main.c | 58 +++++++++++++++++++++++-----------
 drivers/gpu/drm/xe/xe_guc_submit.c     |  2 +-
 include/drm/gpu_scheduler.h            |  6 ++--
 3 files changed, 45 insertions(+), 21 deletions(-)
---
base-commit: d12827a002b365044301cd9900a879c7f3a4bc86
change-id: 20261123-drm-sched-fini-race-9c1d2a8bbb76

Best regards,
--  
Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

