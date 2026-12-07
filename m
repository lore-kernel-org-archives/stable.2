Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637540;
	b=jVeVHj0MHFuuviHTm4gTqiWUcLIOlVz+hNUE/OvDnujDNS6+JfQf2jwGXsT2f8u/qGhs
	 a3ezshLk9W3zv7p0DyO7lYQ7uC7xzWgC5iKdMBJYnx8kgzZXcz418DDLMrpnOvs2CpPX6
	 puvVLbtvq9TfaUvh72v1Ff46FtWrZR8iK0X+H0Qzv20qYf0LDjx3mQwCo8b3sZCbnIFnS
	 r8X9v3dFagrA+7MdYibxI+wNNKe7dwcv4SYzhagIUcKYYOShIKCatTin7uEg0ax7bZfGT
	 Y/KnjsKXViUStVKzjGveVpGrxFKdg1/J96vANlRs5L0k48RczDO/FxbmaimSrHQLfjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637540;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tj+iwSrsSm4v+wIz91hpTJWbCut8rlvWi9o7tt4wqUE=;
	b=lpB5l7Fw09ZEa45y51SHaEE0hqBqdVS0ZC+QUlYnc75kdHuK3KovPT/q9L7IMYP/5uN9
	 +BUj2xg7E/TyTyHhEdtL+1BYZGOfFD0kpkNjRvqQorxACt0cpxS5Fb/w0ZiqXSC9adC5y
	 QIpvkY5D8apmr8VqgkZ+vCjfaIKoLLDYcPIhmH38wYJ/FpUkb28wexFSAmJPjoem0G5oi
	 A5NXdh6uk6jOnRxCGyF9lhHfp3h/3rewI1mA3bjfN2Lsd6WSu63AnHySphbBt6N34xXLd
	 NH71grPeEyTHaRhulHmFM8mSRCUmjHr1gfB8B0jD3vFoS7BeGSjgJgEPheDHSxqbuqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rd6+ZdAO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA545606A31D;
	Mon,  7 Dec 2026 09:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA545606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rd6+ZdAO
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k5es3655901;
	Mon, 7 Dec 2026 09:58:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=tj+iwSrsSm4
	v+wIz91hpTJWbCut8rlvWi9o7tt4wqUE=; b=Rd6+ZdAOvnUxtL8IbV3xt3mrsEn
	awghz8mY2bmbMJA5pKpPGou9lzJ3HptynvoMAf/+zD8Zzoxu/khJPqMmn5Dp4Bq4
	kIwE46fJcPx+voVQ3KhzmuQ92YQ5qtry87oQY8eH65nPD0D5sW87dY91IMcXF4Ob
	Q3gWi3mH/B+dzTYhz/ajA+gCCNtARWEOQtGtsyIOAJvgRuZQZefa5y0zp/7qZIFX
	cbD38jFx11wQldHC3WuMCJwgmeYQbZ3XMCHMUeVz5kw1+YErw7/RSp3LQjdUjZ+1
	brjj4NbnDUlporf0uUc+NWjQ3fmEVzSPPeUvCDYIDhSdbmHG7ajRXoUkuDw==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwy0kd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 09:58:56 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B79wrQH3307581;
	Mon, 7 Dec 2026 09:58:53 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-sarar-hyd.qualcomm.com [10.147.241.63])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B79wrMC3307573
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 09:58:53 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4160332)
	id 1BD11647; Mon,  7 Dec 2026 15:28:53 +0530 (+0530)
From: Saranya R <saranya.r@oss.qualcomm.com>
To: gregkh@linuxfoundation.org
Cc: Thinh.Nguyen@synopsys.com, linux-usb@vger.kernel.org,
        stable@vger.kernel.org, Saranya R <saranya.r@oss.qualcomm.com>
Subject: [PATCH v3] usb: dwc3: gadget: Fix spurious suspend event during HS link training
Date: Mon,  7 Dec 2026 15:28:40 +0530
Message-Id: <20261207095840.3960284-1-saranya.r@oss.qualcomm.com>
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
X-Proofpoint-GUID: g3EDiRgOog1fVY8o180UPppLlqD_vAkd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX5VJKwyE4sXHs
 2OC85k/sNM+SriXFZpX7CSNl1RslrXZo5YLEkEtTmqQ8ohFF0CO9yCEm8TYPlGtkvz4IIhy0RJx
 yC16ydA3DE0TLTbAgWSuuHSomH3Y2DA=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b168360 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=dUsWMgTqjhcbN1arKrgA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX2JY2JuCV5AYz
 zsu8lnxKhAvoDaFAdnpo0uGbaIJ8BKP++naVSB0Id8OYPFs1d1DKw6uMoCe5Vvj0L0HXTkgWwZq
 jwv6F/iZunCP/a4vHM8U9bybnj6SQKhciWXVypKLttUKtN3R/rBs59Icn75QQIKHZJ96hEsUtgV
 sdwuULwbw8bXa2yW27C2t/NLcuhvddYSXd7F2xcWF5qEbNl0OSr7FKTPxBjbgkZT0btC9hN34pj
 Tg9u/t1bYmsK3Eo1GikFSvglkWSbSiErQDg222JyjP6xkH9RWfnd4Ff8glF+ZM8w1LEOWsZHA8M
 VEtTKr2PrTRmn4CMH4zb+dh9Qr76i3qnIrM58KRgqiCztKEocbg0m+xdT7hz7L8jxf7FprRFKTJ
 pNgty2pLq5Ov6cgBW680civlsqHGt0j3t4na6ug9paqBpClsQaen77JQxmkthvfYxkLnErnPMVK
 baA6hJ7BCZ0CA8y1zaQ==
X-Proofpoint-ORIG-GUID: g3EDiRgOog1fVY8o180UPppLlqD_vAkd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070029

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

