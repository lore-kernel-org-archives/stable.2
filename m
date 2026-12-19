Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658362;
	b=FVgk4/YqO5CtltQg8h+M+AnaIiVd84BRrk5gizfB9zzJd6MRXE9EJ6wZ9zbQro2daorE
	 g41d8etw8cQDQt7neH9evRbZ+hoUtzNASx9IPnWp7ScOCw8Mmo7iY8eFZ1pzhdfTJqlUE
	 4g18b1xa6nd8s5Pc3yv/yz3O2eqDijbX29XLPSa7wthaLEuvb046Jly3SxNMZRzw8oAJw
	 LqSO6VnP61gBCIp/FKbHpkTfOpAQUXW2EwgeZ+ybIfWiL4yxUAoU+oZ/uvt3DI7TDoQIs
	 Oy9rm52jvy9tehToeSTjByUs1C1nw8T/QYVmI27zeWdhKMs0oEVf4PD/WGrqelDqp2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=3tXAchMTrNNlkqJabR400RdtM8dZ+MXfDypLyaxc9Js=;
	b=1H0lqIL9Swy5GmkB/ZIcyjbZyzLDQYLLi2jt+sKSrLkYn/+N9OhEFDRz6oINP6cKPt/m
	 01e8EGVbl3XW1/IMg9luEvAcztNb6xXNZ4UrUYOu4Nmq/osteybuWeMSoRZNcd/loHVE8
	 GMuvQE0vbR5mcT/rlOtPFC9mxOw7nBJ5/PvBoqlcQZ7XV5GMBAon8kiK3aUQmDKGEZxLw
	 TRLa9GjAwMur8n9D47i5E63ESeHH9199dYjJyKmVhdmLMEFZIVLyoVFlC2NoQhEG69gds
	 9ujYj9UfjW2zxCQm7dfxXQi4jS3aN/gXsOJPwkSC2+B4uvoXNqd0HoeL+1eeEiO7bog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYauAB3A;
	arc=none smtp.remote-ip=74.125.231.202
Received: from mail-oi2-f10.google.com (mail-oi2-f10.google.com [74.125.231.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFC6606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 05:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FFC6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYauAB3A
Received: by mail-oi2-f10.google.com with SMTP id 5614622812f47-56d3169ad31so228744b6e.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 21:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658361; x=1798263161; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3tXAchMTrNNlkqJabR400RdtM8dZ+MXfDypLyaxc9Js=;
        b=rYauAB3AMEb4Vw1hITyf9ewlf1cnSmSb7vdAvFXYGDL6N/xHFBK5I+BSzPTlYVQu3i
         o3+uo+P/Pnc48N40pzp8RcjaJZsAzh0UUXuGcBRR+y4hs7YNNAYt+/MMQtVXyIDmL+H2
         spt9xArfgv34dFm1K49ZhrdOzlkRdxx6xSB0IF2qcdJwT2tbCRfCe7XdE1s4gqKbD1W8
         EPAs2mr1A+x8GAcnSVj0tXRU63/+R5c4FMdBk+5DFrZIolirjsHZVRO235o8wWex2OF8
         Mbv4AO8FOfWxffCZ5Q5JaI9hFdae8lP23p4/RD0Ur2RNc9hQDrjRhrTz7SjdkrOI6TOs
         t3Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658361; x=1798263161;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3tXAchMTrNNlkqJabR400RdtM8dZ+MXfDypLyaxc9Js=;
        b=J9+5cUnewpo2zfGCpVp9HZLahFX+YeDdqfP9xhhA4G8FWmHLD9iR5O16NThXUAR+fz
         GGKbgGzufNx6H5MYz7WTVVWBHH2n7kvExX0djVITqVckYvToQJMHt1MmgkNBzNjg6hwi
         RM1fQ+s/tN9E0XKN3QWO9aRkhZJzJQ79EUhyqtbNM5sxLM98o+jJnyGct28J7zNUGKGI
         dpTxjCxbXs+jmw0sN3F4VAKHo4SN7L8H+Lf/PUBURQDC2zzqVA9RkTC8kzFrQMv7FySc
         Y/inBjmSJMni+8N71HoKiU7U7iA6xlLUMy4BTNkqgmAFOi58+2ObD/zXv0VGruIhMPka
         ZC5g==
X-Forwarded-Encrypted: i=1; AL+hErEipL2r9zsvSvD3jCh/XnbCpZHrmVQNr6uH3xEA6gaDFdAGYHoKEp44ltt3TR2wsFXWl7cJwi4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEH6f/3H+Ksfyw7FbjptJUmGudcKyXw+4wIQp1URdCuQPgjxGeJ
	1VeK+chanviEA5tZQLvjhOeKBDp/5VAJZA/q3KIDZM7xzNJyKvD/Jy+O
X-Gm-Gg: AZFdTZd+13pFtiPe0um9ftvBSpsuEg55NRhN3cbvSsMwyyu5burSzP+qf9bKoNI7nm6
	gx/RAqCG8tcnxUYD5Yx4zOv15PkNg0NeCwm+wDPpAwgbC4wb5mNI6t6tH2s7njyFUrDm6Vty4wZ
	XuTMlRqokqoJuEm1Mf7hJFLFOKYGpRyWL9STquIVw16xoJTrBZ8/buyexTKC7ki7AR4z2gJWcDG
	C2cSrLdmyrvf6LSPY8jYqWFeHARY11mY8uBcuSIwU84bOTpCapNCZz+EWXCSKN4WxTzhCc3TrgT
	O6JRkmzGDKwkrKu4CYgcecLMHnPIgjlH6Vhg6+9DMGNxcsQh+XT9GmhkO/CAxwiFgxmhjJWJ8mC
	o0i946p6//suo9yX7frrZ0V5OYYcMDtzJ0bkHUNCVX8h4JP3gYXxq5DST3g7zDBnQABZZ9356Xg
	zLGUpHe3Gnus5bLW5L180z4Q8Z0kgOm2xnEcose8YxkfFCykeaCCIh7JgOdfiPBReefVWbokt+Z
	UaMGz6YQlhtEOpJAeZhThcYhhECqjqcg0po0wwmga5std+uiuZd/v6XnzdE8DuMAxEUpRozSKtt
	evFzvziOJN8vyl4fGn2Mb3W0bc+BALIC9+yNUthefUExEw==
X-Received: by 2002:a05:6808:c1d4:b0:574:34da:2992 with SMTP id 5614622812f47-5856b52d136mr380112b6e.27.1797658361358;
        Fri, 18 Dec 2026 21:32:41 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b71c487sm873293fac.15.2026.12.18.21.32.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:32:40 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Subject: [PATCH v2 0/4] drm/imagination: Fix deadlocks in the GPU reset
Date: Fri, 18 Dec 2026 23:32:36 -0600
Message-Id: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NQQ6CMBBA0as0s2ZMZwISWXkPwwLLAI1gyRQal
 XB3Iydw+xfvbxBFvUSozAYqyUcfnlAZzgy4oXn2gr6FygBbPhNxgXrXVTCu8sE5Kc4qqBJlwTG
 4Bwq3ZVc2ec5EkBmYVTr/OvxbnRkYfFyCvo9dol/9V06EhJZtyXnhCrKXaz81fjy5MEG97/sXg
 4+kBsoAAAA=
X-Change-ID: 20261125-rbrue-suez-pvr-pre-reset-lock-e2d7f7a44211
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sarah Walker <sarah.walker@imgtec.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Donald Robson <donald.robson@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Ryan Brue <ryanbrue.dev@gmail.com>, 
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658358; l=2455;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=gNvyWp6uO4bJtAB7YMm6NXDYNwKDIHaBuWMqLgpKsuE=;
 b=1p6+9VHaqgO8uWmtt+uXs2xfuM3GkEHBKKqrTp0g1iulsZH6Kp6b8jZXlvGHOWqKrT/fW2AXH
 IPk9dHnhEkkBFqJPHMkfRp8mGzph/bxNi7PgV3PkJwqOWXIwUfEvZBv
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

A GPU hard reset can deadlock with the IRQ thread, with a job submission
and with the job timeout handler. Patch 1 is preparation: releasing a job
or a free list takes reset_sem, so it must not happen in the IRQ thread or
with reset_sem held. Patches 2 to 4 then fix one case each.

Tested on an Amazon Fire HD 10 (2017, MT8173, GX6250) with 7.4-rc7 and
debug hooks that force the overlaps. A hard reset during a FW restart
request deadlocks without the series, and completed 5 of 5 times with it.
Job timeouts that overlap a hard reset also completed, and compute results
were right after each reset.

Lewis Lakerink's "drm/imagination: quiesce queues before device teardown"
touches the same functions. I can rebase onto it if it lands first.

Losing the GPU for good can still deadlock, in drm_dev_unplug(). I have a
separate fix for that.

This series was developed with the help of an LLM.

Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Changes in v2:
- Keep queues alive across the reset by taking reset_sem in
  pvr_queue_destroy() instead of context references (Sashiko).
- New patches 1, 2 and 4.
- Link to v1: https://lore.kernel.org/r/20261125-rbrue-suez-pvr-pre-reset-lock-v1-1-0207245c5109@gmail.com

---
Ryan Brue (4):
      drm/imagination: Release jobs and free lists from a work item
      drm/imagination: Serialise the job timeout handler with hard resets
      drm/imagination: Don't hold queues.lock across drm_sched_stop() on reset
      drm/imagination: Do the FW-requested soft reset outside the IRQ thread

 drivers/gpu/drm/imagination/pvr_ccb.c       |  3 +-
 drivers/gpu/drm/imagination/pvr_device.c    | 12 +++++
 drivers/gpu/drm/imagination/pvr_device.h    | 12 +++++
 drivers/gpu/drm/imagination/pvr_drv.c       |  3 ++
 drivers/gpu/drm/imagination/pvr_free_list.c | 26 +++++++++-
 drivers/gpu/drm/imagination/pvr_free_list.h |  4 ++
 drivers/gpu/drm/imagination/pvr_job.c       | 16 ++++++-
 drivers/gpu/drm/imagination/pvr_job.h       |  7 +++
 drivers/gpu/drm/imagination/pvr_power.c     | 11 +----
 drivers/gpu/drm/imagination/pvr_queue.c     | 73 ++++++++++++++++++++++++-----
 drivers/gpu/drm/imagination/pvr_queue.h     |  3 ++
 11 files changed, 143 insertions(+), 27 deletions(-)
---
base-commit: 91c6675cf1b62b61fcdf3f9c245857e1dbb7a135
change-id: 20261125-rbrue-suez-pvr-pre-reset-lock-e2d7f7a44211

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

