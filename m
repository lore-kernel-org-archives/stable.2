Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024866;
	b=E7dnc4Vu0q6xFQkYzAF7ieMusu6lN9BzH9rYTnIymuvfDsF2EnqF1ZKiE4cQ1+I+wbck
	 3yv188ouSdf4eS4/9Z/3DhOUjL/2vAdilu2SCXjt02Gi2RiqzD9sxS83TcMJJZaidGK6k
	 xpvsHYVKoXbiHCpLcukJ9izrf2RAr5vJC7rdrMIjEOjiy6i6swCVtSKd6Dk0X68xKFr7v
	 bJj9R72gqEeo14jQp3i9f0V3Zmrl9Wqcy43HfReAmRwWHBRJmDQt8OtZ/LGD4+gBrJS0G
	 a/25rzQba5m/HHAXAyQ/Lsn1fWjPA9Bl7YeN9Sm9rM3hx2gFkJt6fASbtEC29bv8fWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024866;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=mGBMy6FYYMYTfZkpNG0BrDQ+KAM5FjwnLuR3nua3ocM=;
	b=uBx2Yk+kjx5mWZw37OxknP/kMyw08vDkN3GZgmqsnmUhj0zROdhKC9iyc27tZ3Cf1j0+
	 m2OQazY3NB4AyRKt/KXvVlSgwBWiJTUvBZ7CQGGD0vvv0XKaxJWAuXhRalxvrJg6DmAAd
	 nBxHGSiOHwnk5Ka1pL6RAcJu3SWgsi3mmUYZCPhL9dmZW4zTSoejIpyrKC2tiq0AwSbrX
	 ilKGOWIADvOZqlzHvMkTQaSbdF/fKDnqpddz/Fqnba94bNjFKO64LZoZ+XB6q4CveK9Tm
	 c0F1Is0lXvEBeqn8dz3SEpVPVy56zORrrz/2cO2VEjKUu7/05bBvCOIyDhZC+9NS6Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=KPFAlAxP;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D50606A327;
	Mon, 30 Nov 2026 07:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14D50606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=KPFAlAxP
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=mGBMy6FYYMYTfZkpNG0BrDQ+KAM5FjwnLuR3nua3ocM=;
	b=KPFAlAxPY4Lyw4YE4v9yffb+k1GXandsjrc059OBssvraIlVQ8Tk/ZpdDWcieJKt/J0+j8eIz
	CItpsBqM+s84TGJUVRz926bFEdoXwr9LOpeI3QM5KOfgGIFm2yByUQiG6tYpQxO6D3fqBkB1BwJ
	CjM0yz2scW3hkKManPP5qnY=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jdGLC5N55zcZxt;
	Mon, 30 Nov 2026 15:46:27 +0800 (CST)
Received: from whupemo500017.china.huawei.com (unknown [7.152.184.243])
	by mail.maildlp.com (Postfix) with ESMTPS id 470DA40575;
	Mon, 30 Nov 2026 15:47:42 +0800 (CST)
Received: from huawei.com (10.67.174.49) by whupemo500017.china.huawei.com
 (7.152.184.243) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.46; Mon, 30 Nov
 2026 15:47:40 +0800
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
Subject: [PATCH v3 3/3] ASoC: SOF: ipc4-control: Rebuild replay message after restoring data
Date: Mon, 30 Nov 2026 07:17:53 +0000
Message-ID: <20261130071753.1029557-4-yeweihua4@huawei.com>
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

When a set-data request is rejected, sof_ipc4_set_get_kcontrol_data()
restores the last known good data but replays the message built from the
rejected data. For regular bytes controls the extension may come from the
rejected data; for SOF_IPC4_BYTES_CONTROL_PARAM_ID controls the payload
lives in a separate buffer that still holds the rejected data. The
firmware therefore does not receive the restored configuration.

Let the caller rebuild the message from the restored data and replay it.
The type dispatch and the empty-payload check are re-evaluated for the
restored data, so no zero-length update is sent and the message format
matches the restored type.

Fixes: db38d86d0c54 ("ASoC: sof: Improve sof_ipc4_bytes_ext_put function")
Cc: stable@vger.kernel.org
Signed-off-by: Ye Weihua <yeweihua4@huawei.com>
---
 sound/soc/sof/ipc4-control.c | 60 +++++++++++++++++++++++-------------
 1 file changed, 39 insertions(+), 21 deletions(-)

diff --git a/sound/soc/sof/ipc4-control.c b/sound/soc/sof/ipc4-control.c
index ace3bf2f719d..665afea29d28 100644
--- a/sound/soc/sof/ipc4-control.c
+++ b/sound/soc/sof/ipc4-control.c
@@ -73,14 +73,14 @@ static int sof_ipc4_set_get_kcontrol_data(struct snd_sof_control *scontrol,
 		/* Keep the size consistent with the restored control data */
 		scontrol->size = sizeof(*cdata) + sizeof(*cdata->data) +
 				 cdata->data->size;
 		kfree(scontrol->old_ipc_control_data);
 		scontrol->old_ipc_control_data = NULL;
-		/* Send the last known good configuration to firmware */
-		ret = iops->set_get_data(sdev, msg, msg->data_size, set);
-		if (ret < 0)
-			goto unlock;
+		/*
+		 * The caller is responsible for rebuilding the message from
+		 * the restored control data and replaying it.
+		 */
 	}
 
 unlock:
 	if (lock)
 		mutex_unlock(&swidget->setup_mutex);
@@ -287,14 +287,13 @@ static void sof_ipc4_refresh_generic_control(struct snd_sof_control *scontrol)
 
 	kfree(data);
 }
 
 static int
-sof_ipc4_set_bytes_control_data(struct snd_sof_control *scontrol, bool lock)
+sof_ipc4_send_bytes_control_data(struct snd_sof_control *scontrol, bool lock)
 {
 	struct sof_ipc4_control_data *cdata = scontrol->ipc_control_data;
-	struct snd_soc_component *scomp = scontrol->scomp;
 	struct sof_ipc4_control_msg_payload *msg_data;
 	struct sof_abi_hdr *data = cdata->data;
 	struct sof_ipc4_msg msg;
 	size_t data_size;
 	int ret;
@@ -313,13 +312,10 @@ sof_ipc4_set_bytes_control_data(struct snd_sof_control *scontrol, bool lock)
 
 	msg.data_ptr = msg_data;
 	msg.data_size = data_size;
 
 	ret = sof_ipc4_set_get_kcontrol_data(scontrol, &msg, true, lock);
-	if (ret < 0)
-		dev_err(scomp->dev, "%s: Failed to set control update for %s\n",
-			__func__, scontrol->name);
 
 	kfree(msg_data);
 
 	return ret;
 }
@@ -508,11 +504,13 @@ static int sof_ipc4_set_get_bytes_data(struct snd_sof_dev *sdev,
 				       bool set, bool lock)
 {
 	struct sof_ipc4_control_data *cdata = scontrol->ipc_control_data;
 	struct sof_abi_hdr *data = cdata->data;
 	struct sof_ipc4_msg msg;
-	int ret = 0;
+	void *old_ipc_control_data;
+	bool restored = false;
+	int ret;
 
 	/* Send the new data to the firmware only if it is powered up */
 	if (set) {
 		if (!pm_runtime_active(sdev->dev))
 			return 0;
@@ -522,27 +520,47 @@ static int sof_ipc4_set_get_bytes_data(struct snd_sof_dev *sdev,
 				scontrol->name);
 			return 0;
 		}
 	}
 
+	old_ipc_control_data = scontrol->old_ipc_control_data;
+
+replay:
 	if (data->type == SOF_IPC4_BYTES_CONTROL_PARAM_ID) {
+		if (!set)
+			return sof_ipc4_refresh_bytes_control(scontrol, lock);
+		ret = sof_ipc4_send_bytes_control_data(scontrol, lock);
+	} else {
+		memcpy(&msg, &cdata->msg, sizeof(msg));
+		msg.extension = SOF_IPC4_MOD_EXT_MSG_PARAM_ID(data->type);
+
+		msg.data_ptr = data->data;
 		if (set)
-			return sof_ipc4_set_bytes_control_data(scontrol, lock);
+			msg.data_size = data->size;
 		else
-			return sof_ipc4_refresh_bytes_control(scontrol, lock);
-	}
+			msg.data_size = scontrol->max_size - sizeof(*data);
 
-	memcpy(&msg, &cdata->msg, sizeof(msg));
-	msg.extension = SOF_IPC4_MOD_EXT_MSG_PARAM_ID(data->type);
+		ret = sof_ipc4_set_get_kcontrol_data(scontrol, &msg, set, lock);
+	}
 
-	msg.data_ptr = data->data;
-	if (set)
-		msg.data_size = data->size;
-	else
-		msg.data_size = scontrol->max_size - sizeof(*data);
+	/*
+	 * The new data was rejected and sof_ipc4_set_get_kcontrol_data()
+	 * restored the last known good configuration. Revalidate the restored
+	 * data and replay the message rebuilt from it, so an empty payload is
+	 * not sent and the format matches the restored type.
+	 */
+	if (ret < 0 && set && !restored && old_ipc_control_data &&
+	    !scontrol->old_ipc_control_data) {
+		if (!data->size) {
+			dev_dbg(sdev->dev, "%s: No data to be sent.\n",
+				scontrol->name);
+			return 0;
+		}
+		restored = true;
+		goto replay;
+	}
 
-	ret = sof_ipc4_set_get_kcontrol_data(scontrol, &msg, set, lock);
 	if (ret < 0) {
 		dev_err(sdev->dev, "Failed to %s for %s\n",
 			set ? "set bytes update" : "get bytes",
 			scontrol->name);
 	} else if (!set) {
-- 
2.34.1

