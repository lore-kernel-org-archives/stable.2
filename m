Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594965;
	b=HlcLXwpgBuR4z0LZX0SQoT5+QX0pGiZdlNpA1PnjPGysn0A+60zw0gUztFcuftOsrTjE
	 4FIUBQSGsmbCeK2rZbCh4mO5n/UJLhXfFbXa9rY2Mc+JZTMFNhRc7mFY1Ugc48SRszOyE
	 oXsBNO8K7QdwLU0BQ8+X8vyACeUlsobvyWfn3tBtiaLHxHSbVBChbuZmTkHch49WqPFIN
	 J8CzKhVYvsQcpHqP6q5fxMO88OSWJF2UXdcbW9ENXfzA5Y/Y7x2c3y9bx4e17VIRVaGSM
	 Ht6bVz+EcnTp7/qN5SNlbFVqOYBx/l8znjGFj2T9DguW+kosWLC10ep8NlAL/sODhpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594965;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=;
	b=5DGRdy1HzSlrRIZlOv7GBWefodpZD+lX+cbF0et3VZ1m4keik3PeVQEbdaoTHgTEMWvc
	 tP3xvOCKQS9VI0txFhfv7kH5jluCa4L+16HRktPDEXy1teL0YVPmefwiAc+Ud3TvweBpw
	 Y+ISV/+Di32l4u39FnG1WJFBebBTPu4qNBeW87C3aikeVEYqBInPosCY79e5wHAfKTQ5u
	 oRH7/fUJSawD+rxuXi3Gh+/pdogj/UrklyafM5Qh8i3RDpQCiPqb1dZzwMXvTza2BUhQP
	 GsDsJvTm7toDEY/dAnSwah9vAj0trtVZ++YHC3yO1KHwkkpngdC1Gpj6g+YV/anvQlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsekbJZT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AzJA9GaK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFB760A2624
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFFB760A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsekbJZT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AzJA9GaK
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsEZ2436776
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=; b=OsekbJZTmfRx7hVG
	DXz1WwQqe073y/nBtKnbWWhYIjSlkHi9kKuGQunWowNnJ7fpF+qzpW5YOZjDixVI
	CE84MpqygDfTEItNJQBJLMlpLt4b3CCfEFW3AD4AL2yVh8VenXXjctxgZVZoaFH1
	8EWoZqPobzKqyqv0PkgAfAyBQLa8fe7j2s8ODg6ddwBw4aakIqIl97ajdhDfvXUQ
	ISEpKXNQHO4yYpgKMFcbhPhDIV1Q8+ohKHsJpURl3Iaw28UbZsP0u0FkP4ijmEGZ
	dyNLCneNuWNYnAHNqZj7ILSkp+3EneU2UkMKz0YhvOYISjntXDTgpFpxugBDqu3p
	ur7Mrg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2f8b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:04 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94d50bd21f9so415836485a.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594963; x=1798199763; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=;
        b=AzJA9GaKSDTLoetnui40vdJ/mG9BZ+TxG3abdT6G04RBCsb19ahUthbeVqsTRX1Arc
         IDXHirHFBND+q0P4+WTusq4qmLbyJlvlkEyA56Cyf5Z1tci9jgQh7CzQQNsTmrVmbYIR
         4/d7v83RzaI/sC6ksGjYAX8j8RW4dqfGcMQGfX59tZyjz0MVQR5ohXv6a5OsDHPddhnz
         XjXCvMmhQy3NhbmagLgU8g3OU0ehJKVwcnglWUHPytENFCIXxTVodll54IdswbCeHcbS
         yPsoZzd+Z8JwG9vWUow57Wr2Kc/9gS760ldCMQebY9BwdoImKR782MPTb0+it+9dtlE9
         34Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594963; x=1798199763;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=;
        b=FpPo+mFoHiLeRf8ARnwK4PAY7vE3TagEvfEG5PAowET8OLL2XYgmF2mUV0eOxS6XwK
         ie8EL8qyBh0sbSd5XhvBvX6YbxTi2iEZJzBqPvVjrsWt98p9vUd4XDr8UIY3uUHWg1bR
         L7xnH+B6hoJlmS8uCDZU7J6hBgaZ4bt2W//ffwaQ6YcqsPdALH5K9A6+siWYAaNMl2Nz
         K4G0/yMlJ3LC9bycoDHCuEGYv8PvnzLL3malORNB1cQrOZBUc2woxjkrTAeX+PcDfHyM
         RBeGzLgbKXd431AJD36V6uAnHp7eT0cU0WUtB6IbCGW87CM9W8/ylNcSettjEztEInbk
         kQ7g==
X-Forwarded-Encrypted: i=1; AL+hErFFLk4zZ/LMqkqFezQYI44hjhm5HlkLDdw7u4Cx+LKCuqVYi5EfyJi+zDPTEzTvqoLOQ4wH/4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6TN+uAu/anPI6LhdzK9g9cNuY2W8JUwLMX7Cl47csX15TCcVv
	scq/m6bAIWG8tFW2K5dhQJrC1eyBMibfr1vhgp2XMX/dKOxqt5cBY7qqoi3K+yJMqlL9+sb2xAH
	C6KQLNvubrij1kggEJAA0r9LExwTnxy6jDfdyPjuRSPc0cu3n/mQxzimWX7U=
X-Gm-Gg: AZFdTZfgVIL8ZLhOspRbHN4TY/qdMomRjNJClW4oWsagN/tYyEWg09f9hu9vMqnkhDP
	t2UR+lLwXuvnFWZeJm1pjtEh+icoItWsJPKSHoQw2Om56GqixRYuE2kl3UVc/d9uPqH87OqPt6/
	NuapseMxkq9btbeyPVSjyJjfYmJnaMzUzEr2HfKo7BzUzqoMHH1YhT7aHGAXhPh2j86MxvOR+PN
	FKKF16SiYzeBlNkiKkQPRRPExSWnZ2z4OTbxibuOso8TxMx/4KFlgxIgpmbZez49w7tw2ynEj1s
	Aot7SYOTrYHS9zS/iFYXw2v0NYutPNO5Xr9ukrylUC/O1JdS4g/ctsP3FwblrbxBOvfbtQMXZBK
	Lv0s9dBAp1D5SNtbERV0LczgtG6S6PydGktf8Xa75ZhGhTIQySrGa1fYo2nCIB4XA6lGSaNQWR2
	NnSVksDeegJz9FMEEt1uSLe+fOyGjcck9q1y7wkcHDrMeNdIUxHpAiN389mvw9qz/uyB/amI6K
X-Received: by 2002:a05:620a:7083:b0:93e:4d74:68fd with SMTP id af79cd13be357-94f12d95310mr950194485a.65.1797594963230;
        Fri, 18 Dec 2026 03:56:03 -0800 (PST)
X-Received: by 2002:a05:620a:7083:b0:93e:4d74:68fd with SMTP id af79cd13be357-94f12d95310mr950190085a.65.1797594962761;
        Fri, 18 Dec 2026 03:56:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:32 +0200
Subject: [PATCH v2 09/26] media: iris: flush the Gen1 decoder before
 stopping the session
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
Message-Id: <20261218-iris-gen1-fixes-v2-9-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2059;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xjffv805ioF8EA1s2ONFDwuymmBeDM2xux0HkoiWMl8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR81fUvaCltCgCdlnX/0kAvN4ijpjVG8tfziM
 SEMiXIOyYuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfNQAKCRCLPIo+Aiko
 1R+5CACQmeQA6dbfb3Be8gQR31IY4AeTxThdjtpHVnNYpZVgDsQLzSqHJ3D1E6FshW8k4E6oZkP
 Z9G7Cv1A7Nu5Gs7GgEvz3pismmLf5gogO+zh73iqBAoD/9OA8hCGqDvdX8IuBFfriIk0D9lpJyc
 8lW4ogCicWMlN/cGaPM8muSIDQumj8ODF/brZc4HF2vGqJWGEA9QbYQmWZgcAPMJ9q1mwpRS7Dt
 UiPBclGERyjXoCeK/JZrPapzKymz0OTYut+j5F8Yy6aQNj/NzXDFsqrLwGby+2sl/eRG+sottFS
 j5dKaFcq9PGsCvfJQX2Pg7dbx071U79yF73NkodSppFQ+Oh3
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b251f54 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=hoHOKMPHEl4vSkfldKcA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXxISLKG3Wl0Cn
 5cWGSV5pNyd2Ubkx7RKISyPPCPjTnxpwaFREvAzOxL60wLt6W+deOc89suEySqlnwykalzQTdoa
 4oxNU28WGNJnMC8ehNg/SCWVyD8VnGLHILbKmpvMhPuw0OrvIiwO6gcsVR1xNOPF3xoDPx2e5DL
 nn+pn7Da8d44F9TmntphFT3xiVjWkOrpO0XLH/vhlsCyYqHCa/nhEhYUAnKGPRCTBm7il137S5G
 gCuplS6Y6YZIAe/MeEZIP9N3lMVTayn9z1sS782TJYYr5PBbDc3OlLSk5w+uHX37FZv1LFuAwgQ
 sdVhlw45uBnDPpv+2IFhrXlyeiSflR6SxCSbk/UclGYb3bk0Abjp74yhNtfOO59bgRZ5TbfhTdL
 TIggijbuxZ18NadYCqpMkt7w7TwAF9XJMl7AMrH/t3dK3H75cFsQaKxImAwhYoroKD8TS0AsB1h
 O/gjdm8nn/t4BcX4G3Q==
X-Proofpoint-ORIG-GUID: hbGdBtM-QFisCJho_iuABhfim3uPmYwG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX3z1FxbklYz9W
 3BCHimJmOWZZgNdakwixlyctF/anwVcyeGBihlNM8H6/U0qDYU5mGIq/IhP8Q/RSOXAu+6zYUVp
 blZidlrZiGLTUxRCIDxjBO48Ri9dbS0=
X-Proofpoint-GUID: hbGdBtM-QFisCJho_iuABhfim3uPmYwG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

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

