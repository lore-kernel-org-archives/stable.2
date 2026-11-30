Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024865;
	b=s6r8w+kCsKWSmCMPQSkSsmuOUJCAfox5MST6w54WQoyib+QuYuoL/D3zEEr20SxNsaUq
	 ZK3jeGyUaBp3g42WszA5h2wBd7Fa7jWUu7J/wgcNtJnpfAoTCtgKm41De3cdL9LZyGaD5
	 w3jh9ZI3ZlERui6dGNuyM1A9vYVTnB0Ghr/3mIZbu1Hhht74+txxlBnQLWPFIwrwSQRZ1
	 enjwriDEk8UkBXmPRmIKfIjGUXsI0nkX63FFuvebiLUmaNueraoWHmRnjkA8qbSXTdh25
	 IUYAD5taxgVnKnArFDhcbm3mbdU883yoIg5NRMbG5WoQ5BjU634Kh2qtuHzDSSQ0Sjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024865;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=I2UC0f+cwNS717hmcMhlOkhCwQ8AEjO2tITjXzbuw1I=;
	b=EJmRQ6g9+Tv//m8AUEjs32XaatwahpjDFVjxAiOyM2AyauxpHqeCWjT5K+Ch3rnJdsTn
	 fzFU13bystfeFAzq6/BUTN8hHJJDbrcUevmsCffjxIgpDywI8Cu+X++Nlvc05ad2TzLax
	 vKALAvdZUETsrwCvE4AMx6s4O0W1t18b/4bPyJ/1cxA+SfggmO2mci1JRrcILPnyl26vx
	 nHRhsIeYnqw5TPoufUhUFxRtUCpu6R+dNv7yUZHJ4uXr7mtKBRmYr7y7A9wTHcGMClqv/
	 1HB3RPbMLooUBIQsTXumcfjwhteCEj5tGYqteYiTwPcu3SsPyVxFOLeqUK/UgZjsT6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=wW+JqkbQ;
	arc=none smtp.remote-ip=113.46.200.224
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64947606A320;
	Mon, 30 Nov 2026 07:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64947606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=wW+JqkbQ
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=I2UC0f+cwNS717hmcMhlOkhCwQ8AEjO2tITjXzbuw1I=;
	b=wW+JqkbQJ8FVPdE8gLNgSZBKgVtd1Ib7RkgDm4Jv+AY+5yZySTVfQDMW5RjVUDxR3QbQQ3cPA
	M1PeE2Ber0kf/CON2hbc71U5ga0jwW6UAxrAXWIIRAH4U0GucWPmiWLLXQSRPSuSfN9+gFnXwTa
	/2qbHuTG6YYEPcgzIT8uGCk=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jdGM34RbFz1cySS;
	Mon, 30 Nov 2026 15:47:11 +0800 (CST)
Received: from whupemo500017.china.huawei.com (unknown [7.152.184.243])
	by mail.maildlp.com (Postfix) with ESMTPS id CDF5F40578;
	Mon, 30 Nov 2026 15:47:38 +0800 (CST)
Received: from huawei.com (10.67.174.49) by whupemo500017.china.huawei.com
 (7.152.184.243) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.46; Mon, 30 Nov
 2026 15:47:37 +0800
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
Subject: [PATCH v3 0/3] ASoC: SOF: ipc4-control: fix bytes control restore and replay
Date: Mon, 30 Nov 2026 07:17:50 +0000
Message-ID: <20261130071753.1029557-1-yeweihua4@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 whupemo500017.china.huawei.com (7.152.184.243)

sof_ipc4_bytes_ext_put() backed up the last known good bytes control data
with the current payload size (scontrol->size), which can be smaller than
the allocation and can grow beyond the backup after a later successful
update. Restoring that backup therefore read past the end of the
kmemdup() buffer. The backup also did not cover the ABI header and
payload for controls loaded without initial data, and scontrol->size was
not rolled back when copy_from_user() failed.

Patch 1 backs up and restores the whole allocated control data
(sizeof(*cdata) + scontrol->max_size), matching the IPC3 implementation,
and recomputes scontrol->size from the restored ABI header and payload.
It also updates scontrol->size only after the firmware accepted the
update, so a successful restore replay cannot overwrite the restored
length with the rejected one.

The backup is also leaked when a control is released while the backup is
still present, so patch 2 frees it in both control release paths. The
replay after a rejected update used the message built from the rejected
data; patch 3 rebuilds that message from the restored data before
replaying it, for both regular bytes controls and
SOF_IPC4_BYTES_CONTROL_PARAM_ID controls, whose payload lives in a
separate buffer that also has to be rebuilt. The replay path also
revalidates the restored data, so it never sends a zero-length update and
the message format matches the restored control.

Changes in v3:
- Revalidate the restored data in the replay path: skip the replay when
  the restored payload is empty and re-dispatch on the restored
  data->type, so no zero-length update is sent and the message format
  matches the restored control.
- Drop the redundant SOF_IPC4_BYTES_CONTROL_PARAM_ID retry wrapper; the
  retry now happens in the sof_ipc4_set_get_bytes_data() replay loop.
- Rebase onto linux-next 20261119 (adcad7f4e633).

Changes in v2:
- Back up and restore the whole allocation instead of adding an
  old_ipc_control_data_size field, so sof-audio.h is no longer touched
  and the u32/size_t mismatch is gone.
- Recompute scontrol->size from the restored ABI header and payload on
  every restore, including the copy_from_user() failure path.
- Move the replay fix into its own patch and rebuild the message from the
  restored data, including the SOF_IPC4_BYTES_CONTROL_PARAM_ID path that
  was previously left as a follow-up.
- Free the backup in both sof_control_unload() and sof_widget_unload().

Link: https://lore.kernel.org/all/20261120070042.279508-1-yeweihua4@huawei.com/
Link: https://lore.kernel.org/all/20261119121446.124833-1-yeweihua4@huawei.com/

Ye Weihua (3):
  ASoC: SOF: ipc4-control: Fix out-of-bounds backup restore in bytes ext
    put
  ASoC: SOF: topology: Free bytes control backup on unload
  ASoC: SOF: ipc4-control: Rebuild replay message after restoring data

 sound/soc/sof/ipc4-control.c | 102 ++++++++++++++++++++++++++-----------
 sound/soc/sof/topology.c     |   2 +
 2 files changed, 73 insertions(+), 31 deletions(-)

-- 
2.34.1

