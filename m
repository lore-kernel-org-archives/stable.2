Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981390;
	b=x07ai9IYgwiMVDhDMxVYZuqbeZXP7a1pMCkxG6skS3s8sK899uixB/zXgvyUrhpbiERE
	 8wxsDZwDasIM9Qdnkz5v4hnVU6cnM5aNX3b/xqxTLDpQ9b+AA3FSiiZWlj3EgLKaNmECT
	 xnw93hC6KuNY13U7hFC/F47mZJaqSbxjHlNgU8Z+rwUGt+IOlgLIz689zN2FM7ZwwVXC5
	 4rA55IzGdqqaUrrrfhtSZLbOE7Xoj4bZ3zlAVBFHcxK9kMdVhYWkscO+LQGyMtlA5uYZK
	 eKVu3Ip4BbpDzjD4s14OnTesEFaF1ABJvJ3QZXfF+YL1I0u1/q5LSx3JDBdOOShVqag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tCk47kcgMGYuoKTko0aSB21jHJAjwTwS+g//5gH/S2c=;
	b=4Gznvd+sdSup72SaKveyV/Y5WEeDhOtUfhld0/WFgk2hbZycs/2BixPnDqHR+IZ69jRh
	 LY9XbFPMsTto4wrV3yRrblN4YVm9/PqRhi6rR8Xw3EgJLOlrXQOJdMWjXVmAmIQPBL4D0
	 CGqoN7TuZCQ8xpR9QmZAAkZ8CD9WnTnuS9tOODLpuLCQtiVUqiHnupWn1aHFbiM2wSyRk
	 0pCS0ilgWx/MAaiD5Zo7TwyOcVlgYe09RsZzykWLCk6e+M/vkoW6R6uXcGkoqxdG1NzFZ
	 o8eVJ8QEr8aPvJpkQjtLei7xYXOs/DmYRJGZbG8ak7vW5jmZi+XmfPEwdmiPNzjUd/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PyYXmBqn;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998CF606A33F
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 998CF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PyYXmBqn
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3875618ad88so44534eec.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981388; x=1797586188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tCk47kcgMGYuoKTko0aSB21jHJAjwTwS+g//5gH/S2c=;
        b=PyYXmBqnLjC614cRSzmGHPpV1tt5JsGs/ja/b1iHmDzxxoOY8T6s4rhPPiPJqq4oUK
         2KWCnJ22o4ktzikTQONpdGCGTtwZw12b0hID8UxBpcGXv4NdXFCY3g7bDzDGjgHevcBr
         6/NFph28qhdBhvTDyp07lxR0RX9kLa8oQoEtOTGE1uZh2Ed9gOirmnoxgdrw7bZXRwlf
         fapfXoXsZjnB03GLNbLyeL+MHcVoIYrQ8Vz7dgSnsqc+6IahbO79kJj5A+jAs5RY5Bav
         OLMMnYgxCcXPbzxrX8IMuRafCe73EhF8Lxw1rSmY7gaHzE9qWg96yS27HH5SeAZaxBm0
         6Dqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981388; x=1797586188;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tCk47kcgMGYuoKTko0aSB21jHJAjwTwS+g//5gH/S2c=;
        b=jTcyekMMNNgIeS5i9lHbevnrscK3JXjXjl/UIdBLr0HCgKYMG8v6d/jUjxjSsGjc2S
         Ln07rZobEGEPteIPU0yebQci4FxU5gIz8OWPpnE6cqZlpIoeN0nSM3UcVYrp+GMeEp6d
         LWMYcesldM1duRwBnP7Xit3jVwezPvtvHVOh6inMhpqFIBZQ7zpMib2z3Tv8MAXFnhWm
         9sN1q2gLpfoaL+CcsDCeBByY/eMyHaLV+LcTNlpcA1AbThwWa/W8M+U8pXQhUx8F2QB1
         VS6QQXUu9wCEH4xBdsJbSOwVUKMrjn7F97JQDWOUlkSTWWYpWjnMUk/nn1nEm61bEoUe
         9sFg==
X-Forwarded-Encrypted: i=1; AL+hErFz7YNxuJtPWlmYnvo/zmt8h2qeXxpRTM/0WOHi5LI9f7aqqckybxKiI0u1tW5XWYL+LZ7lH+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEo6TMj++RLRisqVmknkuHlTxWR9XVCtodsWds3faS75JUX/+Z
	TpEO9l5DQFO9yKTT+GCuizA9/VgFWnMzljcVaRfLCH+YW1aNAl6q/WUK
X-Gm-Gg: AZFdTZckH7a4w83LXstF/8iGeL8VGlF2kIFgXiyegurieui6C4ZIQkmWKCq6r0M6cOy
	M5i59ui38mT9nnnEVerDt7exgccBnwmFc+0KxgFJGT3Yhua7P9A3fsWDylbufygTbrH5qu8Ufac
	aFhxJ4d7ukiCt7R/P9qd6pKhjsboFhM+IXUrmld1Jne7RQcReUfsUICvtRt6anG7hQXPmT/gUqn
	OaQBbhrCzGr9fyU4STER4fgMxUD64D1jI7sbal1aJ2E7/sKe38aJZXdxW1jrsTXsslFFjI7vEBM
	THLK19e+hsjILPibAqP8T5/2Cal0NJf5u+MKptzt36qZIZ0NxJWUZs5ILyTLeAIuT+cEqUEZB1d
	ZlMB0EzsGzToQeTvCcIPp6zDjdesIMFKTNgD8T6cBqt8cq0UozGuroydmjpmgCcxzZEfvt5S2dk
	vpwGngfigetATAmGvW+si1FM5n4TfFFhgmImnr00LhNaBav+QoCLQC2g2FynI1z74XCjeSFfFWd
	g4I+jrjvPrpbYX2JPmXCZLFX6TU8Usnb5CgcwoAsnIiXSfl1lTmjaD98wxOVgbBITWwPZaYW4oX
	9pBUGM1+H5aJOxy0ALWDVrmehRkiNSE3+xvQfJDL6mtV8mtJkRESRxvdT9aMpw4L9n1XdGaXR8W
	M3Yo0bFADFP2NdmleaVAlbsiJ
X-Received: by 2002:a05:7301:144c:b0:385:1a45:47b3 with SMTP id 5a478bee46e88-389e35d0af1mr2614514eec.1.1796981388259;
        Fri, 11 Dec 2026 01:29:48 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773cf81sm3862109eec.7.2026.12.11.01.29.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:29:47 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Anna Maniscalco <anna.maniscalco2000@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v5 0/3] drm/msm: Fix VM_BIND job, queue and entity lifetimes
Date: Fri, 11 Dec 2026 18:29:36 +0900
Message-ID: <20261211092939.789-1-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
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

These fix what happens to VM_BIND jobs, queues and entities when the
file or a VM_BIND queue is closed while jobs are still pending, and
make the VM unusable when a VM_BIND unmap finds part of its range not
mapped, e.g. because VM_BIND jobs of different queues ran out of order.

Rob applied patches 1 and 5 of v4 to msm-next, so this is based on
msm-next and carries the remaining three.

Patch 1 handles an unmap error like a failed map, and checks and sets
vm->unusable under mmu_lock, so that the maps of all the jobs that run
after the VM was marked unusable are skipped. Patch 2 makes a VM_BIND
job that the scheduler kills before it runs apply its queued unmaps
before it drops its references to the unmapped objects, release its BO
pins, and mark the VM unusable. Patch 3 destroys the VM_BIND entity
when its queue is closed, instead of on the final put, which can come
after the VM's scheduler has been torn down.

Changes in v5:
- Rebased on msm-next, which has v4 patches 1 and 5.
- Patch 1 (v4 patch 2) reworked as Rob suggested [1]: the tracking of
  whether the map that an unmap undoes has been applied is gone. An
  unmap error now marks the VM unusable, and vm->unusable is checked
  and set under mmu_lock, also in msm_gem_vm_unusable(), which Sashiko
  pointed out in its review of v4 [2]. The ioctl error path is left as
  it is in msm-next.
- Patch 2 (v4 patch 3): rebased on patch 1.
- Patch 3 (v4 patch 4): unchanged.

Not addressed here, and older than this series:
- With three queues, an unmap can run while its range still holds the
  pages of an older mapping whose own unmap is queued on the third
  queue. For example, with R mapped by V0: J1 on queue 1 unmaps V0 and
  waits for a fence, J2 on queue 2 then maps V2 at R, and J3 on queue 3
  unmaps V2. If J3, J2 and J1 run in that order, J3 removes the pages
  of V0 and J2 maps those of V2, both without error, so the pages of V2
  stay mapped with no VMA until J1 runs, and nothing keeps them busy
  after J2 has run. v4 caught this by tracking whether a map had been
  applied. Attaching the job fence to the VMA, as Rob mentioned, would
  let J3 catch it. I can send that as a follow-up if you want it
  covered.
- From Sashiko's review of v4 [2]: when msm_ioctl_vm_bind() fails after
  queuing an unmap, the job is freed without applying it while its VMA
  is already closed, and nothing keeps the object busy, so the shrinker
  can free the pages while they are still mapped. When it fails after
  changing job->vm with nothing queued, e.g. when vm_op_enqueue() fails
  for the first op, the VM stays usable. v4 marked the VM unusable when
  the ioctl failed after queuing updates; that went with the tracking.
- A signal during the throttle wait in vm_bind_prealloc_count() makes
  it return before job->prealloc.count is added to
  prealloc_throttle.in_flight, but freeing the job still subtracts it.
I can follow up on these separately.

[1] https://lore.kernel.org/r/CACSVV02UtgTT_rySN+pHMF9-U_d2cgD6q-WkUxxGsLJBkwkmNA@mail.gmail.com
[2] https://lore.kernel.org/r/sashiko-outbox-219981@kernel.org

Changes in v4:
- New patch 1, as Rob suggested: VM_BIND jobs add their fences to
  vm->last_fence, keeping the previous fence if the merge fails. Patch
  4 is still needed for killed jobs, which the scheduler frees only
  after it has signalled their fences.
- New patch 2, for the ordering problem across VM_BIND queues that
  Sashiko found in v3 patch 2, and that v3 patch 1 also made reachable
  through killed jobs. Unmap errors are now handled like map errors, as
  Rob suggested, and so is an unmap that comes before the map it undoes.
  A job that fails in the ioctl after updating the VMAs now marks the
  VM unusable as well.
- Patch 3 (v3 patch 1): uses the checks of patch 2, and describes the
  window that Sashiko pointed out in v3, where a job that waits for a
  killed job applies its updates before the killed job's unmaps.
- Patch 4 (v3 patch 2): changelog updated for patch 1, and a second
  Fixes tag, for the commit that added VM_BIND jobs.

Changes in v3:
- Patch 1: only apply the queued ops of a job that the scheduler frees
  after killing it, once its dependencies and the previous job of its
  entity are done. The error path of msm_ioctl_vm_bind() frees the job
  right away, so v2 could apply its unmaps too early and out of order
  (Sashiko). That path is left as it is in mainline, and the title now
  says which jobs the patch is about.
- Patch 3: rebased on patch 1, title adjusted.

Changes in v2:
- New patch 1, for an issue that Sashiko reported on v1 patch 1, which
  that patch makes easier to hit.
- Patch 2: changelog refers to patch 1.

v4: https://lore.kernel.org/r/20261118020716.1698-1-arpe1618@gmail.com
v3: https://lore.kernel.org/r/20261114141851.134290-1-arpe1618@gmail.com
v2: https://lore.kernel.org/r/20261114081902.1669-1-arpe1618@gmail.com
v1: https://lore.kernel.org/r/20261114062541.2001-1-arpe1618@gmail.com

Jiwoo Kim (3):
  drm/msm: Mark the VM unusable on VM_BIND unmap errors
  drm/msm: Release the pins and ops of a killed VM_BIND job
  drm/msm: Destroy the VM_BIND entity when its queue is closed

 drivers/gpu/drm/msm/msm_gem_vma.c     | 146 ++++++++++++++++++++++----
 drivers/gpu/drm/msm/msm_gpu.h         |   6 ++
 drivers/gpu/drm/msm/msm_submitqueue.c |  50 ++++++---
 3 files changed, 165 insertions(+), 37 deletions(-)


base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
-- 
2.43.0

