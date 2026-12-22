Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924968;
	b=xYV8MzdefBQTOe1DARCaFGNy5FKfqUIF2jKATyWSSwnnklNajjPDZOVs0eupqpD66BTE
	 Gt6ZeMOFukoGsIozMuOFczxSLa0rhNHYNBTiMekB1rwt7kJW3okr9VFD4CIYP9D0qMU8/
	 WBx1qQLhZ5C2MNhJ1oaMAhVFNjpRQ1rrOs3tKJu3LrxP8DNdBSlZxbZ9uBFbOsp6MLVOK
	 S/6hlZ60EErH70hsbZML81GWyJpNWrDiiNGXSbSFYM/KerjUzpLze3bhoO54uXjmyXK0A
	 O9yIQVvteP2tKe27dJAfbE89kBJ/phIWaaLpvlph/p4zAtWl7xXYoz7evfK26K/TkGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924968;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Message-ID:
	 Date:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Xoba0IDFVw5Jy3+HUG460N6M+ENsjtn6h8Qz1Zay9NY=;
	b=aeBRfgd7edLL1nNZywyoS7l2/u9Z8P2H9LRsvZy8PcDPmCWJIEbq8SSYr52vAMGJ83Eg
	 IDlQqGrnhaKC1OZTL/fyuwCTWwet3WBel4o0aQQ2ox9vOWmdggteL1WsRrrxEYvRdpoFr
	 aYte0gN8Rn+Uo4pcC8RwGlcMoQKPcSEjEn2ItltQnNj8Pzntt6Z1O5hpfEwJ/9bGAX5wg
	 eDuWfFAJS+ww0xzP7IpKOxUkDNtWrjtrtMT0/3wq3gtU/klrRvJucwAN+4/5TaWUrz128
	 z7uYhzmZNqc8tyuatv7bfJkn57jGZEaaSoHPs5WGXUHIDBUBdDlHylINm7sHAn6aQBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD974606A31A;
	Tue, 22 Dec 2026 07:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD974606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Message-ID:Date; bh=Xoba0IDFVw5Jy3+HUG460N6M+ENsjtn6h8Qz1Zay9NY=;
	b=VDStpCp011fbE6gxgXn8yGTdkSQ17BIWgoyul1GYNyR1Cy5GgAIG0xOikvGBrS
	Qve18LFmJpxEng3l83BP1wTJZqTzWCC+GnDWCRyusKNYr+B6D148Bxh1jUaLq7UK
	Gqj6seBEil+3wPhLAawcCtJaFLurUfQtRJoeTEH/Blv+0=
Received: from [127.0.0.1] (unknown [113.200.174.23])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkB2viFVKCprhvkaAA--.52249S2;
	Tue, 22 Dec 2026 15:35:49 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Borislav Petkov <bp@alien8.de>,
    Tony Luck <tony.luck@intel.com>
Cc: linux-edac@vger.kernel.org,
    stable@vger.kernel.org,
    Bin Yu <byu@xidian.edu.cn>,
    XinCheng Wang <26031212453@stu.xidian.edu.cn>,
    linux-kernel@vger.kernel.org
Subject: [PATCH] EDAC/x38: Keep the MMIO mapping in private data
Message-ID: <179792493703.12556.8004515287966239268@stu.xidian.edu.cn>
Date: Tue, 22 Dec 2026 15:35:37 +0800
X-CM-TRANSID:BLQMCkB2viFVKCprhvkaAA--.52249S2
X-Coremail-Antispam: 1UD129KBjvJXoWxurWxuw4xuF15Kw4UtF4rGrg_yoW5Kr15pa
	9xG3WYkayFyr17K3Z7Ar4jvF1ay3y2g3yIka9Fy3yIvwnIyryqqF95tFy2yFyrC3yvgF4S
	y3W5t34UC3ZFkrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9m14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4x0x7Aq67IIx4CEVc8vx2IE
	rcIFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_GF4l42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r
	1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x0JUD9NsUUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUPCWspPAI9sgACsz
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

The X38 driver stores the MCHBAR mapping directly in mci->pvt_info.
The EDAC core releases that field with kfree(), so normal removal
passes an I/O mapping to the slab allocator after iounmap(). The
edac_mc_add_mc() failure path has the same invalid free.

Allocate private data through edac_mc_alloc() and store the mapping
in a member instead. The driver continues to unmap the register
window, while the EDAC core frees only the private allocation. This
also preserves the existing probe failure cleanup.

Fixes: 0bbb265f7089 ("EDAC/mc: Get rid of silly one-shot struct allocation in edac_mc_alloc()")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
Built the patched x38_edac.o and edac_mc.o with W=1 using GCC 11.4
in x86_64 modular and i386 built-in configurations on Linux v7.4.
DEBUG_SPINLOCK and PROVE_LOCKING were enabled. Hardware testing and
runtime validation on an X38 controller are still needed.

The pvt_info ownership issue was also discussed in October 2023.
https://lists.openwall.net/linux-kernel/2023/10/09/267

 drivers/edac/x38_edac.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/edac/x38_edac.c b/drivers/edac/x38_edac.c
index 2b55daca33..2400334c7d 100644
--- a/drivers/edac/x38_edac.c
+++ b/drivers/edac/x38_edac.c
@@ -95,6 +95,10 @@
 
 #define X38_CAPID0 0xe0	/* see P.94 of spec for details */
 
+struct x38_priv {
+	void __iomem *window;
+};
+
 static int x38_channel_num;
 
 static int how_many_channel(struct pci_dev *pdev)
@@ -165,7 +169,8 @@ static void x38_get_and_clear_error_info(struct mem_ctl_info *mci,
 				 struct x38_error_info *info)
 {
 	struct pci_dev *pdev;
-	void __iomem *window = mci->pvt_info;
+	struct x38_priv *priv = mci->pvt_info;
+	void __iomem *window = priv->window;
 
 	pdev = to_pci_dev(mci->pdev);
 
@@ -319,6 +324,7 @@ static int x38_probe1(struct pci_dev *pdev, int dev_idx)
 	int rc;
 	int i, j;
 	struct mem_ctl_info *mci = NULL;
+	struct x38_priv *priv;
 	struct edac_mc_layer layers[2];
 	u16 drbs[X38_CHANNELS][X38_RANKS_PER_CHANNEL];
 	bool stacked;
@@ -334,7 +340,6 @@ static int x38_probe1(struct pci_dev *pdev, int dev_idx)
 
 	how_many_channel(pdev);
 
-	/* FIXME: unconventional pvt_info usage */
 	layers[0].type = EDAC_MC_LAYER_CHIP_SELECT;
 	layers[0].size = X38_RANKS;
 	layers[0].is_virt_csrow = true;
@@ -344,7 +349,7 @@ static int x38_probe1(struct pci_dev *pdev, int dev_idx)
 
 
 	rc = -ENOMEM;
-	mci = edac_mc_alloc(0, ARRAY_SIZE(layers), layers, 0);
+	mci = edac_mc_alloc(0, ARRAY_SIZE(layers), layers, sizeof(*priv));
 	if (!mci)
 		goto unmap;
 
@@ -361,7 +366,8 @@ static int x38_probe1(struct pci_dev *pdev, int dev_idx)
 	mci->dev_name = pci_name(pdev);
 	mci->edac_check = x38_check;
 	mci->ctl_page_to_phys = NULL;
-	mci->pvt_info = window;
+	priv = mci->pvt_info;
+	priv->window = window;
 
 	stacked = x38_is_stacked(pdev, drbs);
 
@@ -432,6 +438,7 @@ static int x38_init_one(struct pci_dev *pdev, const struct pci_device_id *ent)
 static void x38_remove_one(struct pci_dev *pdev)
 {
 	struct mem_ctl_info *mci;
+	struct x38_priv *priv;
 
 	edac_dbg(0, "\n");
 
@@ -439,7 +446,8 @@ static void x38_remove_one(struct pci_dev *pdev)
 	if (!mci)
 		return;
 
-	iounmap(mci->pvt_info);
+	priv = mci->pvt_info;
+	iounmap(priv->window);
 
 	edac_mc_free(mci);
 }

