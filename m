Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070325;
	b=dgRgHU722ClTY5S/gZIxTBf6W96ZK/gKe8OHecCRZC/6ooahw1tI1TrNZH9wsp/3EqoD
	 5NkN/3g30BOinra4hjn+IAsSEgINz0Q3h1Oo8YE8cabMjjSJccVdKuVBgnVQfRePcNbcl
	 5PU+wQCBn47GcUc8cp8JDNNwz0/Yck+rnFhS9AqX0VTLghk4TMidjUA89kqrfPWRTgVjC
	 +QNOvBFcuOPlwfA5B2vrFyFYzUFEpWzEK7ecz987rPOYrKCX6MZ5nm1lCSICyo0B+KrDA
	 d52VEuNKk/w/P3DCovM6Y3Fac5W8/RwHI6TtWIfls3oGlP+z1gkRAL17ZSpU00Upvag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xk1IJB/xIjjy3hxowncKCyIPHgdJ1Vu2oT/Y7JBAVkY=;
	b=Tt6buNwkRsPSJfSzd4cVISYowqba5tHTDQrOUoUylKINqZW5LipVSElYW20W1eoxISdW
	 ggjTQsGd8a7NqVi2SIXuZ5XTjMuzgHz3MEWuTNp8YdhdZfNOd9BYMSA+Wwpjjb1oBm54z
	 DLpUfjJDhbcHJjR1fXs5KkWAfZy8NlbGfLDlcckZoHr2gSemJcSRAt7idacDkkdNsf/1w
	 YuVaBcqeTPftQqnt44e8E/5mWqUQuI/Uc0RphdWoG5LE26T9HwecYd/xQeVdT9Cs0MdLN
	 IWCvkOAtClqdpwZmW3huCmZlQ4l9Id7luEyEmgr/joZadG8y4Im6AD5K5DJWhRi5keA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WjjGeIHO;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACAD8606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACAD8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WjjGeIHO
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b3ae17c535so102400c88.2
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 02:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070324; x=1797675124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xk1IJB/xIjjy3hxowncKCyIPHgdJ1Vu2oT/Y7JBAVkY=;
        b=WjjGeIHODYpVPuUwAPjUiDGM7MZgoxcbiUA3IIzbJKbnWgOnR6IXFoJJmcyZJ9puuv
         p2jEPUrjMyqiTz7JaPnlPfhx9cONADwG0t9T6uiRhQQWZ0qmzQAaKBkjUZCObqDSypI1
         FR6eHMvD+XArIaxtvhPma2/1QUaMM2ogEcSHETxafVHN/AIieXw30yDTReL34D4xZ/Hs
         rfVATU+AA1Aoq/PADsg/9rB1zViJhyIGOkMDMX4BduFUnqKF91C5AW/32PQSth1dwCg0
         d0FSAs8WhlKK7CxHbivKjHrPy8nhgtfylOqVoAPNBw0TQxOgAC559wabxXti64z+Wb8i
         H/sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070324; x=1797675124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xk1IJB/xIjjy3hxowncKCyIPHgdJ1Vu2oT/Y7JBAVkY=;
        b=dRcWm/hZc2v8lF5Rv/+jFgy1Z99puKbPqzOEy35UmRo1C0LuJr8e/3wGJTt7DG3XcW
         WNWXjkExSYpTxTJ5XQCfIM6M/LhxhIkQJgMfFleaRAnpzbRB9qSlFvv/wxDAjW8zUtgl
         fm5/9ElwVhDSfBxzsvLC9jSjqLHUVBVSr7g7pNaV52kLmFW800ju+70ntidxw62aJ6Pp
         jraUl33+YIdXyeUzeTKJh7TvKmImDoKVa972X9/afRbvbN4kje2T44ArWxiOiUY7PrvC
         Nw+CIZgfH4irzSOL2OPG47OoEysNRVbS0fYj3/liTIMdPonv46aAxAfl+Hzyj8qMSUc0
         fTyQ==
X-Forwarded-Encrypted: i=1; AL+hErHDP12AD5+hLSIq2Mu+QSwue4PQ6R0U/uf6z0ch7OXsjKGvvN6+XVxncwawzp7oMMhSSUG+PTY=@vger.kernel.org
X-Gm-Message-State: AB4q+uELMYry5YiApbxIoAIvM/AIOJ1mJwqpfcLSJUHorcMQhrZqNERi
	aGUZaboRCPu9Pt9AMuu6T7rkGWAOtphsosCrn2SNF47mWh0UdC3YJ4Ez
X-Gm-Gg: AZFdTZcvs5Y2OBcKzy0RLjkeUyDv0kOwnc21B9B0IM1ldRo6/sX2gMDwBKmtklM320M
	3rKlW3uY2P/KD64piI8oFdYQWqeDZIZIY/PHUy5Ivjxj+OiGjPQ0lDTCfwJ+5iBSoLwwOGLP7eg
	n6IaN4wqvfkM9t4ErTjBKuJjglvhNt8CLJZcsVXspg9IOLRSkOiImD49LwH3g13L1ElEbtzLgIK
	xOd+/Yfzdeiluh6lIbQYI+E4kHXA6j94lLPuVFhXjzXQ+sRWEaeB8YRHxg9pYyi2bX3WBCpgn+V
	uTNsYCgmC4HzGHHxyWACJQ1pDRCG2EeD1HWsA0lf8twpT9yBrRDT5alZv58udbfjU5lWo9cakxF
	WJJ6fxkT2h85dEX4m5bZ0MS7vrB0a7bQ/Y0j8sRkLIuHMtTiFckGO9tDz8eJE5Dul2M6fZ3wl+G
	wS325V8s7pCi4zpTH9WhLIvjLYI/EyTSaHCpzGGafTdNeAZCUJX77ROJ3T4+KNlT09/8UfKg2s7
	Nizmo7JQodiWqOwRxV4U0n1mgaE4rA6Elz6eVTBdgM6V9qIm5ePp2NsMxkv7SKVTwCPdsGU/6bz
	Fke3IPxpsa+WRSIW/7cSMU7ooatoe4WFr4CXBFNqu1oHRhd2vOCB5IEksPE6KJKdAdvgJaLLpRS
	NByrzZ7dvgWqohmuUHOoBX7G7
X-Received: by 2002:a05:693c:8210:b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-389f483b28fmr2343574eec.2.1797070323580;
        Sat, 12 Dec 2026 02:12:03 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm5482714eec.20.2026.12.12.02.11.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:12:03 -0800 (PST)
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
Subject: [PATCH v8 0/5] drm/msm: Fix VM_BIND job, queue and entity lifetimes
Date: Sat, 12 Dec 2026 19:11:47 +0900
Message-ID: <20261212101152.1472-1-arpe1618@gmail.com>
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
file is closed while jobs are still pending, and make the VM unusable
when a VM_BIND unmap finds part of its range not mapped, e.g. because
VM_BIND jobs of different queues ran out of order.

Rob applied patches 1 and 5 of v4 to msm-next, so this is based on
msm-next and carries the rest.

Patch 1 handles an unmap error like a failed map, and checks and sets
vm->unusable under mmu_lock, so that the maps of all the jobs that run
after the VM was marked unusable are skipped. Patch 2 makes a VM_BIND
job that the scheduler kills before it runs apply its queued unmaps
before it drops its references to the unmapped objects, release its BO
pins, and mark the VM unusable. Patch 3 rejects VM_BIND maps of
_NO_SHARE objects of other VMs before the VM is changed. Patch 4 keeps
the objects of queued unmaps pinned until their unmaps are applied, as
the fence of a killed job no longer keeps them busy by then. Patch 5
has msm_gem_vm_close() destroy the entities of the VM_BIND queues,
closed or not, before it tears down their scheduler, as the final put
of a queue can come after that.

Changes in v8:
- New patch 3, for the first issue in Sashiko's review of v7 patch 3
  [6]: a VM_BIND map of a _NO_SHARE object of another VM, which another
  file can open through a flink name, only failed in msm_gem_vma_new(),
  after the VMAs that it replaces had been removed from the VM and their
  unmaps queued. With the pins of patch 4, each such failed ioctl left
  the objects of those unmaps pinned for good. Such maps are now
  rejected before the VM is changed, so the ioctl only fails after
  queuing unmaps when a memory allocation fails.
- Patch 4 (v7 patch 3) no longer takes gem_lru_mutex when the job
  queued no unmap of an object, the second issue in the same review.
- Patches 1, 2 and 5 (v7 patch 4): unchanged.

Changes in v7:
- Patch 2 no longer calls msm_gem_vm_unusable() for a killed job, as
  Sashiko pointed out in its review of v6 [4]: vm_bind_job_apply_ops()
  already marks the VM unusable under mmu_lock when given an error, and
  the extra call took mmu_lock again and, with the VM log enabled,
  dumped the log once per killed job.
- Patch 3 pins the objects of the queued unmaps in one go under
  gem_lru_mutex once vm_bind_job_prepare() has returned, while they are
  still locked, instead of taking gem_lru_mutex for each queued unmap
  in vm_op_enqueue(), as Sashiko suggested [5].
- Patches 1 and 4: unchanged.

Changes in v6:
- New patch 3, for what Sashiko pointed out in its review of v5 patch
  3 [3]: between the signalling of a killed job's fence and the free of
  the job, which applies its unmaps, the shrinker could purge or evict
  the unmapped objects while their pages were still mapped.
- Patch 4 (v5 patch 3) reworked after the same review. v5 destroyed the
  entity when userspace closed the queue, so that
  DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE waited for the jobs of the queue, in a
  wait that the freezer cannot interrupt, took queue->lock
  uninterruptibly while msm_ioctl_vm_bind() can hold it across the
  prealloc throttle, and cancelled the remaining jobs on a fatal signal
  while the VM was still in use. Now the VM_BIND queues of a VM are on
  a list, and msm_gem_vm_close() destroys their entities once it has
  waited for the VM_BIND jobs. Closing a queue behaves as in msm-next
  again, and the vm_bind_closed flag is gone.
- Patches 1 and 2: unchanged.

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
  after J2 has run: the pin that patch 4 takes for the unmap of V2 is
  released when J3 runs. v4 caught this by tracking whether a map had
  been applied. Attaching the job fence to the VMA, as Rob mentioned,
  would let J3 catch it. I can send that as a follow-up if you want it
  covered.
- From Sashiko's review of v4 [2]: when msm_ioctl_vm_bind() fails after
  queuing an unmap, which with patch 3 takes a failed memory
  allocation, the job is freed without applying it while its VMA is
  already closed. With patch 4, the object stays pinned along with the
  reference that the op keeps, so the shrinker no longer frees those
  pages, but they stay mapped until the VM is destroyed, and the object
  is leaked. When the ioctl fails after changing job->vm with
  nothing queued, e.g. when vm_op_enqueue() fails for the first op, the
  VM stays usable.
- A signal during the throttle wait in vm_bind_prealloc_count() makes
  it return before job->prealloc.count is added to
  prealloc_throttle.in_flight, but freeing the job still subtracts it.
I can follow up on these separately.

[1] https://lore.kernel.org/r/CACSVV02UtgTT_rySN+pHMF9-U_d2cgD6q-WkUxxGsLJBkwkmNA@mail.gmail.com
[2] https://lore.kernel.org/r/sashiko-outbox-219981@kernel.org
[3] https://lore.kernel.org/r/sashiko-outbox-263197@kernel.org
[4] https://lore.kernel.org/r/sashiko-outbox-263917@kernel.org
[5] https://lore.kernel.org/r/sashiko-outbox-263948@kernel.org
[6] https://lore.kernel.org/r/sashiko-outbox-264827@kernel.org

v7: https://lore.kernel.org/r/20261212003423.999-1-arpe1618@gmail.com
v6: https://lore.kernel.org/r/20261211154649.1780-1-arpe1618@gmail.com
v5: https://lore.kernel.org/r/20261211092939.789-1-arpe1618@gmail.com
v4: https://lore.kernel.org/r/20261118020716.1698-1-arpe1618@gmail.com
v3: https://lore.kernel.org/r/20261114141851.134290-1-arpe1618@gmail.com
v2: https://lore.kernel.org/r/20261114081902.1669-1-arpe1618@gmail.com
v1: https://lore.kernel.org/r/20261114062541.2001-1-arpe1618@gmail.com

Jiwoo Kim (5):
  drm/msm: Mark the VM unusable on VM_BIND unmap errors
  drm/msm: Release the pins and ops of a killed VM_BIND job
  drm/msm: Reject VM_BIND maps of _NO_SHARE objects of other VMs early
  drm/msm: Keep the objects of queued VM_BIND unmaps pinned
  drm/msm: Destroy the VM_BIND entities before their scheduler

 drivers/gpu/drm/msm/msm_gem.h         |  12 ++
 drivers/gpu/drm/msm/msm_gem_vma.c     | 238 +++++++++++++++++++++++---
 drivers/gpu/drm/msm/msm_gpu.h         |   4 +
 drivers/gpu/drm/msm/msm_submitqueue.c |  58 ++++++-
 4 files changed, 287 insertions(+), 25 deletions(-)


base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
-- 
2.43.0

