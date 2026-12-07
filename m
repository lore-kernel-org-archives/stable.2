Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657055;
	b=VWHdKkN+/5QRHx9XstxwqIMM9joaF0FYQiff4Dq/8rhh8JflaqBuzTpqnC+ov2N0QZOs
	 sLllNVurSGvsNL+6q08Uzuyb4s8+Hs2ZDNDBkM62xUO3J3klgRjxc3dQnj1OregztEmrf
	 p5WrXzuVoklO47JcfIkluBlZzL8fcgUUf7vuVg8A5TpN//hjnVcbZljSCt35miZjWr3KO
	 yJgYKI3bBtd0CAN9MZKVkr0ZYjQbEhcli36tFTjZRlTzQO88rUIKX8ZvWzcd22LYNliRB
	 xA9DQ71Xzqw/uq5hGiLiuKsfr8FMTmOx0E/mPxpASrK3ZwAcINdMcDyx/8kEB1p2CKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657055;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=H0LsRXkdpLTHJhryt8F3fUUzVB/p7Tr3W8G6T8GlXN4=;
	b=wiPLIJyYIt7P95h/0vnLY08U4CRrj3diZ4ofZPVwee8eU9cns4+lhnUuo0m3h8UM2LSV
	 go+sOrrTkG9hO/UY1sONpOg5ocd2WWbt5lbsPjOvqRRxGoUL0NecGUzeWr4rNFq93JId/
	 4nFTKqEL3r9Z4ZdeZHiwyN1+XbV488df0brQsUZfe4FZpT0BK9XeRXb/Bpg9KYY69Q3mx
	 ekipddWNtRVwC63RCu6jqIP7h9FhL1X1Xpt+tCyAH/u1sturWzF5JzDQwPeufzovZ2Rdn
	 xaTV6vJYK1pSFQsCkTysJ/LyuRrEnToSjT3MHcxEujIv+YcmEg4TQfjz918uDHEqfSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seaslug.moe;
	spf=pass smtp.mailfrom=rsend.seaslug.moe;
	dkim=pass header.d=seaslug.moe header.i=@seaslug.moe header.a=rsa-sha256 header.s=resend header.b=myvSnsT6;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=FdcBqISi;
	arc=none smtp.remote-ip=23.251.234.61
Received: from e234-61.smtp-out.ap-northeast-1.amazonses.com (e234-61.smtp-out.ap-northeast-1.amazonses.com [23.251.234.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4AC606A697;
	Mon,  7 Dec 2026 15:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC4AC606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seaslug.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.seaslug.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seaslug.moe header.i=@seaslug.moe header.a=rsa-sha256 header.s=resend header.b=myvSnsT6;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=FdcBqISi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=seaslug.moe; t=1796657051;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=OceTjqqQWJRHCROU+ztOhKnyjcPWSh8+vjdrmdWXbWE=;
	b=myvSnsT6ObWsv0RfGibEI3z4kxAm3OCvtKEaoSRtdOOnCVFzj4/oIxyUDHMVC91r
	6cX7StnTLbtkeeHjvY2+/YMfcxLhx1+7p8KfrpNLmCf6Z4SVFmwZxblNGehVY/WWzmz
	m2I00R6hb1le1djUmbPn3lgHmAA3/Lb+zM3r1PMs=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796657051;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=OceTjqqQWJRHCROU+ztOhKnyjcPWSh8+vjdrmdWXbWE=;
	b=FdcBqISipR+Dya/umUUd4UQ3+m/wUWfJY3yMB2/fzu0DIeBSjOrn4bISjoRL2IVQ
	0vItWMvHBWXFmjoFnJ7hAHOTwbKEQyGPnDgVxTZSeL9T18rKEOVIx13sgQHpyzSBhL4
	x8nKeG88XqjN1a73XDgVdPaeU3fK0/xyYR27rnTY=
In-Reply-To: <cover.1796657039.7a3321e242b0@seaslug.moe>
References: <cover.1796657039.7a3321e242b0@seaslug.moe>
From: Jiekai He <i@seaslug.moe>
To: srini@kernel.org, broonie@kernel.org
Cc: lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
	linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 2/2] ASoC: qcom: q6adm: mark endpoint_id_2 unused in device
 open
Message-ID: <010601a2511af6c1-ed6dfdd4-4036-4826-9074-91d424316612-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 7 Dec 2026 15:24:11 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.ZNuWYJTX3AC0+KBOptCLUmfpt7SHI3IHQOkB5LcUBhBP6cY5WSpWElQ2N5/Rm+HvriE3mnDhS+CVg02tsA3KAKkClMNixvejJkY0vVdjLtRJQuD2EBZHHHT1rD84raItQTVO4CxeNwLsHKoTx4hYfcdB/UVTn0LeTis7osgztBXJRrMsmYLNe50eLAKwP82x:1.ap-northeast-1.tL27A1JIpKR2Y51a8BkHZBekDcSR82jwOhKrSwgRw2U=:AmazonSES
X-SES-Outgoing: 2026.12.07-23.251.234.61

ADM_CMD_DEVICE_OPEN_V5 describes up to two AFE endpoints. A legacy
device session uses only endpoint_id_1; the second endpoint is unused
and has to be marked as such. The ADM interface defines a dedicated
value for this, ADM_CMD_COPP_OPEN_END_POINT_ID_2_IGNORE (0xFFFF),
documented as "endpoint_id_2 is to be ignored" [1]. Zero is not a valid
endpoint id.

q6adm_device_open() allocates the request with kzalloc() and =
never
assigns endpoint_id_2, so the field is sent as 0. The DSP tolerates =
it
for some configurations, but rejects the device open for high-rate
codec-DMA COPPs with "DSP returned error[1]" / "DSP returned error[2]",
leaving 96 kHz and 192 kHz playback failing after the AFE port itself
has been configured successfully.

Set endpoint_id_2 to this value.

[1] https://github.com/LineageOS/android_kernel_samsung_sm8250/blob/lineage=
-24.0/techpack/audio/include/dsp/apr_audio-v2.h

Fixes: =
7b20b2be51e1a9c250535e1a4df42e1cd20c7ecf ("ASoC: qdsp6: q6adm: Add q6adm =
driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jiekai He <i@seaslug.=
moe>
---
 sound/soc/qcom/qdsp6/q6adm.c | 2 ++
 1 file changed, 2 =
insertions(+)

diff --git a/sound/soc/qcom/qdsp6/q6adm.c =
b/sound/soc/qcom/qdsp6/q6adm.c
--- a/sound/soc/qcom/qdsp6/q6adm.c
+++ b/sound/soc/qcom/qdsp6/q6adm.c
@@ -29,6 +29,7 @@
 #define TIMEOUT_MS 1000
 #define RESET_COPP_ID 99
 #define INVALID_COPP_ID=
 0xFF
+#define ADM_CMD_COPP_OPEN_END_POINT_ID_2_IGNORE	0xFFFF
 /* Definition for a legacy device session. */
 #define =
ADM_LEGACY_DEVICE_SESSION	0
 #define ADM_MATRIX_ID_AUDIO_RX		0
@@ -348,7 +349,8 @@
 	pkt->hdr.opcode =3D ADM_CMD_DEVICE_OPEN_V5;
 	open->flags =3D ADM_LEGACY_DEVICE_SESSION;
 	open->mode_of_operation =3D =
path;
 	open->endpoint_id_1 =3D afe_port;
+	open->endpoint_id_2 =3D =
ADM_CMD_COPP_OPEN_END_POINT_ID_2_IGNORE;
 	open->topology_id =3D topology;
 	open->dev_num_channel =3D channel_mode & 0x00FF;
 	open->bit_width =3D =
bit_width;
--=20
2.43.0
