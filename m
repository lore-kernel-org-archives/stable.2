Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772926;
	b=XNtAqVI/5XhguKSdwu+S6AttPbiCDvrMT93xtQK9T4lArpgoLJ7MEGZHdH9bfRGC5ebi
	 YHPvTl1XmbV7sAWH+VPA0pCllmQCBzif+KufocqActFywWVJPvjRRjsKq+FoxUCUuAg1x
	 326Dsn7N5JtFxg50J64kh/kNbldUXqWQ3Yfs+3BW91JSWyVu4yh3ftAPrfRSygBwz04k3
	 Fx/KcuIJ3mp/+qCIYdnULT8xnCopkdlnLpQaVtkUpDOMTZazcbvC+HoYaWkOgDHBpzVSr
	 b/UcXxm7y5qMu4cWO7mOsrlH7YhEfjQFKSDu9Ro7H3MJi6e2ZZeNf5rz3YQS2A14L0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772926;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=F0ILyYA6M3yuXM2tS9zuMnsThuPr3tA3bQVbhOjbsC4=;
	b=tzBDHgvih2P0czufyhgy91MYY7jnAwE3TN8SlWTP5BnyIBp1hXy+VurHAjUWCn42Es32
	 WH3xN9JNRFoFle5ujAbcNAmfigHGsxl2zOaeSHAa1mRM4Aqvuas9KYzvlXvmobBkQu2G3
	 QN6Qsv7vpY27RoryKw4MmZUAoAl5SZ2b2XRgAreF19qcZC4lVNW5da3ut8W+BTsRVcoQ7
	 X757Jq45nJbEaVJhr0E6IDKRmw/tNVGEfLgSQcKrlnuy3+v9wHRKAf2J47/PvTkc+rUm1
	 3Yflg8QjSD8TQhVaDlt9pla2Rx1eQohYXLN+ehMt1d5HPQRPrL67Mtym7Axv3NXLNfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=LGOrdEkb;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910D2606A32F;
	Sun, 20 Dec 2026 13:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 910D2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=LGOrdEkb
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7192359da;
	Sun, 20 Dec 2026 21:22:00 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Russell King <linux@armlinux.org.uk>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2] ARM: sunxi: mc_smp: Drop boot_lock while polling for cluster L2 WFI
Date: Sun, 20 Dec 2026 22:21:58 +0900
Message-Id: <20261220132158.4162926-1-runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa2939dc5a503a1kunm6a2c3a03b3f34
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGUhNVh5DSU9MGUoYGkwYSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=LGOrdEkbH+HTSrXlJg2SiWMrBLoftwntn0nAyYsjIjselUD49htgbTSIxuOF18pXCmlIXLwjAQeGnaC5EM+FwwYk4EERd3w/l6Lm9lKE14MsiVw5yltHWquSmwyZGfTJiSN+wLO4M7jZYR2LbxNP0xMQwtjUU4AJY8xjEbnZneY=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=F0ILyYA6M3yuXM2tS9zuMnsThuPr3tA3bQVbhOjbsC4=;
	h=date:mime-version:subject:message-id:from;

sunxi_mc_smp_cpu_kill() acquires boot_lock with spin_lock_irq() and then
calls readl_poll_timeout() with a non-zero sleep interval (POLL_USEC =
100 us) while waiting for cluster L2 WFI. Because readl_poll_timeout()
sleeps via usleep_range(), calling it while holding a spinlock with
interrupts disabled triggers a sleeping-in-atomic bug.

Using readl_poll_timeout_atomic() under boot_lock would avoid sleeping
in atomic context, but could spin with interrupts disabled for up to
TIMEOUT_USEC (100 ms) if L2 WFI times out. Instead, follow the same
polling pattern used for CPU WFI right above in sunxi_mc_smp_cpu_kill():
check CPUCFG_CX_STATUS_STANDBYWFIL2 under boot_lock, drop boot_lock
around usleep_range(POLL_USEC / 2, POLL_USEC) when L2 is not yet idle,
and recheck sunxi_mc_smp_cluster_is_down(cluster) and
CPUCFG_CX_STATUS_STANDBYWFIL2 after reacquiring boot_lock before calling
sunxi_cluster_powerdown(). Remove the now-unused <linux/iopoll.h>
include.

An LLM assisted with this patch. Our static analysis tool flagged this
issue.

Compile-tested only (ARCH=arm sunxi_defconfig W=1 build of
arch/arm/mach-sunxi/mc_smp.o with Clang 21.1.8, zero warnings);
runtime behavior was not tested.

Fixes: 7cbea6327e76 ("ARM: sun9i: smp: Support CPU/cluster power down and hotplugging for cpu1~7")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
Changes in v2:
- Drop boot_lock around usleep_range() while polling for cluster L2 WFI
  instead of busy-waiting up to 100 ms with interrupts disabled via
  readl_poll_timeout_atomic(), and recheck cluster state under boot_lock
  before calling sunxi_cluster_powerdown().
- Remove the now-unused <linux/iopoll.h> include.
- Link to v1: https://lore.kernel.org/all/20261220102556.4082589-1-runyu.xiao@seu.edu.cn/

 arch/arm/mach-sunxi/mc_smp.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/arch/arm/mach-sunxi/mc_smp.c b/arch/arm/mach-sunxi/mc_smp.c
index 277f6aa8e6c25..7f4e2e5424f9f 100644
--- a/arch/arm/mach-sunxi/mc_smp.c
+++ b/arch/arm/mach-sunxi/mc_smp.c
@@ -15,7 +15,6 @@
 #include <linux/cpu_pm.h>
 #include <linux/delay.h>
 #include <linux/io.h>
-#include <linux/iopoll.h>
 #include <linux/irqchip/arm-gic.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
@@ -581,17 +580,26 @@ static int sunxi_mc_smp_cpu_kill(unsigned int l_cpu)
 		goto out;
 
 	/* wait for cluster L2 WFI */
-	ret = readl_poll_timeout(cpucfg_base + CPUCFG_CX_STATUS(cluster), reg,
-				 reg & CPUCFG_CX_STATUS_STANDBYWFIL2,
-				 POLL_USEC, TIMEOUT_USEC);
-	if (ret) {
+	for (tries = 0; tries < count; tries++) {
+		reg = readl(cpucfg_base + CPUCFG_CX_STATUS(cluster));
+		if (reg & CPUCFG_CX_STATUS_STANDBYWFIL2)
+			break;
+
+		spin_unlock_irq(&boot_lock);
+		usleep_range(POLL_USEC / 2, POLL_USEC);
+		spin_lock_irq(&boot_lock);
+
+		if (!sunxi_mc_smp_cluster_is_down(cluster))
+			goto out;
+	}
+
+	if (tries >= count) {
 		/*
 		 * Ignore timeout on the cluster. Leaving the cluster on
 		 * will not affect system execution, just use a bit more
 		 * power. But returning an error here will only confuse
 		 * the user as the CPU has already been shutdown.
 		 */
-		ret = 0;
 		goto out;
 	}
 
-- 
2.34.1

