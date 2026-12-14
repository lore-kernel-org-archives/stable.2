Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212987;
	b=Cammd7U8gFFtijF84j87gvNn6CFyjtGdh2YLj6VtKFPVqZrwVaJmIV6mJjkbP2pczeBV
	 kIPWRKQsp5rr4kuLsVWrtUHlhunFmYwyMFlhecWkOcKSkDBD6G7mehYWNPcQ1rvbxBeST
	 lKbXCP6XBnaFio0CGSGZLU4KRe/Aq9MynV/Wots3W00JesClxRrVims2TbO+yhKkSMp+D
	 VUePfbmuT3h4K282W096fx4yY6qLgewzQ1bOHAzIFbpz5Cuc5dIvtW/j1KvQY2+767kT4
	 Rt7ObD8FybNsZEzkrMe1akjaVs0jQPXW/Bsr9bhkcJXGmhYDxM9x9nktWoDsX3lbgPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212987;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=lhPzBnAIoen68J+fvvMTU8X010BxX6rRxuG2f1MT/Jw=;
	b=givioMYADGqWssGM9YluihREmuPzqfRJ2zTfXo3z1zwwoNjW79nlKH00eiF0NB17YblZ
	 YNCOlfCmlIEPvibYC0GXYU9SkpGV/hRZgmrO/Yi8FZbCmCxhXA+bjcAFU3AAjkRi1/7y6
	 m+DzPTChKcudpMSbFs1g68n5d4WP9d6S5h35g0ze4VA615krKoaPtjffNfo87F+psI0+A
	 nDlh5EhAMvETQaAu0QkEeiF1DddoXH+U7etH07frtZP0ATu6TZuDCDAefTbmUsvSVkDeI
	 AI1Iq2VbDzK1FdI7GniwnSTpf1le6SyAz49LUYZ/2lHFthVOtRnYpF+5BoINPq/EAsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lxOR2Jzp;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81AC606A31D;
	Mon, 14 Dec 2026 01:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C81AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lxOR2Jzp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=lh
	PzBnAIoen68J+fvvMTU8X010BxX6rRxuG2f1MT/Jw=; b=lxOR2JzpJY38Ejhopw
	iHlt21QRWq5Wc1I6xzjh+3b8TFGJgRfcXuwzMkk+4YYYMfSxQ3VicxbE7iK4bvd2
	if16I3ltKtYGwif2YC/RVWbEm9QKd7dDsCw26+BTSbfk5Sh2MDQ2JgLmfoAYkFDo
	laAbA3/c00G9msjjLiviAoKAY=
Received: from q.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wBnQyAESx9reXhdOg--.39377S2;
	Mon, 14 Dec 2026 09:48:53 +0800 (CST)
From: XinCheng Wang <guomin16600@163.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Daniel Baluta <daniel.baluta@nxp.com>
Cc: Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	sound-open-firmware@alsa-project.org,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Shuo Qin <23159100078@stu.xidian.edu.cn>
Subject: [PATCH] ASoC: SOF: Intel: Pair platform ops initialization with cleanup
Date: Mon, 14 Dec 2026 09:48:52 +0800
Message-Id: <20261214014852.27651-1-guomin16600@163.com>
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
X-CM-TRANSID:_____wBnQyAESx9reXhdOg--.39377S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXw13Gr43XrWrGr43tw1kZrb_yoW5AFW7pF
	1DXrn5WrZ8Wr4YkF45J3WUGF1jkF9xCw43Wr98W3sxCF43XrWvga17trWUCFWrGrW8C3WS
	va4rAay7J398ArDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UiBMNUUUUU=
X-CM-SenderInfo: 5jxrzxbqrwliqq6rljoofrz/xtbC7AV2PGsfSwVgcQAA3I

The LNL, PTL, WCL and NVL descriptors use sof_mtl_set_ops() to
allocate IPC4 firmware data. Since this allocation is no longer
device-managed, the driver must free it explicitly. Without an
ops_free callback, sof_ops_free() leaves the allocation behind on
probe failure and device removal.

Use hda_ops_free as on MTL. This also covers PTL-H, which shares the
PTL descriptor, and NVL-S, which has its own descriptor.

Fixes: 9b6896538ea7 ("ASoC: SOF: Intel: Do not use resource managed allocation for ipc4_data")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: XinCheng Wang <guomin16600@163.com>
---
 sound/soc/sof/intel/pci-lnl.c | 1 +
 sound/soc/sof/intel/pci-nvl.c | 2 ++
 sound/soc/sof/intel/pci-ptl.c | 2 ++
 3 files changed, 5 insertions(+)

diff --git a/sound/soc/sof/intel/pci-lnl.c b/sound/soc/sof/intel/pci-lnl.c
index acb4429df9ecf64f26f49d107e88fd4ea94c6c4e..5e212b6b3acd3a7190211cc1bc796353066a7412 100644
--- a/sound/soc/sof/intel/pci-lnl.c
+++ b/sound/soc/sof/intel/pci-lnl.c
@@ -56,6 +56,7 @@ static const struct sof_dev_desc lnl_desc = {
 	.nocodec_tplg_filename = "sof-lnl-nocodec.tplg",
 	.ops = &sof_lnl_ops,
 	.ops_init = sof_lnl_ops_init,
+	.ops_free = hda_ops_free,
 };
 
 /* PCI IDs */
diff --git a/sound/soc/sof/intel/pci-nvl.c b/sound/soc/sof/intel/pci-nvl.c
index bb3c29ef547773a2b598c0f7afb44bc178667212..b292b2568f323ce5fdfbca5a615ecda5610f5e2a 100644
--- a/sound/soc/sof/intel/pci-nvl.c
+++ b/sound/soc/sof/intel/pci-nvl.c
@@ -54,6 +54,7 @@ static const struct sof_dev_desc nvl_desc = {
 	.nocodec_tplg_filename = "sof-nvl-nocodec.tplg",
 	.ops = &sof_nvl_ops,
 	.ops_init = sof_nvl_ops_init,
+	.ops_free = hda_ops_free,
 };
 
 static const struct sof_dev_desc nvl_s_desc = {
@@ -84,6 +85,7 @@ static const struct sof_dev_desc nvl_s_desc = {
 	.nocodec_tplg_filename = "sof-nvl-nocodec.tplg",
 	.ops = &sof_nvl_ops,
 	.ops_init = sof_nvl_ops_init,
+	.ops_free = hda_ops_free,
 };
 
 /* PCI IDs */
diff --git a/sound/soc/sof/intel/pci-ptl.c b/sound/soc/sof/intel/pci-ptl.c
index 9cb785ef763f635ea8508165d0a5a8d8964ac636..ef140f0cec76b0e789103804c11064c5a56b777d 100644
--- a/sound/soc/sof/intel/pci-ptl.c
+++ b/sound/soc/sof/intel/pci-ptl.c
@@ -54,6 +54,7 @@ static const struct sof_dev_desc ptl_desc = {
 	.nocodec_tplg_filename = "sof-ptl-nocodec.tplg",
 	.ops = &sof_ptl_ops,
 	.ops_init = sof_ptl_ops_init,
+	.ops_free = hda_ops_free,
 };
 
 static const struct sof_dev_desc wcl_desc = {
@@ -84,6 +85,7 @@ static const struct sof_dev_desc wcl_desc = {
 	.nocodec_tplg_filename = "sof-ptl-nocodec.tplg",
 	.ops = &sof_ptl_ops,
 	.ops_init = sof_ptl_ops_init,
+	.ops_free = hda_ops_free,
 };
 
 /* PCI IDs */
-- 
2.34.1

