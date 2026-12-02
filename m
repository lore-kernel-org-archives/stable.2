Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213089;
	b=2fwWB57365gvqRrcY2ZdhSCvd+atOZh54PRD0BUS125TgiJqKMxSJsYd8oJEaWR4KCm5
	 Ga2M3lZYdjhtz7w6J2qc3irUT4qmFzM+CuoOJI1r/L0YN0TjsAQ0xdFejhh91TrnxmO/q
	 uCmyxVyU4GvRtp+1L+rup2WkJk/N8+CHpFs6jZAr3AgakDyJW+6Q2I7bii+AF4USCBKjj
	 0cil54joCoIZ7HL91nroUrjOSKtRmJTonoyhyNYYZmseTVNN9pvkqvEEvWHahgyr/qmf+
	 dJWTD/YGEOKAqIZ6d9GkuTX24WNmF1xXCaBD0rIPlhkwyFcGkxHhLyLR0gqF33VIuIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213089;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=yDEZTYlUvsAhEIM5jRT/EWKvv+YxDbidv9m1WbrXcB0=;
	b=AFEgH9QnQguvTUnMbJdkMRz2G7l5bDdZJdneo2YjhB4CZga+gNXDsi6W1HGV+Dri5UJQ
	 6IVAbVMveQYipf5gJC2ubJVjC6gt3SdLXzifvPCdbPZowDxe8eiS5bfM3fzBNG/VKwUte
	 n4lJVt9VWRP2Dtk8MEAzwE1NXXd+mlN5L2pCXF0G3WSe2QtvtaxTD+wiPzxb8TUI02XeS
	 F12yoOOjtYxOhwVxvnmTedrFErqZI4iHsN3ZkM0b2wS09M9qLH4xsXfXmbJRFgj96n/dM
	 kAHQCgpaR++2qhjsHdVPuewjJ60l2B3B3eXPVszWpBzI0xlCJDABLSWcWHinds1iqPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1E63606A322;
	Wed,  2 Dec 2026 12:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1E63606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=yDEZTYlUvs
	AhEIM5jRT/EWKvv+YxDbidv9m1WbrXcB0=; b=CGaQNM+sDysRMhRdCdeN4v+mpZ
	tB7w1UzLYDjfjVyJM+qKC1qlQe/PAuTskjFzQifXITX3ePp8eihDpxuqMS1ltKtY
	P3XqnF96MH2LYPPqtFvf5qreSCx/w10jmMWHPlvd3delKZlANpLZdCHgSmsafOoU
	833WN31iBAlIM1KhM=
Received: from q.localdomain (unknown [113.200.174.40])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkC21vwTCRBrN3l3Ag--.3490S2;
	Wed, 02 Dec 2026 20:04:39 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Bluecherry Maintainers <maintainers@bluecherrydvr.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	Arnd Bergmann <arnd@arndb.de>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] media: tw5864: Reject video standards without capture support
Date: Wed,  2 Dec 2026 20:03:31 +0800
Message-Id: <20261202120331.15321-1-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkC21vwTCRBrN3l3Ag--.3490S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGw1xZrW8tFW7WFyrGw15Jwb_yoWrZF15pa
	y3XFWay3y7JFyxCw4xtw4jgFn8Za95JrW5Wry3uw10vry5Cr4v9rn0qa48ArWjqas2kF15
	tFy2qFsrGrW5ZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r
	15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6ryUMxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
	W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8SdgPUUUUU==
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUPCWsO4trEtAABsu

The driver advertises V4L2_STD_ALL, but its format and frame-interval
handlers only support STD_NTSC, STD_PAL and STD_SECAM. For example,
VIDIOC_S_STD with V4L2_STD_PAL_N succeeds and stores STD_INVALID because
the conversion helper has no matching entry. A subsequent VIDIOC_G_FMT
then reaches the WARN in tw5864_fmt_vid_cap(). The extended standards
recognized by the conversion helper also lack complete capture support.

Advertise only the three standard bits that currently map to fully
handled capture modes. Validate the selected mode before changing the
input or programming the decoder, and return -EINVAL for unsupported
modes. Save the corresponding single V4L2 standard so G_STD reports the
mode actually selected from a mask.

Initialize the default standard before publishing the video node, so
early ioctls cannot observe or overwrite partially initialized state.

This completes input validation for the capture path; the older
frameinterval_get() warning changes did not prevent S_STD from accepting
an unsupported mode. Previously accepted but unimplemented modes are now
rejected at S_STD rather than failing later during capture queries.

Link: https://lore.kernel.org/all/20170227203252.3295528-1-arnd@arndb.de/
Fixes: 34d1324edd31 ("[media] pci: Add tw5864 driver")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/media/pci/tw5864/tw5864-video.c | 31 +++++++++++++++++--------
 drivers/media/pci/tw5864/tw5864.h       |  2 +-
 2 files changed, 22 insertions(+), 11 deletions(-)

diff --git a/drivers/media/pci/tw5864/tw5864-video.c b/drivers/media/pci/tw5864/tw5864-video.c
index 0a08708e52b08283074db66611969312762182a8..1c7a81bbf60eb10efe109c4fbede723603a144f0 100644
--- a/drivers/media/pci/tw5864/tw5864-video.c
+++ b/drivers/media/pci/tw5864/tw5864-video.c
@@ -633,9 +633,20 @@ static int tw5864_s_std(struct file *file, void *priv, v4l2_std_id std)
 	struct tw5864_input *input = video_drvdata(file);
 	struct tw5864_dev *dev = input->root;
 
-	input->v4l2_std = std;
-	input->std = tw5864_from_v4l2_std(std);
-	tw_indir_writeb(TW5864_INDIR_VIN_E(input->nr), input->std);
+	enum tw5864_vid_std tw_std = tw5864_from_v4l2_std(std);
+
+	switch (tw_std) {
+	case STD_NTSC:
+	case STD_PAL:
+	case STD_SECAM:
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	input->std = tw_std;
+	input->v4l2_std = tw5864_get_v4l2_std(tw_std);
+	tw_indir_writeb(TW5864_INDIR_VIN_E(input->nr), tw_std);
 	return 0;
 }
 
@@ -1159,13 +1170,6 @@ static int tw5864_video_input_init(struct tw5864_input *input, int video_nr)
 	input->gop = GOP_SIZE;
 	input->frame_interval = 1;
 
-	ret = video_register_device(&input->vdev, VFL_TYPE_VIDEO, video_nr);
-	if (ret)
-		goto free_v4l2_hdl;
-
-	dev_info(&input->root->pci->dev, "Registered video device %s\n",
-		 video_device_node_name(&input->vdev));
-
 	/*
 	 * Set default video standard. Doesn't matter which, the detected value
 	 * will be found out by VIDIOC_QUERYSTD handler.
@@ -1177,6 +1181,13 @@ static int tw5864_video_input_init(struct tw5864_input *input, int video_nr)
 	/* to initiate auto format recognition */
 	tw_indir_writeb(TW5864_INDIR_VIN_F(video_nr), 0xff);
 
+	ret = video_register_device(&input->vdev, VFL_TYPE_VIDEO, video_nr);
+	if (ret)
+		goto free_v4l2_hdl;
+
+	dev_info(&input->root->pci->dev, "Registered video device %s\n",
+		 video_device_node_name(&input->vdev));
+
 	return 0;
 
 free_v4l2_hdl:
diff --git a/drivers/media/pci/tw5864/tw5864.h b/drivers/media/pci/tw5864/tw5864.h
index 2da5f4215fd90affb571c7de3feaae7959eff8d7..e9e65c0ba02143406b1ff5aa0c545855cdc83a26 100644
--- a/drivers/media/pci/tw5864/tw5864.h
+++ b/drivers/media/pci/tw5864/tw5864.h
@@ -24,7 +24,7 @@
 
 #define PCI_DEVICE_ID_TECHWELL_5864 0x5864
 
-#define TW5864_NORMS V4L2_STD_ALL
+#define TW5864_NORMS (V4L2_STD_NTSC_M | V4L2_STD_PAL_B | V4L2_STD_SECAM_B)
 
 /* ----------------------------------------------------------- */
 /* card configuration   */

