Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462950;
	b=O5GvNAaWnO/7COIpWOK9jhyx4NYnDou2DBggpkX+GC03h/tsTkdVXMDok+GgFwI1i6K0
	 S1yspwsLVH4Z/KHwzMt/hSBO9oWORAd0COYb5QZ0K9iVN2bXPfeNZvKwC1vunIxmXzkMQ
	 TXKryNtNIHzjJeisp534ctnW8AUlfr03daOvnBGhhSycCkk0B1gqNgVYVIuNHSzAAH6Vj
	 XFM2KXTeLqFCwyNJROPLMyjIxdivGN6ZxE1IUHOnfdOjZ2qUTQTfxQsrQJ14EfdtFMvV/
	 2nLraSoxHz40Alc0RzXa+k/ocNHswrCcRi/f4l6KdKJL67SmkdVDdCp4YFbY2CptSOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462950;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=emvk5+RDzPySOSHYS8RsOeuGIMkYIQUoD1CoAAFdZ8Y=;
	b=q7cY3gO4CdABrdgbJripks/IcL+/DBPBuJ4OEWjHqo3VjGZCycRFFpBcemGD2FKHoVrY
	 zfXyxFBtK9qyT+6AgZ2Ce31N8m+RP8q0ciPSuoQav4xU0taZC3jpXW/Qwo/mUjrx7jdXt
	 aBMHwA3s6MCCKQ2dGeDUteaidKm3CQLsL1t1mOmaqHvPLlQjgdC8PpFzzPxbtutZDTuCw
	 auu7KGS/5vwt46fouVBq/xYV58x5X0MwyFfmaYDYx8bbt4m8rxJkJtGTKKjKGTxxufSC4
	 2edG/jPUJxg//ViCMm0l3VPSLfdD2IgOuDJ/8xhZjKR6sBQs5XoVnKLI/FBZtuyEAFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7opNFPf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MRQvSTa3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D5C2606A6A6
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D5C2606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7opNFPf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MRQvSTa3
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6fDo2540263
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	emvk5+RDzPySOSHYS8RsOeuGIMkYIQUoD1CoAAFdZ8Y=; b=p7opNFPfEHDY7OYh
	k9y5yDG8ogx2IX4ELEHaKXpU3CCJLA2fAB4Kkdd7o0RQardTzVD67WLA6CxDGeGA
	gGoYkEy1RX4j/b7IBhjSoXXiiWIVnOtuZOpqZZ2rs7vFY/OPU7FlsUJ8FuU5eYKb
	4l5Z4B/CpTeQ2iSrs+I/ZXuH4mv4SANhfKTYKvUmKwGQJLIMfdedMYzxCnw6Vi6I
	RIgz81BnLJSkZQFnklXDqbrCqG0/dvDtaSqnIE8GCYLr/tgqR2Yct1vy8wFRr3iD
	IyyBGxiPj1e+q9bAPBRWrmofJ5q5AiKSRfAXT4ZrUYe/S+O+wniXx81wGaXMb+4e
	+Ltxig==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h25fp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:48 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-947a607ec40so19448185a.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462948; x=1798067748; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=emvk5+RDzPySOSHYS8RsOeuGIMkYIQUoD1CoAAFdZ8Y=;
        b=MRQvSTa3uH0/v5FoHWAbIKYpc0sIDnymjsMQ9pxELlGM/8aKzXdadwZIHg1+PmRfTD
         Jct7aGB+63QrM7er/GWdJbDUO8hQQUHaD9532lkxAo51KKA/n8iFTp2kZwlw+GvyXXZ2
         uBaCJqSjqkGtR+w2LiEioSPciOR263Y6kSIIUkGtRpNZQPm27n5guRncRK4YNlcJRVqZ
         D7fvQI6dw96BDLzisWJH/C7fBj7WkVzWzit1PxPqCPv/dMEvG9z2B0YOdexlj1ZMOLcY
         VYw1jeh27Cyek7+vF+iZwCjKU1XNsz+XUeOSFQJq5BqoTqobgNd420UulwydxJWsbW+x
         ctrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462948; x=1798067748;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=emvk5+RDzPySOSHYS8RsOeuGIMkYIQUoD1CoAAFdZ8Y=;
        b=uGTppJGyjShSXzZk+yUqMab+3u4U9J2ZvtQ28H+8rcA5qEaQ4W+VfUqU03SjmXz3XM
         Paz/cMTz9SK3M+rVDmuL9wpkXVA5Oitrk/eCHCOWJPeugyrAm5wVWS9SWyDNC56V//5C
         RptksKWZFa3mfVjVdORSuKDfGHQ3c97pN3dKF3Xmmi6N11Ind00zqE837psHNaj369UM
         cj7bTIN8Ggwav96qtw72T6/4sfykoptq8mV9HBcDTNZItPG5qrnQ87QJ+yvKWgShIvIo
         XOBvRAFkLd/WfnVVCMSv+tpLWlR3IznrZzxDR8El1D+aN01g+cE8FVMZbv5L8TmaXEfu
         aRog==
X-Forwarded-Encrypted: i=1; AL+hErGRjj6jWu5BoDY8DmdPOQ0RtkKUW6jF5tVo4d7TfZFMnecu1aRb83iHdiXY1+VyEjBWRh23WBc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt0ufxEyDDL9zsk+eo6qU9UkIrEfXP5D7Xts3WfXfXGgsX3+r6
	PGHlOsIVVfNalU53bhzfpd/hhcPDLCM2Xk0Q5bkpUp6AdJhdgTla8vHrtowLnvw4ospoCOivGaD
	TcwOAMa7XXlJhtw+vlsZbRryM5v+A5AcLv2BUmlFMOLi5cam0XGLEL0wbdO0=
X-Gm-Gg: AZFdTZdp26PTxGJ7QS/OxlHUiQcZkES/HuXj3FAuFKf5esg9VWIFvgNN7ykwDUwu980
	B3AsRIiWRsGFE/Hdmjz+MxxcfnqhesR15oVO/jjKPtge76McTOJZvXpyTPHpZyIJoQjOimsf38g
	EtHmdi/QXHLl7gHPJqS8Tmy+b8rQCLgk3h6UOXb8zDgMXFwmzeoMxB5puzdOQpqKauhUdHuRyGy
	O9W8R/ps9dNi/gndV9eplM+tYcGvqOFMRe+fyI8UwzreTENYhv9tkaU5TdZuhpgQUiig7MHKAc0
	vjBueYwgoBII9mkMNnCYIOuUNXjFH5YZWq+teZjwghHaL9/CoMcWX03yvQkEJ9GqZRAj0nwQu/V
	dJYoQyzm/PlSzoI8gml8euenjAnJtR2cwQNmb+qZ4gsPOWeExhEK9e95gCP1UsXFEqKCocX4zDH
	sCiFZub7Gs9I+pKNbQlHA4Jj9grwP+GrSachFBTMn8pHYUCkq9a0K7kbjWC2GXTm2B9hlKkIZq
X-Received: by 2002:a05:620a:45a8:b0:94b:735:c04d with SMTP id af79cd13be357-94d8071dd3amr736055685a.56.1797462947738;
        Wed, 16 Dec 2026 15:15:47 -0800 (PST)
X-Received: by 2002:a05:620a:45a8:b0:94b:735:c04d with SMTP id af79cd13be357-94d8071dd3amr736048885a.56.1797462947154;
        Wed, 16 Dec 2026 15:15:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:51 +0200
Subject: [PATCH 20/27] media: iris: return empty Gen2 capture buffers to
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
Message-Id: <20261217-iris-gen1-fixes-v1-20-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3982;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8K8NdvdAiLLXY6MviiaLhnUzqfOEmAOLs68+AH7PRtw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtwadItWYc7DjrqyABDz3WLxIGYJzMM1D4ny
 znVtm9xJPmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbcAAKCRCLPIo+Aiko
 1XGzB/sG9ISXU8AZP2qMKWAG62oqBP+/P8PadJdRh6d2gv8OQKK7NZorphXDZFqgy8UAIzfk+r9
 bPSby2P0CXwfHFnqHKTu5gzysRduEwldUzEu1V/082KZ5TC1LEN+cF8PMTN94PMV7mPxdB5vTLv
 ntycLdt7k3xzlMaCdNuT+O8p2yjM9XgDEwcROA/nBeS7wKeP2jPS4rOhW9odjQPmEhkZHFkwUCY
 b/fsFcBLv4REXoki7iD0ezwVZA/E+WPYVtKGN+maRiu9zJK0isubZAViNcLI+tpwuEIH5szHxsb
 txqEFtkIMWpC1gr6aSwaBftq9qwvBMucqVlpt+K0fIs2muwD
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX3dauSI8WMkZr
 +eIefd/T6V5HzFNhoZo5o2X2nBQl3DBJAVVuRx8gViqUSA/Ml8npxYTHZTVLic/YDkvuj8dyh+q
 eFbmd7suQ24FH0C8MmABuJzR6ibK9117Cx04vfgGxCzQiNdNEJrFxwz/ZnYcSH6ecQfsUlwYqre
 Ug2YP7k16XqYgMmyBBgd2qvWy0G33ejHUxQOkmG0P3B4n5hTCbvMSTmmofLNhlcbl0icp4sAtpq
 ofIToMJw0PkDgZ4q8wzhV0Yqce4tZIak3by5rWYdICq92KON3vMitaa/vxv4dBGIYxvxkDCaha1
 mAJvM0a+5fD/QzA1BSi61ct9owiNAjYQz7F/JBTWMzfEP4ESjnAuI4zYV2/Ndo44O92Rwl3qbm7
 gEawQXC0jjqkoBzS92rd2hbTcGE/q7Jyb5xql91bV1ghfCMSympHqZgjOZ5nBQzfdV1H6lnKA7J
 3s1Hwsef9ieKuWoj6nA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX7OqzaMXcaKSH
 ix3267Zani9gZuzwydBu4t5J9YlYvr0rsjnV/Gy7BKUNuR5SHg4ZkSPTT1br1CuBBVut5s8/EsS
 lUxiHRKX0+3lQe24W2a3fTXFKruaJLE=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b231ba4 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Ma74aL6h8Socul6nPIQA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: yyHSyYa1m0vMD5q4ylGrr-nTpRFo7bE_
X-Proofpoint-GUID: yyHSyYa1m0vMD5q4ylGrr-nTpRFo7bE_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

Gen2 firmware hands back an empty capture buffer for each picture that
is decoded but not to be output: pictures with pic_output_flag unset,
pictures dropped by no_output_of_prior_pics_flag, skipped RASL pictures,
hidden VP9 frames. The driver returns them to the client with
V4L2_BUF_FLAG_ERROR set, expecting the client to drop them. That flag
only says the buffer data might be corrupted, so a client may still
show it, and FFmpeg does: it outputs each of these buffers as a frame.
Every frame it decodes is right, but the extra ones fail HEVC BUMPING_A,
NoOutPrior_A/B, NUT_A, RAP_A and OPFLAG_B/C, and 16 VP9 vectors
including the superframe and show-existing-frame tests.

The stateful decoder interface has no capture buffer that carries no
frame other than the empty LAST one, and these buffers hold nothing for
the client, so queue them straight back to the firmware. Buffers
returned while a port is being stopped are still handed to the client,
as are the LAST and PSC_LAST ones.

Fixes: 7adc11e6abf6 ("media: iris: Send V4L2_BUF_FLAG_ERROR for capture buffers with 0 filled length")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen2.h          | 2 ++
 drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c  | 2 ++
 drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c | 5 +++++
 3 files changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
index a6104e5278ba..e85a51d9164f 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
@@ -23,6 +23,7 @@ struct iris_core;
  * @hfi_frame_info: structure of frame info
  * @src_subcr_params: subscription params to fw on input port
  * @dst_subcr_params: subscription params to fw on output port
+ * @stopping: a port stop is in progress, the firmware is returning its buffers
  * @src_change_pending: a resolution change waits for the firmware to end the old sequence
  * @retired_dpbs: DPBs returned by the firmware that it may still read as references
  */
@@ -34,6 +35,7 @@ struct iris_inst_hfi_gen2 {
 	struct iris_hfi_frame_info	hfi_frame_info;
 	struct hfi_subscription_params	src_subcr_params;
 	struct hfi_subscription_params	dst_subcr_params;
+	bool				stopping;
 	bool				src_change_pending;
 	struct list_head		retired_dpbs;
 };
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index f14bceabbffb..74fc23e9eefc 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -1167,7 +1167,9 @@ static int iris_hfi_gen2_session_stop(struct iris_inst *inst, u32 plane)
 	if (ret)
 		return ret;
 
+	inst_hfi_gen2->stopping = true;
 	ret = iris_wait_for_session_response(inst, false);
+	inst_hfi_gen2->stopping = false;
 
 	if (!ret && V4L2_TYPE_IS_OUTPUT(plane))
 		iris_hfi_gen2_free_retired_dpbs(inst);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index 07e9811d7d96..c39db04d02f5 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -398,6 +398,11 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 	if (!(buf->attr & BUF_ATTR_QUEUED))
 		return -EINVAL;
 
+	if (!hfi_buffer->data_size && inst->state == IRIS_INST_STREAMING &&
+	    !to_iris_inst_hfi_gen2(inst)->stopping &&
+	    !(hfi_buffer->flags & (HFI_BUF_FW_FLAG_LAST | HFI_BUF_FW_FLAG_PSC_LAST)))
+		return iris_queue_buffer(inst, buf);
+
 	buf->data_offset = hfi_buffer->data_offset;
 	buf->data_size = hfi_buffer->data_size;
 	buf->timestamp = hfi_buffer->timestamp;

-- 
2.47.3

