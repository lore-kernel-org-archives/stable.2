Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560655;
	b=2kwNTBrjhAP3GIbpyw6VNGx6ljBfkfi8VQXa7WNYw76hcVPR9Vhhm1B0P2eA2bLSDUTS
	 V2ymZDmZ6LJFCzHaDQBjp5H0hlnMG4CV6NOalpwhl9u48vUeupEjVDVTC33eND0X7KlMr
	 P+nrHL+IJDI57zfsBFF3ZsQcEr2o5dWFG5W/iNqc3xLRhzcFVg7OxTrT84vnwR9XvC/MO
	 rGUHUBido1CCFAzVT782arAi6e4gOMBDRFSge0t9kZhMn+Z6uvizyvXhFV/zYgADRPhzE
	 oD3X2oHmdHQiGv2WKkRV6Fc7xhNLqLkNduUhxK3325b5UVBIy4pFCSKiurKcWy/v0/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560655;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MMJ2f9WCPY670OLLwCn0naSD6KDKdA44KkmkiFSUEIE=;
	b=DrYfomY+QMSDb0GcPBnEB7uZ9lrD0156+LL+mWH7Mi+ergLbAnkTPArWIcp+wautRpST
	 7ufvf5AMixXs+f0oJQduF+rSJKcqxIIhYzNSj8iK5+Z4uPoc8x4IHca8KiLUEpv0touDv
	 3ywCJv0T7NIV5t0xoMzOwUukVKI/qjct3qcX1wZ38fYZNxmR+pLEg/rAtJV7ZyHP4xx/z
	 YyqlEx5zK9niHumtGgxsjKPSSud1sO5DUxJ54haveLLxGJ1r+TfVR/Exsy1J5cmo+vU+Q
	 3xZC4de9OqXPHCkRZhzc0WV65i7U7fBIx0K8+jHbzfqW8hDGNW5GPWOSJTv7lqnfpzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=KOM6eksz;
	arc=none smtp.remote-ip=115.124.28.2
Received: from out28-2.mail.aliyun.com (out28-2.mail.aliyun.com [115.124.28.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED85606A334;
	Fri, 18 Dec 2026 02:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BED85606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=KOM6eksz
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797560646; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=MMJ2f9WCPY670OLLwCn0naSD6KDKdA44KkmkiFSUEIE=;
	b=KOM6eksz7d0bxRMd+ClXKCq7aDdEh/0IRceEwBdNBsWVQQyrW5B70jHxc5gpzb5IDJEDObJc0Hru+CpnN5XdNZm7Nn9aH84A3vGs6uG0wgK/3g0xOmpVt1+mWqFbQ8Y/tl8soFD4ORQWI9zLlP7+TVtewNCzM+MCagbuRB63zmc=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436351|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0141607-0.00371255-0.982127;FP=16097666468026019822|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kQdrWzr_1797560645;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kQdrWzr_1797560645 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 10:24:06 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: Lino Sanfilippo <LinoSanfilippo@gmx.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: slicoss: make the firmware size checks match what the loader reads
Date: Fri, 18 Dec 2026 10:24:05 +0800
Message-ID: <20261218022405.136461-1-guozh23@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

Both firmware loaders read more bytes than the size check they perform
allows.

slic_load_rcvseq_firmware() reads one 4-byte instruction word and one
instruction data byte per sequencer instruction, that is five bytes per
iteration, after having read the instruction count itself:

        4 + 5 * codelen

but it only rejects firmware whose size is smaller than codelen + 4.

slic_load_firmware() sums the section headers and the contents into
datalen, while the code area it reads is longer than that: one instruction
word is read before the first pass, and the second pass reads an
instruction word before each section, in addition to the section contents
again, so it reads

        datalen + 4 * numsects

bytes.  The sum in datalen is also 32 bit wide, so section sizes taken
from the image can wrap it and pass the check.

Compare the required bytes against the image size without wrapping, and
leave room for the extra instruction words.

A userspace copy of the two loaders, given a 64-byte sequencer image with
codelen = 60 (the loader reads 304 bytes), a 68-byte main image with one
56-byte section (the loader reads 72 bytes) and an 80-byte image with
three 16-byte sections (the loader reads 88 bytes), is reported by
AddressSanitizer:

  ERROR: AddressSanitizer: heap-buffer-overflow
  READ of size 4
  0 bytes to the right of 64-byte region

Fixes: 60c140df15db ("net: ethernet: slicoss: add slicoss gigabit ethernet driver")
Cc: stable@vger.kernel.org
Reviewed-by: Guanglei Zhu <zhugl3@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
---
 drivers/net/ethernet/alacritech/slicoss.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/alacritech/slicoss.c b/drivers/net/ethernet/alacritech/slicoss.c
index c1949ca060ca..238d839c0b84 100644
--- a/drivers/net/ethernet/alacritech/slicoss.c
+++ b/drivers/net/ethernet/alacritech/slicoss.c
@@ -1070,7 +1070,7 @@ static int slic_load_rcvseq_firmware(struct slic_device *sdev)
 	codelen = slic_read_dword_from_firmware(fw, &idx);
 
 	/* do another sanity check against firmware size */
-	if ((codelen + 4) > fw->size) {
+	if (codelen > (fw->size - 4) / 5) {
 		dev_err(&sdev->pdev->dev,
 			"invalid rcv-sequencer firmware size %zu\n", fw->size);
 		err = -EINVAL;
@@ -1111,7 +1111,7 @@ static int slic_load_firmware(struct slic_device *sdev)
 	u32 sectstart[SLIC_FIRMWARE_MAX_SECTIONS];
 	u32 sectsize[SLIC_FIRMWARE_MAX_SECTIONS];
 	const struct firmware *fw;
-	unsigned int datalen;
+	size_t datalen;
 	const char *file;
 	int code_start;
 	unsigned int i;
@@ -1156,10 +1156,11 @@ static int slic_load_firmware(struct slic_device *sdev)
 	}
 
 	/* do another sanity check against firmware size */
-	if (datalen > fw->size) {
+	if (datalen > fw->size ||
+	    fw->size - datalen < 4 * numsects) {
 		dev_err(&sdev->pdev->dev,
-			"invalid firmware size %zu (expected >= %u)\n",
-			fw->size, datalen);
+			"invalid firmware size %zu (expected >= %zu)\n",
+			fw->size, datalen + 4 * numsects);
 		err = -EINVAL;
 		goto release;
 	}
-- 
2.50.1

