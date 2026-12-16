Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462924;
	b=xIlFsPWsWU6ZqWKeV9SzuSCnZja7CIy6jG/PaEkfEsLWPDbr/0Ex47yj3ZxFrQZH6tng
	 FamiY9ofvsInyBiNTgS8XbjnZScWhrM2GK2+gRO2+npd8S07oZWzT3FTSAh2XRXiljD1r
	 qf0uU2Kt9MZafOSTth9B3wXutL2OLuWwb69N8Fm3xbEPxAfbPNEuSIrkZluD5i4WT9t6I
	 QLlIXqZAH7z+jbVDwoVl3CkSu1U9ZgqfG0Omwsx6mEn40paH+mkOW1GfVX2t4N1xvXSrw
	 0bMX/fdpJF1pmUTFZ5BXirc4p3XurYhdMVh2Uk3k+pgVkjeZn6Ab2Ajipla0vw9ksJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462924;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=;
	b=viw4Yp9TC0aPFNW6IDuFaHqGpMdMhYPcCu81rYTtBfcdSln6o0i3U9rCcu7bcjDa1Zkq
	 PkUtPZZU4GtOl+Tr+JxCjV0h6QH2y95qwJnI9UoRhtBM+uUEXrqBTPAOOdqxjgQp2oRG+
	 TFyflAACKCM8qRDVzo4fmlt/cBRg50kvWsc9nlwLjW5cT72q7AIh/X1f8MOXQkmFOQvNy
	 PdghDJlcYlSDfVNCfdgj6LYyq3FvdeP66WX6I0uWnNqo4tpUkXYTnVytirMMTup0VkQ0X
	 skY9xdcgRO6yrY4q6oD/1pbacLyZ+SyS1HetM0KR5Q9hhNel5GyyYBRpyL5tsNISb5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jw5Z93HL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KMeC7MXD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1636D60A263E
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1636D60A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jw5Z93HL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KMeC7MXD
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6XEE1242259
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=; b=Jw5Z93HLdCvafVEz
	LSFABcxwBBvcyBZ5kTs1qKliO+enQKXm3KdPwH83S8cH3JgH9zgGOiKi9rYmx9QN
	vSyesa+LInsQQXk5Op5nrUouDrlYzl/S1WmBVbWnsiW8ZmVr6nq6PZDSy4djbODG
	5rAHpmHOhyU5TxayF1rMT4UxBTNEV6pLjdEfe4V/VdnGFe0rps/zcnkYLJ/lDiaZ
	5o3HoyLf9smrLPo7D2uENfMWWyCyr5NPwIlU2LoAzMBPYyH8i6Ji1zKr9HKzAQAX
	NwrU7g2wSAgrjiXUFVj/FPTqNLZgdDoN1na2mUoGhxE3qVxDTHwDrevwnk/CZXWw
	0C4rkA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscstxyu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:23 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so29816685a.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462922; x=1798067722; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=;
        b=KMeC7MXDgcFT/3p2Iif2vupo9yEYckmgSOMGu827aE+sfnQnrh4TqAv6xc832H3DnK
         +iO1miVCy0RsjFJV1cmdcvSEM/RJTyZTwDrLk7T9Py7dgjY0gAyEK/X/0sBE/JkFslIf
         DS2oZiZvZZDwM+96BCL+6OnFwq20p+QiU2/H+3o3zMj3NdsCfH+aBRLYJyX7XQEFHIVJ
         b6Woxls7auIn+2ZfCAOw0b6XN7WR9YcpGPkTGKJbQfyxqT74U5odar9tsAVANKPsV7rs
         XW/pFFe/DEQRsexEjqIzr/OZEZ3iWKMjSSE8FO+B35wcUnkQ8iX4WbaN/Xo3HWlmafZy
         dlVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462922; x=1798067722;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=;
        b=b1ZdkqiXE6yke1b0CTV03o/gZq3LWBPjtnIhasY/bm7K3uHVlqvZ2b9rJooH9bKwu5
         Rg7FWehUm0zZQFhuklL976+DH1/eRt2QS1Rfz6yz7slBhfc/up0/Ev0Q6hlXmupXGyOE
         bcwHDrAoiYyWd09F9v1ahMIUaR20Vuy9uBTU+hapqFJrmxcBoEkwAWHofJcyWG3QF/3V
         6VFHw1Mew6HPxbVYANgOWwy0n2kExzKPDixqPfVBDci+C8I91sPB5AMvKC738yBd9uNp
         /ta/H5F4sAw4pOmwudbItTEjVagdIc7JkJahpQLA4CokrWlgVLUFKXjklRGLuWNzY+iH
         NAkQ==
X-Forwarded-Encrypted: i=1; AL+hErHZTuyY1byZ4Q3+A6cdPfNaCHYIbMUEfOp3lfq9DZSD514Xau1UBQkq1hws1CUjfw+33cB42Tk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQMmlPAubR4/JOyk+4Ydf7RXlk4SVJVyNiMONOMdjlATm1YIV3
	GklHgw3I2a2YCH4YQlMsOCKDN7MiAvURIQISwjH5PClk1J6+OSVj+fShVKuZ0VgI1AZoELdp8qI
	aA7SdU2wb3e1TLF26EIgt59YHa3HiGAUB1DF/x2vv1azC9YGOswvFfESD6P11HH8Ko98=
X-Gm-Gg: AZFdTZfyaPDqvoSW2VXXZmoyfy+KA8aMtkDdBUIqRxchWVLyT0j13DQFHIWd3cccLZW
	eJwvSOD7PVV9grl7La9P74D3kvTH3rQjrAUUpy8HtOsVUdIUP4bWQ64OHfZDECo47tipRuRbilq
	KVVQpU++oCueewdPApP334G/1lNH6f5M+FsFKNptoV2qgXC2THS3MWR4WCOgeGw/RdXuH1eGsqs
	yV2AktjXl01Dz39liXwZhp92HrzJHN/nXv/+s0m6h/6ayUvW0LzC6YH4CofCMzeorLO8j6v7uvH
	Z3dzxCtUM8xcjEdXhGP7CHqhrfPov6+HspYhjQcPLq3OQZORDE6UtlnmKmSVNB9kSIGSiPewNb4
	1NphBAsxcRi0avaYBbf14qMZt+F8lkWrzQDcxqbIpMZiQG0aZnE47T/8PusMQBKiwI1YRgmEQmd
	zU5koO/sHdSOmJvo74kY3sf8H5j9w+IdaHuPXtrmDqMFgKtIWREAGZN350o8Fkovfum3FxXreC
X-Received: by 2002:a05:620a:28c7:b0:942:a42a:78a2 with SMTP id af79cd13be357-94edbc9b2eemr73449585a.31.1797462922240;
        Wed, 16 Dec 2026 15:15:22 -0800 (PST)
X-Received: by 2002:a05:620a:28c7:b0:942:a42a:78a2 with SMTP id af79cd13be357-94edbc9b2eemr73445085a.31.1797462921736;
        Wed, 16 Dec 2026 15:15:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:20 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:40 +0200
Subject: [PATCH 09/27] media: iris: flush the Gen1 decoder before stopping
 the session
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
Message-Id: <20261217-iris-gen1-fixes-v1-9-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2059;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xjffv805ioF8EA1s2ONFDwuymmBeDM2xux0HkoiWMl8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtmMi8ucCY3IkjMilyYZRjowmLOnMon2uo3T
 CG5FGSTH+KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbZgAKCRCLPIo+Aiko
 1ZhYCACcLo1Rnme8ZuNsl29vHqnvmaFcyBrWRRvJWcbLCCu9Vfzhh+gRZkmFyl0Zg7XWtq7ujV7
 ncnPu2kku1bD7FeKv0TjPo4fW6Dl+q2q2qlFU36hpyieu9lEH4cXQj5+P3gyEs0wCNGTzWgs2cv
 Fir8eN0DP+hiiYK5iN1I8ih7uBuZiYlt8JVbDeCvRJVJ/8EnKgaQjQgTm0h3mXxqxqKozyoRtti
 uCq5GOpA7FRDfupyfA4+wDN3nbucC3q9D/Gr7jm94zLHLwHVLwMwD3UbtpumLIWveyeuegTARYH
 rIgdpmLM06HTz5rwDK1oMCo/i1IuZ/mK1038mw+xRoEAr29D
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b231b8b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=hoHOKMPHEl4vSkfldKcA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: QHfgYxV6dNDaMQEWp9IQjN9rWWCzIN7a
X-Proofpoint-ORIG-GUID: QHfgYxV6dNDaMQEWp9IQjN9rWWCzIN7a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX6h06uTo4spE5
 iI5HKW0djU6OgWcdef8qAKuOpm5EeSmI+gP222IJj5RMRgUKA8Wem40FSNYH8M0/MdJzdn7ta0L
 S8vT9gwRZmMfjxlcuMEmTW+R3zASZ2luBX2zNI4P3f5IcGLXK5pl9hLanmhtWrVeABuyfcBSvzj
 ZxN1yoh16z20tN5XLo052OIw/8HJiplF5z+r5ZFJ24sxbD+r8bIcHo1UPNVMjlvWsWBUZee5euo
 xIq9f0lmywTLcOPQMrL0HkIS//qimQjEnANEP5ic/3kTxFocOpQRXgzwDbfCKg3J/GC+7pRokf0
 g4Tg1h3R+fbL0/0ITpXF4nbGEuzuONYxLu+C8bWSHh0MAxQiWYEjk9E7JaXpu3lLcqs90RmRg2O
 joPiTjsR/pQ2mD95MB1WCuOquFt9EwPJeNVB3Qf+w31pWg+JyzA15pbeEE9qWYL1KxevKQF4wi0
 uwfXmYAF67hALpJ24mA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXymQ2O3JtzrfB
 zqmIsekaVIqzIkhzqdQ1eTbhv1LVU+hwEnj5DP8m1HJSYD15eHrHZfVz3eIaPZOzZ1OKr6vZfoJ
 esSumbDS51jPLQe9YIMXVt3k0qLmuQ8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

Decoding vp90-2-05-resize.ivf with FFmpeg on RB3 Gen2 crashes the
firmware (Err_Fatal in video_decoder.c) when the client stops
streaming. FFmpeg stops the capture queue first: the driver flushes the
output buffers and the instance drops out of STREAMING. When the output
queue is stopped next, the driver goes straight to SESSION_STOP and
RELEASE_RESOURCES, while the firmware is still holding input buffers.
It returns them in response to STOP and then dies.

Flush everything before stopping the session, as the venus driver does
whenever the output queue is stopped.

Fixes: 11712ce70f8e ("media: iris: implement vb2 streaming ops")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 20b1497e5bba..3b006c7d51c4 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -211,6 +211,19 @@ static int iris_hfi_gen1_session_stop(struct iris_inst *inst, u32 plane)
 				ret = iris_wait_for_session_response(inst, true);
 			}
 		} else if (inst->sub_state & IRIS_INST_SUB_LOAD_RESOURCES) {
+			reinit_completion(&inst->flush_completion);
+
+			flush_pkt.shdr.hdr.size = sizeof(struct hfi_session_flush_pkt);
+			flush_pkt.shdr.hdr.pkt_type = HFI_CMD_SESSION_FLUSH;
+			flush_pkt.shdr.session_id = inst->session_id;
+			flush_pkt.flush_type = HFI_FLUSH_ALL;
+
+			ret = iris_hfi_queue_cmd_write(inst, &flush_pkt, flush_pkt.shdr.hdr.size);
+			if (!ret) {
+				inst->flush_responses_pending++;
+				iris_wait_for_session_response(inst, true);
+			}
+
 			reinit_completion(&inst->completion);
 			iris_hfi_gen1_packet_session_cmd(inst, &pkt, HFI_CMD_SESSION_STOP);
 			ret = iris_hfi_queue_cmd_write(inst, &pkt, pkt.shdr.hdr.size);

-- 
2.47.3

