Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468727;
	b=j1icscEhPGjewvo8DunxD+ZlB/8VgFkQS2Q3sXVlygpZclxls9BsGwVoxHEhrG7t8VFE
	 4F+mysAFhKeHs3R1NX09i2AMVr3URFrua348tzUomWuC7EjS1dfutxl8I0od4N+6/Dvz3
	 x2h+Klrhbq+uTUuOoF5K4+RdOMPgxJu4E273yLhFwWE/siL4wphi3UhyjLHMSgIbIu7WX
	 ARhSxzo+ooQNLG2ZDgcd+XxB7s2gJh9/8glCuDQid4Eo6lI9+ee+kUjAT3OhqhlVwYZFl
	 Q7jgXIeMAP3eHhQ1GSDAfUK7Mltjnm/9hc1UNaWs1Q1mICsNykL6Ec5yM1INPyPLoog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468727;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jdrwas5VYpocJncKxlFL0ioqZ0bNuLYxcBN4GHCvlGs=;
	b=OIETANsjPXkUP0zTNSDc8Xg/f9eVNQRWSlvUzyyP1QpWEqQwTpMNmCrob52VDg0rz58v
	 FWvRbDXyCFKDshyN15qm2cLM8Z9vUjLRcFEb6qrGKl0Ud9v23MwuvKDqhSHVTHLTySBSR
	 mc1GHyerwMnfA3xaVxMts90uDCWGnX130RIxlGVt0vw8oGRg+vp/ig2O2MyaAcjTviZsv
	 jjZQMBGP0cvT0wqRzp42PFT9u1SdFlCcSqYtfZPiCIhsEAc+OGW8EyfWXDoAfpD1xKaLG
	 UzPaoMG7MnKIgVIuFmGLcY2dJO0QVysYGjZlCPivErdftqZiM1y3ufzz78jm4bY84Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fJ2a4dAY;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CAF6606A332;
	Sat,  5 Dec 2026 11:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CAF6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fJ2a4dAY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=jd
	rwas5VYpocJncKxlFL0ioqZ0bNuLYxcBN4GHCvlGs=; b=fJ2a4dAYPPS0idwtUo
	zr94wn0HFcse9L8NsAkqhgjqq5cDpfwgsAJQV1kPuZSQUMttI0on7PmazDSlEjOd
	ix3Asv0joK5fzdiAk/rSzgp8M5Ya8qZ4fLKpnWodM/hHoJOuxVD/vgkMwn5N1qcd
	SLj9NsF6UIsLBkIHQ+tDsu4OA=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD33yrQ7xNrZ0IIMw--.42295S2;
	Sat, 05 Dec 2026 19:04:49 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] media: platform: mtk-mdp3: reject zero-sized crop/compose in scaling check
Date: Sat,  5 Dec 2026 19:04:48 +0800
Message-ID: <20261205110448.74-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:_____wD33yrQ7xNrZ0IIMw--.42295S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFyUurW3ZFWfuF1DCr4xtFb_yoW8Wr1UpF
	40vay7ArWUGr40vw17tw18AFWrAr1Fqw4UWas29w48AFy5GF42krWjya4qvrZ7JFy5tay3
	Xryqvr9xCaySyaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0p_fOzUUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hHPDmsT79H5EQAA3Q

mdp_check_scaling_ratio() divides the crop and compose sizes:

	if ((crop_w / comp_w) > limit->h_scale_down_max ||
	    ...
	    (comp_w / crop_w) > limit->h_scale_up_max || ...)

crop and compose come from the userspace selections stored through
VIDIOC_S_SELECTION.  mdp_try_crop() only clamps the rectangle ends into
the frame (mdp_clamp_start/end) and never enforces a minimum size, so a
S_SELECTION with width/height 0 (or flags that collapse the rect) yields a
zero width/height, and the divisions then trap when streaming starts.

Reject a zero crop or compose size.

Fixes: 61890ccaefaf ("media: platform: mtk-mdp3: add MediaTek MDP3 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/media/platform/mediatek/mdp3/mtk-mdp3-regs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/platform/mediatek/mdp3/mtk-mdp3-regs.c b/drivers/media/platform/mediatek/mdp3/mtk-mdp3-regs.c
index 644b223..5b8ba05 100644
--- a/drivers/media/platform/mediatek/mdp3/mtk-mdp3-regs.c
+++ b/drivers/media/platform/mediatek/mdp3/mtk-mdp3-regs.c
@@ -296,6 +296,10 @@ int mdp_check_scaling_ratio(const struct v4l2_rect *crop,
 		comp_h = compose->height;
 	}
 
+	/* mdp_try_crop() can produce a zero-sized rect from S_SELECTION */
+	if (!crop_w || !crop_h || !comp_w || !comp_h)
+		return -ERANGE;
+
 	if ((crop_w / comp_w) > limit->h_scale_down_max ||
 	    (crop_h / comp_h) > limit->v_scale_down_max ||
 	    (comp_w / crop_w) > limit->h_scale_up_max ||
-- 
2.53.0

