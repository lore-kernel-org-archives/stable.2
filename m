Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004019;
	b=SUpM4GqhWmZ+tluSFNGxbn7GQRhEJhSFLTm390maCn6Cm3qJVownaAFxUTBarxnKxCFg
	 J2pz3QYNJ2im3qivb/VPJZMKrbaFrtajdz7SUIM30EsOXpdfBa1m4v0yKyLqeecVIqpiN
	 TB6UOt7dWnql08BEYjj8EGzqfth3oMWiBdgblXydfMSgp5j/DDrv3kQkDDcYU5s9fxOX0
	 e5MUpWovXk/8RtLLlaMGAjNN4uYIlutHeyBtWGyPJgcrAFCeP2PYxkgTrpgu4mbY5pTeC
	 XRg77nhdp6aKOuTWvO8zNzsLgj1GZOORmBa2PHMNXF0OPpfVXvm2y23yOZgfE71z+Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FyQcUImejWJvq4NsCRxIhhpVA9EXl5FC+TMOCLJEPtM=;
	b=jVKG1ENRQTW9BHFbEnZb3LtvdpuWEpffCrNyQlJqNYgQnyy1VhtgU5RuhdANdidIClA0
	 86rJXKHlwt9OtQTLUzAbr50p34yZutsyWayNMNkQ4bpPgAntccxXM0jILJDPhr0FTzgSh
	 VA3jXlflyQQxHoMe8Tl+BLdghsmYZwdoGPAdBt5tq44qOjuHJ5J0XmVAk8kPoMIkCxstp
	 Yd6OkmY4TTV0ZrPJP7oVInliTzW4/oIDlQA4epLzIKSyNlOyOki9EQzjciQCEXSNlJwGW
	 /pO13Bw/WUrLSk49fzMOFkooe3OVIHR/DakTPhgI06naPGlIC4CzIGvLc89JLWUSoew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z8/PkzEx";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C355E606A33A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C355E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z8/PkzEx
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3874e580e2cso182447eec.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 07:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004018; x=1797608818; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FyQcUImejWJvq4NsCRxIhhpVA9EXl5FC+TMOCLJEPtM=;
        b=Z8/PkzExpCS51t31cheS+XQD4uTObwNCacrxOMx5431oP713oU+09zmf/3RvR5/q9U
         mtURtUNQ4ngKL1ZCqoLr/ZIvuLr64ptxiLAUC8KDZayQ4JDDsokxnKSKW2fFTftuV3b9
         5m3WZl9cH1W3K6d5jVnWcQv8LtwbjLe0E5BnlUuZp2qUqoy6tQP0qo0H2pl9oDS1kCVw
         Z8sXB89XiG40ZzV1+MH8wX27sLL3v1fpIGjsPAJsbp/+0gtA71lJEfBAJKspZN6bV/CP
         5FF5E4EZR2G23erdDfzns8D5XcZwalOKWjmcTDRtdJiQ3wvNaUCoRegR1/diTH/cacGw
         pdqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004018; x=1797608818;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FyQcUImejWJvq4NsCRxIhhpVA9EXl5FC+TMOCLJEPtM=;
        b=P0wex6cNqv36pnNUkUIu3pZQJ2gZ/HOn8yLpciyv1QbOValoFStU/UnEOOmjjjk/3T
         Mz9djA0d8YS4/7Oa7c0yr3Am673mPZ+P87AB0Xcc8udSSjEaJHBADio2Es+/JCbN3aHF
         ZxwVfIJr9YaG4ZsdFhY25fkudpXlcOKLW1CQ3kXfPrBXmMnEd4jbm/mO07zto40xtP+0
         XN2yc+TIYLCKEj4Lw6uEuipnLZOldEFg5jfKL+Wte/qwwVw2onsLe9ITp5NVDntcITTr
         JDpChvk107yMmRiInixdMAYuWJphqH6hjgj4+yx9oxWTLIKsOPpWaYrK+D3infibXCsq
         ZuSg==
X-Forwarded-Encrypted: i=1; AL+hErGAfEuZ4IszUXG9hQ4IWyXkwfNeZhS5uvPw9ke5D2mslkLAd29EA9dCtAefhP6my2v4iKvjh5g=@vger.kernel.org
X-Gm-Message-State: APuU4Z89+SOLgW2b7usiaK+yjT+9LEeqNEVXU/LZYBisjPl67jZjCBK8
	qG26IqE6btFxQLiT+K9212wDE1Wp/W1neMwijB1o3LK6VoTI8dUd46xG
X-Gm-Gg: AZFdTZfq43Vj2RgtNKV6PpbkzXo7wLaqExN2DazTyoDU5oVi7ASbiZrhbfeIiihOID2
	XIAsDLdCTGAWPWDJkZaQBqbeYZeDW8dYq8ufXWukf4lbGduXKykdNBtuI/tCedFFzdsQxz9aYl0
	u+ee4J2HxVAXYgCBHZsd8Gn/K3OusurtUPJlj82WOA8i438Ox/pMTBVHaNzqFVPKcR/5JuaAhE8
	JzDLS3F6ekLVY5ebNniwMlYyLck0nnWs92xBiyxXypCASa8rBll0xfNi2oS5OuwWL3352nZShkf
	/rqueNAJpYi/t+Bvw6VWEkBEfBKtR3CGD8ArfJjVp7l4Zi+CjziTc6AUtBbX2ZAYQe+0IFwTMck
	J4aL8zZVYHIhZdITd21BkttlPEE7SfGF4tRuQ77BR3lRAYMz+ImNFg8yqSTkwYI5H4pCJdJAr8t
	kclFa7kSZILUwQXn46p9pewONfCsy8KF2QWu/tGnEVRsfldDf6PpMXSsTVSEah0OGLJgL3qEdT5
	1j63cadulhOq2CBzfVnt4B8BM9lUUG8bBhokKMlkFP4rpLGRZPItqCeYZP/6MfD5Ln8yf1wSTOI
	snhg0IKI14qqNo+ABORcogQ0DE+n/uNINDCSKx8mqFRXzSk8MViaCtd5zPLj5oexdl1llpo29Y2
	Dnvo=
X-Received: by 2002:a05:701a:cc0c:10b0:1b5:d170:5b5a with SMTP id a92af1059eb24-1b61aa14067mr1874431c88.2.1797004017708;
        Fri, 11 Dec 2026 07:46:57 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941205sm7128196c88.1.2026.12.11.07.46.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:46:57 -0800 (PST)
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
Subject: [PATCH v6 0/4] drm/msm: Fix VM_BIND job, queue and entity lifetimes
Date: Sat, 12 Dec 2026 00:46:45 +0900
Message-ID: <20261211154649.1780-1-arpe1618@gmail.com>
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
pins, and mark the VM unusable. Patch 3 keeps the objects of queued
unmaps pinned until their unmaps are applied, as the fence of a killed
job no longer keeps them busy by then. Patch 4 has msm_gem_vm_close()
destroy the entities of the VM_BIND queues, closed or not, before it
tears down their scheduler, as the final put of a queue can come after
that.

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
  after J2 has run: the pin that patch 3 takes for the unmap of V2 is
  released when J3 runs. v4 caught this by tracking whether a map had
  been applied. Attaching the job fence to
  the VMA, as Rob mentioned, would let J3 catch it. I can send that as
  a follow-up if you want it covered.
- From Sashiko's review of v4 [2]: when msm_ioctl_vm_bind() fails after
  queuing an unmap, the job is freed without applying it while its VMA
  is already closed. With patch 3, the object stays pinned along with
  the reference that the op keeps, so the shrinker no longer frees
  those pages, but they stay mapped until the VM is destroyed, and the
  object is leaked. When the ioctl fails after changing job->vm with
  nothing queued, e.g. when vm_op_enqueue() fails for the first op, the
  VM stays usable.
- A signal during the throttle wait in vm_bind_prealloc_count() makes
  it return before job->prealloc.count is added to
  prealloc_throttle.in_flight, but freeing the job still subtracts it.
I can follow up on these separately.

[1] https://lore.kernel.org/r/CACSVV02UtgTT_rySN+pHMF9-U_d2cgD6q-WkUxxGsLJBkwkmNA@mail.gmail.com
[2] https://lore.kernel.org/r/sashiko-outbox-219981@kernel.org
[3] https://lore.kernel.org/r/sashiko-outbox-263197@kernel.org

v5: https://lore.kernel.org/r/20261211092939.789-1-arpe1618@gmail.com
v4: https://lore.kernel.org/r/20261118020716.1698-1-arpe1618@gmail.com
v3: https://lore.kernel.org/r/20261114141851.134290-1-arpe1618@gmail.com
v2: https://lore.kernel.org/r/20261114081902.1669-1-arpe1618@gmail.com
v1: https://lore.kernel.org/r/20261114062541.2001-1-arpe1618@gmail.com

Jiwoo Kim (4):
  drm/msm: Mark the VM unusable on VM_BIND unmap errors
  drm/msm: Release the pins and ops of a killed VM_BIND job
  drm/msm: Keep the objects of queued VM_BIND unmaps pinned
  drm/msm: Destroy the VM_BIND entities before their scheduler

 drivers/gpu/drm/msm/msm_gem.h         |  12 ++
 drivers/gpu/drm/msm/msm_gem_vma.c     | 208 +++++++++++++++++++++++---
 drivers/gpu/drm/msm/msm_gpu.h         |   4 +
 drivers/gpu/drm/msm/msm_submitqueue.c |  58 ++++++-
 4 files changed, 257 insertions(+), 25 deletions(-)


base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
-- 
2.43.0

