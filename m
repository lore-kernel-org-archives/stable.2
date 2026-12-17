Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496583;
	b=m80Bd9LmkUFD2ttbp1csvQHc3HsahwN+V/1dRr+fbNDTFWmwQTGHoF4Wh9JhS6PvziBt
	 ivuMxDyPrDd3Td4LIjEDNZs8KwPJShS4ngOP/7Sch2sW2v3x4JuBCTXWh1X1YlPShIhkw
	 kcaVOyU0OkSlYhfcrJzCygPkOH10UiYmCYFixYXmzijBnXcEupJhTXe+uTbZVgAQsrUJb
	 sygYR2kopVNYnz1vhxEqaUHjvJ85yeFRC9sWIGmoIJp+rDQ9estcBwg/EIemTo1cYUA1j
	 ZdTHRVAbnm/5S65O7RFj9Icf5jvZdCi4LWP4/C8wgCdO8x5SOdutV6UxRODVyTgMasg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XIJ9o9Owe7HW6VTE3iFb9q9oaa3UdRJoeua3Ga8+iK8=;
	b=qCgzkFWqur9oyR9AgUb5oXMcr4S8JN2EWfDNDlb8Gx7BHx8bod1qVYEkQTpKC7i8ahav
	 01U5cTR+O+0jNOjjlq1KdYNmZqRb79NNlf2+z0JZv9vbljbCyd510mg0hHKiHgx2DcBmj
	 vYF8s+8/bXNBh56LJI6D3yBejJX9nXV/D0jCeQxE+u1+WjUpba5ce65jJM4RV/7YRbBaW
	 EAJeVL3mWl+HKfAqGoDyoIOA5wUJkMoYPsHNCHohV/rWrvuNUQ5dYCBA2/193QT+LzZrx
	 3V6hMTbo2QW1GvbI2k3dGSGl8Evl3qjxRLY7wd3wtG2uTic1rmuuhYuTwVvI6RvKTYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uiiOeCxc;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B8E606A685
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82B8E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uiiOeCxc
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so495677c88.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 00:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496580; x=1798101380; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XIJ9o9Owe7HW6VTE3iFb9q9oaa3UdRJoeua3Ga8+iK8=;
        b=uiiOeCxcuDSN9fsymM1R5PYvt74/uFQFOu+8fOm6sOMRGi89Tsb3N19eqOUQBQuWwF
         ODAjvablmMl0X7K83CJCYB9VrW5LixAAoM0RzXj9kx6xEFuhnOa2mOexgMLZWqoXdUDw
         l2NpkkYuYTq2Qi5gyHCUdHtVTXDuYltMZSZUKZRUD6yOFJ9V5r/+NWKVkWhYCtiVbAUX
         a7HFSfd0XDI9E/I9V0+9AfocezVofHVOHvmfcbfc52RHd0Du/bYxylUqCeE+QKB0ljFQ
         qZkRj7LU6lbp/sYyq3ld32pLuhsWoEEHxOuJmJccOpsgMIS+hoFiWjX0Nv8UG+aEEtgx
         8jcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496580; x=1798101380;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XIJ9o9Owe7HW6VTE3iFb9q9oaa3UdRJoeua3Ga8+iK8=;
        b=Xh/rjcIJAkaBr09HUYgk95JMr+ZSO/nXQGI7qCnNsS6feaAHhJeg1ZPafXPLcFMAxT
         fuY4+TFDGmo67+KkziLnfaLcc2/YL0L+dAhonNLw97pJ7hr34MO6uCOoyflE7A1W1WJy
         lQvZwbaLNt4F4CbYxnPToljpi1NBoKYMJPXC/EGseOpROw5+j6NpnLIbLx1rtqwd8uGB
         nBhK+/KcG4zCLHsI4xwnSNkCwvUTgmzXtiPIhF1p9WIAo5WGVfRsZkEYBcqvKjKmlGOZ
         OOSEmZQtZxrLNjWXDf02GYtIgo3GSvpLYo/CbtdxdktMP2JLVw+6t9b2diwCmF0NXajb
         wTYw==
X-Forwarded-Encrypted: i=1; AL+hErHxC02RhlRxWuu5qhyVtSCrsluJY/sb0H9kkxDT7gKsjVo8zGlkMxx2cWr2GVpUc9v6x5zXyH4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvjwLiJbpz3KCl5JgnAXlcGNWYCU7KMjWUSF2K/DZtbBClQHcY
	kYh+Mo7p1zUcUl74X71H5xZyEnvkZwP8tc6RjCqnM9uCprXyvNN4hi6U
X-Gm-Gg: AZFdTZfEn49BsCbylFqnAq2cQNn/Mi9rtNyxLaZiqReK7N6wTp3rVnKD4ONijlVUW93
	FAS7Pa7jFr7v/sg8mWO1DLfo1owA/YTZufNIEUeA7gvQVHmP1OKQZbUn/XqHEsYeIpVMTcPvU3l
	BILlXvCXPX4tSlVtHUgZ4laMZN0X5iLlSQwZNmD90ca/3igE0gJjVrYjXEO2p2riYdfBnL+E3vZ
	MksvMy8zDa/LZXNpzPFHyaXwW/PJjBJ1o6VSbXzs1je8HWhr5T5gNWF5y7GE5dONYATCQlZDW4V
	2/fsxzAqrg2VajHHrjWfOcyf2/SNiX2UUVKGY12+iYQZUI1zZSWdeGweKjq8wYj6kxp0h40b2C8
	DogESQWzQXyvJk37cQlQRw0vfQq/6eguUnyCjsndBN4mRIBX6mc3cFBDV5Fr5ItxACy0cEOGnxq
	btYU7OrlrKSvYG3OVik8SXJm+vBx0APg2dM6/EsGgkjLfoOoO+cAuHjfQRGwz78Ns/KpgjTrrhd
	DmYo5HN9iUKfajOG8soxJwV7zvrHWTvMWKdxuXJqN86N0TIAOKhz4XTwLs1PxxOHYKCAoVbN5Eh
	tPHa2/ORp6KBDdDqJ+pY0kDJ1a9iHLEO6L2A0ezyKTVsYF0xoLEdB3Iucn4=
X-Received: by 2002:a05:7023:c9c7:10b0:1b5:f642:c9ac with SMTP id a92af1059eb24-1bc09484698mr1016449c88.19.1797496579156;
        Thu, 17 Dec 2026 00:36:19 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm16439235c88.8.2026.12.17.00.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:36:18 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Joerg Roedel <joro@8bytes.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	David Woodhouse <dwmw2@infradead.org>
Cc: Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Fenghua Yu <fenghua.yu@intel.com>,
	iommu@lists.linux.dev,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] iommu/vt-d: convert latency_lock to raw_spinlock_t
Date: Thu, 17 Dec 2026 16:36:05 +0800
Message-Id: <20261217083605.3841096-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

modify_irte() and intel_free_irq_resources() hold raw_spinlock_t
irq_2_ir_lock while calling qi_flush_iec() -> qi_submit_sync() ->
dmar_latency_update(), which acquires latency_lock. Because latency_lock
is a sleeping spinlock_t on PREEMPT_RT kernels, enabling DMAR latency
monitoring and changing IRQ affinity triggers an invalid wait context bug:

  [ BUG: Invalid wait context ]
  init/104 is trying to lock:
  (latency_lock){....}-{3:3}, at: dmar_latency_update+0x33/0xe0
  locks held by init/104: 3, on CPU#0:
   #0: (sb_writers#3){.+.+}-{0:0}, at: ksys_write+0x66/0xe0
   #1: (&irq_desc_lock_class){-.-.}-{2:2}, at: irq_set_affinity+0x29/0x60
   #2: (irq_2_ir_lock){....}-{2:2}, at: modify_irte.isra.0+0x3f/0x160
  Call Trace:
   dmar_latency_update+0x33/0xe0
   qi_submit_sync+0xb62/0xc00
   modify_irte.isra.0+0xf8/0x160
   intel_ir_set_affinity+0x94/0xb0

Convert latency_lock to raw_spinlock_t and move the GFP_ATOMIC
perf_statistic allocation in dmar_latency_enable() outside the raw
spinlock (callers in debugfs.c hold rcu_read_lock()). All remaining
critical sections under latency_lock only update or format a small
fixed-size statistics array.

Fixes: 55ee5e67a59a ("iommu/vt-d: Add common code for dmar latency performance monitors")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/iommu/intel/perf.c | 38 +++++++++++++++++++++-----------------
 1 file changed, 21 insertions(+), 17 deletions(-)

diff --git a/drivers/iommu/intel/perf.c b/drivers/iommu/intel/perf.c
index bec98dc..d26e6ac 100644
--- a/drivers/iommu/intel/perf.c
+++ b/drivers/iommu/intel/perf.c
@@ -13,7 +13,7 @@
 #include "iommu.h"
 #include "perf.h"
 
-static DEFINE_SPINLOCK(latency_lock);
+static DEFINE_RAW_SPINLOCK(latency_lock);
 
 bool dmar_latency_enabled(struct intel_iommu *iommu, enum latency_type type)
 {
@@ -24,21 +24,24 @@ bool dmar_latency_enabled(struct intel_iommu *iommu, enum latency_type type)
 
 int dmar_latency_enable(struct intel_iommu *iommu, enum latency_type type)
 {
-	struct latency_statistic *lstat;
+	struct latency_statistic *lstat, *new_lstat = NULL;
 	unsigned long flags;
 	int ret = -EBUSY;
 
 	if (dmar_latency_enabled(iommu, type))
 		return 0;
 
-	spin_lock_irqsave(&latency_lock, flags);
+	if (!READ_ONCE(iommu->perf_statistic)) {
+		new_lstat = kzalloc_objs(*new_lstat, DMAR_LATENCY_NUM,
+					 GFP_ATOMIC);
+		if (!new_lstat)
+			return -ENOMEM;
+	}
+
+	raw_spin_lock_irqsave(&latency_lock, flags);
 	if (!iommu->perf_statistic) {
-		iommu->perf_statistic = kzalloc_objs(*lstat, DMAR_LATENCY_NUM,
-						     GFP_ATOMIC);
-		if (!iommu->perf_statistic) {
-			ret = -ENOMEM;
-			goto unlock_out;
-		}
+		WRITE_ONCE(iommu->perf_statistic, new_lstat);
+		new_lstat = NULL;
 	}
 
 	lstat = iommu->perf_statistic;
@@ -48,8 +51,9 @@ int dmar_latency_enable(struct intel_iommu *iommu, enum latency_type type)
 		lstat[type].counter[COUNTS_MIN] = UINT_MAX;
 		ret = 0;
 	}
-unlock_out:
-	spin_unlock_irqrestore(&latency_lock, flags);
+	raw_spin_unlock_irqrestore(&latency_lock, flags);
+
+	kfree(new_lstat);
 
 	return ret;
 }
@@ -62,9 +66,9 @@ void dmar_latency_disable(struct intel_iommu *iommu, enum latency_type type)
 	if (!dmar_latency_enabled(iommu, type))
 		return;
 
-	spin_lock_irqsave(&latency_lock, flags);
+	raw_spin_lock_irqsave(&latency_lock, flags);
 	memset(&lstat[type], 0, sizeof(*lstat));
-	spin_unlock_irqrestore(&latency_lock, flags);
+	raw_spin_unlock_irqrestore(&latency_lock, flags);
 }
 
 void dmar_latency_update(struct intel_iommu *iommu, enum latency_type type, u64 latency)
@@ -76,7 +80,7 @@ void dmar_latency_update(struct intel_iommu *iommu, enum latency_type type, u64
 	if (!dmar_latency_enabled(iommu, type))
 		return;
 
-	spin_lock_irqsave(&latency_lock, flags);
+	raw_spin_lock_irqsave(&latency_lock, flags);
 	if (latency < 100)
 		lstat[type].counter[COUNTS_10e2]++;
 	else if (latency < 1000)
@@ -98,7 +102,7 @@ void dmar_latency_update(struct intel_iommu *iommu, enum latency_type type, u64
 	lstat[type].counter[COUNTS_MAX] = max_t(u64, max, latency);
 	lstat[type].counter[COUNTS_SUM] += latency;
 	lstat[type].samples++;
-	spin_unlock_irqrestore(&latency_lock, flags);
+	raw_spin_unlock_irqrestore(&latency_lock, flags);
 }
 
 static char *latency_counter_names[] = {
@@ -125,7 +129,7 @@ void dmar_latency_snapshot(struct intel_iommu *iommu, char *str, size_t size)
 		bytes += scnprintf(str + bytes, size - bytes,
 				  "%s", latency_counter_names[i]);
 
-	spin_lock_irqsave(&latency_lock, flags);
+	raw_spin_lock_irqsave(&latency_lock, flags);
 	for (i = 0; i < DMAR_LATENCY_NUM; i++) {
 		if (!dmar_latency_enabled(iommu, i))
 			continue;
@@ -160,5 +164,5 @@ void dmar_latency_snapshot(struct intel_iommu *iommu, char *str, size_t size)
 					  "%12lld", val);
 		}
 	}
-	spin_unlock_irqrestore(&latency_lock, flags);
+	raw_spin_unlock_irqrestore(&latency_lock, flags);
 }
-- 
2.34.1


