Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024865;
	b=3gHIfJq5tkdmgFXqPxqLeBti6lXXKLKXTS373bQ5CvrFyS9uYdlSky+H4MabfV2+kqpv
	 VnsjRB1wJrL3Ovw7HutPj1/rkhcpo6VGStN+CMk3x2SafkWg7bzFWoI5oZE7CaemgYO1L
	 iWWHVcrxW3JfKc5SK/eQEjTlQc+LOHw8u1VPAw+AmnAClNNoSsFUjtm0XLtgSFQgwgsYs
	 F0zxiowGXuY3yXHzC09B8fiTXCWiOTNSIBuFq39V3xiraIeIJ+4xAg61kBCE0TPF0eOSy
	 drDpP5EkzDR3+q3FYgyOUWez5iugHmoxtWOkl96Nm2QrUamFAkygVNzD1KFPirTJidw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024865;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=WgD3o5YqqFp5tl7g/gaLxS1DvznIweW9VYIoB5RoKIs=;
	b=rs8QMeqcW/D0ZTgJ+2Wi7yXBJaID18LqFOVI9BWrm0DmcbfF0GIj2x8VBnl4/JQH4/OB
	 qJnjCDEGCgrXGE4uQHrm/ek697QRahzvIsTgfXVHSndGyp76Ruf0zC2SOmZ0Oykvl4EDO
	 6eWLSMpz/6IRIt2vKDB/UKTWWejM2Suyig2ls+3oDot8Lae+qQbSc1XkAvtUl8y35mc3Z
	 KACWRCZXiesG3DLBUcWj+TR7gEv3WfQZ52AROtiUbMCss9ZF6b8m6qZ13P3ylhAnTNrIn
	 OMDg7+ko3CFN18sM/TqUCfhTPQB70QfcqAcmOrvJZNT2j6Tu1n9ObH50oGoSK6MsaTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="jETopX/V";
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BCA606A31C;
	Mon, 30 Nov 2026 07:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24BCA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=jETopX/V
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=WgD3o5YqqFp5tl7g/gaLxS1DvznIweW9VYIoB5RoKIs=;
	b=jETopX/Vv/H0WpCb8Ut4+3CN+Ode1JmosSdBB35hZPN3OTXePTr8UB9I34Beha+IXZ0LqRABP
	K8jYht2cvkVzNL8JZyetq/1E+XsfX2VbOwqxMCVN3YLTKQ4lXojLXWSHJBRuEnoQ2ziStZkpt3C
	H/je1Zg9svUf4eU9xyShsqA=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jdGLl5DTXz12LCg;
	Mon, 30 Nov 2026 15:46:55 +0800 (CST)
Received: from whupemo500017.china.huawei.com (unknown [7.152.184.243])
	by mail.maildlp.com (Postfix) with ESMTPS id 081FA4056E;
	Mon, 30 Nov 2026 15:47:41 +0800 (CST)
Received: from huawei.com (10.67.174.49) by whupemo500017.china.huawei.com
 (7.152.184.243) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.46; Mon, 30 Nov
 2026 15:47:39 +0800
From: Ye Weihua <yeweihua4@huawei.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Peter Ujfalusi
	<peter.ujfalusi@linux.intel.com>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Daniel Baluta <daniel.baluta@nxp.com>, Kai
 Vehmanen <kai.vehmanen@linux.intel.com>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>, Vijendar Mukunda
	<Vijendar.Mukunda@amd.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela
	<perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
CC: <sound-open-firmware@alsa-project.org>, <linux-sound@vger.kernel.org>,
	<stable@vger.kernel.org>, Ye Weihua <yeweihua4@huawei.com>
Subject: [PATCH v3 2/3] ASoC: SOF: topology: Free bytes control backup on unload
Date: Mon, 30 Nov 2026 07:17:52 +0000
Message-ID: <20261130071753.1029557-3-yeweihua4@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130071753.1029557-1-yeweihua4@huawei.com>
References: <20261130071753.1029557-1-yeweihua4@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 whupemo500017.china.huawei.com (7.152.184.243)

scontrol->old_ipc_control_data is only freed when it is restored, so it
leaks if the control is released while the backup is present. Free it in
sof_control_unload() and sof_widget_unload() along with the rest of the
control data.

Fixes: 299f6c752f8f ("ASoC: sof: Improve sof_ipc3_bytes_ext_put function")
Cc: stable@vger.kernel.org
Signed-off-by: Ye Weihua <yeweihua4@huawei.com>
---
 sound/soc/sof/topology.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/sof/topology.c b/sound/soc/sof/topology.c
index 4dcacafb9cdb..c21a0199db9c 100644
--- a/sound/soc/sof/topology.c
+++ b/sound/soc/sof/topology.c
@@ -1069,10 +1069,11 @@ static int sof_control_unload(struct snd_soc_component *scomp,
 			dev_err(scomp->dev, "failed to free control: %s\n", scontrol->name);
 	}
 
 	/* free all data before returning in case of error too */
 	kfree(scontrol->ipc_control_data);
+	kfree(scontrol->old_ipc_control_data);
 	kfree(scontrol->priv);
 	kfree(scontrol->name);
 	list_del(&scontrol->list);
 	kfree(scontrol);
 
@@ -1717,10 +1718,11 @@ static int sof_widget_unload(struct snd_soc_component *scomp,
 		default:
 			dev_warn(scomp->dev, "unsupported kcontrol_type\n");
 			goto out;
 		}
 		kfree(scontrol->ipc_control_data);
+		kfree(scontrol->old_ipc_control_data);
 		list_del(&scontrol->list);
 		kfree(scontrol->name);
 		kfree(scontrol);
 	}
 
-- 
2.34.1

