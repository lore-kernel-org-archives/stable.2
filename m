Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747643;
	b=0qgJ2EKxs+awvY4z4HruNXZq8lneM+TGaLR7Vz8oSe444gmgbxeDRUtnRSDPrXYTaNom
	 d65HjK9rAiRPOirwu2Z/80hAggXa1Zz6J/RTGzmrNm9Hiu3plH4s0ab+1tT8SdahpjYUx
	 YkmUF+dm1Ok7EBkot5eAKWDytob0e40/5z3O+mq2EIm4/zP+50MaBmF99qax7tdRydy2o
	 gAkqzAdIZlZz/8XEzJnSNrw3nuiG0rbxHw6ArU3wngy927xQdgSLwsNmbTx0a5y1nBIKB
	 eRtdrxJiR/IMCMvss1iIiwUA9L6Me43+ic2PqJqc82RjuZlnJfgRHnCr+2wCRO/MeIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747643;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bBTp71NdhqyyUQ9+PM5MrC8ZERqEstwAGp6kqlfCewI=;
	b=19MUZa21S4v2rhOO1BDbwFojDQppnIgaxHEaDNIYKaWr3hrze+DyumAczPy+ckMqFeCL
	 Ge8TgQG9taLNAkBomTt2PGODBRXD0TyOsuYeXA+T9SDOzFFmrUqajb9x68nkIpfoem0fT
	 gezUsoy7ULWzV7XaSlzeRiVEFcUscSnu9SsV+4WpwRzhX8AtPziZZNqAE8he7iWYxfCMN
	 IH3DsVfEaSqfASGvf7IeZKDNngXdw1aiqXLCelEWA6hpvew9DwmPzgrfKIiaaotcPO9FJ
	 Hd2ULGZHAUt9DQbAXLzDUCRddrmm5dC9BmJU5N2dPThAxVnylGTcCQCE/qa4yH5431g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FudSbog5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A084B606A31D;
	Tue,  8 Dec 2026 16:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FudSbog5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAC201F0092B;
	Tue,  8 Dec 2026 16:34:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747643;
	bh=bBTp71NdhqyyUQ9+PM5MrC8ZERqEstwAGp6kqlfCewI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FudSbog57H+Mn0qtz00D63nl7WuTBolIn7aeLoOFQT2leodnYTrqiDqLPIIzjEyat
	 qaeC54+kPlZI83zrCds+gXZ/QSSdj8L42j9KHdtY2MKKCZey0lOgPmkckJFI/1wpOS
	 6YNibLoLeC9Gk9i4zTPOunSkZJEjWMH2V24Pt9vZFOjZxo8/IZ/BHE5DYodip8iaTx
	 /wf7Gylfd0JxghTS7gfXD6h5RJyVntAtxY35fS3RuazLi4BnBGoFP7kcfVsoaOW3Pa
	 H0bRyCjFnAXTOynb6ut7lbw1PCKBkzfvPoDfRnFRHE2s/PfUftGZQiK5efIvoAFoLz
	 +jQKb6oRdQcvg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Elie Morisse <syniurge@gmail.com>,
	Shyam Sundar S K <shyam-sundar.s-k@amd.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Bakulchandra Shah <Nehal-bakulchandra.shah@amd.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 7/9] i2c: amd-mp2: Synchronise IRQ completion with command timeout
Date: Tue,  8 Dec 2026 16:31:50 +0000
Message-ID: <20261208163248.1658285-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208163248.1658285-1-lee@kernel.org>
References: <20261208163248.1658285-1-lee@kernel.org>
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

v1 => v2:
 - Rebase onto next-20261207 (no functional change)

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
2.56.1.987.g2ec0ab4260-goog

