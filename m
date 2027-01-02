Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899829;
	b=Hq/11K5CEXui5POkelkVPCK/RS/HXlm5jpTWNpPpz5D+V56OxlXR5WKmnEX0SKeJxx/A
	 qeasaI5jllux85tJBEnZZh+kBgnDt1I4pjzpuRehG5AQ32OIsbLZxoGla8bt3GvEIuq3F
	 Gostdb84HtR25y9qyOrHCjaUaZvHDTU9XHL1+3eXkuPjtt+CKFzWAP5BsQ67yKJh+ELff
	 UjExX5ZzGD3VEdY7jNfDUoUSsLg0ewLZdaTZ3pGQ8B6mFR6sxe9M0BfUjEEJSVz94kC1h
	 HJlq6EtDBiQLPa09Hkk1QNW3XAZAkiRXlgpCdfmTWba695PT28JsW13kfCGm1vLbHlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rzFhKjO77dEfcVu9jdpiJsrlyLbjBSPgK/BvXE/8xGE=;
	b=bPQbOCaF53mko1j+RA6/YAiWdRyaJecD5bx4rvAg2xKIeoDYi24autj1zc+t1vOo7fm8
	 pZe1eW6kn5Uwf58AEALTZgJKEPfw/zPVnuXV35agxdvy5vWFeI+LkRTDg1pm4iQRKrNra
	 YoKNqzPiSu/4p9T4ltHQOaHaUGiNWh2rI/+kokV4Ij5T/g5VLzNjtlhxoUg9dxnEx0puL
	 pURF0oXZjon3LTWKcYXbYf4VKZLBvcAiGsWMqeos14nJOenU8NAwzembeHWJlyNTLtUty
	 PiB582iwge2tnwbaiIMRrUUcZq8AtRfdiLaExG5dbaiT0zlteXqmb5qi1EueE3cR4Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J1h2Maoq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hbCVcOO7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727EF606A683
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 727EF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J1h2Maoq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hbCVcOO7
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 702BbvGs3593221
	for <stable@vger.kernel.org>; Sat, 2 Jan 2027 14:23:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=rzFhKjO77dEfcVu9jdpiJs
	rlyLbjBSPgK/BvXE/8xGE=; b=J1h2Maoqho9bvdwF8vPLENVoYsROR7LPbJANoV
	EB2MXusHCR/MJZtg2A+HQzjfkKjZg6abLo/nElEttwUpkm5YR+6gvXEZCf667dsu
	nogEECYBgBUAyZ7C5BE7paiGj4kGIZX/tQRAXHAA57Q4vTXotiSl0Pc2ORUo0pDV
	wGYKqtQAuMaRz96t5Dr10Iop1tI3sq6fEop0JcmSHVBYNYmMQ45fO0ZvmMVODgM0
	klVJ9uzImYW+m06Rrsl+MCrESqMxh7fsGXnWKvs6c3vEbBalfIRInfsW1yHe2OBu
	T1lL9Z2ioBff/hGDq+Y2QrnCmYt81i3pyjq7TLodJVipkZ8g==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxsau8x2w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sat, 02 Jan 2027 14:23:48 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-91256a7b7b3so112516656d6.2
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 06:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798899827; x=1799504627; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rzFhKjO77dEfcVu9jdpiJsrlyLbjBSPgK/BvXE/8xGE=;
        b=hbCVcOO7kQ8eFilm9t6bLYOLxKxOwA6UGEEsLR0+j6g19RAmjkt76R6EYNz2EbIy8a
         jLWz9zEtr0wVF96aLnNCDKrH+vaV+QuARkZIG20XXU8WZE2ir6fBfUL23i2nXugyYVWL
         kiaezdPpdCo4jQloh6oxSJDL0g/f/Zkuo7DBzVdhpVv4f0CfdSmhUeobV0tgyClAGs/T
         idZYN599CoPEebOatjcyVEYQJkaxUu+m4xJPGFsv+xFHj+Lzn2EnrWtW0LVPGQUOfkeH
         8Twwvgi4xxWgfW3u8NHCabZMhcgmXL5rTLnGBSWGsoFKAYnkwS8OG/pRAwFypGrxIJqd
         vSGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899827; x=1799504627;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rzFhKjO77dEfcVu9jdpiJsrlyLbjBSPgK/BvXE/8xGE=;
        b=e1cm+o32BERq2QmOsJ3Es+ePKD1RWENW+9332Tnvtpgd04yj+LrbfA81wuU9wYrSHT
         XO4mVxG2Q8cQnahI3X14qA8zrGWgqWcxc/SS3NKeBP2ImkjPf2nVTw+U/bc5dq3R9Pj5
         gNzbmS0ipxATZSt9Lz/nxZYPSoaC9nIBrldfm4iTXAGgQz5REWmT8voYMMrDE0pYGgSv
         8aG3oy1K8LHZgXnyc5rrq9IoLPLPo6hXoxGSqzQ7zn8gYoh0icKGuKQDRi4eaqTFTqrW
         iQz86Y/ZoJPi3i+g44UKtcsNhLCz74CQSuOWtQaJ3RqQ/zA50kees5FmtYnGmH2jsyyV
         41VQ==
X-Forwarded-Encrypted: i=1; AL+hErGnVs5h4cmv1eyjjmYYKnqQVnkKApejtdGvZUNWJtudGbQVPuKhAt8ZUtdxc6NHX7qQt46YUZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGT0BI+10al61NG7xfclJzXXnJDpnFBkwLFJAUq618/9vKcQPMy
	XIgBas33VKOfcvTiMskilM83zj7DfRX3DlHJiBuhUG+LwZabGDmyaDqmMEX0GYeVXcfKwaxLEV9
	8LH7SrZHEX4UKtbFp9UmJ7xrUpbnaS/AHkWWZZu7Tou8ci+xC4Yce3kzA6H0=
X-Gm-Gg: AZFdTZe9uWHhhm/T8e/o4ahMm+XLAfPvdnMJqVFTZKsV7DLGCqDbGeAMyiJ9kl3IuDK
	aaE/cfyF994uolzxpYIRFnRFuwOcIsl4QPwKGoAjc2KwqarY18DFwu4LLfpaZCURRieHU9qPPOG
	l7E4UPzmMw3M8EshW4UEtuhuHIG1j4bplCtM40yuDeNvlCfqBk54T+swknw0PbZVW81bDAGRV1A
	dgrWT/p2uAYBwxrdWFpLqqcTxG/b3Xbc+xImh8WuAtLw07XkKQQQOoBcVCd5aY8qZxpAX9mswK2
	NdQxGn1BZ3t5DM+zMUVJoseJbXXDDUdafeJv2x1PzEqdK4JOsjpraT0y9D/z3kv4iX0jSexMS8o
	CF3281wraDh+FW+fxd27DO6/3ci5LGCvtNlQVtkBkq3x3P3aMrleXuAYk1gqKbudHKKeUEbdCHL
	TiZIwynvpPwXWuPRBlQj5qm0wvv+75yMpqYmRL4MAuTNRTXTmdwd+nrrc5A3zkesBRBMmbftpA
X-Received: by 2002:ad4:5e88:0:b0:923:d42d:b778 with SMTP id 6a1803df08f44-9249fcd943bmr612180436d6.35.1798899826707;
        Sat, 02 Jan 2027 06:23:46 -0800 (PST)
X-Received: by 2002:ad4:5e88:0:b0:923:d42d:b778 with SMTP id 6a1803df08f44-9249fcd943bmr612180026d6.35.1798899826214;
        Sat, 02 Jan 2027 06:23:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d9c2bfbcsm4548065e87.73.2027.01.02.06.23.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:23:44 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 16:23:38 +0200
Subject: [PATCH] slimbus: qcom-ngd-ctrl: don't miss the QMI service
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
Message-Id: <20270102-slimbus-ngd-qmi-wait-v1-1-6e22c381e8e8@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGkIOWsC/yXMTQqDMBBA4avIrB1ItEboVcSFiaMdqVEz/hTEu
 ze1y2/x3glCgUngmZwQaGfhyUfoNAH3anxPyG00ZCorlVYa5c2j3QR93+IyMh4Nr9gV5mGdUY5
 yAzGdA3X8ubdV/bdsdiC3/l5wXV/8uy7PeAAAAA==
X-Change-ID: 20270101-slimbus-ngd-qmi-wait-f564bc60ce36
To: Srinivas Kandagatla <srini@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2259;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=LgD90mhXLDgoPMYPNWoCrd84r27Ld6HKMRCSoyT3p78=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrOQhtxgXbN/a8IdBZMioj/wiefLtv6lOkp+tlb
 kpqe/Zvv5eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazkIbQAKCRCLPIo+Aiko
 1ewTB/0QngZ+LJ8gosVsemn7cpxJgB1VS8xkfjBqC8wxJYVQ9WrkUiS3kXG1n7k57WFiI349J6X
 ++fplJ/3YTLWOjgEWu3X6YAYhM97SE6wW8ptt4U2tzzUZyOtqh3QH+UVknjq907IqWpSOLoi/PE
 U06VMKjGDD1HBKLTowcc8wujg9s759823t708ydYnlBhKLzOjr2vV1cy7jtTpyxBZcJuJfT8/Bn
 BfUNv0zxaWP79C72/ds0pXC8eJR4zWsKxejmib9WcApUSwnMcZAD/k+YTHiX/02NoPeHnoxq1d2
 c3tpZdLxDEo0sc+W4I991Sxk/7QzN1ae98lH3oiWu5YJhHqz
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: wsPYAkYWKXBDtNNeDfZLBgUtKGJWDQtR
X-Proofpoint-ORIG-GUID: wsPYAkYWKXBDtNNeDfZLBgUtKGJWDQtR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDA1NyBTYWx0ZWRfX9koWT5HiaRt8
 SKxEeq4i5nvsv272RLAgzgcoqjquQoXu271HUwj2orl3U/PCAW9KJOKL8/qN+Nseizxaqvg0ru5
 neKWKDFxGcREdW7bopuCclp6vMhpArq85Pj17ioYamJJcxGIJobDNzbikhUTnMKqYjlkJ3PvviI
 IdjRBClfIQu+lNywDzQj0fQoDFEy/71F10tpeg9rWXQ7c5Ib2dC1h493/St7fgBVaQ2rsA33Q96
 Qr4T1iOZYYumizY/nLO5QqHmC4NzL0MxP6cxJ3vWVZwUB1pbUvOjeEvo67pB015KHlgt1zQ66fw
 8UfZNkqkC9DJfnvYii8O+RWLlea6oEiTrZSW83VuL/w/11zNFXqc7vIuf8dEBvD6ACo/9uOExrE
 ivmGaomtcRMdRxXWejk5mwdOxi9h+TyEnZDORWll+PYkd9lZCa50Hc8zm02K37PU1m3dIGbFYlS
 e0NNgOZmPq4QDW6O8tw==
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDA1NyBTYWx0ZWRfX83/sGrg7bE/n
 W99XA7doTJfnp/ei3+sK0ILtX0JgyWPkBjYNubqYGRi/CCQ/a8RJxkU54P1tMfT2zZPrlhlHMlk
 r8efZnl+jw31SwMNIQUFWSew/tsufaA=
X-Authority-Analysis: v=2.4 cv=cq0OAF4i c=1 sm=1 tr=0 ts=6b390874 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=l34j8fD4MSSAwuITbyMA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 bulkscore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701020057

The DragonBoard 820c often boots without a sound card, as the WCD9335 codec
on the SLIMbus isn't found:

  qcom,slim-ngd-ctrl 91c0000.slim-ngd: QMI wait timeout
  platform sound: deferred probe pending: msm-snd-apq8096: SLIM Playback: codec dai not found

The controller is enabled after a notification that the ADSP is up, if its
QMI service appears within a second. If the service needs longer, or if the
driver probes when the ADSP is running already, the controller stays
disabled. Newer firmware also sends a PDR notification, which hides the
problem.

Enable the controller when the QMI service appears, unless it's enabled
already.

Fixes: a899d324863a ("slimbus: qcom-ngd-ctrl: add Sub System Restart support")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/slimbus/qcom-ngd-ctrl.c | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index 9edeeec146b9..d5318bbea629 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -1459,7 +1459,8 @@ static int qcom_slim_ngd_qmi_new_server(struct qmi_handle *hdl,
 	qmi->svc_info.sq_node = service->node;
 	qmi->svc_info.sq_port = service->port;
 
-	complete(&ctrl->qmi_up);
+	complete_all(&ctrl->qmi_up);
+	schedule_work(&ctrl->ngd_up_work);
 
 	return 0;
 }
@@ -1539,15 +1540,10 @@ static void qcom_slim_ngd_up_worker(struct work_struct *work)
 
 	ctrl = container_of(work, struct qcom_slim_ngd_ctrl, ngd_up_work);
 
-	/* Make sure qmi service is up before continuing */
-	if (!wait_for_completion_interruptible_timeout(&ctrl->qmi_up,
-						       msecs_to_jiffies(MSEC_PER_SEC))) {
-		dev_err(ctrl->dev, "QMI wait timeout\n");
-		return;
-	}
-
 	mutex_lock(&ctrl->ssr_lock);
-	qcom_slim_ngd_enable(ctrl, true);
+	/* Scheduled again once the QMI service is up */
+	if (completion_done(&ctrl->qmi_up) && !ctrl->qmi.handle)
+		qcom_slim_ngd_enable(ctrl, true);
 	mutex_unlock(&ctrl->ssr_lock);
 }
 

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270101-slimbus-ngd-qmi-wait-f564bc60ce36

Best regards,
--  
With best wishes
Dmitry

