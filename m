Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439456;
	b=rdMYxwvzFggx84YemQadALuZfMxaPpWT+apsOGuY2XafuI3gFPm/CaQd+TRiD6vVyvSh
	 vntp5pTJxIXYT4j4KpWFqjj1+NxaBLxxPjWePIRxAkAzHzKLREKogGnJR6ZHTNo51q/Er
	 o5Y/n63tFBYd1BvqeAc0qoEP1DonnyS/eHcNdY0m8qGXJXxPJGQbmjfRbDp7lG3uz2pWV
	 1sRJXdQ1BEISOC8quUR/VXChYg33QedflMh89u0v7UsN1qB35hqmIPcPNxJaLgEiBHcry
	 N7hb6wATo2PdyTqSEPJTCxS4g10cKIU6vQ5Y3PmsHZAUzc02n8evGWn44qoVlSeQNdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439456;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=zEyzZjvPQCRaArSqSzW5fn/f1gRy6eSCcyMc2Fj3cwk=;
	b=cGbxU84bqWxTARRS1U1662lPdjmxt+NRdtFHnUF/vfGOi/LrxnRNAfa/FTHovq1xfCX6
	 XNSD53b1i2P4Lf0LafRdEyngP7YeskbCc773mM+FVwBeTo2PN8CmgXR71Ik7sD6raH0T6
	 iB45NEdanHpw+zCA/X7reeNLXohTHGU7pDwiebapOICcZ/NEN0Gl1q2RqQAF72chL/tAP
	 acuMQC6NeYkE5T7MDkDyoef2USj2rh7uvcbrn8Jj80h1ohwAcgllPuxTbUak5baXrLpTM
	 J9dU0ajsGmTpQYhCSrzYiExWf/j9/LvZvUZBfXRgPBC0OqdX6hRtZw/0bcw8oBIT3lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oKZhwtuR;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 187A3606A68D;
	Mon, 28 Dec 2026 06:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 187A3606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oKZhwtuR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=zE
	yzZjvPQCRaArSqSzW5fn/f1gRy6eSCcyMc2Fj3cwk=; b=oKZhwtuRq4qb8uQvpJ
	5FMoeGvwRFFYqPEWl4wdXM6qlapSSpmUfZF+q4ePPv5jHFLDRKkDEadrUREABiis
	dqdCGfvDGWttvWSs/Z0qtd315vJlmGk4Oe3iN616tqeyzUiNwVexAoAzPkQ5KRgT
	yAGxPfqcWNwlRCKiMVrgCBrH4=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wDnH4PXATJrGCllRw--.46230S2;
	Mon, 28 Dec 2026 14:29:44 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	srini@kernel.org,
	david.rhodes@cirrus.com,
	rf@opensource.cirrus.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	i@seaslug.moe,
	j@metarealtyinc.ca,
	gregkh@linuxfoundation.org,
	arpith99@gmail.com,
	hverkuil+cisco@kernel.org,
	sakari.ailus@linux.intel.com,
	linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/17] ASoC: qcom: qdsp6: q6afe: fix clk vote response type mismatch
Date: Mon, 28 Dec 2026 14:29:40 +0800
Message-ID: <20261228062940.1772-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <03-audio-cover-20261228@163.com>
References: <03-audio-cover-20261228@163.com>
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
X-CM-TRANSID:_____wDnH4PXATJrGCllRw--.46230S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCrWkGr48WFW3WF1DtFykGrg_yoW5Ar15pa
	yDCan7trWkGFZ5WFWDAF45u3yfuw1xXr13WrWkKa4ayr12qrn8AFWayryq9F4rCr93Gas5
	JF4Iqas8Aw1Dua7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jpxRhUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7Bjd4WsyAdggvQAA3V

From: Val Packett <val@packett.cool>

The response sent by the firmware when requesting a clock vote (opcode
AFE_CMD_RSP_REMOTE_LPASS_CORE_HW_VOTE_REQUEST) does not actually have the
same opcode + status payload as APR_BASIC_RSP_RESULT. Rather, it returns a
single u32 which is the client_handle that must be used in future unvote
requests for the same clock.

As a result of this type confusion, the status returned by the callback to
q6afe_vote_lpass_core_hw was actually an out-of-bounds read. It was only
interpreted as success (0) most of the time due to luck, but there are
reports of random ("more likely on cold boot") errors such as:

[ 20.961100] qcom-q6afe aprsvc:service:4:4: AFE failed to vote (3)
[ 20.961131] Failed to prepare clk 'core': -110

Fix by correctly interpreting the response as a single u32, and actually
store it as the client_handle to ensure unvote would work correctly.

Link: https://lore.kernel.org/all/5976946.DvuYhMxLoT@antlia/
Signed-off-by: Val Packett <val@packett.cool>
---
Backported from upstream (not our work). Upstream author: Val Packett.
Series: [PATCH v2 0/6] ASoC: qcom: fixes and improvements; CVE-2026-142824.
Applied to the TB-9707F Linux 7.3 tree; hunks re-anchored (line offsets differ).
diff --git a/sound/soc/qcom/qdsp6/q6afe.c b/sound/soc/qcom/qdsp6/q6afe.c
index f0ff1350e..9ac51c304 100644
--- a/sound/soc/qcom/qdsp6/q6afe.c
+++ b/sound/soc/qcom/qdsp6/q6afe.c
@@ -393,6 +393,7 @@ struct q6afe {
 	struct q6core_svc_api_info ainfo;
 	struct mutex lock;
 	struct aprv2_ibasic_rsp_result_t result;
+	uint32_t vote_result;
 	wait_queue_head_t wait;
 	struct list_head port_list;
 	spinlock_t port_list_lock;
@@ -1010,13 +1011,14 @@ static int q6afe_callback(struct apr_device *adev, const struct apr_resp_pkt *da
 	const struct aprv2_ibasic_rsp_result_t *res;
 	const struct apr_hdr *hdr = &data->hdr;
 	struct q6afe_port *port;
+	uint32_t *vote_res;
 
 	if (!data->payload_size)
 		return 0;
 
-	res = data->payload;
 	switch (hdr->opcode) {
 	case APR_BASIC_RSP_RESULT: {
+		res = data->payload;
 		if (res->status) {
 			dev_err(afe->dev, "cmd = 0x%x returned error = 0x%x\n",
 				res->opcode, res->status);
@@ -1043,8 +1045,10 @@ static int q6afe_callback(struct apr_device *adev, const struct apr_resp_pkt *da
 	}
 		break;
 	case AFE_CMD_RSP_REMOTE_LPASS_CORE_HW_VOTE_REQUEST:
+		vote_res = data->payload;
 		afe->result.opcode = hdr->opcode;
-		afe->result.status = res->status;
+		afe->result.status = 0;
+		afe->vote_result = *vote_res;
 		wake_up(&afe->wait);
 		break;
 	default:
@@ -1955,6 +1959,8 @@ int q6afe_vote_lpass_core_hw(struct device *dev, uint32_t hw_block_id,
 			       AFE_CMD_RSP_REMOTE_LPASS_CORE_HW_VOTE_REQUEST);
 	if (ret)
 		dev_err(afe->dev, "AFE failed to vote (%d)\n", hw_block_id);
+	else
+		*client_handle = afe->vote_result;
 
 	return ret;
 }

