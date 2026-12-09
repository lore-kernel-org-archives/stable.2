Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809740;
	b=K2rSgFLSLivutUHTM4jDROx7h80OFZYt72ooWbdwpWrzCM8tRlEwMSEigEs4XS1a5qRl
	 7voE8L+mgZEg42v8yFhWTHsntyHJmnUPQjTRTG7a872tcZzCce/RbSrUwfZjV3MDGw2ap
	 KIl5DEKwIjWKiywgeOleM4OKxOEEUcCgZ3v7PAYKiH9jmqzjPkG1rI5emoEo8K1m+YYCH
	 CVNmMFdauPtAUHgoHZxkagTRr+p8mq/Bz0D+xg8DixxYkme7tf5p7JwyinmFpvvaIU695
	 4wwFPIP0qPLhaammO8nz3f8sVyaNT8hztGNJxX4qW/N9PhjovVQDRGVH/6Qx49+l+Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809740;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
	b=k4TYhnKH/DdKccwP0/AOsDTyC7XblF8IXGqwimPTenVB1hV11Te8uAF5rRxVmm2P/hx1
	 xS2ST+Mf0JHeGnvSubrFW0V9neQnYQU5myx3ke0A11BnYfTEiREGXqBepPjEEHhpCmnNI
	 ORZwzHaERHEX6Z9wTVNsCYeE0iUpy3lh+cTyNHyzMWh4D9XEV03MRSWMmTESRteRbupvc
	 41wxU9tuiUVMsce/PVugvs4PqEJLyXUlY2yelyvobo3qzUQjxWc0rId/iXLF15uHBIraC
	 vcVqFG2+zEv2nCyjPApWF7YvUdHXDNZYoSyUnIG7IT8PO4HD5gC32D2hFbfJFQg1gbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MK0p2zZq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QFpw0xfB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD72B606A686
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 09:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD72B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MK0p2zZq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QFpw0xfB
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aJpW3273609
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 09:48:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=; b=MK0p2zZqMh5kYnwM
	yEyAAdJQXrMNFOxNlPoWLvomivjMVXoO5dwoumG/TwzH97/EJyez9Im3T8I1Cw2z
	Nj1/YlE3VtjIomFz2VuKilJK8wDdTN5Euq/mWp79LcuqHZohVrn7E17YVZvoGu6/
	lpJ4dFswZgfdShIU0LnBohNbKeOtWDABErF63Jj3JGQDpsOLsQ+9nhq2QZEyVb9v
	l+sx7c4SPVvuzsAIQUPwf2G42xzAUqUMhAOyAuU28mHbPImfwW7gFT3wDLlETxfJ
	dulweTPeQIl2L/IHkM7bpl6oMNeSi4kYzsqiSCfldg6HA56cvdj+p3FxorGKXXJJ
	xFXF0Q==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a9vgg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 09:48:58 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a1067598eeso389550241.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 01:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796809738; x=1797414538; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=QFpw0xfBxHuS/XFJDbxtkVsHT3oaFnST+AA0Ygr8KFgvzwxy6sTAXMa9oix3vyPcil
         /+Nj7A33ikEasoO7DVpgG+b60bVFJeWT7b4jYo4MfI3c32hBdcfCj+XtUdeEIVQTQZmo
         3ceyXy6ZfumWpmN13bRpDfHgunmpzbJCQ3r7KWyfYaMyCuDYJH5MnHaw/76x3Aj4L5m6
         kgb7r8moq4nOHWKjnpYNAx0PUcHI7aGexhVRsBI9U51BLWqdwBVyxP/RX8gpL3B3C0+b
         NnLc201jyc5EilxoaZNHMzim093PZlmBXhGrNNCcvQCnTq00fm0NTp4Kl9yNKWy2CFh5
         K1wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809738; x=1797414538;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=MINHk5FXTY41i4d2SP6sLeYl2fBASY0vO6GgVGj/2UawB6KVKz/c+RYAjh6auzrXvN
         ukYtZ8hxV29r5fOSaTxasjgvqOABbI+CaeVQocsLl4pqHM+xabPhGk+6AIOKMW9Z1Tfm
         Uqu+1RPwJs6rJHD5g+J6e8pqs4AY/inlRyGHLb4hEhPDF1ykEGCptV+Jy7jBanDodtyr
         xIj8N4vuXRXFSa0bSvhH+0VSHi1Ldng97PFyjF3bNryYCQ+Pe6JZ8yK+V/sEm2nW9hSY
         htHs/GEUg0wf50xxwuR4J2ZiU283ZJ6zNakafw1ePpOjt4CTKnL8/jMrCQW6wuK+xdi9
         oofw==
X-Forwarded-Encrypted: i=1; AL+hErEupqop3G6bIukkhFbjM2qlwzdNk/ja3llkWF5+u56iJpUbPPbqXD9hC7fmbAnxeGa7fPYsYDI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMS6xKUGlTIHyv3pGbDA6I6dD6tkWYiPoqNFNPpjIvnXz/QvrX
	GNFYCBR8sRm6Zas8pv6hCNzIUHICjRmBkCXMcoLHJOy6ydWX2DIaNy/m4Yavfos+fmMgO3GbISe
	l4Z/m+G2CcSnCNEDmY4deYbS3cCmGcyOkORenE3vxZPskwH228FEG8TsAY2A=
X-Gm-Gg: AZFdTZfpLPCyEvoiXGMnZiQuzDv+I3GE56V+dHMSH46pJH6l646ePRE91OurxRUVACB
	glX0cxZbNhMQH0AEYBY1Ygd6uCFj//xSfv7Fw/iGQfRgd/Oyjzrg/HjOm+mezbhRrdxBqsBPVWR
	RyypTSSEeAF2ZTJ+36LFGipENpBItNBOGeLGC3uog4H2CrvQJsm69IN47rRgGFvvX95HEN/Qje2
	b/rlEJjHhgyVQAIhP6XF6rIwFDxfnjdYUR7PRUIGqoe0d9BN5wkhH1t5Kj6NcaVLYDEQHiIYkj6
	4o/sCSZ9IRgm+ZEf2itCRvDgoya9u2Stw4xR+kp7+qy+AwrPif6a7q+nphL1tZzSq3UvgJ5CxfV
	aVLc0i9NZaM/XPx8lguDla2vA6y8PDB9e9DRHEccePIQEzFmUCeV2lqqQj0vpD3EiccVTeLnK4j
	PtYFzse4lLoWb2FnDMJ5jZq+d+zcH8lJqhwV0f+pw7uz4Tm1RjR5nVg6qo0/HpjKw=
X-Received: by 2002:a05:6102:a245:b0:7cc:cb56:bf83 with SMTP id ada2fe7eead31-7db48ea9c00mr609067137.12.1796809738162;
        Wed, 09 Dec 2026 01:48:58 -0800 (PST)
X-Received: by 2002:a05:6102:a245:b0:7cc:cb56:bf83 with SMTP id ada2fe7eead31-7db48ea9c00mr609059137.12.1796809737755;
        Wed, 09 Dec 2026 01:48:57 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm4888695f8f.56.2026.12.09.01.48.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:48:56 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 10:48:43 +0100
Subject: [PATCH v17 1/2] crypto: qce - keep the device resumed until the
 request completes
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
Message-Id: <20261209-qce-fix-self-tests-v17-1-7845dd46b078@oss.qualcomm.com>
References: <20261209-qce-fix-self-tests-v17-0-7845dd46b078@oss.qualcomm.com>
In-Reply-To: <20261209-qce-fix-self-tests-v17-0-7845dd46b078@oss.qualcomm.com>
To: Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Eneas U de Queiroz <cotequeiroz@gmail.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Eric Biggers <ebiggers@kernel.org>,
        Demi Marie Obenour <demiobenour@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Russell King <linux@armlinux.org.uk>, Abel Vesa <abelvesa@kernel.org>,
        Udit Tiwari <udit.tiwari@oss.qualcomm.com>
Cc: linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org, Pankaj Patil <pankaj.patil@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2329;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=30DV3TatmaJGzEBckzy+MzOTswpOTB/KBoBu5D3va4g=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGSQFqrv6/Gnf/h8X44wbIQVYABFRqQYYiY9+b
 3VmMm2jGKOJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxkkBQAKCRAFnS7L/zaE
 w8TWD/49A8bdCirAaTVnmmSPD3IqXtLueWwz/daOn3qVDvVZDP6k6HZg6IIUtMjgUwy4/oZluPb
 YM4EPizT6o3VDMb2OyRU5XM7mSlpz4XZwdRfWmV038yP+i+GdvFvSkU4sDIIfZAz41/4Wr0H3gs
 /BjU1IaQ31ZFnR98I9iLotnbgzBo5zp6j3ytVi67osgPeFTkz5sktvZ/JsBRLBqPLQx1t5sw6uP
 Qpy46fTALmFFtb+8lRXBZHfxnQNlSeD0AjlPSjaUJ1r8PrmCiTKPcXFeLJgSDGof3j6eSNSSfVS
 4qnRPQpIai0yd19gTGX9hr5rcVU1wdOCG1PJEjf4jVadtcgt8VIkmm6mguVCdYTdexsIN+CBulG
 29VMfEDCVTjKBhmtpD0qYjNRtjMT0J9S/EK8uuED6C1neOv/XxzSeQowOIgzCmEGP9xGOmKEySh
 CRDsvxyl3RB8+Deh9JKdg0QahG7OCsEEOxgnV2HQm06j9LjxdjR1IdJc8PEjOqfgt+ngL/sw2wN
 /nnTng3Xn/jOJGSwHtp//AGDvaYmBVHz//nYGs3P6VkaxIuGlFPgeskIPCgv0QddKxJ2Lwdo6mW
 60FPrrs7ba84o+iG6HfwC+cIfeOkuloQ/08RiU+dhfkAIpfwtv461fDOThqWQBrJAiHZ3u2UYJ/
 GdKf/wrGLrjtAVw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b19240a cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=TP9iFuVVejLwt_J5TtEA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: vn47KwPr_xSECRaEB-n0qyaNDKCcw2SG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfXzv3Yqmyst5//
 8Ct0rEM0ihmLTnxSBb1I+IQpATugJYjwAxP09IMUGadUiXnetDeRVKEiFJLJzetL4BSg5eqO/vo
 btc+XCfb3WsEjzXQVig5F4muiCOgZQNerGKY0kNewVT5mao4AtOu6CgUM7ff1yPPMpNSJa5gy1m
 AS+dbFDR9NwugDF2GmcynYzzlcu89q/P683e09jan8KfsnLKzE/EqdCLdhsnOwKwniBRhxHQTNf
 SYggczJqn26wIHLrWriL8LbbvnnLrDVqCAaR21Fv2i1clhHe9oMfGejNMdHnvsb4BwiiI2IQS5p
 +mJsvoYZkU/ayDfCu+0TIZriq9pOm9jXvs0E/CgEQFQ6E6mHykLSpaBbBPiteBbImMsFXhCPw3G
 gnOM+NTH1bzZIaPbpHfqz/A1PMF+QZ4h5Exyy6Q4sCQrVjRRy8A9zVwd5Bybnc7Y6lDieMNKAOk
 IXfOqCcA88rid2qbbHw==
X-Proofpoint-GUID: vn47KwPr_xSECRaEB-n0qyaNDKCcw2SG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX1FtCLJ2q+JOX
 adFJV7d82SqZ6KodvQtS+KVz+JSzBA7dmBds69Yy6vIFr2vVeIfciXpcTIjAXXYekE+aSePU1JR
 3I6DezNyb1ThgKpTSGM6NiOXI99oU9M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090035

qce_handle_queue() only holds a runtime PM reference until it returns but
the request completes later from the DMA callback. Autosuspend can then
turn off the clocks and drop the interconnect vote while the transfer is
still in flight.

Take the reference before dispatching the request and release it in
qce_async_request_done() or on dispatch failure.

Cc: stable@vger.kernel.org
Fixes: 6f5569203bb6 ("crypto: qce - Add runtime PM and interconnect bandwidth scaling support")
Tested-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Tested-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index ddb4df3d227f801e566422491b488c5fcb777717..204e330f530946988b831201c2165b8420f73ee1 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -92,12 +92,7 @@ static int qce_handle_queue(struct qce_device *qce,
 			    struct crypto_async_request *req)
 {
 	struct crypto_async_request *async_req, *backlog;
-	int ret, err;
-
-	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(qce->dev, pm);
-	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
-	if (ret)
-		return ret;
+	int ret = 0, err;
 
 	scoped_guard(mutex, &qce->lock) {
 		if (req)
@@ -121,8 +116,21 @@ static int qce_handle_queue(struct qce_device *qce,
 			crypto_request_complete(backlog, -EINPROGRESS);
 	}
 
+	/*
+	 * The request completes asynchronously in qce_async_request_done().
+	 * Keep the device resumed until then, or autosuspend could gate the
+	 * engine clocks while the DMA is still in flight.
+	 */
+	err = pm_runtime_resume_and_get(qce->dev);
+	if (err) {
+		qce->result = err;
+		schedule_work(&qce->done_work);
+		return ret;
+	}
+
 	err = qce_handle_request(async_req);
 	if (err) {
+		pm_runtime_put_autosuspend(qce->dev);
 		qce->result = err;
 		schedule_work(&qce->done_work);
 	}
@@ -155,6 +163,7 @@ static int qce_async_request_enqueue(struct qce_device *qce,
 
 static void qce_async_request_done(struct qce_device *qce, int ret)
 {
+	pm_runtime_put_autosuspend(qce->dev);
 	qce->result = ret;
 	schedule_work(&qce->done_work);
 }

-- 
2.47.3

