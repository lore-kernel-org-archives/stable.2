Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594962;
	b=Y6d6p5fyRWo28FW9tI4/gb0wIVcQqPcZXXMqYjXjCprCbj+ziXq2ZXNsUOvUVeqQELQK
	 OoCx7pk8FSwYdeJGuv7W7VwPECKxmne0wFyHMDCXTd1yMUcvbF4EOQepW4JW1g9zCeci+
	 lDIpQyCrB9QJ+FpGnXY+dJyL2TbbIXNcrUm062nyXnL6HXsm9UWBJyxQhe5zvMGFHYCuG
	 +bJuJnxnrBvOiX53L5qmRo/uNWUmopQ7H2a5vEW4QZjBiZE1IaxNdNpjiNx19yNhJKHg3
	 z9GhHg9KHK4nfv/iZzFz/iyQkycXYfOLlxKKE2SaSl4/5jtqbMXtfQxZXf3zdej1pvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594962;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Fb1Td0ODBu5GZAtLU03rN4/u+obZcWzuKq4A3Ji7oHg=;
	b=iXhPRfE9AOJsJcruzUomBMc8hFrOCs/C937Y+hsMH9t9vw14tipPt0i93EB5rfs5PESc
	 n/V3S8ujNWebN1Rvy5B/nIB+v1Bv6m2jBRlKqEzoTG8KyMEGi/w1/pTf32dMpghDK/C19
	 ELwN7ZGST5a4fpMJ7maezWkQJVmniTwId9Pi/DMsrBvAQc4eGbV3XZZiP/C/hiy9DFsFV
	 fSfJgrt9vxtRlZq47jsghNZ2aEiNT87BpP2gwwTiGP9FhSAK55DOgmwQ7bZiXFjaPEYnh
	 MKVcukx/yNxv5je1E57Q3QNG4AF8N3UcPc0CjkLrfSHV/SloBD8DWB1CelZCKhon6AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PPGVVsyH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QRQchBbb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07F2606A33E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B07F2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PPGVVsyH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QRQchBbb
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfviI1523923
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Fb1Td0ODBu5GZAtLU03rN4/u+obZcWzuKq4A3Ji7oHg=; b=PPGVVsyHZ7XNIM94
	lDNqjEbVR5OwjHrJavXLo+g9pKTA3imaqS1XWD5adBCwEMLLv0HBMUd9KSKeEOo8
	niEpRPKBjKh6wr47DFTEkj9TSd2mPd3f5GM4GOBLhcg2dMdaIfJ9848C0RvA9fOL
	VdL+bSQpwF9sxKA5uNNFKngC/iRUSfnGBSU1liAKln5c3/pIX13De9a/h6nT1Z7J
	tQZCXosFm1jjVSTOFBkZJ+4LtSnPI/5qCD9YMyu6icBMAVJMGz7mZ5QRgROQd8Pt
	09qmvSIbrHZ9rYHVXQpnUsfQ3kS8OmAqYU2E1xxzxw8gUglaJT6wNhj6a2zXKe7Y
	11MxKg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hug9f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:01 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9308eafb465so510966985a.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594960; x=1798199760; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fb1Td0ODBu5GZAtLU03rN4/u+obZcWzuKq4A3Ji7oHg=;
        b=QRQchBbbCsaQUCtA4AXdEqrDTwbyGz7csiw+VDgSWBTtnrWkmv/oX/WlNwzBj9HmOt
         oAqeUVKFvUDL/bBH4Mhw7yJvxGEKciEKZjTtQXq6HvZjlwidciIgB5sgA+LMRdwXJ4or
         r1bv9oBjrKubK8fC/h41pZ5zlWXFXs4RDDTY71TeV/LgNqEkg4ydiYmqE9gUylGW+UEl
         uAc9Pg+40UYWq3iHl7BjpzLeRfZe8/ZFyRiD3u3t4qjksOsKTk5CQmoqBEfTKWJA6sby
         GOZCHB3JKcHxscnA/ohlI7Ft0emvUjCpPwJSV7bmP8c/lM3+DhYhTfcgmB/kWIDpyN29
         mLyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594960; x=1798199760;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fb1Td0ODBu5GZAtLU03rN4/u+obZcWzuKq4A3Ji7oHg=;
        b=TTch7steeypVXOhzfgL7iDDsFDN4oCxa38f2EtSeRjTEysm8a2BLkUPMH5rAgkNj33
         Elrn/vQmj05r4SWqyM5mNUPX2duRRNlWUKT2TjpGTZUBLXRsm5Y9iXlokG4TFG1EfHho
         GlaISU7KOXI2nm7xfSA0WnlSJnD0RJRywnGNcHktC0vb0DYKjJktKqW0KC7UfgdxX68B
         oBHR2y7TgYdr+EgDDyRvJT3Qp1FVwE4ICb+o2QE21h5FwSDk0S5OJIC+vATCEhFsAUT7
         5jp+6GXhgYPFSF3DJs8QoDf/7SQZCSTwCtOWTLwsRN+y58Cu/kE7DmbR0cJtwdyEap5W
         u8Vg==
X-Forwarded-Encrypted: i=1; AL+hErHfQpkK4RWEfljNnhwq5/Dd7WpO76aCsMIWq7RkQgC3VFW7yIPAIV6sVzHdUsHzSoKzSBUgkfs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvetO6OcaajNfZGLtilB4djRF6sIietNJ+F/raJ0VFD/DHXnGx
	VsNX3pXytboDNq6Bx0N7BIz7M3dsC8HHdMoVJVzuXXEQTbp62gNwtYL0bu07hoef6fCEUy/JBIW
	qTKDaIRbFEFvFmRWMV6iVtmFQwU7kNSep77VObeIBYnCqhOB3HfZEtfBY/dQ=
X-Gm-Gg: AZFdTZfpBhFEvWcwYxdbftORl0oAvWZzPZDiqWjK4N9h40BeCKaGf4o1jxRjKOAnYTa
	iUqklodkP0dIj32GgBhwpdg0/iM1O5tA7npZGIVjHFaDMUyZJf+XGVzy8EhEPWveJJjT/l6CPrk
	QAy1gMCi+Fc9+UWkP+Yohna4ZXSE6x67Wi9McrJjD4wtPxGdpnMw0vChG1jAV74mtX4ayS9UeX7
	clN2V+VLk03Pc7vbHd93raSfXNMjgjcIWeW86j5EyVwIywA3H6uXHN2TziYdDeDVamUnCLJWh67
	E7lPNe1mT28KycoPitbD+RrWTja33J9Ilfh0gCuuQim3QOQt8JX4/P9j69DSKvnH8ppc3tqw9c3
	MoF5N3AeIWcDyVaFC0NUd6Bw/1cgLk6f5Sb9x6EusKEnkAbVw+rOnVLrcqAM6dV1t1H6WT5XfqV
	X8dNQhRrC6Psv+Oi38MnAAeVezt/m8oRgoXxXMwSzZbvdkqiWuD0culKXGL+4H8Ec5s576PoRI
X-Received: by 2002:a05:620a:444d:b0:949:ba09:c68 with SMTP id af79cd13be357-94f13e1cb67mr927391485a.76.1797594960078;
        Fri, 18 Dec 2026 03:56:00 -0800 (PST)
X-Received: by 2002:a05:620a:444d:b0:949:ba09:c68 with SMTP id af79cd13be357-94f13e1cb67mr927386285a.76.1797594959379;
        Fri, 18 Dec 2026 03:55:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:55:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:30 +0200
Subject: [PATCH v2 07/26] media: iris: recover from a watchdog interrupt on
 Gen1 firmware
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
Message-Id: <20261218-iris-gen1-fixes-v2-7-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1945;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=KzcR0wOTWj9M8nn2B0irIjJHtb6PYCYwGJ0NOj/OjYw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR80V0DlNQI91TAp29uAaVJ+i/IDK6WM6GmAu
 6yK93PEqGOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfNAAKCRCLPIo+Aiko
 1b1eB/sH3wWMTicHZqYQ/ydo6fqMKDM10Q0t9Q+8I+N54Vzfpjc9O0w2y47mMzZY4Rl4Y27rI6B
 bxJyfNrSU/3jpseGb0I3O1Wh5yMOHqZA1X8kz4P+HOqjuQoM6DQ+Io/pyuJOw8+GVXuCGXBuhhR
 muXFL3ODSFRCoZZ7JL7YpNjISH6hEMdt11VltI5Y+siCgFL38r4vxH1vgbYe7GmzLh2WA5KIdmR
 zBtFWxEkp9pKeKhkfYQtMcR/tCRZMxuMKVvYZiuPeOyOVQTlcrmjUO0zbBuVGf5nwfX1hWabWq+
 fXHIfLppDkNE0XCAG6IvwyxH8jUpkCTpqEPjA34fi5vCgyxB
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251f51 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=c9JU-02N-qKmD3hRA_4A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: XOvaNT2FuIlL0NJFLN2uV5_JNeY9Py2o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXx9ZN25UKID9B
 sMfs7Dbm6lgNrDWgcUFsy109KRzfMJHVGt1L5fE1pTQcsXMXMylVYtqxMSVC6HhX1SBf/7PbUuF
 6B4vjOFBGPPYzEuLe3NG1yd28qhSRB+cfEE5KFoZYK6D9KPL5iHZ8P9LEHQQYJgqOIMtfj0BlpK
 K5hqKYlDq/Sx2xd2f8um0l0nuJ44TKpYQ2vr3OdxYgK/1+aBKADM1wcqB8tXm7ojOz/s6Qvq+Xv
 l0caTAPl1hM7MoP4Tda7KWMq4iZnFH1VSfbJCMGAkmnK61Zk0wftAIthMFMMwQWlQNWt6fQshJJ
 nsw9/A+14Yl27a1Ff++BNa6XJduP7xgJT2nV2+lrDjhhzy3h3VnVZN/mxc7+tQ7D5uIy6qNlHAH
 fY0vDYeXBUjhHJR3RcS1LihoSrDX5pOImvZ4anMxqxWDgaKucTWRmhhn98oTxfHKcagLAYssKlo
 Eg8D6IlP4wQ9a56UrrQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX46jWLduH0VK1
 RzyAsjyxa0B1aroppfltEhjuvKOKe6C7j4jCicsls6BOV6kici7aJz+/pp3GtEC/Cw9QXVfPHTt
 Rv+4JYawN1dDHbgaUWszVR/hsmIW3QI=
X-Proofpoint-GUID: XOvaNT2FuIlL0NJFLN2uV5_JNeY9Py2o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

After a firmware crash on QRB2210 RB1 that raised the watchdog interrupt
instead of a system error message, every later session failed to open.
The interrupt thread leaves the interrupt disabled after a watchdog,
expecting the firmware to be restarted, but only the Gen2 response
handler checks for the watchdog and starts the system error handling.
On Gen1 the core stays in the INIT state with its interrupt off, so the
firmware is never restarted and every command times out.

Check for the watchdog in the Gen1 response handler as well and handle
it like a system error event.

Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 73fb9884098e..b6235bf2f14e 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -11,6 +11,7 @@
 #include "iris_instance.h"
 #include "iris_vdec.h"
 #include "iris_vpu_buffer.h"
+#include "iris_vpu_common.h"
 
 static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 					      struct hfi_msg_event_notify_pkt *pkt)
@@ -771,6 +772,11 @@ static void iris_hfi_gen1_flush_debug_queue(struct iris_core *core, u8 *packet)
 
 void iris_hfi_gen1_response_handler(struct iris_core *core)
 {
+	if (iris_vpu_watchdog(core, core->intr_status)) {
+		iris_core_set_error(core);
+		return;
+	}
+
 	memset(core->response_packet, 0, sizeof(struct hfi_pkt_hdr));
 	while (!iris_hfi_queue_msg_read(core, core->response_packet)) {
 		iris_hfi_gen1_handle_response(core, core->response_packet);

-- 
2.47.3

