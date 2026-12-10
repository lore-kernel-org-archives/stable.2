Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908069;
	b=vcDDJ1NvdEUo0GTN1GsTssKDkMBSkYwEtCoEHamGYGr6vUbUXTCUh43lUqmwQeMpoir1
	 wsuHpQH2+u+SojZxeGiQZncx3TPfdbPQiXINiIlX2jCYxDRTF+lbcm5qmpssk83Ine91L
	 auBu4hRbALS+hucjQW4G5t/pXZEmILpmmEI0z9m32NQZI2hXCGQ4xpDmA4DdeVoC38/Z9
	 gTsDEVQJWsCa90UhLO2zfi86jeA1xP2UgJdv2TwiTgy/fQlEKyrgwIWt+m0NSCIxvGI/2
	 P1tDjvp9gsbZOXXQp4i7/MD/pT6ULehxz6p2xpaBXDOhQehAJB8JH68q+EIA4nfKg8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=29ArOFwI/mDFBj7aWTHjjcEr4ZuTs6Jp8b6gBFhtJVQ=;
	b=PXVOwN6e0a12d5IhAmPPUOiBhFR7LOrrbaNdgToFkqV4jWwp2p+V4dYSGf93hWZ8MzUk
	 RLkzPaI/d/vU6AR7veupHwUGmJmKYbIBrze/CTTjSGY7kxV7DpZWFSB7Fa10+SmbTVUgm
	 G42c2AgSZ5b3ATGOCJecdZaII4y997kKv7o4XZzRQkOYZ4iUtKhvYFAzwlK0c5Q9w68p1
	 PE9+sbIro2+YVjBkmbRF9HmXKqLD/no0g6YospvaGVj/CWRRh70YG/I1dDyngPckCQJMS
	 2YHqp9Wlfia+oWpilBKK37MuoI/pkENwpSgGpCcwPCDxCM2bELcvF6N4nws90e8O+lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SEsSPEyD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eyoUT2PB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2039606A338
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2039606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SEsSPEyD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eyoUT2PB
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACagYu097756
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:07:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=29ArOFwI/mDFBj7aWTHjjc
	Er4ZuTs6Jp8b6gBFhtJVQ=; b=SEsSPEyDWEmsjQNVtYjH/r7scLQaD7mktPX45t
	3UmE3hpp7r59jAlIojqrVgHcpnshv+lCXLMcl90OtwquhvwiQiXLcf+lqfTPyXF0
	a8kKwt/QEo6MuQgGWPop/tO+QFIKFF6SDY1/cbusOY4t018j+Jihzdl69+eXKZAP
	N6N532qpwa87LMMfBHvD3na4zqn8wFHFA60QRH15/XhtFwybKZau9WhVONKfF+mN
	oZiQNpejqzGyWVfJ2dPuxN4JeWZap57eorkNxQnQRzSLrrQVkdE+x3VuDSIl5rbz
	rZnYNWkxK9vATxYg7MftfLU4ctGwujE0w14mxBbQPWYsIHRQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqngh9g0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:07:47 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2dffa1186so359332137.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796908067; x=1797512867; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=29ArOFwI/mDFBj7aWTHjjcEr4ZuTs6Jp8b6gBFhtJVQ=;
        b=eyoUT2PBqt2bPKjz5H2u8MZmEo8JMeTXsSMSAxG6or/JEnOobzSAFMLXZzzggt7wZh
         u6CsS76B9BOWYT+pb+1qm3t62/LzVhVK6YKHl8sPt48K1FfFXlZFLrtgMp6CeCxX17ao
         LnNNkrdzvOj3NW1OvwsWcAweGPt3qyxBEEBm3YIgck3rLBBZN0g6CEBOjLPEhR1AV7f9
         Spw2rxXsJytey6XduI7evi4xAsdgNo00dHS79iTlKpHiCDJ/X5/1RR0EAn0+cUfB5k3Z
         JgC6u5A3db8kczIRb2SQD+C6G9m4BNeEjtCq5hmXttSNDkAqxBwX2VWZzW4T2jh0atfm
         ilwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908067; x=1797512867;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=29ArOFwI/mDFBj7aWTHjjcEr4ZuTs6Jp8b6gBFhtJVQ=;
        b=r+NE5dpaAKrEcknQfc0vTye9E8hhWLP0Y+sjb6KrcyTCk8ETb4+26EtmFkaojLPaCu
         /wmc61cK8zhBRKqKzLFZ4zYQUDuHcTPQlcCJl9la3OIdud2+JXM2HbsAiESG0VhZEh4w
         pWBtZgFu8H6aiavR02kec1m191X+KrJVsbfpjpc1TrxRLFs6CbWLR9Z1yq6tidpoZZxW
         gai7m/or75IpZjXNlds/DbZiKRrePsGWyc8kUDMwXluoVHB+THu2vSod0HS6jkQGVymu
         4zB7VodK2I67UH2Hh/d7l/qgn2notUEhFa8Q0oIIrHLJUZJ3OepoxadkOGPf5aH30Ubh
         OzYQ==
X-Forwarded-Encrypted: i=1; AL+hErE2enL9or1hOVYyf8FGkXb95UGr58yLRSQB+tFJQY3++D40j8bnYPnMvDTzm1dzoSQHmNcQdfs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ5FMPk1PzThwfO3GAUvVQlqcvvTEwA6ry0+8ypMZ7ma8OBjtP
	P5OaAiTQNvj9EwL/A3j0tffYNRxZFFtZ3Wovw5nJJurEQo+5aGq0YsBvbbY7zMZFnqfp8297End
	43pNVv//i/XmBtrzirfIVZJfznvLWFuzlepiiCof54jeLWNIboijtEVAnXxA=
X-Gm-Gg: AZFdTZet8nyy6b/p09zuuqfPFENxZNlADmEea2pRBeENTI/ZEn3HylfQGpfI+Dd4y79
	yY0ONuhudg5nVb0TcRcuv03HPFt4AoWbn3KPWvPXrHV8FdVEdbaTh77Sj7q5SaBElN7GhzhHDJW
	u8299r7HhbaOcNFMYg/9WheHiRK+LmfPL70921AIO02TyjyZdlyyGK9jMOFHmz0KJQFRiJikBgm
	ymia75FQqyMwjNejzDMCLGLrreFv7WgZIX9Ox6FxnCkmlAafx236JaVJqmC7ZffUSWE3PRnEIGj
	NQA1o2+yJSfzQYpAUcHVOzLzJaO5kWgXAqN0mrTsFSnFrEcnqcI8vcvKt4WvMjg4lzECl762bOD
	ieLBs59uoUmpLNDFPEdsj/sK9Ay2XQjXpzOqTi9tIHPZb29MAc7Dm/Hs=
X-Received: by 2002:a05:6102:6046:b0:7db:dd6:36c3 with SMTP id ada2fe7eead31-7db48f9822cmr3086067137.15.1796908066455;
        Thu, 10 Dec 2026 05:07:46 -0800 (PST)
X-Received: by 2002:a05:6102:6046:b0:7db:dd6:36c3 with SMTP id ada2fe7eead31-7db48f9822cmr3086022137.15.1796908065363;
        Thu, 10 Dec 2026 05:07:45 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1fd426ecsm19626195e9.1.2026.12.10.05.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:07:44 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:07:36 +0200
Subject: [PATCH v2] spmi: pmic-arb: Fix the driver data used by non-data
 commands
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
Message-Id: <20261210-spmi-pmic-arb-cmd-drvdata-v2-1-5aacb99d9713@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NTQ6CMBCFr0K6dkhbAkFX3sOwKO0gNZZipzQaw
 t0teAEX7yVf8n5WRhgsErsUKwuYLFk/ZZCngulRTXcEazIzyWUjBJdAs7OQpUGFHrQzYEIyKio
 Y8KwEVrzlTcVyfw442Pexfet+TEv/QB33wT0xWoo+fI7zJPbcPz9JgACJNeqWV3Xf1ldPVL4W9
 dTeuTIb67Zt+wJDNeg32wAAAA==
X-Change-ID: 20261102-spmi-pmic-arb-cmd-drvdata-fe9a1e308063
To: Abel Vesa <abelvesa@kernel.org>,
        David Collins <david.collins@oss.qualcomm.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dan Carpenter <error27@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2158;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=3xWhFC8kcNvuxKqHM1HIwvf2orrJ/neJn+nglZ+5Mbo=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGqQeHLN0R7ADk12xy2Nfjkcph4YGoN5x7g1zs
 qmLXDV4SnyJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxqkHgAKCRAbX0TJAJUV
 VmfzEADC4bJPQyyJhRwarWCrpmANiV0qxvytZbIK5k6wV2fTUSsRnDMv+Du5jGtnzmPQtxK/xJ4
 hgDH1uligRvEMwnIOMmGZ607LZdXOyLuVd1GZ6uA/zoAhOmjMTEuRaE02MAl2EXYVk9thY0JR/8
 6vCRI/bUYPj0c5Hvvbd59luahJSChT0kEJ4qF/DAAEipWajdqjDENf3Z6rUsjSNvQzaqbsjU4LT
 RljQt9F50meG3NFKNH8Nu1F4a88oWe6wEw8dIkhaUt6YpuJY5WfUTA6o7j48KxMJY/7opP8a9vU
 qyOLbCIQu7WrkciB10W9qeDGFzmreXjcXlzsAVF5QXZ1xbaccj1Yc10VndWsps7RnvWWG0/lc3E
 GW6qd3ZfHy0F8ywEi8AoOHj6MeU1jMPHGm7itMgrc+5PDbLEmnFANCHIf+ee8z8D5QBvMagNPLV
 M6DOwdj9XfvkQ/+1eiSSJZrQPxkD3yQVDxPZYBxhkg4Zo+VpEGZcsrVrMLZvJxZtGMAUmC0Yi/k
 za12ivMC0sCdtLxvFiPBI8ieGrsVj4Nx1whNCb1FqLuyPY087acOpaUkDzeG+h/O7ec5evFBnij
 9mDBgl8FWyr+Cp5vJz57+gRdOBHKK57XPcNkNWjP6Ulq0nMkE6fuwTTh7TrLpXzLiuGRPjdzWxO
 Ygs+sG1gfAdyCSg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-ORIG-GUID: NpuEZ9-GwMnh_i6hGC05qxV8BUknxJGr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfXwG9oxxNXWJvS
 QXyV6ATgIaVaQY30qerKz6cwWkgue9cVUWYO2aRDPvhPU+uhCkbiARfV7FCZtq15QIainKRzwrU
 Lw0HpZTz2oU3E62L5fWfEHHyjo007ySC8LI+m9Ml3PaarnqGcZZ4i0aoM1qzWpgmKUWhc60BDfg
 SxOuuwW1wfQLNhU0QNrqaybbbSN8SrAGUdT1HUfuEvV8k33y/xaMjtj8bfNYb67I1YihdMH0TYj
 /vKSIkaSHOGL3wEMvECHiYSquCGYblaE6Pr0PJZEaENogDwhiwd9ggcUtdRTIoy8XjYqC0l/Evg
 Fq7FjJkunox3TYuOgD8u+Om8NJm6I3RGN/VQluMdTmyTiZJ8+r5y0PWRPU8KPhGRXJniNkXWVQb
 9sZO+W97wDECK1xPa1ei8Amd2iYsrX4RcXKdVvqPifnBOnVfia9tYjRuyvPPAQ14gyMY4w4Nvqr
 SsqmyfjwheZDvNDCujA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfX40VRG6Urz5fI
 BzEbNtDxMNpGkOSgC7RNOzuSmUAjTVUTMF0WvJoCcfIFMo91ClLikWbuit+r1ejhJFEZbSkQrIE
 t9TmnWrnNqETBn53c+pr07oaIPfAT/o=
X-Proofpoint-GUID: NpuEZ9-GwMnh_i6hGC05qxV8BUknxJGr
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1aa423 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=c92rfblmAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=IpUHLytmkc9unzF9JKsA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
 a=GvGzcOZaWPEFPQC_NcjD:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100052

Since commit 02922ccbb330 ("spmi: pmic-arb: Register controller for bus
instead of arbiter"), the driver data of each SPMI controller is a
struct spmi_pmic_arb_bus, which points to the arbiter. pmic_arb_cmd()
was not converted along with the other controller callbacks and still
takes the driver data for the arbiter itself, so a non-data command
reads ver_ops from the wrong structure and calls through a bogus
pointer.

No in-tree driver sends non-data commands at the moment, which is why
this has gone unnoticed, but spmi_command_reset() and friends are
exported for any SPMI client to use.

Get the arbiter through the bus, like the other callbacks do.

Fixes: 02922ccbb330 ("spmi: pmic-arb: Register controller for bus instead of arbiter")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-29e1d31a-8d20-42c9-a5b3-41a90553d799
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Prepared with help from an LLM-based assistant.
---
Changes in v2:
- Rebased on next-20261209.
- Picked up Konrad's R-b tag.
- Link to v1: https://patch.msgid.link/20261102-spmi-pmic-arb-cmd-drvdata-v1-1-2e5ec8035b85@oss.qualcomm.com
---
 drivers/spmi/spmi-pmic-arb.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/spmi/spmi-pmic-arb.c b/drivers/spmi/spmi-pmic-arb.c
index a7293fbec729..80107f5e3579 100644
--- a/drivers/spmi/spmi-pmic-arb.c
+++ b/drivers/spmi/spmi-pmic-arb.c
@@ -448,7 +448,8 @@ pmic_arb_non_data_cmd_v2(struct spmi_controller *ctrl, u8 opc, u8 sid)
 /* Non-data command */
 static int pmic_arb_cmd(struct spmi_controller *ctrl, u8 opc, u8 sid)
 {
-	struct spmi_pmic_arb *pmic_arb = spmi_controller_get_drvdata(ctrl);
+	struct spmi_pmic_arb_bus *bus = spmi_controller_get_drvdata(ctrl);
+	struct spmi_pmic_arb *pmic_arb = bus->pmic_arb;
 
 	dev_dbg(&ctrl->dev, "cmd op:0x%x sid:%d\n", opc, sid);
 

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261102-spmi-pmic-arb-cmd-drvdata-fe9a1e308063

Best regards,
-- 

Abel

