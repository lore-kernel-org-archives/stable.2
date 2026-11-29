Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.144.164.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990407;
	b=FS+rs1Hh8bV/0f9zHVtnhfzWUvlq/g+f4neJ8XhjAhonDhc+8AOg+7uCsFZVFtOmgj/J
	 i8W5btCfGqq6KMLEvgG81/EHL1jFahtBi9ty+vx+g+80kMBCL1jPAIKtUxHRdEnYNjF5h
	 cYjdQWT2krPbkk39lZPIaEMRSbeG1+RGZL9oxjV1GW1VmcAv3sM066vXwBsYm5HjvfWUC
	 +8v4aBfyUvR1Rum5aSeQXc7FvRXTC+2ReqViQ+9gLSoMKF1Y1LSfZzY48qK/zeuFkbGHF
	 Jrrhoi5judxJaGo9DWWNIEdARrM6agNujZknkTD42s5C6vIiKtwbX+/SBCNETjWSbJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990407;
	h=DMARC-Filter:Received:Date:From:To:CC:Subject:User-Agent:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+tM39PLfWiPqbg0KUb63uPCJqU62iQs7JGEsJxRt2U8=;
	b=mD2BNR5U2Y6se3TC+pL8c74aMyommcdrYB1ksNPz9GqWb4k6vzzzeclpoDUC6DUV81EO
	 9msl+cGn8WNJSp2aLroa9ZzoIvsbz5UnOq0Car32GATbOiVucx4pDq9Vbg8KrTtYz5NgF
	 6hpL+0c6G5hjSaTl0bsEmpPA4Ix9khrKxGtc1j75eGTD6oA/5NUwGGkbGOljJ1EEMHOrF
	 VwP1jAHi/EZYxT0Mwsfh68+MLit9LgQooOUR23IiU/1i9T+9cjji4Spj+NDPvOz/C5yZM
	 nKLisLlsLDpUvrIlUD+th+WQb/hjokxhNEhWiP721gpfhbnoWf0TJc+tVQmPD6jxO5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=somainline.org;
	spf=pass smtp.mailfrom=somainline.org;
	arc=none smtp.remote-ip=5.144.164.170
Received: from m-r1.th.seeweb.it (m-r1.th.seeweb.it [5.144.164.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E33F606A327;
	Sun, 29 Nov 2026 22:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E33F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=somainline.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=somainline.org
Received: from ehlo.thunderbird.net (94-211-6-86.cable.dynamic.v4.ziggo.nl [94.211.6.86])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by m-r1.th.seeweb.it (Postfix) with ESMTPSA id 6D6781F89B;
	Sun, 29 Nov 2026 23:13:17 +0100 (CET)
Date: Sun, 29 Nov 2026 23:13:18 +0100
From: Marijn Suijten <marijn.suijten@somainline.org>
To: alex.andries.aa@gmail.com,
 =?UTF-8?Q?Alexandru_Andrie=C8=99_via_B4_Relay?= <devnull+alex.andries.aa.gmail.com@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org,
 =?UTF-8?Q?Alexandru_Andrie=C8=99?= <alex.andries.aa@gmail.com>
Subject: Re: [PATCH] drm/msm/dpu: use single DSC encoder when slice_count is 1
User-Agent: Thunderbird for Android
In-Reply-To: <20261119-upstream-drm-msm-dpu-dsc-single-slice-v1-v1-1-4744ad5b9747@gmail.com>
References: <20261119-upstream-drm-msm-dpu-dsc-single-slice-v1-v1-1-4744ad5b9747@gmail.com>
Message-ID: <4AC9B201-F638-4ABE-B7E5-ADBA91DBD997@somainline.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 19 November 2026 01:47:58 CET, "Alexandru Andrie=C8=99 via B4 Relay" <de=
vnull+alex=2Eandries=2Eaa=2Egmail=2Ecom@kernel=2Eorg> wrote:
>From: Alexandru Andrie=C8=99 <alex=2Eandries=2Eaa@gmail=2Ecom>
>
>dpu_encoder_update_topology() currently selects 2 DSC encoders whenever
>catalog->dsc_count >=3D 2, even when the panel only uses a single DSC
>slice (dsc->slice_count =3D=3D 1)=2E
>
>A single slice cannot be split across two DSC encoders: merge mode
>halves the per-encoder input width below slice_width and, on DPU 7=2E0+,
>computes num_active_slice_per_enc =3D dsc->slice_count / 2 =3D 0 in
>dpu_hw_dsc_config_1_2(), dividing by zero in
>_dsc_calc_output_buf_max_addr()=2E
>
>Require dsc->slice_count >=3D 2 before selecting 2 DSC encoders on a
>single interface so single-slice panels use 1 DSC encoder=2E
>
>Fixes: b6090ffb30f3 ("drm/msm/dpu: Fall back to a single DSC encoder (1:1=
:1) on small SoCs")

Your AI hallucinated the wrong fixes tag=2E

Before that commit, everything was assumed to be 2 and my patch makes a sp=
ecific attempt to not change any of the original fauly behaviour except whe=
n there is truly no more than 1 DSC encoder in the topology (not even when =
it's already reserved in RM, that's the next step)=2E

>Cc: stable@vger=2Ekernel=2Eorg
>Signed-off-by: Alexandru Andrie=C8=99 <alex=2Eandries=2Eaa@gmail=2Ecom>
>---
>Testing:
>- Tested on a Xiaomi MIX 4 (SM8350, DPU 7=2E0) with a 1080x2400@120Hz
>  single-DSI single-slice DSC panel; dual-DSI topologies were not
>  hardware-tested=2E
>
>AI disclosure:
>- Debugged and drafted with assistance from Gemini 4 Carbon
>  (Antigravity), and reviewed and tested on hardware by the submitter=2E
>---
> drivers/gpu/drm/msm/disp/dpu1/dpu_encoder=2Ec | 5 +++--
> 1 file changed, 3 insertions(+), 2 deletions(-)
>
>diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder=2Ec b/drivers/gpu/=
drm/msm/disp/dpu1/dpu_encoder=2Ec
>index 0a6be69a3e83=2E=2Effccee6b41f1 100644
>--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder=2Ec
>+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder=2Ec
>@@ -680,13 +680,14 @@ void dpu_encoder_update_topology(struct drm_encoder=
 *drm_enc,
> 		/*
> 		 * Use 2 DSC encoders, 2 layer mixers and 1 or 2 interfaces
> 		 * when Display Stream Compression (DSC) is enabled,
>-		 * and when enough DSC blocks are available=2E
>+		 * and when enough DSC blocks and slices are available=2E
> 		 * This is power-optimal and can drive up to (including) 4k
> 		 * screens=2E
> 		 */
> 		WARN(topology->num_intf > 2,
> 		     "DSC topology cannot support more than 2 interfaces\n");
>-		if (topology->num_intf >=3D 2 || dpu_kms->catalog->dsc_count >=3D 2)
>+		if (topology->num_intf >=3D 2 ||
>+		    (dpu_kms->catalog->dsc_count >=3D 2 && dsc->slice_count >=3D 2))
> 			topology->num_dsc =3D 2;
> 		else
> 			topology->num_dsc =3D 1;
>
>---
>base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
>change-id: 20261119-upstream-drm-msm-dpu-dsc-single-slice-v1-557cca7c984c
>
>Best regards,
>-- =20
>Alexandru Andrie=C8=99 <alex=2Eandries=2Eaa@gmail=2Ecom>
>
>

