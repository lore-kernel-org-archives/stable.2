Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635810;
	b=wGOFTjSC+K1/axoDg29l4xk0wkX3nLTB0n7Y3nGHg2IXahkMDevkgjDWQ0BHASd4QdAg
	 0fRnCBJA/OnENHGsDKAZUkn8R9PF61X8HxtZQFIhQKEh4WGhhHjDKAU6a7s3g46fuwwbz
	 6eAsQTRoQnXgtg+lrML+OAdemwg1i4H5knnIYQOzAqgUlHQ4qJDq3Lw2r6q5/E2T8EX0i
	 8TMIIndK1kgvQeyXfjpHD5TWgOE/tjHeqeaKc7YiZfLTE5ANopB7IlXAgSxyaRJxJ412p
	 MV75AS0klAmCwCHS7Q+XONIHIrlt0SuvcgQo/rcwkwN2i/NXmCzxnw6DqOWh1QN+ZKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635810;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dCuWaOTUmtUJ9iDHatqTbM+wpV11FAGyic+dPEwp6Lg=;
	b=w6GANU9GAy4cMys3k1fyCiITWabrCa/thgqXdURLOfRG0xokRdQqejGgaajQ0Iis+zy5
	 mP1W7SCHU5S5M3/YNQglfYmoF707F72jwiU1swWLiIJ6OjuLggerKzthAPHKsx+lPPka/
	 2Fa+H9sc87V3IhLL1fp0oKL3DpgFQ7xD5Zx3imuIG5SAp6TFgmKsuSFxgHoH7R1EmMqvP
	 zaAaIzjGV/QiHLYnZLAw/4BpOfhoG5If86Zq+0mRuo8jaFGWcy3ioSAjgWfJMAXlUHDxI
	 ccUr4LWwN9n6xM/Ty0u4aW8Trq42NLdFOJmeCQR8d9Gk8LwBMStrYO6QdKQhZkGCMow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qti.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SQTx+p6h;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82499606A68E;
	Mon,  7 Dec 2026 09:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82499606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=qti.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SQTx+p6h
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k0va2839653;
	Mon, 7 Dec 2026 09:30:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dCuWaOTUmtU
	J9iDHatqTbM+wpV11FAGyic+dPEwp6Lg=; b=SQTx+p6hSs0k7DMLEddHJh7+Eb/
	udFSifJGHITO5YbaiUkKUAHaZX+LNxNfTmNQrbRr5NHZ9hA4o+wJQPgrtn/IhQfV
	gVwiCN8/mnoPi2cBnpQnOnVcbm49xIXnaFhwOf+8iVoUZrZ/TOCVu8mJeLjYeUbx
	g92AmYd4F9hWXxUuaKVX9gC+vSAMg/fI78yKyYhVAkQ47Y45/cGho1ovQnzL6anB
	EzWkLj+FPG41aQv//pslvLuQRN1OolfxKGxuNzn0+DpuWCo6YlubF7Kv5xCx73xf
	A+kdzZ/2NMUhG222RnwS5Z+WnAWupg+a0EAz6EI9B91vyYVsvHg46CzoD3g==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk56p8k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 09:30:05 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B79U12w666892;
	Mon, 7 Dec 2026 09:30:01 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-sarar-hyd.qualcomm.com [10.147.241.63])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6B79U1at666704
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 09:30:01 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4160332)
	id 70BAA647; Mon,  7 Dec 2026 15:00:01 +0530 (+0530)
From: Saranya R <saranya.r@qti.qualcomm.com>
To: gregkh@linuxfoundation.org
Cc: Thinh.Nguyen@synopsys.com, linux-usb@vger.kernel.org,
        stable@vger.kernel.org, Saranya R <saranya.r@oss.qualcomm.com>
Subject: [PATCH v3] usb: dwc3: gadget: Fix spurious suspend event during HS link training
Date: Mon,  7 Dec 2026 14:59:58 +0530
Message-Id: <20261207092958.3948138-1-saranya.r@qti.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20260907101236.1543438-1-saranya.r@oss.qualcomm.com>
References: <20260907101236.1543438-1-saranya.r@oss.qualcomm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX0yQUghMhlZqM
 VIof6XfnR8wMySF2QZb+teXr7gte512Q+Q5lt1Tt/zsU/PQNp8oicZ+oxCJXKVvSvyr95n3+3rO
 QsJwdxpG1uIXfC5rjMh5Ik6GtGEgDK8=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b167c9d cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=dUsWMgTqjhcbN1arKrgA:9
X-Proofpoint-GUID: 8YgDY_L4Wwy2s0LUxPdrNhcwg38dB2Bw
X-Proofpoint-ORIG-GUID: 8YgDY_L4Wwy2s0LUxPdrNhcwg38dB2Bw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX3WQAiZbehP/2
 Wxlz9h/jeHl3KNRci0nkJWxznz1TPvKk3CzzGg5UiAMGkBdSXWlGrSHQpDHdKyL4tnbY4ZAUbdG
 vx1vxa837vQb6yltek6SVA48PtNNBiQMQBv37rXL6sV0aJVBo4mm4EYrtrEPEJHLBex+ZnvTiDX
 oVa+3038NEb8LC4UT+lpBHlfFScTSnWbRGt4j3rSC1CiD8vo8bTmTPjsU4TaI4hjXb6aQDAM0YI
 f6eR4vI62DV5o8MVs/M0msqFX0gQ8pJrLlnw6eJ/5xOqWnI6EFUFIz/H74Hls6qU9ZhqwrIdRDU
 mLlmAIGeca7K7JPOceb7GRTtUfXEDtfHfzGPMW+coR5aauubsLVnDJoMtSak1siBe0fLBbi3BtJ
 4SYg+um+2P8iyV5gnxs9lHhQFqO7A1lUHvNUHue3Uf8w7ecA7MiEBH8vHAB/dFrzWZnuHuUTNWm
 ZqZIFIsNi7aw/qBm+gA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1011 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027

From: Saranya R <saranya.r@oss.qualcomm.com>

During HS link training, a spurious DWC3_DEVICE_EVENT_SUSPEND carrying
link state U3 is fired before CONNECT_DONE completes enumeration. At
this point gadget->speed is USB_SPEED_UNKNOWN since CONNECT_DONE has
not yet run. Calling dwc3_gadget_suspend_interrupt() here triggers an
unwanted composite_suspend, causing the charger framework to drop
current to 2mA and then ramp back to 500mA on every USB connection.

Fix this by skipping suspend event processing when gadget->speed is
USB_SPEED_UNKNOWN. This precisely targets the pre-enumeration window
without affecting genuine suspend events: a real suspend at ADDRESS
state (required for BC1.2 compliance) only arrives after CONNECT_DONE
sets gadget->speed to the negotiated speed, so gadget->speed is no
longer UNKNOWN at that point.

Cc: stable@vger.kernel.org
Signed-off-by: Saranya R <saranya.r@oss.qualcomm.com>
---

v3: add cc stable
observing this issue on latest kernel aswell.

---
 drivers/usb/dwc3/gadget.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index c7d82a2550f5..6a90a41c3276 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -4626,8 +4626,18 @@ static void dwc3_gadget_interrupt(struct dwc3 *dwc,
 		break;
 	case DWC3_DEVICE_EVENT_SUSPEND:
 		/* It changed to be suspend event for version 2.30a and above */
-		if (!DWC3_VER_IS_PRIOR(DWC3, 230A))
-			dwc3_gadget_suspend_interrupt(dwc, event->event_info);
+		if (!DWC3_VER_IS_PRIOR(DWC3, 230A)) {
+			/*
+			 * A spurious U3 suspend event is fired during HS link
+			 * training before CONNECT_DONE sets the gadget speed.
+			 * Ignore it at that point to avoid triggering an unwanted
+			 * composite_suspend. A genuine suspend at ADDRESS state
+			 * (required for BC1.2 compliance) only arrives after
+			 * CONNECT_DONE, so gadget->speed is no longer UNKNOWN then.
+			 */
+			if (dwc->gadget->speed != USB_SPEED_UNKNOWN)
+				dwc3_gadget_suspend_interrupt(dwc, event->event_info);
+		}
 		break;
 	case DWC3_DEVICE_EVENT_SOF:
 	case DWC3_DEVICE_EVENT_ERRATIC_ERROR:
-- 
2.34.1

