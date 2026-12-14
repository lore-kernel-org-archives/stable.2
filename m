Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231710;
	b=zuOShSy83QnjNU6rPsdtN4snDzzPmL34jFZXHc+5Jmi5jziL/B6tyx2ijrqgFecGOt68
	 shefmy8TkSf0ArUy6Q9H0Ma45ieAZBOES690BfH95Ie4dmSgPMFhPLD/WBydnRlyMHGik
	 naeym6o0nu0CALawNqjLxo7U/Wfg1B3kvDP0bdd2QkEy2QdOdrir3kStP2A2dSwehzwMl
	 BdV2LjEjkIHxIZMgH1qV8v8yknB1oWZuxgKHftR9g2fXRmIcyzqF1+w85yeOSPZq9vmDn
	 6sUozm67F7A/qwSlrkU8M4CTFxYoIkdJxmYUfWc3JD3kZxnK0ORiza0WytOVW68790Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231710;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Ruvt835GXZFebhWunEMcIs6w4+qkOBujkXBK+B2x1NI=;
	b=O3lxz6UECWG/qhVHWOaWaWkhzdGGNRi1dylb9OHx2IZCmdFxuzaNPSGSyyesLxzBcbZm
	 jaLVadb82hdp4tWN7sS8uLazZyK45OgDkpAXpma9fCHubtn7+m54hcwVCAZQLthVIpT/Z
	 8cqXfi+voX5mzjOvEcDhvE7RD9fWl7bsrrrquMevyqO+tFF3jszgG0ZEeWR2TLRTl3Ti2
	 SJlpwLKqGJURHbwz9lt4oCj6BHtw9i2zXw5zVZqRtxBuwUoeepQSVtWqezz+oUKgmj9bJ
	 0jvcx9pXEQgHI5af1eJZjNSgV7VrU4dQNreDlBlzrKEmIU3M/oSmGiqiO+SXpL3KtHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EBFC9606A327;
	Mon, 14 Dec 2026 07:01:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBFC9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=Ruvt835GXZ
	FebhWunEMcIs6w4+qkOBujkXBK+B2x1NI=; b=YpvcS/MKW6Ne/uiO5uafl+vh4g
	7KcFjeHRlF4DO+2svHnRmUewgrIGUV5N7Pwq3drDFDSToWPsDnyj0SLEgYqqEQef
	IhIxRYZSxTEc+Qm7W+xgdfWEtpC81rYnV4e992+13QNk6tZX6qwxUMJSXGeHu+Xa
	fdVKGJZF5A3qYGzzY=
Received: from q.localdomain (unknown [113.200.174.117])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkDmCZBDlB9rrUA+AA--.47837S2;
	Mon, 14 Dec 2026 15:01:38 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Manu Abraham <abraham.manu@gmail.com>,
	linux-media@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] media: mantis: Keep and detach the Hopper frontend correctly
Date: Mon, 14 Dec 2026 15:01:18 +0800
Message-Id: <20261214070122.51492-1-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkDmCZBDlB9rrUA+AA--.47837S2
X-Coremail-Antispam: 1UD129KBjvJXoW7uF4kCry8JFyDAFyxAr4UCFg_yoW8tw1DpF
	Z8uryayay8tw4DWw4DAw4xWFn0y3Z3WF90k3WxC398Zrn5Jay7ur1Yqw1jq34DKFW8Za4S
	vas8try3A3yqyF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9C14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8v
	x2IErcIFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_GF4l42xK82IYc2Ij64vIr4
	1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK
	67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI
	8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAv
	wI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14
	v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x0JUD9NsUUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUFCWsdXoAAiAACsq

vp3028_frontend_init() only stores the attached frontend in a local
argument. mantis_dvb_init() then sees a NULL pointer, returns -ENOMEM
and loses the allocation.

Save the pointer in mantis->fe. If frontend registration fails, let
dvb_frontend_detach() release the frontend and any DVB core state
instead of calling the demodulator's release method directly. Clear
the pointer so that the common error path skips unregistration.

Fixes: b3b961448f70 ("V4L/DVB (13795): [Mantis/Hopper] Code overhaul, add Hopper devices into the PCI ID list")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/media/pci/mantis/hopper_vp3028.c | 1 +
 drivers/media/pci/mantis/mantis_dvb.c    | 4 +---
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/media/pci/mantis/hopper_vp3028.c b/drivers/media/pci/mantis/hopper_vp3028.c
index ce1e8737b14b523472e305881db8a1c1681ce9ae..d24d3cf9543154c5f507a08fd5ce4b2d1ee51599 100644
--- a/drivers/media/pci/mantis/hopper_vp3028.c
+++ b/drivers/media/pci/mantis/hopper_vp3028.c
@@ -46,6 +46,7 @@ static int vp3028_frontend_init(struct mantis_pci *mantis, struct dvb_frontend *
 		msleep(250);
 		dprintk(MANTIS_ERROR, 1, "Probing for 10353 (DVB-T)");
 		fe = dvb_attach(zl10353_attach, &hopper_vp3028_config, adapter);
+		mantis->fe = fe;
 
 		if (!fe)
 			return -1;
diff --git a/drivers/media/pci/mantis/mantis_dvb.c b/drivers/media/pci/mantis/mantis_dvb.c
index 398e32f4469204e24517264d8274196d3add13ed..599f7837abdc6faf825995599a30f5435ab28d9c 100644
--- a/drivers/media/pci/mantis/mantis_dvb.c
+++ b/drivers/media/pci/mantis/mantis_dvb.c
@@ -222,9 +222,7 @@ int mantis_dvb_init(struct mantis_pci *mantis)
 			if (result) {
 				dprintk(MANTIS_ERROR, 1, "ERROR: Frontend registration failed");
 
-				if (mantis->fe->ops.release)
-					mantis->fe->ops.release(mantis->fe);
-
+				dvb_frontend_detach(mantis->fe);
 				mantis->fe = NULL;
 				goto err5;
 			}
-- 
2.34.1

