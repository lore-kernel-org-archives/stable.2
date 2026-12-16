Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462927;
	b=h1GJ5zPZqc05P6//WV024dMOboH5m9uYu/w3V40kEsxGjJ5OMbwTuIn384SBBdgFRml0
	 GKWEaLGM7nTZt1y5C/u0XOya9wdExsYGDmhySrPxeK1BYxSaO6OhqQP20z8LDgMui4qOg
	 49FES2tFhb4lrolfi5J0276tX6zH1sUx5fEqj3cThH6NCqyTwvSV3p9DuMPt9FbOcTCDe
	 zTeOiqjcsy6mrC6XohUlJbTnoK6ZvCNjKPZNHYtg/OD3w9sQNY8YF0nMw4HrdGVAK/pao
	 819qZxAqtpXTfzmCruoMBgCmGk1MFte5fAzCWgDegVezttKxj3qewvT+h6l4UifK+FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462927;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=;
	b=oeghYlv+Eot0AlDWjnxIdsX8VvzxF7xeEqvx8O+SpPJ70OYTT4MhQeZ8j3fWjZo2dJMg
	 U5fONzPw2FWsiWQlb8jQtQoiBszIXtmnxnQmdtm7hmxv8doz/ldNwW7yLbs4RGV275WFZ
	 TWMJmDK3FL1tfKp2cKUtDg0vw69HsgV23SrcIu0xtw6YKFMHOF+O7rohr88NzMr7F/cKn
	 8C5omnUavIhhOgPyy8FN28cpbcQGaBbe85rWPno8uDj9VOFDa4pfCd5gANEaS8o4iXRW1
	 A3jQAG2wQsbtSFkkyOKABO7t4z21n/1VMtpIySMryMahKKbH9c/crBAVxfY8hBQX3GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YWqYoU2L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YyiAghXm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E7960A2616
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91E7960A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YWqYoU2L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YyiAghXm
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6rcC855557
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=; b=YWqYoU2LVxOEDkh+
	cT0gZXIbFAecsWSt12TYVhUJfDNIzWI0izsTIAvWSOo/C/uQgfZbFgFTj+MCw1Yw
	fh6ZnEy+MH95VFe+imdpGuX4XHpdxwl6sYWC8okkzaczsn0QbkOA1840chipUiC6
	9Xpj9oeiHUqDAkGrwzd6sV/UrbFuvfxCdQKc3Ziavavk7TRzIlDQw72VSIYBHEAk
	9aZJ0gLhYriEV7uyPGEY1q6bcwZMhzXmuOEAqTMWVz9zNJyoFRtkvK+UWXq3CBoq
	J2YLm2HWdAb2oDvDoHX3VDI8xi2P6kxXr1kQPvT1IYIu0spJxL2oXF2ssi1Agswe
	UuLNPg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhe3s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:26 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f33438950so43804185a.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462925; x=1798067725; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=;
        b=YyiAghXmazxtQQbHkXNTc5bRWFHk896BhpZqHK2M+AOB8QdFZGAqOfeNJU5CL2DP2K
         F+t7vN+PLuh9Dd5SaSRvzf3yheyUj/8P1AfXiLQz2TD5ZzphXdFgPwwAp3/R2K09Sx0h
         IUosnI8T0McWFluHD8zOpCic28hcbFAZpPvXauBRX1vg9KK8dFty5q8ttpDa47WApuYP
         GGP0y5prc2c0QR7rndJeofp20IqzG6tTWolc+yp+60UfcYnsMBELhCibRpKEJ8KTpGC9
         mBclmTQMiQcQXMb7GrCySPvFlbOvPSHUxYok0jR1p6/xjui7eGLIfH+29+VbGse018WM
         lInQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462925; x=1798067725;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=;
        b=fFM2BPvlHULB3PoMmT32Ucb3fOKnXrpDnU8VpZnlfC60MGoRanVvnBDxfiiBw+kAJx
         JOCfWpTYntgj3/647Uv2Br4xWU3tmlEDTbZF2LQgL78wZwS3rgk6JJtPXQeihiwcuXSs
         hOgCrjzKxo5wc8cYzONqZYIllA/Mwcmn4px3zH09QDmxsPf3fWBggNrrW7V/Ll8otO/v
         nEiDYOWhiTCW4WP4qqXy3OHGO2ROW89znE2mpGzV2B/nYcs8efqP7kkNgZ0QLiolt99q
         UoU6GEzugXEMrHfmIH1LkDr2mlgUtw27Fqo77XMfbxA2Av9EagcRHwi7pvPFFEPSYmMw
         4HAA==
X-Forwarded-Encrypted: i=1; AL+hErGDfhlvv4XT2Wndn3iB5g8JyZN+3X3lDPOtN8T1SkOKO6QjQfFLE0cdbX6DRPlE9k/ZSI6AHa8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjKR5peT9OJbJqsGJ5/ivuDmRqeVGE0UmN23pIO9rj7+YDT0MJ
	Kl0qAY8B4t4V2aEDqosfUnMyLt7RG6Wud9aorCBDxvTwfUq7wQIgsRrOJxY3gBrmtnOEydHchr4
	84aX89utU7CtCcVsOy7K4mHUQIAaOIlMrKVHRzK5iqkjpFz+l1wxQJXad3+4=
X-Gm-Gg: AZFdTZdvV4X4yl1Wib2BzId7qI4+eC8lqAoY6F+Cdz7i7Du8fNt5UCWK4zpKQEETBHH
	ZLDMh5ZvpOo844Rix/F6OuC1Y+IB+sZXwNHOTkdDJRY53Q0BCdanQaiP93N3+D6e+SezE5VHu+N
	vCxtFIBDVQw4Ac04x59bucRtVnj13m/ybGcAgw7bNs40PSF29agiuk8cWapr0voF+dTFeP6GZaL
	WpKGoPG4LyUZpCFFk7h5DlJ0UqWoE9JXocCBeRy8ohHa1+yyMCIWff/GSa0UAgEuwdi1hvMS4IB
	YJ9k1WDD5tiEPe1p32e2ItfHlbuCw8W15ly9DVPI7aHdBnIQKyAkSH95urc3lhgeR4WMnJ8/Khc
	05Gn9Yu04KivA2TKa+GRBHmlkckfZkRg4H9ytp013lZYmYFy5NX4R3uNjB9yjjwSuxq9P6VDfOU
	SPxBhQC3lcFlQ8z7hyObAdjTqqRXK6ymL6FdhhUC8bQvP7Irb6Mx2ZSxAExlNY1mT96tN5UKP9
X-Received: by 2002:a05:620a:a505:b0:94c:b03f:1e82 with SMTP id af79cd13be357-94d80fe396dmr538171785a.73.1797462924875;
        Wed, 16 Dec 2026 15:15:24 -0800 (PST)
X-Received: by 2002:a05:620a:a505:b0:94c:b03f:1e82 with SMTP id af79cd13be357-94d80fe396dmr538166585a.73.1797462924331;
        Wed, 16 Dec 2026 15:15:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:23 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:41 +0200
Subject: [PATCH 10/27] media: iris: send a single CONTINUE when resuming a
 Gen1 decoder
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-iris-gen1-fixes-v1-10-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1560;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=07BnadAV6Y+IlYM5WeoCCwLQeyY0OLYIixOq9nTf5lo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtnMFrEgwcsZDz3KH66Baod3UY3t+SFfYCjp
 ccW8QAc+EOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbZwAKCRCLPIo+Aiko
 1YUHB/0bzydpsIJ6S3HKBnb4h0Z9aCbHZkRxZlK7Z5nuaZEqXb3BbZ9AV+Q8ESiIKyT+SZQ3d/H
 JWBRKLupWTbQqqDoKobJH6CYDF/KfieBTk2VI/0xYsEjSdnmxsTNIp7m7CebOktlXfM3V25C8nD
 trghG9fdux6jKvUBE2/sPpy8qBSTURU6T4iyaDlB00G6jMnSA/5+mTZ0AitCUtb3U3O/H100I1V
 Ns62F7nKdK7xrLdwcyFycSBrUQXNYtyMBSD/ktTjbd097RdVPyGYzaDKsAmQWsbuPrq825GQZCE
 Df3FYx6G3ffSfCq0ncrXF0SGRezB12TBAb6OHxIe33e+mtpu
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: ISzyDM1HXn8okaje71pQ84VLchctBVqA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXwDKAXehRUh8J
 M4Tju6IdfP1Ux8lhpCxA5/A79bw/IO4lawLRJA81qKvZXtbaR5JJCDGOJbEJuSpS74FUwH7XQhw
 sLZAqDUasD2yQtiMgMDCmwrqU4Moy6c=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b231b8e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=zJuAT-UckmbXj4dmLa8A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX46ue4oXoTMao
 om+vv0VoKrcnKmABIOI4ixV9zVKjEmRJSmU4RFyxd4CG3KtFYjHxapBGg07MwoautT8PWaZxoSK
 QxhfJA5k74tsmpwsEYccAT316LNn1+KJv18fUVWyUZ+0yYkp8yYSHI+e0/UCTCYuIMRBhMJjNRk
 wYFzBs/geQeTGjSexXNlb/JjZLyMxAylGVixvIceqkG9eZrcvxmMTBocPxkI8BwH2QL7BrljS7u
 W8oCMk1Evb9s/5XVWmkPtgRfO0SpoM6IzXOynF5W/CIkUAvmRpFp8r5gLaaw4RQGFfln4HNQ1MO
 dbHAqv1TelsG5iWs3gTlRoPYlKWdfzxa3Bf2F83Zg+xmzTzcrU1nMtEf7jLmFrroJggRme7bkZ8
 cs55KtEZ5U3bEe2sxDZx/US0hQIUc2dInmvZ2/D6vi/yU0TDLFyw6zshyEo4TWfwmnYPWkRJQyY
 NYpSyTX8BeEAQRdAJ2A==
X-Proofpoint-ORIG-GUID: ISzyDM1HXn8okaje71pQ84VLchctBVqA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

When a client acknowledges a resolution change with V4L2_DEC_CMD_START
instead of restarting the capture queue, as FFmpeg does when the new
format matches the old one, iris_vdec_start_cmd() resumes both the input
and the output side. Gen1 has no per-port resume, so each call sends
another SESSION_CONTINUE for the same pause, and the second one reaches
a session that is already decoding. The SC7280 firmware rejects it with
HFI_ERR_SESSION_INSUFFICIENT_RESOURCES.

A Gen1 session is paused and resumed as a whole, so send CONTINUE only
for the input side and make the capture-side resume a no-op.

Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 3b006c7d51c4..f26a68973eff 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -277,6 +277,9 @@ static int iris_hfi_gen1_session_continue(struct iris_inst *inst, u32 plane)
 {
 	struct hfi_session_pkt packet;
 
+	if (plane != V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE)
+		return 0;
+
 	iris_hfi_gen1_packet_session_cmd(inst, &packet, HFI_CMD_SESSION_CONTINUE);
 
 	return iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);

-- 
2.47.3

