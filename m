Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911234;
	b=4mwXMI8yh7+vT1f2ZANhHfvNYV9Cpja63n6ZS/90yyNOswDrc8GvPGvTrt6/R5Fi0Pbp
	 BC1Wu66D6v6m4Kbwtxn1y0MzV9Mi+EvMAVZDrsjbrWB8+P2Lllj4ZqbbLPnsPru3HGrm6
	 XD3FozBqLY36RZtZ+ZBtzmo2In4rGAmU8jSer5/wKMmtNBzXXXBrNdfTGw4WtO29hLSOh
	 ZnCZhhorCg1U2ejOxAPSOHSQPvj9PARaMpmiepXpewFM9jvms7ZyrE7vwMV+kEIIujLiO
	 Jo1X/FxEoSE9XdkZbe5fF7s7J+43/m2Yj0OP86AZgEkDx8xUumeciW2OEs6AlU4HRFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911234;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8dddVFuYrquHjxTY0ehx2/lQT7uY3bIcfNS9j3lD5qs=;
	b=hVzviN3gBRvpZ66W2wkTQhiVc6xOTrAO9PJSq9D3vnylFSByIhb+ceaQfQK3KzwAv1hI
	 B3PJPH4evgpGUCxyRiFhHUfSwdddiDNqgErlJn1pY0shGf+Z1ZLd499qKPUHVb/uIDSEz
	 SqxAhKjMVubGaKnFNYzUoUC70GJI5pNwx/uhKsqbyY+S1ccQ0byosDubcEcYIhIKAdWyH
	 Hz/SMs/ymah0nA8zZxQ3Ojt1CY+RHs0NwI1tAP7auc6tNgWcWg482alMYZDBkLlscY0aD
	 HXpPA5QHRqyKC1K8mWsWvXcDoFJOP0G2bwsBjAXLZG3RnZCWkn6NKPwHX6hESjHBSTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=A2zQb066;
	arc=none smtp.remote-ip=115.124.28.74
Received: from out28-74.mail.aliyun.com (out28-74.mail.aliyun.com [115.124.28.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82393606A337;
	Tue, 22 Dec 2026 03:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82393606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=A2zQb066
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797911230; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=8dddVFuYrquHjxTY0ehx2/lQT7uY3bIcfNS9j3lD5qs=;
	b=A2zQb066il4mMY2gf+0O8wL8q5vkTl+2/XZMvsSYoWfnt1s/YFG6ze7RdtUDV0w4FYv9dzpGXZ8uw+wMInhYa125rU+JZxeM1sCW/0TTCvM8SfuvGoKj/2HhidIj67+fsq1P6rbuhYuVnUqjap9z97Ro54RSuREg4eyO0VYERIA=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0203124-0.000232882-0.979455;FP=16097662142993993450|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kTK1YXq_1797911229;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kTK1YXq_1797911229 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 11:47:09 +0800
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
Subject: [PATCH net v2] net: slicoss: make the firmware size checks match what the loader reads
Date: Tue, 22 Dec 2026 11:47:08 +0800
Message-ID: <20261222034708.2095714-1-guozh23@xiaopeng.com>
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
datalen, and the loops that download the code then keep one dword
pre-fetched: one instruction word is read before the first pass, the
second pass reads one before each section, and the last read of the first
pass is a dword that is never used.  The main firmware images shipped for
these adapters are exactly datalen bytes long, so that last read is 4
bytes past the end of the image.  The sum in datalen is also 32 bit wide,
so section sizes taken from the image can wrap it and pass the check.

Read the low and high instruction words directly in the inner loops
instead of pre-fetching them, advance the read index by the section size
when the second pass skips a section whose start address is below 0x8000,
and sum the sizes in u64 so that the size check cannot wrap, 32 bit
kernels included.

A userspace copy of the two loaders, given a 64-byte sequencer image with
codelen = 60 (the loader reads 304 bytes) and a 68-byte main image with
one 56-byte section (the loader reads 72 bytes), is reported by
AddressSanitizer:

  ERROR: AddressSanitizer: heap-buffer-overflow
  READ of size 4
  0 bytes to the right of 64-byte region

With the corrected loaders both images are rejected, and the reads stay
inside the two shipped main firmware images (gbdownload.sys, 98324 bytes,
and oasisdownload.sys, 81940 bytes, both exactly datalen long) and the two
sequencer images (2564 bytes each).

Found by an internal static analysis scan and confirmed by manual review
against torvalds master (db76e4b3b62c).  Not tested on real hardware; the
loaders were reproduced in userspace and the size checks were run against
the firmware images from linux-firmware.

Fixes: 60c140df15db ("net: ethernet: slicoss: add slicoss gigabit ethernet driver")
Cc: stable@vger.kernel.org
Suggested-by: Lino Sanfilippo <LinoSanfilippo@gmx.de>
Reviewed-by: Guanglei Zhu <zhugl3@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
---
v2: Read the instruction words inside the loops instead of pre-fetching
    them, so the loaders no longer read past the end of the image; advance
    the read index by the section size when the second pass skips a section
    whose start address is below 0x8000; sum the firmware sizes in u64
    instead of size_t so the size check cannot wrap on 32 bit kernels.
    Drop the padding requirement from v1: the images shipped in
    linux-firmware are exactly datalen bytes long (Lino Sanfilippo).
v1: https://lore.kernel.org/netdev/20261218022405.136461-1-guozh23@xiaopeng.com/

 drivers/net/ethernet/alacritech/slicoss.c | 29 +++++++++++------------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/alacritech/slicoss.c b/drivers/net/ethernet/alacritech/slicoss.c
index c1949ca060ca8..08881043a3c28 100644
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
@@ -1111,14 +1111,13 @@ static int slic_load_firmware(struct slic_device *sdev)
 	u32 sectstart[SLIC_FIRMWARE_MAX_SECTIONS];
 	u32 sectsize[SLIC_FIRMWARE_MAX_SECTIONS];
 	const struct firmware *fw;
-	unsigned int datalen;
+	u64 datalen;
 	const char *file;
 	int code_start;
 	unsigned int i;
 	u32 numsects;
 	int idx = 0;
 	u32 sect;
-	u32 instr;
 	u32 addr;
 	u32 base;
 	int err;
@@ -1158,7 +1157,7 @@ static int slic_load_firmware(struct slic_device *sdev)
 	/* do another sanity check against firmware size */
 	if (datalen > fw->size) {
 		dev_err(&sdev->pdev->dev,
-			"invalid firmware size %zu (expected >= %u)\n",
+			"invalid firmware size %zu (expected >= %llu)\n",
 			fw->size, datalen);
 		err = -EINVAL;
 		goto release;
@@ -1168,7 +1167,6 @@ static int slic_load_firmware(struct slic_device *sdev)
 		sectstart[i] = slic_read_dword_from_firmware(fw, &idx);
 
 	code_start = idx;
-	instr = slic_read_dword_from_firmware(fw, &idx);
 
 	for (sect = 0; sect < numsects; sect++) {
 		unsigned int ssize = sectsize[sect] >> 3;
@@ -1179,11 +1177,11 @@ static int slic_load_firmware(struct slic_device *sdev)
 			/* write out instruction address */
 			slic_write(sdev, SLIC_REG_WCS, base + addr);
 			/* write out instruction to low addr */
-			slic_write(sdev, SLIC_REG_WCS, instr);
-			instr = slic_read_dword_from_firmware(fw, &idx);
+			slic_write(sdev, SLIC_REG_WCS,
+				   slic_read_dword_from_firmware(fw, &idx));
 			/* write out instruction to high addr */
-			slic_write(sdev, SLIC_REG_WCS, instr);
-			instr = slic_read_dword_from_firmware(fw, &idx);
+			slic_write(sdev, SLIC_REG_WCS,
+				   slic_read_dword_from_firmware(fw, &idx));
 		}
 	}
 
@@ -1192,21 +1190,22 @@ static int slic_load_firmware(struct slic_device *sdev)
 	for (sect = 0; sect < numsects; sect++) {
 		unsigned int ssize = sectsize[sect] >> 3;
 
-		instr = slic_read_dword_from_firmware(fw, &idx);
 		base = sectstart[sect];
-		if (base < 0x8000)
+		if (base < 0x8000) {
+			idx += sectsize[sect];
 			continue;
+		}
 
 		for (addr = 0; addr < ssize; addr++) {
 			/* write out instruction address */
 			slic_write(sdev, SLIC_REG_WCS,
 				   SLIC_WCS_COMPARE | (base + addr));
 			/* write out instruction to low addr */
-			slic_write(sdev, SLIC_REG_WCS, instr);
-			instr = slic_read_dword_from_firmware(fw, &idx);
+			slic_write(sdev, SLIC_REG_WCS,
+				   slic_read_dword_from_firmware(fw, &idx));
 			/* write out instruction to high addr */
-			slic_write(sdev, SLIC_REG_WCS, instr);
-			instr = slic_read_dword_from_firmware(fw, &idx);
+			slic_write(sdev, SLIC_REG_WCS,
+				   slic_read_dword_from_firmware(fw, &idx));
 		}
 	}
 	slic_flush_write(sdev);
-- 
2.50.1

