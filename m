Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421668;
	b=cqu5bZ6+DYErdWeqAthpth7bLD0nRY1RK+kZfVTUQffFIIy6jXdNi81tG9MSl3+xSvTE
	 ucgSNP6ZtNoG3aF1shhbuooaOFtxg7QgvAURO5qtvL+Vf6xl6hA9U+PnmZG/2NAzZvEP6
	 WhpE8iq7fAjJVxUCUHi7v3FS2tkmFKmpQ6eSbCIFDwprduXGqPpUqNu4W5hh8VFm3/yeK
	 UqtFolEDkORmgTvRtTJJJofXKADQka1tNMBNsMhEKzDovkuxBdAyzG8TGpKSjIe9FRDem
	 BNvhrRWq4Bpxazg8baPAwdhlC295+j6u3/Y6VQhnYvbTDPDVYj86ddFi/NVMbot8fAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421668;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Z3TcrSrwOvNTWx/Btl1x6SHtuJYJzsVJ/Ju5KzOBjrY=;
	b=sP96M07+eOVJUjRuig+DHX6efVLqILwO60vYrEQzhXuqtugrMYptVJIlYX0sUI82DYX9
	 SAMuLf6swDE17dHn1sMXIyaQknECjatlqSSoFYeA6mpuy8D9nfhjOhlpqFyp/EkcHZ80y
	 CwMDcDwH3R+1c1AnQo6fjWSymDdk8gM9D18vlWft2VQGlqr7XCr7gvA4PCVQp1BYCEnrd
	 QGwcMwuXIjohsk1oXgJyrs+qifs6GorBAsq7B5gmTejboW+frviVinEtlGKy2s3eQvpTK
	 O5IQ4G8thjE4XTKAvvXEH2UAbpP5k58+TxN76LHP+EDSWBnrv7iS7OsKqzdLA1RDzaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69760606A31D;
	Wed, 16 Dec 2026 11:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69760606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=Z3TcrSrwOv
	NTWx/Btl1x6SHtuJYJzsVJ/Ju5KzOBjrY=; b=CQbrqB4JYhl6SsNNVWl9M0TlR4
	KJVIDw/A4BXIFWkHoHxnRySiK1QYfnFb3PDnrNbyEukbfmvZUkdSt+40QC0IodZx
	mTeOCC894fKav0tuuMWckKQd0uEqaw+1BYh83BG/oCO8aiv6XD0Sy39qFIi3BvSV
	j00vy2f0TZ+BW/Iyg=
Received: from stu.xidian.edu.cn (unknown [113.200.174.75])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkDGj8lXeiJrJbJZAA--.20396S2;
	Wed, 16 Dec 2026 19:47:36 +0800 (CST)
From: Xincheng Wang <26031212453@stu.xidian.edu.cn>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH] bus: mhi: host: pci_generic: free saved PCI state on error and removal
Date: Wed, 16 Dec 2026 19:47:34 +0800
Message-Id: <20261216114735.115062-1-26031212453@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkDGj8lXeiJrJbJZAA--.20396S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Zw1fCFW3uFWkXr15WrWktFb_yoW8tw17pF
	s5ur4YkrZ3JrWUta1DKay2yrn8Gws2vryUCry7Gw1jqF9xtryqqrWv9FyYgF17C3929ay7
	A3W5G34UWayvvF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4kMxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJV
	W8JbIYCTnIWIevJa73UjIFyTuYvjxU4TKZDUUUU
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAgUJBWshVOCBVAACsi

mhi_pci_probe() saves a copy of the PCI configuration for recovery
and reset. pci_load_saved_state() leaves the copy intact so it can be
reused. The driver never frees it, even when probe fails after saving
the state. In one test kmemleak reported:

  unreferenced object (size 96):
    backtrace:
      pci_store_saved_state+0x100/0x220
      mhi_pci_probe+0xce1/0x1510

Free mhi_pdev->pci_state in mhi_pci_remove() after unregistering the MHI
controller and on the mhi_pci_probe() error unwind paths.

Found with syzkaller in QEMU. Compile-tested on x86-64 with W=1.
The fix has not been runtime-tested.

Fixes: 8ccc3279fcad ("mhi: pci_generic: Add support for reset")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
---
 drivers/bus/mhi/host/pci_generic.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index b636e2c23..30fff82fc 100644
--- a/drivers/bus/mhi/host/pci_generic.c
+++ b/drivers/bus/mhi/host/pci_generic.c
@@ -14,6 +14,7 @@
 #include <linux/module.h>
 #include <linux/pci.h>
 #include <linux/pm_runtime.h>
+#include <linux/slab.h>
 #include <linux/timer.h>
 #include <linux/workqueue.h>
 
@@ -1440,7 +1441,7 @@ static int mhi_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 
 	err = mhi_register_controller(mhi_cntrl, mhi_cntrl_config);
 	if (err)
-		return err;
+		goto err_free_state;
 
 	/* MHI bus does not power up the controller by default */
 	err = mhi_prepare_for_power_up(mhi_cntrl);
@@ -1475,6 +1476,8 @@ static int mhi_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	mhi_unprepare_after_power_down(mhi_cntrl);
 err_unregister:
 	mhi_unregister_controller(mhi_cntrl);
+err_free_state:
+	kfree(mhi_pdev->pci_state);
 
 	return err;
 }
@@ -1504,6 +1507,7 @@ static void mhi_pci_remove(struct pci_dev *pdev)
 		mhi_soc_reset(mhi_cntrl);
 
 	mhi_unregister_controller(mhi_cntrl);
+	kfree(mhi_pdev->pci_state);
 }
 
 static void mhi_pci_shutdown(struct pci_dev *pdev)
-- 
2.34.1

