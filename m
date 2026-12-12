Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117449;
	b=UT6KZqfVCHqyOH2hqVqr0R1/GCREMQQT9O02wuDU1XeFKG/3Wvxfv7Sd9eFiR7fWNsEO
	 ASbkhL49OJzB6MQa3NnDwMPBEtvjqw/zLAdesRMvbTFEQWcMKRD334rOj/Khp5chFRzZ2
	 1udo5ukrSYPkZ1QqihFoTRvOmEjimiig+mGFfWXYRWmbUmZwgYK03Kd6OdD8WQ508byFE
	 dzaHfvRZJREzyTEzKopIIC7Td/w4aAhyxozS9jhXz6lUD9bCIGZVPS9YcdS37fwZUSQGx
	 K+HRXQpvNkWn0mdaKFd71pArYuqIivbXsbpb9JcLG+U1sc2sULII/6Ob5ozMmTgfi0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117449;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rnbIe2UgmG0A0TQ/FXn1th8eKBrSMg0GKaizydBITTw=;
	b=W3zd5f1Re4rFn1de248YSbMtiwmn0H10eZ0dL4vkn4stSlL2RAA3kSIzDBmdL1/N0FTz
	 KhNBZ3IyCRHLZTlLPvEzYoyYwtpg2DSqVYaxDXHqXz2SjNO6Q3LaaSJkRDrxMVxQ/ejcC
	 dX8QTeSn7pbXiSou6R4nv6xL0YPW7DZkvgJd2gxKRCC7ZcoD3Qmlf1OcF+hymQZNMFNT5
	 0I50RqIduSZ+vGCwDF0Bn7/c4hfeh1IT9+131plcrwrn7Ct8U9TLGy5RGJxGu46z3O4YW
	 lnW7JuFFSzKJBA3utn5o7rh2XgapNidED4nGoyUaYr68G1hJ75krKEslJMws44CIhXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B2E+xlCG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LkNOVn8S;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3802606A338
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3802606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B2E+xlCG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LkNOVn8S
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaoGQ072468
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:17:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rnbIe2UgmG0A0TQ/FXn1th8eKBrSMg0GKaizydBITTw=; b=B2E+xlCGjDYBowx5
	SNJbPPw0t9w2ENJ2zwYhgqPuUd9yAhPAxvJxHFtW/3p6fM29BoWZLHIujAEy7aAr
	Ldoa1PC/2R8EQY07xmgMCIyPqhCdnH7C0LwEnVB8OL4gqncK6Zv68F8BHoG4czFp
	5ANuqpTR28Qf2QSehpXBWapL8KFu8hODUQIbAOFMGlda/gNdDLf4F8JNIaHM+1IC
	LXpIja1l8vZAfSZLZwLCzMFqbRXGZhKi7LbJyn3RfAP/4JMFQe2oBBZpIhOHzo61
	a5Gw23G/cRNJ/tucYR1rpmst43r1crUbztYYahW2pkDSWdCz1719GrmHMs7sNVL1
	JSHQng==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkskyv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:17:27 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55db3f05536so59920831cf.3
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 15:17:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117447; x=1797722247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rnbIe2UgmG0A0TQ/FXn1th8eKBrSMg0GKaizydBITTw=;
        b=LkNOVn8SE4+XQvvOp0XHTdRdPQhJxeYchLobbcMq0VqvQHr+sIbQsvSur0HuQchrF1
         QerjoUWHkcBeXQUerq4smj49E3j47A+QQpqsWrXj/77VD50WYy1LWElpZMIU4diotxsV
         F2nP2Tb1mv7oqH8Eq9cAIqzAUEXAJ181hbOw2cVMeVcx7pJE6DAKYdROW6mLE5uUsZlT
         TOcflws3x6O4EzXPoRdgFmkAN3OJ50atJHlP+nLVBckpN0Ot91xmOx2E48fB501yfiLq
         kzo/AkZ2O45aaHMN+sfsl9tR0vn7O4gzSRXAVosxIOYCrcmtPVEBMSfj3QJvLfCa5QH7
         5WQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117447; x=1797722247;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rnbIe2UgmG0A0TQ/FXn1th8eKBrSMg0GKaizydBITTw=;
        b=ZFy0phAyVVb9NaqEtAOkIvvuANux/OvT40xMLcrbV+wjXxnXLlKY1oVSlS4PzaxXrw
         jOlJmMwNv9mWsZ3hBD+4MUgHpRMo9ukY1oovVSv1Me9r855tJKHPLyxzPUYH/0M5wm2k
         GR3AVmkvkdVTPtuaBQfv6HZNxewgycMawtolqPk1awduciW+P4D19z3YlqigPQMuaK/a
         rXL/UfkrEWnfRwss+qDejEAYjD386KJZafHZJ4bjYoZZJnS91f5vyN57QIsOrRWXU2Fx
         TVvIeJClLlXCkZF5sRlFq0uFzEkNChjaUYdM92xqCYc4+QN8NiHe6hiIHnicizCLphSH
         dL9g==
X-Forwarded-Encrypted: i=1; AL+hErFDbbiqmwEzW0lFfWMjUsxpi/N8DW4gO/f2l3yR957TGVSb3uxfs5XiWc384Topy11YOC4bqY8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mPp1wnMPH3ggEGUb/65rub8CGNdNdIC3ohBEu4WpHPvhD+isy
	CmvUFTA9opTNfcoM5++sePElXnKj1D5ZrXY7w2clrgJ+oOPXn7pa72ILDn0QwF3YRshosKlsdMJ
	EINXrDM8Dk4+k0Lvy8O9UJkNoRRJV6axrptUGLj/ER/xqf/PMx59AbBqKcqI=
X-Gm-Gg: AZFdTZeoDIi4TD2LtqIVV6NoofPrhC3R/4dBo6W0O7kQZko9v2JTN34qrus/H4f+32B
	SsnN2imnd+oGCygvNeZ8yJqXO/HgbcjfMIMnb95f7J5z/ZfCrlzOGMdVCiyjK77Eu3XSKxEUlvt
	oE/brlgXfERonZnG+TwJXjc6A8w92HqJnBMP2My2hnnVJq2zyQl9J3N7nZvfpBTWxdVBcLGvWVE
	rKxiVmwc+8MG0PV3xQyc2vbOKnkcbU+VWidLxGVs3IqLHcs2ymFkw623txouLviaQ2nKvONYZMj
	jItYEefBenaiCytextaORoIB+2VVZ9u8QA+hLabP48wwynG/RGk2AQL0PSkZngu+QE3cWLICpNr
	f7IhzzSD6ExyfLBBnZgR5s1/21lvr16+dn3zvukhbY7VCOYB3xSzsztZOkTvpOrnFXEKns84Dxl
	vXfckrqfTzUJnIUlq7GiwCDVUwyeGbYo+yd7U2j13EcNb7JhjOq2ugFzirSavxRQ==
X-Received: by 2002:a05:622a:1b8f:b0:53e:35dc:9bd2 with SMTP id d75a77b69052e-55ea9dcf7e2mr40585811cf.66.1797117447216;
        Sat, 12 Dec 2026 15:17:27 -0800 (PST)
X-Received: by 2002:a05:622a:1b8f:b0:53e:35dc:9bd2 with SMTP id d75a77b69052e-55ea9dcf7e2mr40585511cf.66.1797117446793;
        Sat, 12 Dec 2026 15:17:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        =?UTF-8?q?Alexandru=20Andrie=C8=99?= <alex.andries.aa@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH v2] drm/msm/dpu: use single DSC encoder when slice_count is 1
Date: Sun, 13 Dec 2026 01:17:22 +0200
Message-ID: <179711279309.3092400.8670313540433963848.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130-upstream-drm-msm-dpu-dsc-single-slice-v1-v2-1-0df82a030ab8@gmail.com>
References: <20261130-upstream-drm-msm-dpu-dsc-single-slice-v1-v2-1-0df82a030ab8@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX/8hRd4dM0cx5
 StKnyrKbKAmWAC8CyDKZgCzSyOcvLLWw7TCbGtVaFcRWvE+bv/4Ywy0sUafj+36Owc2ngaZSvUW
 l50sB+ro3rqUPReGsFCQ0Dgq68av0Mk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX3TJUN3CHZMs+
 OdieDpfyjeuMj9MyPRJ0X3ToHcY8Z//9s6w1NHHZo4gHZ97Ajpmo3dWdgfQkH6ntCRZtoss28Ue
 f86XGO9VIqshOuwfmAbOo5d6weXwBzLMXVl+4LDNzxH+xxt8pLFj1Idg3PX7PCWgGWagsQyHpDg
 9e1bPSWLqH/qcfzUUx5OE+U/VKaLLF4mgUu6g28gd5dTVPCrq0vE5H+vpeJfLZILtE+bcvxIofe
 LikWkBKUXgpVxixW1Ll2trkq/f8U5pCothvn/JCO+So8l2njN2d9K1VrjYgogG27VGTUpuVtNVp
 9HupPh59IGbkhjpxV7fiNmVi9+oDSqBMsR/pkD7W95dSQqLOFthuT0EaQZtu52wqnIw2eYkkBzH
 SOLYjbgb+UNFXtCcLZFzrNSWcCqj8tCesSkuQ0PadfSftkJpDNCHEtV/v//hVFcgFTv8TUUudFI
 hSKt9c/7PP2Qk++nVMw==
X-Proofpoint-GUID: s53VWI1ALEZeQRyzFktYvKNu33IEic2I
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1dd607 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=e5mUnYsNAAAA:8
 a=4NFimAn6xQd1D8YDhw0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: s53VWI1ALEZeQRyzFktYvKNu33IEic2I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Mon, 30 Nov 2026 20:30:28 +0100, Alexandru Andrieș wrote:
> dpu_encoder_update_topology() currently selects 2 DSC encoders whenever
> catalog->dsc_count >= 2, even when the panel only uses a single DSC
> slice (dsc->slice_count == 1).
> 
> A single slice cannot be split across two DSC encoders: merge mode
> halves the per-encoder input width below slice_width and, on DPU 7.0+,
> computes num_active_slice_per_enc = dsc->slice_count / 2 = 0 in
> dpu_hw_dsc_config_1_2(), dividing by zero in
> _dsc_calc_output_buf_max_addr().
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dpu: use single DSC encoder when slice_count is 1
      https://gitlab.freedesktop.org/lumag/msm/-/commit/00a92c1086d0

Best regards,
-- 
With best wishes
Dmitry


