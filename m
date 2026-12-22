Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922500;
	b=nYPRXb6CbHjbi1rXv8d29pnKcCllP9r7tgwpGFejqJ0dzugg7p/oDKpbjB3HuH1YcOR1
	 SOjwMpW6yjeRUDJmZ0zSd7BO/FgdTuAOvppAQ9psIbtHoI6KyTdNocicbEQTgxLXznf+O
	 mUvEleGddIir8bLS34knq1u/SuZqw4UD12jFvoMKsQF4vov/mtGLha+28z/iiBDXHcrrg
	 YcCff5nHZkUSic/EDewshpvk+N3muZ9yMDOpaTpFSSDNjhTB2OreHrBEJOsqNwf4fqC19
	 wWr/Eswd1taIBPaQzaEj4fOzqCqEoVlii33SLPg1XstPzHYxSh6gCaCOLq6NmWSh6LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922500;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j/v+VZ/iE6xAg4FHNCwrsjgTbGmtJsUJlofoHCi6+dI=;
	b=20I7qY4YoPgEeOcU9R9PWwNJOuxXVaVPqS+QKYvE7T/6RRVX1qAC2uz4Pgm4Un5KR4wi
	 wprrdn2lj+pW3xkHME64TV6IWTZk8IG69xqIDIhjiWU/hNrMZHlsJf2IDtwGpqPE/8khu
	 5YLPxOrnBmIxEAC39S8f8Uf9VHDJrG1XnUYcAOspyLTHbHWaDFNCAuzduDVF9CBioHeJ5
	 oEHgnpInI5ZmtRaljIT5hP/gnno71hNxlzovbNdav7KQHl+ZRujfUWXQbXwg/Os0QPdAR
	 hywIBNqfn1RV8SvMvFYLYkofbhF+lF47+0h0QPmSskXeByGdjPGt/MaLxifO0qXDyYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WaRMinJg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ECKQDYA7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C688606A68A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C688606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WaRMinJg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ECKQDYA7
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VJK71682263
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:54:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j/v+VZ/iE6xAg4FHNCwrsjgTbGmtJsUJlofoHCi6+dI=; b=WaRMinJg56QIlxoj
	1cXiG7lYMHZ/3jRrrQDrtKZei6Sf1kdjO2x31i+N3CaXJfZith1ADFQ20iJ2j0nu
	TUOJ18yVknV4ZvBhFL40xjvlyzakzByeWR4Jt5GDvawclXoIdulvG2tzNzK5Mfo/
	inUuyXqB62NZG6y8UhKsEscjFvRJvDyJQ39SNp8deo8HudDIsaBHLmlxyHgdXFNq
	hcLh8/MiBslBDrl2SeHm6M5w+bIZHJSRwjHiFnbG1l+goSy9SJG2yRw+vrYIwK0v
	ID7fv5jZtSziouS0U56nClfys9BVg3GH4ut7q1GaG3XeZlOgVoL8MV1i7DhDpcgg
	ncj1Xg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wykrrg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:54:58 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f77b3446ebso2053465ad.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 22:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922497; x=1798527297; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j/v+VZ/iE6xAg4FHNCwrsjgTbGmtJsUJlofoHCi6+dI=;
        b=ECKQDYA71Ce60bkdKdZ7rBHp9Vgv5D+ZIdAcSXNQNjc8DJ1tRalzqSu7b5f9z464t/
         tDvfY4vqowFPazbY2F8FfH+94rA39dx3kOPPWZDc/XkS3hInw27rOp2lEdMP5KumpGD4
         LDR/Z6T5u6PV3vNCHJqBEbvTOxPC4Z7aR4rk6vR0195qVpCVIxYo8c5mNreOUjxRTIfl
         oUwhwBQxhovmAeLJrtnDdBp0K601CkR1rZO0isEbtLlrnDcyxFU4t2YSUuny8fjRM/52
         W47jaIm9Dxg6DQncaVwv31JG2Yzoaad75XEtZkijaKqpUhjdMzgYF67nEAkFp8PN5iXy
         KB3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922497; x=1798527297;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j/v+VZ/iE6xAg4FHNCwrsjgTbGmtJsUJlofoHCi6+dI=;
        b=1cBA7cWzUNusu4EsU3t1nm7NbKFKqaI6WRIlKdUL606XptUhhAaCBLwSt91/C0JuMz
         lHpLxHF2Gpi16I7Wq5CMatjTPw4UisFVudSzkGulhXJJBcpXgR7Hp2x297wxWAj+bdlX
         70ikNE7zfOTCeUcqloInSn6JIywFSqTSbSg+D0tfInvy4SzIFus3AfI1uGRMYP4PGHgb
         oY7hIHM1SCXtFkwJpnbkkJvhmi9kaS6E9Jn7JC1fC5NiUnzWT8lS1cxVRQIzFvfbmEGQ
         n+w25HliujQHuZbVHguK2RMw8Uo9hi/uozuoH6zmSVMkDWJA52eJFNQIwClwASk+Z01s
         qGyw==
X-Forwarded-Encrypted: i=1; AL+hErFHPEk92Xz362nhHGlhOPdhc15sEiTnq21wmMbKMps5ys+NYoZvsHBYV+i+gXm+MLskLlO+AUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfLzMOWjuAM8vOgbAeNaFWyzmYW2a4gQ3KxbW8k5DFxuDAJvX0
	5XG84mxWUKj04v88eLHb/2TU1i/Bh0H+mPcbs+g9pWYUjcAuJzERAtomGNg1wpe/ri9qtdigk/6
	3bQLnM+SYd/pT1rdE7l7T7nJLSGr3YdYWviiE395Qd9QSFFVjNEtracVYRGM=
X-Gm-Gg: AZFdTZccPG6EtMtd1+ztP77a7SHfOdQ3rFN2Lk6T1mRdmLGW2Il37dYalJ6j9N9/aMf
	kV6DpX8C3Guha2iqKj5DpyvbcgU+0gY+wHgvF3mytfU/jaOqWCsdOJUM9RFHATsv8KY9HUy1vvH
	WLvYVwtfGgsb5c3rlFR2s9AWaEBNedoQPeF9Ko/7TcRRlkSWx60s5ku2ZwUhFGL1gVcC0A8Txv0
	sCo5VGtJ3RRnJ2s2okwJHLxq4NRwe06r0WcXQFnSfieTLSKhsbxXavoEkOh8wBC8Zl3gBG6xu5u
	JHjch+RpY+rixWabrmKLE4ALqf3WEGrdJ5E/AlfCIcmxp0ZEA2OIRpEjTnYmHzDwu1wyMUaLArX
	3m12RyXDBcJKttd99L42uO2rlyT3zlFXU9sHNEgqk9XZzlzY1F4nxcYJQobx86XNBnw15Et+veC
	bBkoD28bhwloWuR44=
X-Received: by 2002:a17:903:948:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f772320604mr9315295ad.28.1797922497507;
        Mon, 21 Dec 2026 22:54:57 -0800 (PST)
X-Received: by 2002:a17:903:948:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f772320604mr9315105ad.28.1797922497068;
        Mon, 21 Dec 2026 22:54:57 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm62320845ad.73.2026.12.21.22.54.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:54:56 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:24:22 +0530
Subject: [PATCH v2 4/5] media: iris: Return the real error when the m2m
 setup in iris_open fails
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
Message-Id: <20261222-iris-core-open-error-fixes-v2-4-b07d9f17564c@oss.qualcomm.com>
References: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
In-Reply-To: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org,
        Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797922469; l=1609;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=pcRrX8IcSidne+UKibZbrA+TMhZGjh5hVpMoZ/YVSsI=;
 b=n6oqyiJuUcXztJoynljxIZHZhF5irLZHCfWd3WTj73qPaLUgfdLA6QcHOXfc+XIURd31uDXQB
 reisD25SrkxDdZ2BFMNy4rel5+mvjqNQFtkF0xU4Q9Oaplm+MM0AVWm
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfXyOBj/i4KFYmb
 FFTnWpfbSmM/cyjRY5gqC8JnOqnyKIpaD6hcRj5wjo7wKmO8Rm0YW1gJOTnUF22PKv/2cz3y4Zm
 ovX0xxjpDgKEnoU01FELW9VlSAJGFIA=
X-Proofpoint-GUID: hPqtQDeMsaMWHeGtItE0eoQTAy2IY97C
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b2a1ec2 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=FYjA5w2XPjueDDeaJRkA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX9jixE3haJx2X
 ZJok6oxGc0E/k2tZHGSwYJHh6t9ciZxVbalhcMXcmIGEsMrPRHU9U6hCMBu7Sxt819kN15J0X2y
 oVn60yYJLcOso+bVa+3mIOnZLL/9KFCqYx7sUtXv2zElkGXLhS0NRleScMgeYZSCd58V3GqzDoC
 0pWQfrC0rLr/j5od8Te3p0oo3ywbhiEV7c04xGDiPjJ3Ozb5VNfyatTcU9rxU1n1XCH0JpZUVd6
 8WKvnOjFcFK06aixCrpwT16DboWGPhRFThvBD9gKgFG8htOHcmGGaDNHc0G7O3zSpIHICugETo0
 85ik2j9JvueAtx/TRWEpdUbP13EdsZn98u2NfzKXkmLeCNSjnKSTeTAf7+r9vK5cYLeGYFyL2e+
 Ir0J/Cd6sjaU/EiuQind8BncimcHHMdOiGVnE6zoAN4cx5O6ICWAkqK1l6fzL1xRBzvWSrCdirh
 kfhAVjuHSH/MgSMRifw==
X-Proofpoint-ORIG-GUID: hPqtQDeMsaMWHeGtItE0eoQTAy2IY97C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

Creating the m2m device and context returns an ERR_PTR() carrying the
reason for the failure, but open replaces it with -EINVAL. User space
therefore cannot tell an out-of-memory condition from an invalid
request, and may treat a transient failure as a programming error.

Neither function returns NULL, so use IS_ERR() instead of
IS_ERR_OR_NULL() and return the error from the pointer.

Cc: stable@vger.kernel.org
Fixes: fa186c97e3d2 ("media: iris: implement iris v4l2 file ops")
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
---
 drivers/media/platform/qcom/iris/iris_vidc.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index c4a311bb522fa..cf44ed80bf9a1 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -204,14 +204,14 @@ int iris_open(struct file *filp)
 	iris_v4l2_fh_init(inst, filp);
 
 	inst->m2m_dev = v4l2_m2m_init(&iris_m2m_ops);
-	if (IS_ERR_OR_NULL(inst->m2m_dev)) {
-		ret = -EINVAL;
+	if (IS_ERR(inst->m2m_dev)) {
+		ret = PTR_ERR(inst->m2m_dev);
 		goto fail_v4l2_fh_deinit;
 	}
 
 	inst->m2m_ctx = v4l2_m2m_ctx_init(inst->m2m_dev, inst, iris_m2m_queue_init);
-	if (IS_ERR_OR_NULL(inst->m2m_ctx)) {
-		ret = -EINVAL;
+	if (IS_ERR(inst->m2m_ctx)) {
+		ret = PTR_ERR(inst->m2m_ctx);
 		goto fail_m2m_release;
 	}
 

-- 
2.34.1

