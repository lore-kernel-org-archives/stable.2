Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089487;
	b=gNhCaAxbN23Ymcfq+7ttXtFj6fm8dDWxHdplMByXM1SgOdp6bDTiS7Y4zhDcx8bTYEoe
	 pfmkiLcqBHCCsIQQU2arrvGytSWgVK/99YSSOFGfRkEh2g0ACZWViNMRsaEdviFtThuA9
	 8StmaNtUQyAw5ro9KeMG0vE1XHDcf1rU/BiBXc+M7axd6lQzRx84y26c6K46caPkFoSqD
	 44wx+NbMPJBcrbPDO+QjX0/eWACVHwlbJgf3OFuPUj3a1a0q7hhYPepbIMFNovVzLFNo9
	 iO6WBOtgx/OAeW9e9depUbwfNx7/v+3O4/6goHShJkpxBP62H1F9S6kYym4LGUNkxyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089487;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=r5Veek2pLrRjcwHdhXH3jgjxCiHH/n8jEV/tDTG8yOM=;
	b=5CcarcseP0y8H10Iu2zBAXM2wTlK7cD7hYiDbzvkTZGvJxAEK+jP6+GkhuR9aJnsBjE8
	 4MZit0Vdey3RW56Or9UlqlGT5NdMOSxCSRblS/tHzQacIJ4/35Ju5cCtELxRgXqQ6ca9L
	 15aXDCJn75m3h6HDy5CvArnRebvhBQFVlA6wvteaSHDfmEWY1RcVBqJmwB8Z1iAtNS6nN
	 u1BYSj0upfCs29vKIId93wMy9KxlzDMdCC5azLAA6QhedpO4QLguKw3Jr2AcobGMVr8Mu
	 JriHsvgWP8bStsQ80H1qNWBzTyPFgITaPMifbGUv4OivgKPg4w75vLP33ZjW1qls62w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4D7B5606A31A;
	Tue,  1 Dec 2026 01:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D7B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=r5Veek2pLr
	RjcwHdhXH3jgjxCiHH/n8jEV/tDTG8yOM=; b=IFXYeSGdO5BdK9RgQnUGfgZueb
	t0RURjnRlwvVUf15P4xniCoxIK5mYwaZSIWroCESLgXtNlffS5zMtznxWUDfR59h
	tI1OF58nf1pXXQH//SMj5dR0ZszLbu7+0GBk96h6kCWjTjXglyU1Ctd8chw1+Stj
	rVHgEUMa0QY0b4lyE=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [2408:8670:ae1:0:47c9:e36d:dad8:1dfd])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkBWewF7Jg5rAZBsAg--.55462S2;
	Tue, 01 Dec 2026 09:44:28 +0800 (CST)
From: Haoli Zhang <26031212468@stu.xidian.edu.cn>
To: mchehab@kernel.org
Cc: hverkuil@kernel.org,
	linux-media@vger.kernel.org,
	syzbot+09b54b89ef0ae7af3c2b@syzkaller.appspotmail.com,
	25031212117@stu.xidian.edu.cn,
	byu@xidian.edu.cn,
	stable@vger.kernel.org
Subject: [PATCH v2] media: v4l2-tpg: check bounds for SAV/EAV markers
Date: Tue,  1 Dec 2026 09:43:54 +0800
Message-Id: <20261201014354.3063578-1-26031212468@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkBWewF7Jg5rAZBsAg--.55462S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCrykWF4ftw17KrWkXF1UKFg_yoW5uw1xp3
	Wq93ZFkF98tF12va1jgr4xXFyqy3Z3GF1UJrW7Gw1fuw15tw4Ivayqkr1Y9FWYyF1rAFWa
	yF1DArsF9F4fu37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9v14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4j6r
	4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IE
	rcIFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vEOx0_KwCF04k20xvY0x0EwIxGrwCFx2
	IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v2
	6r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67
	AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IY
	s7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr
	0_GrUvcSsGvfC2KfnxnUUI43ZEXa7VUbOBMtUUUUU==
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAQUOEWsNkVpSiQAAst

The SAV and EAV insertion paths write a four-byte marker at an offset
derived from the compose width. On a horizontally subsampled plane, that
offset can leave fewer than four bytes in the line. For example, a 16-pixel
chroma line has an img_width of 8 bytes, while the EAV offset can be 5.
The final marker byte then falls just beyond the line. If that line is at
the end of the final plane, the write reaches beyond the vmalloc-backed
buffer.

Check that the complete marker fits within img_width before writing it.
Skip the marker when fewer than four bytes remain. Apply the same guard to
SAV and EAV, since both paths perform the same unchecked four-byte write.

Fixes: 9991deff1ac9 ("[media] vivid-tpg: add helper functions to simplify common calculations")
Reported-by: syzbot+09b54b89ef0ae7af3c2b@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=09b54b89ef0ae7af3c2b
Cc: stable@vger.kernel.org
Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
---
v2:
- Rebased onto media-committers.git fixes.
- Added Cc: stable@vger.kernel.org per Media CI.

 drivers/media/common/v4l2-tpg/v4l2-tpg-core.c | 48 +++++++++++--------
 1 file changed, 28 insertions(+), 20 deletions(-)

diff --git a/drivers/media/common/v4l2-tpg/v4l2-tpg-core.c b/drivers/media/common/v4l2-tpg/v4l2-tpg-core.c
index e1d5c220f738..2904d7f02c0c 100644
--- a/drivers/media/common/v4l2-tpg/v4l2-tpg-core.c
+++ b/drivers/media/common/v4l2-tpg/v4l2-tpg-core.c
@@ -2417,33 +2417,41 @@ tpg_fill_plane_extras(const struct tpg_data *tpg,
 	}
 	if (tpg->insert_sav) {
 		unsigned offset = tpg_hdiv(tpg, p, tpg->compose.width / 3);
-		u8 *p = vbuf + offset;
+
 		unsigned vact = 0, hact = 0;
 
-		p[0] = 0xff;
-		p[1] = 0;
-		p[2] = 0;
-		p[3] = 0x80 | (params->sav_eav_f << 6) |
-			(vact << 5) | (hact << 4) |
-			((hact ^ vact) << 3) |
-			((hact ^ params->sav_eav_f) << 2) |
-			((params->sav_eav_f ^ vact) << 1) |
-			(hact ^ vact ^ params->sav_eav_f);
+		if (offset <= img_width && img_width - offset >= 4) {
+			u8 *p = vbuf + offset;
+
+			p[0] = 0xff;
+			p[1] = 0;
+			p[2] = 0;
+			p[3] = 0x80 | (params->sav_eav_f << 6) |
+				(vact << 5) | (hact << 4) |
+				((hact ^ vact) << 3) |
+				((hact ^ params->sav_eav_f) << 2) |
+				((params->sav_eav_f ^ vact) << 1) |
+				(hact ^ vact ^ params->sav_eav_f);
+		}
 	}
 	if (tpg->insert_eav) {
 		unsigned offset = tpg_hdiv(tpg, p, tpg->compose.width * 2 / 3);
-		u8 *p = vbuf + offset;
+
 		unsigned vact = 0, hact = 1;
 
-		p[0] = 0xff;
-		p[1] = 0;
-		p[2] = 0;
-		p[3] = 0x80 | (params->sav_eav_f << 6) |
-			(vact << 5) | (hact << 4) |
-			((hact ^ vact) << 3) |
-			((hact ^ params->sav_eav_f) << 2) |
-			((params->sav_eav_f ^ vact) << 1) |
-			(hact ^ vact ^ params->sav_eav_f);
+		if (offset <= img_width && img_width - offset >= 4) {
+			u8 *p = vbuf + offset;
+
+			p[0] = 0xff;
+			p[1] = 0;
+			p[2] = 0;
+			p[3] = 0x80 | (params->sav_eav_f << 6) |
+				(vact << 5) | (hact << 4) |
+				((hact ^ vact) << 3) |
+				((hact ^ params->sav_eav_f) << 2) |
+				((params->sav_eav_f ^ vact) << 1) |
+				(hact ^ vact ^ params->sav_eav_f);
+		}
 	}
 	if (tpg->insert_hdmi_video_guard_band) {
 		unsigned int i;

base-commit: 37760be5a04b538bbd25099000e37d3208c27efe
-- 
2.34.1

