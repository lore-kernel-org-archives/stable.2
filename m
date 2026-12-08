Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718656;
	b=ZvPqPF/PJ1Q1m0EmCNqkUZN/fBNC4wmah37iM0J19M6Q1jF6pWl5uSrqF3ccJ2xEU0hp
	 pypMKT4rHjAKv6UcGvsjwieb1/hrOzzuKzXKA5q5/5I1Em+P09Z4voWh+XkrCIvc2z82l
	 g5m7GyD2CkT5bxi0JM7KOoSCNL2OooqrLSMS3yjFFrryTJ123kFfJfhdTTGK9ky2mNWCN
	 P79TfKhsN3ocT/21cAuI7VnvIjK2lg++UlNS+VX9I3Tz7szbd7FFPS0u+4zqqS4gd2aHC
	 3Z+6ZQBvPIgkE/bQKs8yh0QUqkIDDNwdhbPfN0mzskk7yooZ9RUm/CGY55LAb32rXPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718656;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Kbi/URYeknM2rd/NrsbM6UyvnwMOXm7lX3xRMokc91I=;
	b=MyAoRof6g9BBb3iTSZaAY6jAiGAUlbmLMb7zL6hhuaVnMQGMk5Fy7MeLuluu3tkkvbB3
	 0QKfsU/h3aLSSlj1djX0GOmRB17ojSJQ9PsV3ysnn9Svju1O5mk3Orv8D5G1TXAmRy74n
	 XJmAP7UV7YCnEtN/Dpdc2so+n5QTPmFExG5DUSY5EYyFioSUxOCEFaIy+LZuXtkrxiKIU
	 xfNaqPKYOTx3ulmDlEg8oR/CO23g1DWvZYT1U9NiygdZmBZ5+rxpCKxGTl73eanAMPYZ9
	 +xeYcZmVdKkdRLgUu56C9iKun29J0aCoSwT5SaljXyfEnUfaBohUWUXD/7R2om+pJEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=hYBrYont;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D59606A32F;
	Tue,  8 Dec 2026 08:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47D59606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=hYBrYont
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70225d06b;
	Tue, 8 Dec 2026 16:30:48 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: david.rhodes@cirrus.com,
	rf@opensource.cirrus.com,
	tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	patches@opensource.cirrus.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: hda: cs35l41: Fix potential double free on firmware fallback
Date: Tue,  8 Dec 2026 16:30:47 +0800
Message-ID: <20261208083047.2609815-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa254c6db7203a1kunmd69c9c291550ec
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTRkYVkJPGRgaHUMZTUNIGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=hYBrYontrF/zEiT7mu8NfKOZgbxDx7s71kQmR9SHEUWV3ZEutTpGobbDH4dbIlxAMP1EOtsvqS6nSIbia+T7dLqEWLGGO9QFRW6jUIXJ43pUqvCgNgMcNqt198wVQo/mjavwgU1H7/xTiPTa4jsG15DvDbxB24HCARV3SASBvn4=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=Kbi/URYeknM2rd/NrsbM6UyvnwMOXm7lX3xRMokc91I=;
	h=date:mime-version:subject:message-id:from;

If the fallback coefficient file cannot be loaded, the fallback helper
releases the firmware image and its filename. cs35l41_init_dsp() then
releases both again through its scope-based cleanup.

Leave the final pair to cs35l41_init_dsp(). Earlier attempts still
release their firmware before trying another filename.

Fixes: 81d3f4015489 ("ALSA: hda: cs35l41: Use auto-cleanup for firmware loading")
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 sound/hda/codecs/side-codecs/cs35l41_hda.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda.c b/sound/hda/codecs/side-codecs/cs35l41_hda.c
index dd65674e7631..c8b59d84e0e9 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda.c
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda.c
@@ -324,11 +324,9 @@ static int cs35l41_fallback_firmware_file(struct cs35l41_hda *cs35l41,
 	/* fallback try cirrus/part-dspN-fwtype.bin */
 	ret = cs35l41_request_firmware_file(cs35l41, coeff_firmware, coeff_filename,
 					    NULL, NULL, -1, "bin");
-	if (ret) {
-		release_firmware(*wmfw_firmware);
-		kfree(*wmfw_filename);
+	if (ret)
 		goto err;
-	}
+
 	return 0;
 
 err:

base-commit: 4dd10fbbeb9c33709edc89916e19c03c780a0751
