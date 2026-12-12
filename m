Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069166;
	b=QXgdvBqz7lTFBm/3IA0N6jvux1pqr4dEGLZANu6ApqeKMBvpdUT/J1TkTnagCmioPZSy
	 zOJ9Lc6W6PKwMBR2+eNF9bvZFp3gihj0Pn2W5g/71uSXzpNRmQE5DQwS5J71cgSf2RNVz
	 uGZfwv+ZA4jVSxgk8H5QWdcxok3OUGnNNbYf57aUf1se6A8PkCF0+tNTZqJlwZeq2M6h1
	 W/I1HBAGZ9jRzZ1+BlN78TktvOhPpwA5z4S04+iuLolqBlne1+s8pYC0bFdU+8mlJyF/G
	 82skZg3ZfQc9xSivN2PZLFswsMcl4aSEgUg9F5w9pdzlIu9bXmSJZYana0Yx8SKHAdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069166;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Wluk0D3n06WTQTjPtLq01oouzl08PHTnkVtMfkprNzc=;
	b=g4i7ZZgd4KiA/aQQiYbikkr9p1eDQ2PfQpnBXY7yzpCE93NDSDXOO6VLOUIMj6KT8cKg
	 tPQb5m5mGIDIsoZUClEE+bmA6k/EyzF0PJLM6VJ0TMuOucDiWq5spgtCD/oGqAjRsOV8/
	 y0k/zH9nWw+jCSUrlfeWsWyyscSiUnStRpYuJ5EKz0K+8mZV79g9y+CGQFHu2Gdvxolgm
	 JvuVNn+D86AFiTG281nGnsVYiu27IP2hz/OqstqX997+HxMOzNmGXb4CnvEd1rpeYvgZh
	 yG7nje6M5GhIemlUMTWF0o5v4sW86VaiPusykf3wVFmKW1maQf2B+vrZIb+5mOB+n6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7FF3F606A31A;
	Sat, 12 Dec 2026 09:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF3F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=Wluk0D3n06
	WTQTjPtLq01oouzl08PHTnkVtMfkprNzc=; b=cb4Cbjs+rsDxV6VCHXdWpHiX2V
	0OxK3UWbgod9pw4Lmn70nBXMiTFoXAT/9L+EuZbypiAPGGGaYMU7330QB+DU0LBZ
	5m8J0PndXJWmJgxOVemS6JFF78HFzvypYlXqVnX/4CAWP35Ty0fngtpl5HPmaunu
	dqbMEQWmNH4lx32fE=
Received: from q.localdomain (unknown [113.200.174.35])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkDGjMZVGR1rUkAoAA--.35951S2;
	Sat, 12 Dec 2026 17:52:31 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Dave Airlie <airlied@redhat.com>
Cc: Thomas Zimmermann <tzimmermann@suse.de>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] drm/mgag200: Stop connector polling before device teardown
Date: Sat, 12 Dec 2026 17:52:20 +0800
Message-Id: <20261212095220.205207-1-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkDGjMZVGR1rUkAoAA--.35951S2
X-Coremail-Antispam: 1UD129KBjvJXoW7CrWrGFy3Zr43tF45KF1DAwb_yoW8Cw43pF
	ZxJayjkrZ5tFsrKw45A3W293W5Aa97ZrWxurZ7Xw1Ikrn0yrZ2kryFya4DWF1rArZ5Awnx
	ZF9Fq3W7CF4UCF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r4fMxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
	W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8HE_tUUUUU==
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUFCWscDQBjHgAAsP

The device creation helpers start connector polling before
drm_dev_register(). If registration fails or the PCI driver is removed,
the delayed poll work is left active and can outlive the DRM device
that contains it.

Call drm_kms_helper_poll_fini() on registration failure and before
unregistering the DRM device on removal. This cancels the delayed work
synchronously before the device and its resources are released.

Fixes: 2bae076f3e35 ("drm/mgag200: Set .detect_ctx() and enable connector polling")
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/gpu/drm/mgag200/mgag200_drv.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/mgag200/mgag200_drv.c b/drivers/gpu/drm/mgag200/mgag200_drv.c
index dfae5812284dd05c64017e66feb7968746e79f33..769d15b6ca27db82ef08163949bcfb577ee5acca 100644
--- a/drivers/gpu/drm/mgag200/mgag200_drv.c
+++ b/drivers/gpu/drm/mgag200/mgag200_drv.c
@@ -20,6 +20,7 @@
 #include <drm/drm_managed.h>
 #include <drm/drm_module.h>
 #include <drm/drm_print.h>
+#include <drm/drm_probe_helper.h>
 
 #include "mgag200_drv.h"
 
@@ -275,8 +276,10 @@ mgag200_pci_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	dev = &mdev->base;
 
 	ret = drm_dev_register(dev, 0);
-	if (ret)
+	if (ret) {
+		drm_kms_helper_poll_fini(dev);
 		return ret;
+	}
 
 	/*
 	 * FIXME: A 24-bit color depth does not work with 24 bpp on
@@ -291,6 +294,7 @@ static void mgag200_pci_remove(struct pci_dev *pdev)
 {
 	struct drm_device *dev = pci_get_drvdata(pdev);
 
+	drm_kms_helper_poll_fini(dev);
 	drm_dev_unregister(dev);
 	drm_atomic_helper_shutdown(dev);
 }
-- 
2.34.1

