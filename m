Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919619;
	b=iSzA4Olbk54SanwqMnnfXdDq4V8GJ4rwpYQzc16OhxoLkqxp4YV+amt0/G2W0ATN3VWU
	 YnTgXfxweGftrtuTIELgZoccbRDGHChWq+S4GoUxVHAjFqkTpStK5FmVcUinsEYLndU0g
	 Pvh4MKQe3HtKINFWoIEcx2N+PQMZbrwTdAt554DXW7zJr+TCeT81nAAcREwJgTqKP0iet
	 Bk5rc3xM3c+bdHr2EPWpR4KmIzZhxlZPHkMqVh33SAGCvpgwcKeahkgSv5kqz2DwBS33C
	 t0Mdj616Se8yYZ5QEiVxdraI7Y49RAMpyJsuAcE3oOwyZJKylJLLnepEtFi+HEtfxAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BkgxRUgJKH2WE6sKHCkvQRs8yBbPJrBG1whZadU5aMQ=;
	b=mQXRT4EIfdPP/b+3XI5BsxPLB5LhepeCrlGZ4KouDPyJyQxaoz1BK3igijWhygnYBCW4
	 SJDHn5Egmxti5+UgDcCEFzNvFqD7YEtHGY6Z2PvB4sQ9ZGFbpf0va1i7UgODIEFNyAVPf
	 ywOnt/3hsotRtONq7XaVjRlecJCwiHOrtZLqzQdqE11jx7KS55erj2VkQmuNQxUwAoxXc
	 tVO6KzB1FT5KAf5MoxgXMw4YPtrJs53r6dM8K4csNhOuT71Jn0hytCEzI4qBELrs6c1g6
	 msjbhqzsR0uHyoa54eIoxNxsO7EmK8U0aa5x49zEaaJ0VsjpYT5OYNn+EL61VZbM5RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aTAfLnQX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b+G4ryvc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE11606A329
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFE11606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aTAfLnQX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b+G4ryvc
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADrxtt1715504
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:20:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=BkgxRUgJKH2WE6sKHCkvQRs8yBbPJrBG1wh
	ZadU5aMQ=; b=aTAfLnQXEsIwR8ccdk7JEqNs3Q6V3VpV/yvniXa+imrgzxlET6n
	5h+zH0CjhOxk1axIQRMSjVge0ecr8g3KbYNTcFDCIxvPMKjUId9xG1hBGdHzEG9b
	8UFBDhz/qTVG3QuFHAtzyCcIgG8Z4ul7m94lKhRo1WL0jd7dUm9RkDfS1KXdrKg/
	BQTvH8HOdIZluywagkc4w4YPFSB7LmcTN7Vnq5aU2Zt7zwnE7oc3pNDHcFZkvUeF
	etk51/mkiWkHhIxyXGxXwPrmkRWJ+MIGaw5epLzEx+zvLUUQRAeqGNa7wNwdEK8U
	1Yl71OkXpGoznDmhDcE5ZSTOtsVOeEH0uaA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd8tma-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:20:10 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e09f506e8so153613241.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 08:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796919610; x=1797524410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BkgxRUgJKH2WE6sKHCkvQRs8yBbPJrBG1whZadU5aMQ=;
        b=b+G4ryvc7hT55tmt8Oo98qyOOvV7YKFZMkOa4SoejUVV+IRJl8bUgahpwluzk660bA
         gn10xxoUvDqFX+U27YyulqsB75ba2G9DZLBdubbyELeOP7AlNKOGhw6dVfL1A+mrJS9n
         GdytA0y/1Hja0YGRbU/OyFB9QOxXE5rMlDdX2VVMP7NOmH6lIfKuj/s+Ib4T3vmf1nYs
         0XZ0HylQNI5kdH6bezcKRK9C9kEUNekqC5aQwmiQioiyr/tiicpF7smJYovqebYPFbl3
         MD9UrBIVhf0/qhOPRLQaO0oXavDvUktWmssa9xghc2riePqD54+EdPFxJKXjft3e3/xm
         lDDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919610; x=1797524410;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BkgxRUgJKH2WE6sKHCkvQRs8yBbPJrBG1whZadU5aMQ=;
        b=m0f8kxAe1o7drfvXpTnmJ5jrBOyLzh6uAC6sucGO1HawTt1eS3cAecjU0kgWYi2tjQ
         65Vp/WKOxrrYfvzEXe434hES0YJ8++bvy4P+JGMFfoIWLHHY55Kw2cqDrHe9OJBaDTN6
         9zMD6Hn+743sdBHHPu/owxMfTQUgDM/aUZbcViTJ/BzzFYeXESrfpnaPYW+24Z91JR2U
         a1ebWx+j9bLgBHpthAi7KvZuYXp6dGuMKNXuC8WMArQU+tboCryw5tzcml8d3wPT6LV8
         kSNSGc3QEBIkEA+9d/SR5a0vhM/s30VdAoINM3l7e29h5FqNB8ci5ts5yqnaYUFZW2Y8
         4ZbA==
X-Forwarded-Encrypted: i=1; AL+hErGxxmJRgb7aB6pD8rnzLtVG9dadgdmv6ZmF+bAb615+EzqwZdyV5lijt7r07EpDYH+gu4etBVA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUMkbvfkWNQDQw14L1An3fgspE94RIB4QJ+z7YWfmXFeNqqRRF
	JXhAk52K29BFePMNFqlCTZdJzIveYFjlKPuRP4ZF4YI646dhSO+qBz7zvDIzKj4DhXgZnVQ0CtN
	RNKH8JA+cDGSvtgT0HqxdmSk0fcdIGyVY1Zr/Ppa+QbZZQD/tHcraZk6q5IY=
X-Gm-Gg: AZFdTZd4hotqbyyCOrl+sYKEMQ5moKs5bE8K34r5fDKcR4Ocqb8lJ3kh8NjSBUeMDlZ
	QtDY2N7htjtsuKj9RJLqDWspPOI5FnOv+RkqsXcL79sExFZGT/3QGvx2A7GOHLomaLAhzrGyS92
	Eu68jd1ICVSZp1R+snwNWLr1HPBrVU7Poz2gW72wMJ0u8cwxdNS+FCY0DMZ9+/tefWfAZ6GtWdA
	KLy+I9wUXms7/ybouF/qBbSFFOoQ22OmfS096zLATvTgIR+dIS7i5BBU8cvOM1m7XDQJTOAFOIc
	fMM8ZPbn6qdjBsIq6EeOPYaAAk5GAhmB3gpLJWK7YWSMIf32uV8DK7mldsJMZx6TlM7lgDkWnuv
	uuzqoR21N2Pkk8s1aSCUdw8Ov/SwPzgqM7R4pEc3tA+Xx+vMQnZGEMNf+XFVjOMsm+gm/bDoIpg
	ZnxTwv15wrPtpD
X-Received: by 2002:a05:6102:6f09:b0:7db:38e7:a6f2 with SMTP id ada2fe7eead31-7db48ae3123mr2903977137.1.1796919609809;
        Thu, 10 Dec 2026 08:20:09 -0800 (PST)
X-Received: by 2002:a05:6102:6f09:b0:7db:38e7:a6f2 with SMTP id ada2fe7eead31-7db48ae3123mr2903957137.1.1796919609226;
        Thu, 10 Dec 2026 08:20:09 -0800 (PST)
Received: from hu-yabdulra-ams.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f151fsm14497640f8f.39.2026.12.10.08.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:20:08 -0800 (PST)
From: Youssef Samir <youssef.abdulrahman@oss.qualcomm.com>
To: mani@kernel.org, davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
        pabeni@redhat.com, horms@kernel.org, willemb@google.com
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
        stable@vger.kernel.org
Subject: [PATCH] net: qrtr: ns: Increase the maximum lookup count
Date: Thu, 10 Dec 2026 17:20:07 +0100
Message-ID: <20261210162007.2679571-1-youssef.abdulrahman@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-GUID: o7kJPeMDk7kr75GhNJoJI3-jsrISJyPo
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1ad13a cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lEZcicUrnMNybyKWiBAA:9 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NCBTYWx0ZWRfX+xXEKGp4+8Z3
 ku6UPCniuBDJXYwh1V/rTnbS3Jvk0+HacoxZ3DFz7pE6nlyuV9s9ICUKzyoYfYzTOq9H5pMgdF0
 kdmQ7DTGPWdh3ho0kaY3IQN7pmT3V/A=
X-Proofpoint-ORIG-GUID: o7kJPeMDk7kr75GhNJoJI3-jsrISJyPo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NCBTYWx0ZWRfX2rJouhSbl7rc
 /H9efE1TZYFgD1hfSb5TsV22+95EnEv+M0HyxPldCo3kSoodq+R/FIuGi7ZG4+4Iy6iZWrjCVvJ
 wAMWFofH5cXt4UszuJ9o1GecMdQFRRSCLv+0n+I1ZeGxy+yiwvw6PwtAF31GeDuvPDMxiwpr49+
 vuLc9yrBEvPhd7K6B4v+F8AZIjo5tcBmrs6wtNbvJ4UIg4ChcBpYwybbEDAV7FLxbE5O5i8I2yX
 rT+gO+aeQ7XYiQPhNO03kRBAKb3faGfWccIr/XpPQYTiU/lKCb4E+eHJJXFX2QvsFSU2iuH39J4
 8LVia7DSKiKArRcxrFx6sUp512Huo6mPNtogzrxm/GZokZrf9KzXmpsALNmkelRILm0YJWihcug
 sL0NN2o5d8ZIO97k8MwjG59vcBKCNH8uG7v7A+IqRayw8cW5xumtULKtkZbS4AiPs29nibh0P5w
 ro2fYaIdP5f3AEd9bXg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100064

The current maximum lookups of 128 is not enough for large QAIC deployments
that can have 384 concurrent lookups done by the userspace to look for the
advertised services on each node. Increase the limit to 512.

Fixes: 7fc1c937b6b3 ("net: qrtr: ns: Raise lookup limit to 128")
Cc: stable@vger.kernel.org
Signed-off-by: Youssef Samir <youssef.abdulrahman@oss.qualcomm.com>
---
 net/qrtr/ns.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/qrtr/ns.c b/net/qrtr/ns.c
index 8209573221a5..3bac0e569612 100644
--- a/net/qrtr/ns.c
+++ b/net/qrtr/ns.c
@@ -78,7 +78,7 @@ struct qrtr_node {
  */
 #define QRTR_NS_MAX_NODES   512
 #define QRTR_NS_MAX_SERVERS 256
-#define QRTR_NS_MAX_LOOKUPS 128
+#define QRTR_NS_MAX_LOOKUPS 512
 
 static u16 node_count;
 
-- 
2.43.0

