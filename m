Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462913;
	b=M+45LUm0mTXGE0ejf6muxeFimHwHPGBm7DEozrnVtPBKo6BG4P9HIY/eteNfDmON4PqC
	 /LudwCiGV0ZWKciGSFcPPLCbRm+cdRboEbOrG6W1giaFTprVXdwHbBb1AOfETcI/+7YZ5
	 VbpVOfo10bf6EOEwgq1FH/w4R6hpBGm9NwbchXxtshqQm0ssJSvpAVLLWxK7WnC5WXDUE
	 BEs9OqX9b33JPI7bA//HN2uTO9U/QcnB5r1slm1bXfgzklsF0l2qfn9MryzkFVdQnLmrF
	 PI9e7/pILlvtivtEBWZ2I18uwSNi8YjHATgD1xfnPwpGODhJ6pqQZC99TkzvIzb4bxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xoFy3t6RId5FTffEa7iavenntk3Ye9xtBsGaWb56dvM=;
	b=wrVGnTHkzNCke0DqIS1rRpWIBkxpHfWGgWixmJaR2qSLKEOKhmFGDaOnnM0ogxOhalTC
	 k4ytJziQ/Pmc4WxmV4qHO/kADgBwrmxud/Z97vPualtKyv5ukl0sm0RTHHmMLFxqPwIpH
	 uzaVZK06D95kshX+CX2fFM8vmeFOcxJH//7594uDQz3NeK0Ax8j9NNOg8J9zX+SAu/6CQ
	 djl2YbkWDmCHXferGH3Os/rUwDLiEVrUx8SGMR1hIyXVzWuFGRpyJCgdgkuF4gmvwz6qt
	 xx7e7G+ZMJ6idlsZA3pFeIPsXMJRvDiVHR9PRRs5EnziL/Msl1NngY76SeV+1hLujNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzGcDcGM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jy+r6WFo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAAB7606A32D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAAB7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzGcDcGM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jy+r6WFo
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6gix325225
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xoFy3t6RId5FTffEa7iavenntk3Ye9xtBsGaWb56dvM=; b=RzGcDcGMACtCY9Uv
	MTx0Fuot2R7IqxkqavucgVy3U9D91p2PK8q+MVaFVk+84fDAA8IUfzLM0ETZY11N
	klqXRl/uihAKwKxKDWWTOULKKpu12zx3pBaPH8k4iGadAJxsRbJUqzTORwNleK7W
	42UsqUlNEHHWpt7bMrk+3j7w49pL60gTkeSZfL9jYv2pEuJqfmUEu3JoP6FxKYAD
	ku3p53GU4lU9mBLPNCSkKkQ6qcfxw4B09A4xr/5WR73D/f9ge7dmJoI28J//PdFe
	YUPbRY7PKiERKgi8Mda4q+AppfasaqVXgHcTczm3toRySYRwbnmkl5BYbN2WOLgh
	fyj6rw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9abmvk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:12 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-944138ed63fso28528885a.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462911; x=1798067711; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xoFy3t6RId5FTffEa7iavenntk3Ye9xtBsGaWb56dvM=;
        b=jy+r6WFojx7MD68PRyFQNt5whWym4N3soQzjit5PfPvNx8dM2VIb/7JD7U5Wo/gati
         RzqFv+b/m6uejnOj247YnykysL8BaLNExBIcQoRkEbI4Nnjl7f/akEV4XhSQLEn1xBJj
         mGijQKqwGOzkYWwGQwXZKrUt6/iMT8DVQd1dNpSX1hcqdXaSt6R4oR/FpI016lzU9emY
         dofT1JzvknfrzS15Qv7h0u2ZUrHLHZhcHFezW75JtjMu5v+GY2FSkwUU73oo1X9Nbsj3
         rwKN65gefQg6hxQUx088Gk8fJcviI+EUit9QzP5wtOGNBn7Vr09b3uIWjKON6VgGP4Fk
         I3rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462911; x=1798067711;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xoFy3t6RId5FTffEa7iavenntk3Ye9xtBsGaWb56dvM=;
        b=wmCFVejitGY51PkVqiEaR5Vn9TDG65+S0ThpfgEm4w+rS1AWkS+JD2UNDaCG18F/rI
         WUj+lDtOHGGo6yNUEsLcCv6z9nih6SpAiQ6w1845+TUGi9bFQqpEr8Veb8r4TvUlHB4n
         WR5lngRmLihpV/JmS6QWTJYUA5lPdZSgjNuNVjZuoJtphwyEekZeSvpcT45xOXVYWI8H
         PCP/SelPmYbQxPI6htW+2ak4ja88HAGFPoih4F8wv8Ecah1jURF0zufArbSUFDGw2cY4
         UD98yFj1W4y071eCMsKDNAaZxDncJgpbXNbQbzxNtunSeDf1ysVK0pb8gdb3pmoMu41q
         toKg==
X-Forwarded-Encrypted: i=1; AL+hErHg1hH2zQOLRDs1jTFlGa/rnexa4HAB5nbi+vHopPBo/m3/LRoPmHYFv+opFS1V40zeCTcJoRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtACIt8lJpxU+Ob1EXU/NlAlXxxFTgtYGA8le/Ukjrs6IrKEWz
	qLX8IFNpMQupT710taByMYgKHo2RXsHeWsQe5CJj4Ye3JF1ME5yGjUtx5ZK9jdvIXIMECwebE+O
	l5HLg0DX/KgvlbNp8UDZrfo9IS2XoJS1xd4DKHYMkCSav8upGrL431LWERac=
X-Gm-Gg: AZFdTZcxZtxWW+DEycx7Nuwe5ZhDx5NihSwCjKDrD9gPsHXn2f7bB6TaxZXzff/hOtK
	ZLeexj++bsyuHUY7PopobQWL6wJyACRpdxq/CQh6lOy069RR+iNpoq2d3QILQAC3Ahxi2FrXLLT
	8rI7rqw+tfpBVPPq1+R8hXkAARc54wztjtqmyn91a0mNvlmoLVRUupIBBxePIVDZXJWIXp7F6GS
	5AbOsa8yu4rZ++xzZ/BIIb4o24npFG9dY9sFGlK9E5b2X0IN37Z5UsaRQ+Mc11jAGG8ySA9l9xC
	KUBSX5Q73vrZBx6UZyZ5kNKs9bfQ8OzR5BriWgEtVR9PbAhHMlQUFfXgsCy/oOF2vM6YWEzxOm+
	P/y05SV01I1vQ/yy/iL9uUaG9ZQdddUIyxdX6d/NTcaC9BRq3By8plYy0vLOWsWrVoyfP/FA45M
	L9T+KQUyYosTVvlZN3xaEWNQDsXVTDtLBSVlmkIz50LaNh8wMrkxv0MssRt8KwdkDN+Iol1S3c
X-Received: by 2002:a05:620a:29ca:b0:949:7759:7fb2 with SMTP id af79cd13be357-94d8071459dmr715437285a.47.1797462911236;
        Wed, 16 Dec 2026 15:15:11 -0800 (PST)
X-Received: by 2002:a05:620a:29ca:b0:949:7759:7fb2 with SMTP id af79cd13be357-94d8071459dmr715430485a.47.1797462910691;
        Wed, 16 Dec 2026 15:15:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:09 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:34 +0200
Subject: [PATCH 03/27] media: iris: keep returned Gen2 DPBs until the next
 keyframe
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
Message-Id: <20261217-iris-gen1-fixes-v1-3-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5495;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=JEhfTJJ+bFb/S7VK6PDcpFiz+Q4ilzlU61KC/1DVlJ0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtgZriuKkQy6NvpYq6inOqkyCMJ3CfSlm80x
 Q97jH1v86aJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbYAAKCRCLPIo+Aiko
 1ehwCACLWHruF9zp1DP02RtxcgudtQ4GDHgTHRW+xVPfpnySDz8cBAEgzo3ksn2NLYE7RC5mUb/
 +DL1tF8UUgyErPPDsNcC2JIof6/Y3XVEPrX3wBNq0hPvF0QPSjgCyUQ8flFoiFhVliP6UtTGNev
 U9pVpOrx1M1jGbUEbuHFYUz71U1hGiJfZWVgP0cGuF7+i8608a02sybW+D+JSd7Ke7vFW0MzrBr
 9hNMOdOkx6umuh/8gi/9UhL9kVLFRqhlugcgAWx0DCgw+bH30U8bvoSE0Pf+i3zx8BjNH/Rtb+O
 +SEWZ0fQRJ6Bedpjj4/vATZ8Ss+IEp14xxBerhSDK+QlD7ck
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b231b80 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Ii3lDhZ7sHkUyLQVqDMA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 5nbCId7oqQbSmKqE9GhTQOXad5zmX1cQ
X-Proofpoint-GUID: 5nbCId7oqQbSmKqE9GhTQOXad5zmX1cQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX9MC+U+lDa9ia
 atuu7Rn2payhSeqFmPQeWb5sf05G0L0g6dimy5ur6a44WJe1W2ne4B12vVkg/SqeGJc86Grad4z
 CxNM+vXT/jNRHtk2+7XZvPkAPqJew18=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX1o7f2DS8kF8g
 gmlRPdmxN0kd+32C5qugfabAQb0LCajAIckqWo8lr9ZJeYkxj+vZ5XpgbKjJicqDLn2/59CU/UI
 TI2UJ7CB66QNo5dJjcg3Yeo2WFLHv0ObjSAIEnRaiS5sUKpHRUkSzsPQ9jWJoiufbPb4pLAhKay
 eACXwgKbaBrt1g/Qohh7gh38A+J8ElFMJaknfhFd6zMyVlv/Hs+OVXdyexDoYayU7j7jLU2XKhj
 oXeB+cVtxmyBTlLRDjwP9HvNQCzZdf6P9peT0/QhzPq3b7kRxCYztUCHwyXsrVncYNf7uFgLLhJ
 vggvi3z++OrkJwp4IzpZktQRgqLQlgpcC90yxFD5Hy3TVnP6rEMxWe2Eai94LcjP6KmQFhU5kFM
 BQAof5r0GFe0UyrX65VORr1hgUzWJFWoZF0d0ihixDfUPkJE80puyjXOjHq7eet7fIwxYFbsuHt
 z/+uumuvNnP5BvQKdQA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

When the raw port of a Gen2 decoder is stopped for a resolution change,
the firmware returns all DPBs and the driver frees and unmaps them right
away. The firmware has not finished with them though: a VP9 frame after
a resize may predict from the references at the old resolution, so the
firmware reads the old DPBs after the new ones are queued. On Agatti
this hits an SMMU fault, the firmware watchdog fires, and the following
sessions fail with it. Every vp90-2-14-resize vector triggers it.

DPBs the driver asked to release come back with RELEASE_DONE set and can
go at once. The firmware gives no such signal for the others: it rejects
a release request for a buffer it has already returned. Park them on a
per-instance list instead, and free them once the firmware has decoded a
frame that resets all references (an IDR, CRA or BLA picture, which is
also how it reports a VP9 keyframe), once the bitstream port has been
stopped, or when the session is closed.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen2.h      |  3 +++
 .../media/platform/qcom/iris/iris_hfi_gen2_command.c  | 19 ++++++++++++++++++-
 .../media/platform/qcom/iris/iris_hfi_gen2_response.c |  9 +++++++++
 3 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
index 21ab58e0aa84..681d085b6e16 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
@@ -23,6 +23,7 @@ struct iris_core;
  * @hfi_frame_info: structure of frame info
  * @src_subcr_params: subscription params to fw on input port
  * @dst_subcr_params: subscription params to fw on output port
+ * @retired_dpbs: DPBs returned by the firmware that it may still read as references
  */
 struct iris_inst_hfi_gen2 {
 	struct iris_inst		inst;
@@ -32,9 +33,11 @@ struct iris_inst_hfi_gen2 {
 	struct iris_hfi_frame_info	hfi_frame_info;
 	struct hfi_subscription_params	src_subcr_params;
 	struct hfi_subscription_params	dst_subcr_params;
+	struct list_head		retired_dpbs;
 };
 
 void iris_hfi_gen2_sys_ops_init(struct iris_core *core);
+void iris_hfi_gen2_free_retired_dpbs(struct iris_inst *inst);
 void iris_hfi_gen2_response_handler(struct iris_core *core);
 
 #endif
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index 73c705e562e1..f9827eedef6a 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -846,6 +846,15 @@ static int iris_hfi_gen2_session_open(struct iris_inst *inst)
 	return ret;
 }
 
+void iris_hfi_gen2_free_retired_dpbs(struct iris_inst *inst)
+{
+	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
+	struct iris_buffer *buf, *next;
+
+	list_for_each_entry_safe(buf, next, &inst_hfi_gen2->retired_dpbs, list)
+		iris_destroy_internal_buffer(inst, buf);
+}
+
 static int iris_hfi_gen2_session_close(struct iris_inst *inst)
 {
 	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
@@ -871,6 +880,8 @@ static int iris_hfi_gen2_session_close(struct iris_inst *inst)
 	kfree(inst_hfi_gen2->packet);
 	inst_hfi_gen2->packet = NULL;
 
+	iris_hfi_gen2_free_retired_dpbs(inst);
+
 	return ret;
 }
 
@@ -1155,7 +1166,12 @@ static int iris_hfi_gen2_session_stop(struct iris_inst *inst, u32 plane)
 	if (ret)
 		return ret;
 
-	return iris_wait_for_session_response(inst, false);
+	ret = iris_wait_for_session_response(inst, false);
+
+	if (!ret && V4L2_TYPE_IS_OUTPUT(plane))
+		iris_hfi_gen2_free_retired_dpbs(inst);
+
+	return ret;
 }
 
 static int iris_hfi_gen2_session_pause(struct iris_inst *inst, u32 plane)
@@ -1385,6 +1401,7 @@ static struct iris_inst *iris_hfi_gen2_get_instance(void)
 		return NULL;
 
 	out->inst.hfi_session_ops = &iris_hfi_gen2_session_ops;
+	INIT_LIST_HEAD(&out->retired_dpbs);
 	out->inst.defer_capture_setup = true;
 
 	return &out->inst;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index e836628f4fec..f45b75575a3e 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -390,6 +390,10 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 
 	buf->flags = iris_hfi_gen2_get_driver_buffer_flags(inst, hfi_buffer->flags);
 
+	if (to_iris_inst_hfi_gen2(inst)->hfi_frame_info.picture_type &
+	    (HFI_GEN2_PICTURE_IDR | HFI_GEN2_PICTURE_CRA | HFI_GEN2_PICTURE_BLA))
+		iris_hfi_gen2_free_retired_dpbs(inst);
+
 	if (!buf->data_size && inst->state == IRIS_INST_STREAMING &&
 	    !(hfi_buffer->flags & HFI_BUF_FW_FLAG_LAST)) {
 		buf->flags |= V4L2_BUF_FLAG_ERROR;
@@ -447,6 +451,11 @@ static int iris_hfi_gen2_handle_release_internal_buffer(struct iris_inst *inst,
 
 	buf->attr &= ~BUF_ATTR_QUEUED;
 
+	if (buf_type == BUF_DPB && !(buffer->flags & HFI_BUF_FW_FLAG_RELEASE_DONE)) {
+		list_move_tail(&buf->list, &to_iris_inst_hfi_gen2(inst)->retired_dpbs);
+		return 0;
+	}
+
 	iris_destroy_internal_buffer(inst, buf);
 
 	return 0;

-- 
2.47.3

