Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648320;
	b=A/YQEuszHwqBGR6S5ZoCZQj6bMlCY2V5VHgo9RUiryHFNOaxDbU6QTmoFLsPq0ouM9xX
	 0vmfbW8VWoeXJSibYv6s0Ql2CeTllkIkLoxXJ+e4ATsIoq7RBmO6k6bzFA2JXSYQOJt9u
	 4DqGs4LRdDm0yCjPeS7EldRBUybF/kWkAsKfuH/kqSExrKUlzLOgcFq3ZYmFLaApBWxNd
	 S8s1CdTntiAUHCaCsAOy3h3iRa7D56ZisKdARQn/Lrq6AqT79Ie9e05nAuJgNbxWvVu3R
	 B9IVnOM00O01vDvIr/NDK928uBFMiwrKEl+B+KODWwvifybPpxnKTUA+YKjL7DqiAUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648320;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pGvx3II4b0JJ7na0iOnjFKad7KQ3WRiuOO6BfjWGKTA=;
	b=dM43KIuDAUF1EU70ZYidcg3cJ808calO6U2DzR9HQ9S6H1DViwUuNAXKfAMOZ6rp49Ih
	 DEJfF9fhGzpGUYClayRk9VMXBcEPN0R2XZwkW+eqJhpY37GBFQALm+gVarYeDFlZc2xLp
	 MpKJs0XNyfKKaw5r8Dg0k7W7gG7mI6ZF6EuPch4T3KQyRfgdZ2Q7cZOHW85EgiDgOK0Ta
	 9ty8LAQhv1s+c48JBd3JEQ5P93GZlSx5i+xWmYPZx+ANIOrDQ6cEPml36CxQpd3L/4wNB
	 VL4JUWnS4B3DxPaGo0dIc9yfRgVNErZ0JgxJdOKbk5cSXzYMr1tIUYGp/J1ybTBrWPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bajePsjK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B96C606A31D;
	Mon,  7 Dec 2026 12:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bajePsjK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 675451F00936;
	Mon,  7 Dec 2026 12:58:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648319;
	bh=pGvx3II4b0JJ7na0iOnjFKad7KQ3WRiuOO6BfjWGKTA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bajePsjK1ZlJQiKiTx1j/IwFrwHY4KyYVQuvw3UN7068Yw+vtP94aGKTdLH+SbsE4
	 wyZQCif+5AFpUsW/LAYG65iRIvUagzYhW16DprvNcUML9bJqm4Gsmb9Dh7oWo6uypn
	 ounIpl22c0fkjWPsM9sAgurIxTy5RJ6z/06f4Ri5uOpDSWPEnAUwIIAkIW+LGYoBja
	 jVNxdRqoma6kJ1aVOxiobVHe2pPBoZIFq65Lm8gjhxDfv5u3LxFDT91+Bi7rY+/8vy
	 izsXlxV1Eb0ic6p5wip5/XbhgqL5qMv8N6cN+5qwMGrPzYl6ZQtqNFbnUAcQRfrcmb
	 wQS7GOclgl4pQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mark Brown <broonie@kernel.org>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/9] ALSA: usb-audio: qcom: Terminate QMI message handler table
Date: Mon,  7 Dec 2026 12:57:31 +0000
Message-ID: <20261207125829.3434236-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207125829.3434236-1-lee@kernel.org>
References: <20261207125829.3434236-1-lee@kernel.org>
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

qmi_handle_init() expects a sentinel-terminated array of struct
qmi_msg_handler entries because qmi_invoke_handler() iterates until
handler->fn is NULL.  Passing the address of a single
uaudio_stream_req_handlers struct causes an out-of-bounds read whenever
a non-matching QMI message arrives.

Convert uaudio_stream_req_handlers into a const sentinel-terminated
array.

Fixes: 326bbc348298 ("ALSA: usb-audio: qcom: Introduce QC USB SND offloading support")
Closes: https://sashiko.dev/#/bug/linux-3e9cb3d0-a5bd-429b-97b9-ae559f2950a7
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/usb/qcom/qc_audio_offload.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/sound/usb/qcom/qc_audio_offload.c b/sound/usb/qcom/qc_audio_offload.c
index b7e17b14feb3..26b61f53fe19 100644
--- a/sound/usb/qcom/qc_audio_offload.c
+++ b/sound/usb/qcom/qc_audio_offload.c
@@ -1710,12 +1710,15 @@ static void handle_uaudio_stream_req(struct qmi_handle *handle,
 				qmi_uaudio_stream_resp_msg_v01_ei, &resp);
 }
 
-static struct qmi_msg_handler uaudio_stream_req_handlers = {
-	.type = QMI_REQUEST,
-	.msg_id = QMI_UAUDIO_STREAM_REQ_V01,
-	.ei = qmi_uaudio_stream_req_msg_v01_ei,
-	.decoded_size = QMI_UAUDIO_STREAM_REQ_MSG_V01_MAX_MSG_LEN,
-	.fn = handle_uaudio_stream_req,
+static const struct qmi_msg_handler uaudio_stream_req_handlers[] = {
+	{
+		.type = QMI_REQUEST,
+		.msg_id = QMI_UAUDIO_STREAM_REQ_V01,
+		.ei = qmi_uaudio_stream_req_msg_v01_ei,
+		.decoded_size = QMI_UAUDIO_STREAM_REQ_MSG_V01_MAX_MSG_LEN,
+		.fn = handle_uaudio_stream_req,
+	},
+	{},
 };
 
 /**
@@ -1967,7 +1970,7 @@ static int qc_usb_audio_probe(struct auxiliary_device *auxdev,
 	ret = qmi_handle_init(svc->uaudio_svc_hdl,
 			      QMI_UAUDIO_STREAM_REQ_MSG_V01_MAX_MSG_LEN,
 			      &uaudio_svc_ops_options,
-			      &uaudio_stream_req_handlers);
+			      uaudio_stream_req_handlers);
 	if (ret)
 		goto free_qmi_hdl;
 
-- 
2.56.1.915.g69d5ec7298-goog

