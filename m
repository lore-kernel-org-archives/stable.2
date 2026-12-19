Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642664;
	b=AXNwU2zppkcz1hmUICx6rRMumroOSblgF/6tKMuQD6YosyArE8OgBBMAA3InIh4ABXSi
	 GNTloB3O8gEDzCfgY4p9OxxX416yP4TB8AjkpBCpUNhgAI8nHAtyG2GTt1ogAEtSkjhmc
	 0H9dz/ZKqo+3FM4JYppNnP6dSb96DE3UyckM8sJCfu0TYHVwdO+2Ae/m8iCG9zupNAgaC
	 R/C4Tk7fzt2jd3HHtT4ABNGMkjecACDw36I9Fbp9ZCAb4gb6Cpe7uW72Qbas+uYpcsKkt
	 PnZD8QpUAOhP/cDeXDZqToeBfJW4SUgMgbxObqShRi8e3AvicxnsXS4RRm14BaLmRYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=11y2DP4x4ZfiCQ5a59FwUTo02IgPBqUmcScSxokwbgo=;
	b=QTc7PAGreBQw6ocObPdBibqHnqU7nclgXX7XDqDzq8JmvconIfULXc4SP14ZoKnjGJfP
	 UdwYYO/0ugiU7DwKwyfREH8O+frEBDb+Lne9Ayh+ot44EyuZ2Z1i7mdpXomscAdjYdr58
	 sbMvkwhtjMZKQweW+QjOIkFVbQwDJXN9en+Wd6DFIbaeb6teamii4VSensJ0WiQ2Tt1eB
	 stPw36i0wdm9zhBeojbqbOjRUfQhL3iEZQpaUtNXQwgMqrA6N7Luw+UNsEM1AtQBvGNl3
	 LIRVaxkNRyls+TfBmODJd+rVjc7NaVcmC+kYpXMpgI4D+K4H4FO+nuYqhyrM5pBtFJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L7NTTLET;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CA4606A682
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 01:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8CA4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L7NTTLET
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so21990015e9.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 17:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797642662; x=1798247462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=11y2DP4x4ZfiCQ5a59FwUTo02IgPBqUmcScSxokwbgo=;
        b=L7NTTLETHBxqIi/pFcWt5kV3R9d34V+sTwuNfV+kuaq8Rw0y3KTZQoWiSDLQmVpKsF
         /NwIfN+mRtJhhnViiPuVlR837Df9MPZ3FFqH1NhOUtP+se+9kZ1vEmz7Sj4UTmkvv+hk
         9g3IiWJQRBlNonHhzqu0hKfFOFXhbxXH8/stlbQfC8Vzf99J7x9v8T4b6dOCDHfRH8oC
         NDQCfk3Aq9z12Hi5Y0LxTEGqVxyLlAaQfk+UXs1/ruClhs1/yszfKgRiNMNXJGh8Ak4i
         WJ6wA3RhLPNCchL+0/0UgodEov6a5Rcm5v4h5v6hQV68YEVLUI+/05tuV0+Fg1lRNO7J
         /kag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642662; x=1798247462;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=11y2DP4x4ZfiCQ5a59FwUTo02IgPBqUmcScSxokwbgo=;
        b=0LKLVxdjNZeu+/Y9veNZ1f6jgmvL/VGf9CAM4URXh/vpBXVQpk4ZQeB6QLA814OXwz
         k3JysCz17m3CadIvmAAPzF+10dMSB5RWDq5Id0ttItcApTTuM/LcdnX1SvRA11U0kEXE
         jfcD9jDFIWP+mONfAgO3NMYIvfU5Be/csMywLX6g9styroKziACprBaa9Q9BmfcW7sLM
         7s9NYD7JXGNrcxCn/Pyc4Akxjo+faSjpYjsT2/2T4Riipb1HiDl1ZkdazFeob98Y2pj8
         WkKRG1qPdskKz6Zw+ylRur9G/MDDwHD2rXOV9Ux//7PZA1cQ0x1cNWUo3RlYQBTkwFsU
         yNOA==
X-Forwarded-Encrypted: i=1; AL+hErFThQOUjVcge6qpEYLcE9NqMCGD5yn9dEYE64DhOk6JXVI5loyWsDIOOku+U7K50RvWg/4G2Z4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQnxpZX+O6XDNMSZ1njtSn9DemxWSsbjSKOjEL4IvWdByusADW
	SNOHaScGzNw2xt82sUoOkX0K6sg601LFhg/Kp6dT0B2O4Wl0+gfCWtmF
X-Gm-Gg: AZFdTZd2rAbVls7iR/21oEx8yzQbuukj5jcmeVvaxsRqGeUYbuXHkjImpAW/SP0FdCB
	EC6NvFSpxBRcgrgKroRjrQiK2GIPSpAApPz7Jwxf6+0tt+bf776Np//RbQevFl2vTKYllnKNyzL
	CezD+mdmVbJOVcgVyDarQoxuesNG4ZHgjmTGeasNqvS4MzbbDP++huL++0P7iYDk08sLC8QN17R
	FHrxD5HXtwvw6ptNGYhROVm3HBDVoMotglkUEYoX94o3HF6IrO8J11SwDIDuaEytfKhlbU51J8r
	bfG3Oa+nYSswL+myl/Hfo5JENi6tKw7yCe33bKZhV5JJLkZT7L+7g0hkzAnuSQIlrSLoEvujUkR
	klFNdKcCmK7sIWv5b4bTM43r4c+4n0a+ukmiA6YBz12JneF8FPmu7AadZJfcrXUrpU+WjG3oEuQ
	lynB1OmT3++4JYcjDoIVfGIt1IQhqwJ94vj6qYCvyRb76/FD2THWOjaVD3M9dw3G4s2aFjU8cOp
	wOYD0XvLiNYA386POG00M9Vm8kX81ntdIoQzj1GP8SVFJze4Vcp5eWvgmhvA4ki9zjuiaE2hGdJ
	flLcEuRja00VtGgM8K8/HuhaE+tfENB9h4nF+2mUcENICazmBTcFdcNEvFJVg+1cGgWK54TG0ej
	Xv0r0Zg76n6yfnzLSKnySPmLdHi6T/agV5fGEGW6mLynNGCEy+mBzK+yxtthBtGAdK28oT88dc6
	ECIAps9KQ=
X-Received: by 2002:a05:600c:698d:b0:4bd:93a4:5101 with SMTP id 5b1f17b1804b1-4bdb2565f7bmr785235e9.28.1797642662095;
        Fri, 18 Dec 2026 17:11:02 -0800 (PST)
Received: from fre3dom.speedport.ip (p200300e37f167ad328c929402e3bbe82.dip0.t-ipconnect.de. [2003:e3:7f16:7ad3:28c9:2940:2e3b:be82])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm328363f8f.9.2026.12.18.17.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:11:01 -0800 (PST)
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
Subject: [PATCH] accel/ivpu: Add PCI shutdown callback
Date: Sat, 19 Dec 2026 02:10:55 +0100
Message-ID: <20261219011055.6522-1-javid.rzyv@gmail.com>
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

The driver has no shutdown callback so
when system shuts down or reboots NPU
stays running and PCI core even wakes it first.
So when NPU attached in to VM, after virsh
shutdown or a clean poweroff inside the VM,
the host's FLR on the NPU freezes the whole host.

Add a new PCI shutdown with the same
stopping steps like ivpu_dev_fini, without freeing
memory. First aborting current jobs, disabling PM
recovery, disabling PM, preparing for reset,
and doing shutdown.

Fixes: 35b137630f08 ("accel/ivpu: Introduce a new DRM driver for Intel VPU")
Cc: stable@vger.kernel.org
Signed-off-by: Javid Rzayev <javid.rzyv@gmail.com>
---
During the testing tool which I created for monitoring
in kubernetes NPU usage in my local Hardware Arrow Lake
NPU 8086:ad1d, host kernel 7.4-rc7 I noticed when KVM guest
shuts down or poweroff it hangs host itself which only
I can restore with hard reset. I tried to check logs
including dmesg but it was not give much info and only way
I found to catch when it happening was video recording.
I did almost 15-20 tests but here exactly last tests with all logs
where with the same kernel without this patch (base bc1673beace7),
the host hangs; with the patch, alive 6 out of 6
(4 with poweroff, 2 with virsh shutdown).

Before writing this I checked how other drivers do shutdown.
habanalabs and qaic call their full remove, i915 and xe have a
separate lighter shutdown. I followed i915/xe and used only the
stopping steps from ivpu_dev_fini, without freeing memory.
If you prefer to call ivpu_remove instead, I can send v2.

How to reproduce: the NPU passed to a KVM guest, then in
the guest npuload (a small program that opens /dev/accel/accel0
and creates buffers in a loop) followed by poweroff right away.

 drivers/accel/ivpu/ivpu_drv.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/accel/ivpu/ivpu_drv.c b/drivers/accel/ivpu/ivpu_drv.c
index 2c761a6aa6ca..571855922ff6 100644
--- a/drivers/accel/ivpu/ivpu_drv.c
+++ b/drivers/accel/ivpu/ivpu_drv.c
@@ -954,11 +954,23 @@ static const struct pci_error_handlers ivpu_drv_pci_err = {
 	.reset_done = ivpu_pm_reset_done_cb,
 };
 
+static void ivpu_pci_shutdown(struct pci_dev *pdev)
+{
+	struct ivpu_device *vdev = pci_get_drvdata(pdev);
+
+	ivpu_jobs_abort_all(vdev);
+	ivpu_pm_disable_recovery(vdev);
+	ivpu_pm_disable(vdev);
+	ivpu_prepare_for_reset(vdev);
+	ivpu_shutdown(vdev);
+}
+
 static struct pci_driver ivpu_pci_driver = {
 	.name = KBUILD_MODNAME,
 	.id_table = ivpu_pci_ids,
 	.probe = ivpu_probe,
 	.remove = ivpu_remove,
+	.shutdown = ivpu_pci_shutdown,
 	.driver = {
 		.pm = &ivpu_drv_pci_pm,
 	},

base-commit: bc1673beace7c40712458c6811c2a44363e57333
-- 
2.47.3

