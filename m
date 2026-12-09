Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784796;
	b=Gc3/QSpkSorEy2PL1CGzIMKveZkhvNA6eJvLxvf6SGSp1E0TMx1fdh8036piWuaedXIK
	 8CM9AAahWKSLA+alEPUgymp1NBXAlMe/mygloYgHab5uqvvQCaq07iwPe1MTpsaDMNP30
	 c0FhEVW12BC//ex74YCO4P6bAcYG0R/g+FhWmwBh3iYKzDY6TL86i70Pp5uOXrLWAAq/h
	 f63ycii9yWdBk/vdbFIJzt8Vcue85PvoEyoPHrVl6TKx2L/WTwrTNGc9LJGH/1pLCGbCt
	 4zdnv9i4T/6IUIAe/sgELcZaB+1zy+XrRUABZ5b63CsNnWYE1uAgG5iD2KDk9H/wb6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784796;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=6K4OKntF0Wkz73G1allcv9Ss4f5LGojKCRTsUX/R/6U=;
	b=xWY50WQKgaytrHG7HYFrwAY+lXpnQjYPrDYHn70WLDpGiO2iInuTqFO2KKF5Pv7xHBan
	 HLA3RCEztjOYejY7mci0fb7zLPfvnZGsaxCE3dYd+81j36Vt4hjCeLyVXFNqC1UesOjt+
	 9c7F/r3UhdiKJTnt/EZJf4/CPIdGoSGw8yo0nr37a3wkmMw7MKizDMN7K7NwiVUJdb4bR
	 GFRJmrlQU3+VwVaPFXQ9cgUSlOZpC5DZlQC/CWZ26QqYX2boUm6CHaftkqj3OJQBlKwL2
	 fmvvbyDR/HeiUFD51tVjdq8a6jKHADGQzQK42UMYThE2lGzazPKaGjMd7cjsZaFL7hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5695F606A31D;
	Wed,  9 Dec 2026 02:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5695F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=6K4OKntF0W
	kz73G1allcv9Ss4f5LGojKCRTsUX/R/6U=; b=ep5kXKTEQBFbnFqQ/TlBfFsoqb
	woVv+K5Px9qRWthqVLovm1og6x1vw9+0NVX91vjQ8Z4UIgJ9Ok94taiZGL51uZ0M
	ivqtZV8qaNNeaRtgzxPIJatdKbwIJAysIvR2KJ9hCGRh6ix+ctt+sGovdyP95QKs
	6mlZ4PplvXldJ3MGU=
Received: from q.localdomain (unknown [113.200.174.35])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkAmSpBowhhrIPIQAA--.11799S2;
	Wed, 09 Dec 2026 10:52:59 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: XinCheng Wang <26031212453@stu.xidian.edu.cn>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	Christoph Hellwig <hch@lst.de>
Subject: [PATCH] media: saa7134: Clear the audio thread pointer when creation fails
Date: Wed,  9 Dec 2026 10:52:19 +0800
Message-Id: <20261209025223.3453-1-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkAmSpBowhhrIPIQAA--.11799S2
X-Coremail-Antispam: 1UD129KBjvJXoW7uw1kZr45Jr43Kry8Ww4fuFg_yoW8Wr1DpF
	WUtrWSka9rJw4qka1xJayS9r15Kas5XFW7Wa43uw1ruwnFqa12yry5AayDuF98Ar4fua15
	JF15Ar9rG3yvkw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvvb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4j6r4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGw
	Av7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	MxkF7I0En4kS14v26r126r1DMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r
	4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF
	67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2I
	x0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2
	z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73Uj
	IFyTuYvjxU2QzVUUUUU
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUCCWsYGH9VrAAAsi

kthread_run() returns an error pointer on failure, but tvaudio_init2()
leaves it in dev->thread.thread after printing a warning. Both the scan
and teardown paths only test this field for NULL before passing it to
wake_up_process() or kthread_stop(), respectively. A failed thread
creation can therefore cause an invalid task pointer dereference.

Clear the saved pointer on failure so both paths treat the audio thread
as absent, as they already do when no thread is needed.

Fixes: 3e0e38e6e4b6 ("V4L/DVB (5724): Saa7134-tvaudio: kthread conversion")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/media/pci/saa7134/saa7134-tvaudio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/pci/saa7134/saa7134-tvaudio.c b/drivers/media/pci/saa7134/saa7134-tvaudio.c
index 9e0c442abc761e70feab56533be288f90538b399..f9aa0dea204aa10a737c2c7140cbef9f8fb66100 100644
--- a/drivers/media/pci/saa7134/saa7134-tvaudio.c
+++ b/drivers/media/pci/saa7134/saa7134-tvaudio.c
@@ -1020,7 +1020,7 @@ int saa7134_tvaudio_init2(struct saa7134_dev *dev)
 		if (IS_ERR(dev->thread.thread)) {
 			pr_warn("%s: kernel_thread() failed\n",
 			       dev->name);
-			/* XXX: missing error handling here */
+			dev->thread.thread = NULL;
 		}
 	}
 
-- 
2.34.1

