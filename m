Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322812;
	b=bwKvDIdFrP1moqmZ6T1h/odY8xEKEVK8leiUIx2N1vUzD9xUjFhOMWjtAIvjHQp7qYkj
	 VSc/FGLN8oVUy6TEUI7/bJYzQmve3CEKLOBQVYtThU/0QanQnxwC05lz6faxuPr7vjjMK
	 XRTV0aNjWUq8cDgb8yjRxYHoarDAbdxoLADjCaEqDcuVxL1/wN4OGnlYPJ/NQgdJ0JdjI
	 lYuhgEK36wfmdW8MjBa9NK1mbvC9VASuJItCIjFdy48iMoSO2vDp0hGPmhIiADHCE+hKm
	 bF/uiRUcoQrYHNFmtZZYbt3om39ezvQg4lb5QBNZ29Qj3oB9mBzgLBTMnQWcp3y1SJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322812;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=elFLf2ts4tHgJwxE+xer9GeM+HARJvqn3D3enqtksYU=;
	b=EGaXqeoTjpZuqy1qY4AQ5B3PYt+humrWTakmMJ0iYOxyY2WOdIUSSsqD0A2v1aa9SInE
	 RZnQlyS/bcDfodZ8+YqYyYRLSSAeqcF0rwhMb5E8HFIDAl/Zx95nEAfvapNYTYl+Oae1N
	 5RVA7EnE8R3BxGBpFKXElH0tV4uCIRprwwykUGyCuEwIgbC9SO7SQB/neC96WvncopdC3
	 02RSoThd3NZIkBTw/LIVbiSL4qcWOrUsYSGvsOu7hQb6XZMJ5XPKTB1dzNIW6HlPUxIHn
	 Rwm0Xr4dt6Jg0hNYo2XdqEjf4rwZeOv1SCBqECWSNOq10/sSM+WUEDW1aRmkMknLDmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyeGqzvh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A6F606A322;
	Thu,  3 Dec 2026 18:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyeGqzvh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 523E11F000C1;
	Thu,  3 Dec 2026 18:33:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796322811;
	bh=elFLf2ts4tHgJwxE+xer9GeM+HARJvqn3D3enqtksYU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gyeGqzvhEkMUQo53DLYr9tR0rgDjwQ93tnhedA7t8JiaFJpuppzSfJh73o/Xuci7v
	 sDh3tUVF2Vxgc/F+OC8V9mmKcINLdcpei1bnxRl5HJ4GOt51uwCo7I7U8F7b72rUF3
	 b87mYGjP6IATpt1Hv8RlWvJpyj/9OlqPYVSKYRtZFHIBaumJWtEXUvqy4TTrGcNdSw
	 yFhhf/19bF1B9SpxhaysvWFg5BmIzaemizRPCc1OEiM6TnCnj5dqxyFKlkAkzJYINJ
	 v+sj9XZeEfiGzuTqTQ8d5V7V7PL2s5bI8VRWb8D8aVj21Q1Zxnd9s44r59xDNiup75
	 aW5MhnPvIbj2Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Elie Morisse <syniurge@gmail.com>,
	Shyam Sundar S K <shyam-sundar.s-k@amd.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Bakulchandra Shah <Nehal-bakulchandra.shah@amd.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 08/10] i2c: amd-mp2: Synchronise IRQ completion with command timeout
Date: Thu,  3 Dec 2026 18:31:12 +0000
Message-ID: <20261203183214.1939736-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203183214.1939736-1-lee@kernel.org>
References: <20261203183214.1939736-1-lee@kernel.org>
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

On transfer timeout, amd_mp2_rw_timeout() resets i2c_common->reqcmd to
i2c_none without synchronising against amd_mp2_irq_isr() or clearing
i2c_common->msg.  A delayed interrupt then invokes
i2c_amd_cmd_completion(), which dereferences the freed
i2c_common->msg->buf in dev_dbg() and unconditionally calls complete(),
prematurely waking a subsequent transfer.

Protect command state transitions and IRQ completion dispatch with a
spinlock, ignore interrupts when reqcmd is i2c_none, clear
i2c_common->msg when a command ends, and drop the racy msg->buf
dev_dbg() from i2c_amd_cmd_completion().

Fixes: 529766e0a011 ("i2c: Add drivers for the AMD PCIe MP2 I2C controller")
Closes: https://sashiko.dev/#/bug/linux-e7a691b1-b6dc-40c3-9444-f514df014d30
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/i2c/busses/i2c-amd-mp2-pci.c  | 29 +++++++++++++++++++++------
 drivers/i2c/busses/i2c-amd-mp2-plat.c |  5 -----
 drivers/i2c/busses/i2c-amd-mp2.h      |  3 +++
 3 files changed, 26 insertions(+), 11 deletions(-)

diff --git a/drivers/i2c/busses/i2c-amd-mp2-pci.c b/drivers/i2c/busses/i2c-amd-mp2-pci.c
index cc24a4f648fa..495a131dcfc3 100644
--- a/drivers/i2c/busses/i2c-amd-mp2-pci.c
+++ b/drivers/i2c/busses/i2c-amd-mp2-pci.c
@@ -43,13 +43,15 @@ static int amd_mp2_cmd(struct amd_i2c_common *i2c_common,
 		       union i2c_cmd_base i2c_cmd_base)
 {
 	struct amd_mp2_dev *privdata = i2c_common->mp2_dev;
+	unsigned long flags;
 	void __iomem *reg;
 
-	i2c_common->reqcmd = i2c_cmd_base.s.i2c_cmd;
-
 	reg = privdata->mmio + ((i2c_cmd_base.s.bus_id == 1) ?
 				AMD_C2P_MSG1 : AMD_C2P_MSG0);
+	spin_lock_irqsave(&privdata->lock, flags);
+	i2c_common->reqcmd = i2c_cmd_base.s.i2c_cmd;
 	writel(i2c_cmd_base.ul, reg);
+	spin_unlock_irqrestore(&privdata->lock, flags);
 
 	return 0;
 }
@@ -184,6 +186,7 @@ void amd_mp2_process_event(struct amd_i2c_common *i2c_common)
 {
 	struct amd_mp2_dev *privdata = i2c_common->mp2_dev;
 	struct pci_dev *pdev = privdata->pci_dev;
+	unsigned long flags;
 
 	if (unlikely(i2c_common->reqcmd == i2c_none)) {
 		pci_warn(pdev, "received msg but no cmd was sent (bus = %d)!\n",
@@ -193,7 +196,10 @@ void amd_mp2_process_event(struct amd_i2c_common *i2c_common)
 
 	__amd_mp2_process_event(i2c_common);
 
+	spin_lock_irqsave(&privdata->lock, flags);
 	i2c_common->reqcmd = i2c_none;
+	i2c_common->msg = NULL;
+	spin_unlock_irqrestore(&privdata->lock, flags);
 	amd_mp2_c2p_mutex_unlock(i2c_common);
 }
 EXPORT_SYMBOL_GPL(amd_mp2_process_event);
@@ -203,6 +209,7 @@ static irqreturn_t amd_mp2_irq_isr(int irq, void *dev)
 	struct amd_mp2_dev *privdata = dev;
 	struct pci_dev *pdev = privdata->pci_dev;
 	struct amd_i2c_common *i2c_common;
+	unsigned long flags;
 	u32 val;
 	unsigned int bus_id;
 	void __iomem *reg;
@@ -215,15 +222,19 @@ static irqreturn_t amd_mp2_irq_isr(int irq, void *dev)
 
 		reg = privdata->mmio + ((bus_id == 0) ?
 					AMD_P2C_MSG1 : AMD_P2C_MSG2);
+		spin_lock_irqsave(&privdata->lock, flags);
 		val = readl(reg);
 		if (val != 0) {
 			writel(0, reg);
 			writel(0, privdata->mmio + AMD_P2C_MSG_INTEN);
-			i2c_common->eventval.ul = val;
-			i2c_common->cmd_completion(i2c_common);
+			if (i2c_common->reqcmd != i2c_none) {
+				i2c_common->eventval.ul = val;
+				i2c_common->cmd_completion(i2c_common);
+			}
 
 			ret = IRQ_HANDLED;
 		}
+		spin_unlock_irqrestore(&privdata->lock, flags);
 	}
 
 	if (ret != IRQ_HANDLED) {
@@ -240,7 +251,13 @@ static irqreturn_t amd_mp2_irq_isr(int irq, void *dev)
 
 void amd_mp2_rw_timeout(struct amd_i2c_common *i2c_common)
 {
+	struct amd_mp2_dev *privdata = i2c_common->mp2_dev;
+	unsigned long flags;
+
+	spin_lock_irqsave(&privdata->lock, flags);
 	i2c_common->reqcmd = i2c_none;
+	i2c_common->msg = NULL;
+	spin_unlock_irqrestore(&privdata->lock, flags);
 	amd_mp2_c2p_mutex_unlock(i2c_common);
 }
 EXPORT_SYMBOL_GPL(amd_mp2_rw_timeout);
@@ -350,12 +367,12 @@ static int amd_mp2_pci_probe(struct pci_dev *pci_dev,
 		return -ENOMEM;
 
 	privdata->pci_dev = pci_dev;
+	mutex_init(&privdata->c2p_lock);
+	spin_lock_init(&privdata->lock);
 	rc = amd_mp2_pci_init(privdata, pci_dev);
 	if (rc)
 		return rc;
 
-	mutex_init(&privdata->c2p_lock);
-
 	pm_runtime_set_autosuspend_delay(&pci_dev->dev, 1000);
 	pm_runtime_use_autosuspend(&pci_dev->dev);
 	pm_runtime_put_autosuspend(&pci_dev->dev);
diff --git a/drivers/i2c/busses/i2c-amd-mp2-plat.c b/drivers/i2c/busses/i2c-amd-mp2-plat.c
index 6fa369be3981..9d4f8d0cb15b 100644
--- a/drivers/i2c/busses/i2c-amd-mp2-plat.c
+++ b/drivers/i2c/busses/i2c-amd-mp2-plat.c
@@ -85,11 +85,6 @@ static void i2c_amd_start_cmd(struct amd_i2c_dev *i2c_dev)
 static void i2c_amd_cmd_completion(struct amd_i2c_common *i2c_common)
 {
 	struct amd_i2c_dev *i2c_dev = amd_i2c_dev_common(i2c_common);
-	union i2c_event *event = &i2c_common->eventval;
-
-	if (event->r.status == i2c_readcomplete_event)
-		dev_dbg(&i2c_dev->pdev->dev, "readdata:%*ph\n", event->r.length,
-			i2c_common->msg->buf);
 
 	complete(&i2c_dev->cmd_complete);
 }
diff --git a/drivers/i2c/busses/i2c-amd-mp2.h b/drivers/i2c/busses/i2c-amd-mp2.h
index 9b7e9494dd12..d883606be3cf 100644
--- a/drivers/i2c/busses/i2c-amd-mp2.h
+++ b/drivers/i2c/busses/i2c-amd-mp2.h
@@ -12,6 +12,7 @@
 #include <linux/i2c.h>
 #include <linux/pci.h>
 #include <linux/pm_runtime.h>
+#include <linux/spinlock.h>
 
 #define PCI_DEVICE_ID_AMD_MP2	0x15E6
 
@@ -174,6 +175,7 @@ struct amd_i2c_common {
  * @mmio: iommapped registers
  * @c2p_lock: controls access to the C2P mailbox shared between
  *	      the two adapters
+ * @lock: protects command state against concurrent IRQ handling
  * @c2p_lock_busid: id of the adapter which locked c2p_lock
  */
 struct amd_mp2_dev {
@@ -181,6 +183,7 @@ struct amd_mp2_dev {
 	struct amd_i2c_common *busses[2];
 	void __iomem *mmio;
 	struct mutex c2p_lock;
+	spinlock_t lock; /* protects command state against IRQ handling */
 	u8 c2p_lock_busid;
 	unsigned int probed;
 	int dev_irq;
-- 
2.56.1.911.g883d8bcb20-goog

