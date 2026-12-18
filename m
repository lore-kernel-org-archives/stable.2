Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594992;
	b=vLppzSgUXzon+xGIpoB9Z3MlgJTNtFXE/ENHAr7+/kgn5wvK40CKnADl4MEjsKJ5nhEs
	 4+yzC5E1zv+zJH8SImJaq8MgnIbLkDeHFjYFN06Zl/7EPixY5RF9HFJUkPgrN1iK8+lzC
	 HyWRWfTPTcqqqblaESXkYE4BtjFKI5RPpccRJ8tw4nZ8hWdsxg1EXnYMp4gg+Gyn1JA7D
	 mwJrClluzWJqYjcn4Jv7iFyMxarJCc3UFdLQVb5lf+4WRZS56p2IrWc9EpskHzjCUDJpv
	 P7aKmNrvk4rLaVIh+NW/bUpQw0mdEo3AHfFXR1rM7qF8IXIMouQF6HPzPgCVisJr23Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594992;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3rwj9r3rRSXWCSqiHThygFa5bTM0EnEWiDvRf3zYQRw=;
	b=mKR8GenOkNlY5t+lg9LLPIWlP5nkvZuIqcCi4IVXo+ZpVlDLe9HjUPF2r0WG9qqY3m9P
	 nqDwPHHJpyC+Ts1DgkT3G+rZkYWS15v5pdu/m4QJzEpTL4avmkcFItnAq5/sq9f9SBBXN
	 5ljGqaL4xrjkmBgA3vqZ4gSJ4JHL/sRZGwRMm1BcGdm0YSzuZnGCWMupWBMizVLIcXRWP
	 X8Wmr6AjgikdRtG6smVv07yJM9ZA4MqECYJ3sSk5DlbMRJh1lKJol7uXyz9T5rEGUYZGD
	 v88S5fTs+alP2oQGeZetxs0H+kV4o/y9D70nWb7xFwTEcsRGeS636kTo37l00+72Jlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=inp568mT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="dkvo/2qs";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD42606A690
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BD42606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=inp568mT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dkvo/2qs
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfviX1523923
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3rwj9r3rRSXWCSqiHThygFa5bTM0EnEWiDvRf3zYQRw=; b=inp568mTQFncJi52
	EIGRwkDV/wrcxNMXeQstt3+dFP5y3X/mrRvg1JNHjeoYfsfdQKdC90lA+2aSQyfU
	uGVAd4QegeeLhdd+XKMGQYt0Uw9CEFJ7sShEn0ZDOFQK1QplcrDhRHHHaaoFHQVn
	Krx0B2lZ+dMvYQPEUMdDzVtZi4NxUoj7G4I3/fWWzjSWYmn9iTAQ+ATYdxNzmmB2
	3aOOrQ/ZvjPgqK7iq76z6osOw2R45F8xtJJ8Dm5gdudi2vrNRU/X23yAfjG3/9Ek
	2WhtJtO+6ifWmTMHMx195Gh1Tcaq3x/CNZUh0SmTiivBwqOwyBsXUsfq1n90DM1k
	7Yu/Yg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hugfg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:31 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a7d3639f5so342456785a.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594990; x=1798199790; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3rwj9r3rRSXWCSqiHThygFa5bTM0EnEWiDvRf3zYQRw=;
        b=dkvo/2qs0Xis+LWA+6s0DV75dq9mLrOLxFvYiE9AQq+7OWms6z9nkra5bFt9eyvnhI
         OhCDIkvT1kpGnUGL07FUahPrVszWpbYPqB3g7B2YsH/TCBVfsVzb+DlZMFfoJw/hfiD+
         cp7ZjquCdF2TtpawxtI2dRXfkakTyQUqeFivEt+moOf0JPHy6v/OZNH+zYJ4mkh8U6OK
         DjsBjoB48Uln84vQRooLZi8CxkUrpUgRBdVDoV9+Jx6U2JxKMjW3UNV7kjInXrDejGB0
         L755NMsFJP2Lo5XEsDXomS6RTn67ERr6NyH4i4JtyjL4qZX1s11a+2ijPP5GkKsb7044
         er/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594990; x=1798199790;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3rwj9r3rRSXWCSqiHThygFa5bTM0EnEWiDvRf3zYQRw=;
        b=cRER+SmcBLJiA70auGDh7S5ZC4ifjCQFfFxhfn0yua1Z2Vh0xGHdu8EgjSzXheSfrd
         dN5O2W975dKQs59o1AWMhGfAW1CKxv23kzijuGfaBZqJZoZbbNzjBlwCVOIq3HPMNjw1
         iG0ClfHKeJagH5VvoZZ8VfZiDOpAdaDPsiIoQ/l45yhKHbxEcAxcxgA7W8GruQqIMOSZ
         Ya5IIJ7hgxalLghSUSwlb766QJXNaQo8/JA905yw+je329EoI9g7RrSk3p6G+52Rwfp+
         JthEwABrZBsGdh88SwRFH0xRrRixQencKWnzoZ9ALERmRmE+SANIIlJqnPt7u9erNAmj
         JSFA==
X-Forwarded-Encrypted: i=1; AL+hErEOB3r6viud/hpkzUTsjky457EsEFIBWqIPy+z0+4bO7PDh68NApWMzc9+pq5Py11j5fLql44s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGt88aamSk9wjUg1nfLHJEtyHa0aquiBpgoNRtFGqhpmmZ8LF/v
	dbIbPDJFC/8NuhV72QOMw4ZSrES5MBtYSNGUZUg5y/tPt+yJ8NNhP5JShs//JV6bskjWxwYjlYD
	iGsg/9ksNdVxu6PQ7+qi5xX0RINEZLorfyFSd6OVGGr1CUX7EYs9UZ6tZ4dw=
X-Gm-Gg: AZFdTZcarTBp3FZ47KzSUjbF2IdsfHoc9HQP1XH8PTzOl8hRKNv0OwRDYLsBcf1NmT5
	LeHgqONPoVbHveKcwFb67rQ34A8DvesLqfaR807ZPJzXuhXIv2oza8vt/xC0qzdz7jsfOpzKgrm
	yu+ieZBD+G+1xlq8C/+Czd5eiYe3zFhIHCDUo8cFZu0h2kEcy73Lmpto2+XR4CQrpCMN5H9EU3c
	UQP/iV/yc7pUFSdu8jaZwJ/vcqgXaqWjO48Cp0gZ/QLJ3P0BQgtbg9bDVm6hAZUqNQNEDC8RK4n
	8kEoLomVmFvAUL8igbwJA96y6xIJMQ+CGxNwKMrVA9d970spJFBRbqmyjHe8VZXdFTs8XLWFUKQ
	lOVvg8Is9ZsZGdINgLlYOlOayG87SCFn1HqVlQ9wYfNKLZiz+cgdJ3wCj60XejuX1qqgnIZbOoc
	NMCBL0hcT2uxVvZvb27sQqB3qPr+Ro5aHsoR40Yc2fv0yZHuW+ar6l2OXL6lp2K5gX7aKYOUp1
X-Received: by 2002:a05:620a:480b:b0:94c:b886:776c with SMTP id af79cd13be357-94f0b74cb97mr997778885a.0.1797594990186;
        Fri, 18 Dec 2026 03:56:30 -0800 (PST)
X-Received: by 2002:a05:620a:480b:b0:94c:b886:776c with SMTP id af79cd13be357-94f0b74cb97mr997775185a.0.1797594989585;
        Fri, 18 Dec 2026 03:56:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:28 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:44 +0200
Subject: [PATCH v2 21/26] media: iris: return dropped Gen1 capture buffers
 to the firmware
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
Message-Id: <20261218-iris-gen1-fixes-v2-21-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1833;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vCUO1s83d/D6xskO08zxe4n52qa9QCyJyG5CqR8MUhc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR88JiKWhbUZHkr/uZzzCVpmCsl8Jl38JnuA1
 XnEpywVO+KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfPAAKCRCLPIo+Aiko
 1aAvB/0a1W58IKSBS6HAMXY7QeR2ItWXGgLlP62sV/FCnSqwohXwO3gB0D9vCWx42k73DKGRIwS
 Zagg07VK+0HvxcS7UqpGIasxsXKrg+O0uCLtrDK8QSZPnLA59nYngAnayV94WlSO4/NLnXlqu+9
 9r3tlnb4NPPd3gj5p814rngzZSo6U2ts3iKi4QPhdmUQUsUYd/6aWaMVuEPlZmKzphbGm4RIa1N
 r9J0aQJ21l+EtA40dIGm/sI24nMokzN4XULwWK6i7TOSvCk5okHuwsBFmoTfddTrXxAjAWIOwCX
 SiLv4XQ6Mb/6itsUrn9CK8w8lMyWe58peNjM4NTLkNZnnEtU
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251f6f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=5hx6T0r98MmSCcsAJV8A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 1hn45JeazmuEIzeOVbw-s1CHd8hcLXr0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXzavFnujdDSR9
 Cke2/nwoJFjmacENwpVzd1lw3PmeTVveDhHu7ILHdmFXSNuA5m4WNw82OelEAWov4dgDFocc0gh
 38ShVl0EIeM4MdFCANi2NdAGFYr0JLFuD9XqZT2lUEH7gcwcNsnZLQproa1f/L4RLVClq9x2kjU
 CsmR3Lo10XGVzZcvGSJzXx7wTEfMd2A/hSil2qYg6dqgPcZA4wXuDTV8U4/mNmciBO5iwflqDpk
 d7mppl16VFLghjYD8dgy8y8mzqDRYiqNYTEv42J8OznAt4KrFuupzqxtah/yKgKI14rPQaByZcv
 BALYUNn77stf000YgEbyjrXBNZXUQSLQc6fQKlNKQyBKm6eXRQe6O0VoQVtz+LD8z+pETc8Zzm8
 tAsKCDhBnMBPu2/lJ2GJAXf+5nu6zFBw83WF5ehfarySjvPSG8hPqnIBAOTb65jiLUbEhDfKUIH
 q4YQd/iFcnCkPjmfXaA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXxmEDdsJuL36U
 XIyb5KjzJNFyX4DFtNdRh27+g2Jhy7AdpQXkTCgFr5wYjAFab/ToWgutIXUPBwV+hGdRO4ZH4EY
 jXPY0jv7zQZwjAXt/tVV7iQYFloV9yU=
X-Proofpoint-GUID: 1hn45JeazmuEIzeOVbw-s1CHd8hcLXr0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

Gen1 firmware hands back each picture it decodes but does not display,
such as VP9 hidden frames and HEVC pictures with pic_output_flag unset,
in a capture buffer flagged HFI_BUFFERFLAG_DROP_FRAME. The driver
completes it with V4L2_BUF_FLAG_ERROR and no payload. GStreamer drops
these buffers, but FFmpeg outputs each one as a frame, which fails 17
VP9 conformance vectors, among them the superframe, show-existing-frame
and intra-only tests, and HEVC OPFLAG_B and OPFLAG_C.

As done for Gen2, queue these buffers straight back to the firmware
while decoding. Buffers returned during a flush, a resolution change or
a drain still go to the client.

Fixes: b791dcfcba3a ("media: iris: Add handling for corrupt and drop frames")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 5c39260df833..069d7f9deb9e 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -478,6 +478,16 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 		return;
 	}
 
+	if (inst->domain == DECODER && buf->type == BUF_OUTPUT &&
+	    (hfi_flags & HFI_BUFFERFLAG_DROP_FRAME) &&
+	    !(hfi_flags & HFI_BUFFERFLAG_EOS) && inst->state == IRIS_INST_STREAMING &&
+	    !inst->flush_responses_pending && !iris_drc_pending(inst) &&
+	    !iris_drain_pending(inst)) {
+		if (iris_queue_buffer(inst, buf))
+			goto error;
+		return;
+	}
+
 	buf->data_offset = offset;
 	buf->data_size = filled_len;
 

-- 
2.47.3

