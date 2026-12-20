Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784015;
	b=aW21dVLb156X1MjeAScek11bHqNLdBcCVymVZtV3E3wz11r7BpBfC/fxYGK69VQeDoYQ
	 T7kgCeSKeyryK9VXF6IIEbmxbgJzjeqKaiU+2a3rFdw6Qifm17dzirv8HpQ5ysIRaKPhf
	 l51bu7ytPulMJJ+7JJ9/om8CXEeKdbBqbjmQpYGroKZ7f3rWNu9RcgU8nZGZkm6gEA+04
	 smJXg8yFDMPLhO1ZUt3BoVl1+g+pDCdCBcQ2Uh3BHzQWADBHWIDyhK20VR3bMLQzs7AUq
	 wgEu6e+8RBgvfjeZdCxuYCJ4IeENumBb8zyYzW7RYk4zJGLq8mCFcZaqJGbmVcnqZlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DkKJULpToepAvMZkR26Uxvc5vjNDlTg52YLy5vz48ek=;
	b=Sgtri5bj80RjpUltfv9DZyd5TBhUsR8UX6IeRo2eq/6o9Gu3afdkUf2zX7vhSMuVja7l
	 RODKT2aJy6hv+ABnGGHXFcjXhuYO2VWIvxDwZYQSUHEIDxuX21f9EEGlAxGCa2zdmBXtI
	 aGtwq29v+aHF+gUNFUg8lHqX6iBEdw5mlWSWVmZRsvDmMCJ8i0AJIoTgSBQVwhbrGRaTf
	 uljn4G1vpUmoScSlXhTwCjqk70+AaJrPnZvicGWExOX0ZpijiNBpRMFACxjJUNhRVWUwC
	 tObINA2UyLvG+11Sdx9ttW1GSW1xf2Es4KybA2lLoKTBXrxpv4RWnaNSJ4KxE+ZOnKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUw49LTA;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A83C606A325
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A83C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUw49LTA
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed55f28ac3so1361026f8f.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 08:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797784013; x=1798388813; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DkKJULpToepAvMZkR26Uxvc5vjNDlTg52YLy5vz48ek=;
        b=QUw49LTAoUg1ySeDsRYlC8hekkRJPJJPAy+wzeOLWiqR6alzXv986SJXFt2ZK0OC7y
         /A5+oZ98fWyHFXihRMFXTwN4DoQaqb3dZoczMpVGyo/0jD8y5/CQ6Yc++S9LdOPLRuvN
         aDZIVLj00Z66x9v7lcnKvi63dwT8vt8J3bUT1MaEOaGt2FyPVZwitSZShJ+/TKwZLYdq
         yqwLt2EWgV0q3NA3akl5LXEV9BUp/GQeOrvvEfv32Y0cTWTpAZd9XhTE6XO8+u8fLBSx
         Uf3kzXQUGJTmZTY+j64jstcEpkknDLbWWxRi7usaG5d0UbVvH5hFePA85AHFyGj8hYwR
         Z3oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797784013; x=1798388813;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkKJULpToepAvMZkR26Uxvc5vjNDlTg52YLy5vz48ek=;
        b=NwoCY+I0ChL2g3eO43JHpVnVl8nyWdI8AAY2MZ9hei7qu9yOst6LcGE1v+c5xkqse7
         6ZOeD4SOKP7LLK8WOLTd2alIzsxvHGDTigP4pZCNIQfMneOATpYkeDnkuBhQl9zlFvdX
         Ki24kml7teCxKiBnrRksxWZjzwSUW+fpp3oVsa6u06hc0/ssXU1ed+mL+exmxOwdkkZJ
         Qh1EkBQSAckX8rOSp5rk6+SyEHe7WSp7nYAoTt2wzWo80XLd/pdpEkefGtI87OWRlty5
         rGqWIonvHKEV30FB7zr+9BLykjb6jQNYBBqam/HmkNMdMEiJkeQ2ZUSxk5knLYDDXAnu
         +5WA==
X-Forwarded-Encrypted: i=1; AL+hErEmoMTCTZdltxO6M/xwdJZwN3wgsaP0Ge6gfPmV8FmlDddwOwK5zGKP42t2KurkASsMcycUeHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4B62ED8VrlBHDowXbQZgKS6gif95LUsI5oVGHaz9rMuC5yEZE
	UgKLyh5eiacHEs1taQNH4luEe4sM7Fidkig3KUdy7bsOJqc0f7x8SIRy
X-Gm-Gg: AZFdTZfWULus0kBLYr5toBoTSLHfk9Inh+znQrJfwQS7CIOs+Al3aSpZq9XMztZmcHq
	j0j7ubBU01n3Vd+Tnn3oSnvFJn3nHhT8/bpMdvkhjIMTVnvHVRK+RL6OtOmgs4J6NUQFEL0c+Tt
	Vv4aJ0hcnnXfcBeEV+ZJQx/Yw/M52uQrcn8mrhvWLO+tq6oa2K21EXrdZVtKG+NMNgNDAuHMoqY
	9Bd0oCzpWABKODFtWoFRZ7Qk6KR3PcvqcfDPvFWgKAZhmrZ8J4Hgh6s77tqaEs2svbWKjPslg45
	3474KUW7/fEZsLEGu9vmXQA6OTcTj07nE7wu0/+5AGyeTTPW4NOAsy977NnrY/njJgZKDQeH7tH
	WDC+nTF7s5EffXga1dVuAyb9uqmn9QQaMJH/ND/d8tsqgwwxch9q6Z9d4dFvTRNsB0JxBB+bzqn
	+PneNJqFxn6RW6RDpOdFiSNW0BpuMIRUJ+yWAlQXa4efSRZoT5Nvz/PV08+OclOJlEJeJc132bb
	fYP9egXkP2T7dqk+9b4XAD5yMDGc/RYR9hVkEPUWrLFAa5KDOfYPsmjaxWqRmfa6GxHqe3FLtAu
	LFNYQgYpW89pogX/RnGH+9Xdg1GaESXET97vucGWqse02kVgylasRQaIexl6x4hqpJJCLxBKQcs
	4LR3EXj07u83riNUAvNQXKsMhzu8wBjYheXhsl6wA4MIEVdotIe5Qhxz4UTxU26H3j7I5MWpcoV
	yZqoYKCuk=
X-Received: by 2002:a05:6000:4516:b0:491:f150:caa7 with SMTP id ffacd0b85a97d-4eee4aff738mr5278025f8f.54.1797784013294;
        Sun, 20 Dec 2026 08:26:53 -0800 (PST)
Received: from fre3dom.speedport.ip (p200300e37f19a929575d499d96d557f0.dip0.t-ipconnect.de. [2003:e3:7f19:a929:575d:499d:96d5:57f0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1ccee78sm11138035f8f.48.2026.12.20.08.26.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:26:51 -0800 (PST)
From: Javid Rzayev <javid.rzyv@gmail.com>
To: karol.wachowski@linux.intel.com,
	andrzej.kacprowski@linux.intel.com,
	dawid.osuchowski@linux.intel.com
Cc: ogabbay@kernel.org,
	jacek.lawrynowicz@linux.intel.com,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Javid Rzayev <javid.rzyv@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] accel/ivpu: Add PCI shutdown callback
Date: Sun, 20 Dec 2026 17:26:44 +0100
Message-ID: <20261220162644.6857-1-javid.rzyv@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The driver has no shutdown callback so when system shuts down or reboots
NPU stays running and PCI core even wakes it first. So when NPU attached
in to VM, after virsh shutdown or a clean poweroff inside the VM, the
host's FLR on the NPU freezes the whole host.

Add a new PCI shutdown in ivpu_pm.c, same way like
ivpu_pm_reset_prepare_cb. First disabling PM recovery, setting
reset_pending, disabling runtime PM and taking reset_lock, which stays
held so no new jobs can be submitted after shutdown. Then if NPU is not
suspended, preparing for reset and doing shutdown. Current jobs are
aborted at the end, when NPU is already stopped.

Fixes: 35b137630f08 ("accel/ivpu: Introduce a new DRM driver for Intel VPU")
Cc: stable@vger.kernel.org
Signed-off-by: Javid Rzayev <javid.rzyv@gmail.com>
---
Changes in v2:
- Moved shutdown to ivpu_pm.c, based on ivpu_pm_reset_prepare_cb,
  after Sashiko AI review
- Take reset_lock and keep it held, so no new jobs after shutdown
- Disable recovery and runtime PM before stopping NPU
- Skip HW access if NPU is already suspended
- Abort jobs after NPU is stopped, same order as in recovery
- v1: https://lore.kernel.org/all/20261219011055.6522-1-javid.rzyv@gmail.com/

Tested on Arrow Lake NPU 8086:ad1d, host kernel 7.4-rc7, NPU passed
to a KVM guest. Guest kernel without this patch (base bc1673beace7)
hangs the host. With v2: alive 3 out of 3 (2 poweroff, 1 virsh
shutdown), with v1: alive 6 out of 6.

How to reproduce: in the guest run npuload (a small program that
opens /dev/accel/accel0 and creates buffers in a loop) followed by
poweroff right away.

 drivers/accel/ivpu/ivpu_drv.c |  1 +
 drivers/accel/ivpu/ivpu_pm.c  | 20 ++++++++++++++++++++
 drivers/accel/ivpu/ivpu_pm.h  |  1 +
 3 files changed, 22 insertions(+)

diff --git a/drivers/accel/ivpu/ivpu_drv.c b/drivers/accel/ivpu/ivpu_drv.c
index 2c761a6aa6ca..456d52b06944 100644
--- a/drivers/accel/ivpu/ivpu_drv.c
+++ b/drivers/accel/ivpu/ivpu_drv.c
@@ -959,6 +959,7 @@ static struct pci_driver ivpu_pci_driver = {
 	.id_table = ivpu_pci_ids,
 	.probe = ivpu_probe,
 	.remove = ivpu_remove,
+	.shutdown = ivpu_pm_shutdown_cb,
 	.driver = {
 		.pm = &ivpu_drv_pci_pm,
 	},
diff --git a/drivers/accel/ivpu/ivpu_pm.c b/drivers/accel/ivpu/ivpu_pm.c
index 9daecee4046e..51a0db5682c7 100644
--- a/drivers/accel/ivpu/ivpu_pm.c
+++ b/drivers/accel/ivpu/ivpu_pm.c
@@ -401,6 +401,26 @@ void ivpu_pm_reset_done_cb(struct pci_dev *pdev)
 	ivpu_dbg(vdev, PM, "Post-reset done.\n");
 }
 
+void ivpu_pm_shutdown_cb(struct pci_dev *pdev)
+{
+	struct ivpu_device *vdev = pci_get_drvdata(pdev);
+
+	disable_work_sync(&vdev->pm->recovery_work);
+	atomic_set(&vdev->pm->reset_pending, 1);
+	pm_runtime_disable(vdev->drm.dev);
+
+	down_write(&vdev->pm->reset_lock);
+	ivpu_stop_job_timeout_detection(vdev);
+
+	if (!pm_runtime_status_suspended(vdev->drm.dev)) {
+		ivpu_prepare_for_reset(vdev);
+		ivpu_shutdown(vdev);
+		pm_runtime_set_suspended(vdev->drm.dev);
+	}
+
+	ivpu_jobs_abort_all(vdev);
+}
+
 void ivpu_pm_init(struct ivpu_device *vdev)
 {
 	struct device *dev = vdev->drm.dev;
diff --git a/drivers/accel/ivpu/ivpu_pm.h b/drivers/accel/ivpu/ivpu_pm.h
index 2f07bb0b43be..32f437a4c13a 100644
--- a/drivers/accel/ivpu/ivpu_pm.h
+++ b/drivers/accel/ivpu/ivpu_pm.h
@@ -34,6 +34,7 @@ int ivpu_pm_runtime_resume_cb(struct device *dev);
 
 void ivpu_pm_reset_prepare_cb(struct pci_dev *pdev);
 void ivpu_pm_reset_done_cb(struct pci_dev *pdev);
+void ivpu_pm_shutdown_cb(struct pci_dev *pdev);
 
 int __must_check ivpu_rpm_get(struct ivpu_device *vdev);
 void ivpu_rpm_put(struct ivpu_device *vdev);

base-commit: bc1673beace7c40712458c6811c2a44363e57333
-- 
2.47.3

