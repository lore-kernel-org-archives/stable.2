Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462951;
	b=FKyuQrVwJddoF8qmbS5d9lk20O9KEeSanXfqHIIod1CxpmMAjLXyFARRgaDyhDDz7fXB
	 mPmivfeC+TloRxAkfjC9d/MVmD3dz/wujDaaQNHhMrCGLw7xgAj+nnlVmGTQAMNncxtti
	 zKdQzlD6j2q4Bm6+r2NDZc3ayVxfywkiy3xBzO5E0bKtZYHDxNMD86+hPXcmYZ/4kIGFv
	 NFGxu5we1ckPLcBg4elPuQYscDGumB978kEkcQpCpE42bsLB+nk4OHvhlR6panCuPlg54
	 6RleBbObs3oryLfqugy5DK6ZkBu8xbqbyhU2mXey54E54xurWuwWwr5/AiFHA6zm+pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462951;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2q/y2qIHnYxQdTLTClLCL4xXy1juNqdmINwFO1xKgw4=;
	b=y1l/vX7x3Yp4QNCnbgG89OnZhsiteYMZdHvz2LjJWXZnEJj5HaiTYEEBtKM5i8HhR+WX
	 zjYAvU43ddjrC+UvDB3ToacHjxciRZuTFYS/Ix+ZDqdty2q0vM4ijKKfnHaDhOxUkjlty
	 Q+pi/A2+CNP3gThYUfFKFtMJscA94JfVNuTs1VMTJVZrobT1MGRRdBWmI7v+L7oonB+H8
	 V9bQDUiUqevFyazA0MnAhSUvE2Uz3G22E4VZ59dOCKPXGRqyu6oxUGqyQMUcgXzQm4c+J
	 1NeG0kmVEM/01e2wAdo/H5mkvIKh5oAbDv57cV7qewBEfdegC5DRlL48kJtjD3B7b4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=esfwj9EQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QIgaJXvd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 497E860A2637
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 497E860A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=esfwj9EQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QIgaJXvd
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6a61854774
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2q/y2qIHnYxQdTLTClLCL4xXy1juNqdmINwFO1xKgw4=; b=esfwj9EQPEKC/gaS
	hJBQXFW5cm8IMkagNeWOodUhTLHFIQf5wZUih8KRSLEgG7+g+VlAk44pJrupBqv0
	ekvAgpHjKPov91GlZfNf0cksxInmXepHg2o4T6CM3o/q9lzLwpPmp/Vs3MqJA6BL
	h2JEOb598SmlEAAxDep/YToBsdY0xeOK4Goh4cCJnVWsjPsvbJhxiJ8xFxGsto0f
	QimSuIuZIg4dmRiOq5sgPz6fqTQIAT5z7ND6ncltlrm8JmUVeIisjSi933naA6ty
	8Uw8gaxvNRe4UzClMn0Z+Xm59ju+JAA3NMoEQZmHc1oiZ/wPiJCzTpizPegUakxh
	wBKxWg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhe6d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:50 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f1f2fafeaso26902285a.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462950; x=1798067750; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2q/y2qIHnYxQdTLTClLCL4xXy1juNqdmINwFO1xKgw4=;
        b=QIgaJXvdjMM5EEDCHtNlTpOI3NxKWWD+1A7ckJFC7SwCM18nsFx5/pahdK6W5ulNyl
         BoGjhnhDM5j/KW8Qn9+cUIB+l53j0P86Myiu327kX2Iv47KKtn6eCadTpgU0wEaNI0bx
         EcTMyPYx47MyxVd14uE3IgtZ2+khC9YIacA5I+U6d8reESlnuqE2C6EVfMTMCh9xtKha
         OszRY41K88TpvM6wFSN9TeKEg7tyv8INomAEjgMFVyJPf8/qtaMUHDY+mMIGNMPPpybT
         dIEA+ifWw3qtaxO89VrNttF5KDVQHI6Q+li0jfxabaDTTXZ4gUoOVatjCQgSugdW5gSL
         bTZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462950; x=1798067750;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2q/y2qIHnYxQdTLTClLCL4xXy1juNqdmINwFO1xKgw4=;
        b=hWaWgeEmZ8dbRvwv9L6t1Jzx7dqk4Yi63lR5z/jidMSf+lZ5trpa5pWrpgl8qtBRmI
         vsblfQlKRG1Nh8i+BJQDRmmMGndQL6k9Jf61gn6Q9i3ROG+qjaePgKtTawYg3EZMG4Uv
         dCvoeRAWZbtPIZ8zf2cfevE7/6O0xbEOLNfY4tWkWnGZlO0jnva98KSU1qdUX8ymHUfW
         csvZj7lEp3xUlJUkM0MR98JFvkXzClprl4aVwpbcuFmf0Wm2mBfJIlaOEykfDjmiZ/2G
         uG4SXcsoqsy1fY1krjeb0NPJNAMsN8rFFm0WYSDIdF3cHJmy3KrsMMgS9WTMIGRzSZcH
         F9Gw==
X-Forwarded-Encrypted: i=1; AL+hErE1yLeVIFIOWqxfPvXC/VwpB2fNsXXeaOAiwsrf7JFhtTkoI22tTgbCBCzA7cAmJ5rEK4gzzTk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy5q6J6BYCOVB8cRw50c1id+eYNLTrxFiopmidyqxbw8PCEcsg
	Ofukkb+0+KWocD+FMw6K+ghkgMxuAh5b4hsEVYrWQNS7WvJcrvv2t+jqYbDTBES/juJYjA3ucL9
	+oee6IB/Jne7cUruTGsQTIXcWBRY5Eyd8cpMJLXnYqb9fA7CfIs7R5n6RkCk=
X-Gm-Gg: AZFdTZdSvtwj3F0vi1j/OzurZ1QkVrNXkATVaesn+EU+Y47DvL4z49/Zb29TK+LRoSJ
	C8rWWoRHQcCyyc++g98A3rXSbR1hSaEc9t4mLUiAKbaqyEy62se0/8Gzor36F6RjRL4Yh6gfTGF
	BPG3sexutosj0zvyCcNme1zV7FVKneLViXlQ0xMbrIcSycc0yoQLEQl88YKAKNwQBRISEHtMFc3
	ZP+qi+S/yQIixhj1pG6NXC6fUzcnXLZd43DMRIZ0W0DnK3MB2L4u1maZC8n9ENLogNLLivRZuta
	T/G9ZsXlhaSEEqfI3+wXcR1IkjADbgv83eWzFefgVwf8qOwXqzNHuvGmjt/0AlQAlf/g53uj1wZ
	wd/kDc2Tfwj7AJAP2nLh0wqUDmqRoE7CvkBbS7bkiI6KxIWm2XNHBXEi6uXLigV2j6S0Nh8Yn1Q
	Hgwoxhysx8lH4yin+XrtinhEoTjlo+xwi+xSarx88Xmof2KEDlTAtS5AjfttE+/S71tphVvRMS
X-Received: by 2002:a05:620a:5413:20b0:949:710e:2cdb with SMTP id af79cd13be357-94d4991e679mr596638185a.69.1797462949639;
        Wed, 16 Dec 2026 15:15:49 -0800 (PST)
X-Received: by 2002:a05:620a:5413:20b0:949:710e:2cdb with SMTP id af79cd13be357-94d4991e679mr596632885a.69.1797462949003;
        Wed, 16 Dec 2026 15:15:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:52 +0200
Subject: [PATCH 21/27] media: iris: return dropped Gen1 capture buffers to
 the firmware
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
Message-Id: <20261217-iris-gen1-fixes-v1-21-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1833;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=psJr2D0a87nuNMwnMTTNkoRsPoCA7tIgJSjd9NhfgiQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtxN+bcn2CgBN82tzxE35euKH66OazdDoPJR
 tS6sMy/BTGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbcQAKCRCLPIo+Aiko
 1cJSB/49piGrJgawusMefJ5KKxV6JsLaoFe6uEXjG+l06wzOR2wbM+lPY897EMshdG7wVbJLPw6
 K/XNnHx2KK6RlFrTnFg/WxKcenOcZ/KZIvqWMaPlUjzUY0fUhtX71aJzkz+dvyna4f7pCmlgbrW
 sVU4honYJHMHXK1D2EJa3JbjZpySpsL1vS/lFkizFrqqTge78z/TUC7ZS8HtGEa8rydxBl5Sz6H
 QclVgv/UX6PFpUmHyBi37/6IW/VCQQ2eoF//UaTuU7k7kXOVZZQtOFesLq7/SweAsgriyaXTu8+
 gZSpSsp4xjWWD97uM34r/0U44O0064FsqrmBZLCRcWh7Y/b8
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: WvU4tf-Os-_xRhHD_i2W-G0T2EyCORUR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX17HXIMQHTQ0K
 SrK8NEyZaXc4hcVuFMbI6afdq6MffrWJXNnah9D7nnYPGlNPW6ehPf4Mco2RS4L2MbfWqtSwAmB
 iknZ3MlgVlOzwMpcTwWgmXow3onCrw8=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b231ba6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=5hx6T0r98MmSCcsAJV8A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX0Z8JPgGFRVO7
 kRAknN4eKfTC0c7arLmf6DDBdkCwR8SzS0ofiebBkVCsfqYahkdwN/PyrJqjLMhTIYsddS+/MIC
 rm78XlrE/QyPli8FmlONzr0npfpq/H3p6fjX1Ezu1kmCndXOtV8skaOMpdY4v0Tf8rLmcZjMUvp
 yVptQx9zb+MCUYVZzZu8h3H6FhW0Pqrr8szksBtFodlplEWw/PG+FJIrRWnmMnzX0wIcnwtXnsH
 vrw4U/tNNVwgKUIMj8UCGLyC8grcyXu8JH5nOd3pnfVJb9j5aTADMXSZO0bUYs6lsGDvuTr6hzb
 5CQ7VBGjhZwWEOnRDtr3T/iO41AogNo7RAwtmRNlfT0G0DcQfU/AWOiw6a9p0em5yyCLJM55sc7
 ZtxZ0b0aAEPJMCkIM8guPLvbRbJh6zOq0KLWd2SbY6JT9XgzHD71CPJ9rOy9UdfMbf4zxtzpeY1
 7wOXr0rJvdrFsqHhCLg==
X-Proofpoint-ORIG-GUID: WvU4tf-Os-_xRhHD_i2W-G0T2EyCORUR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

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
index f3a1efeb29d4..c8b6e198a386 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -490,6 +490,16 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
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

