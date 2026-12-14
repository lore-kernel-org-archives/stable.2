Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220789;
	b=CB/18CD8moDoF5S6MJptuajML+KXSRrXRzuImz98pft04T++OJZg/XVGqsT+Dj92M1b3
	 bQKvm3CR+qyAu9+JYZElN/yRjebfeuz3QzzkYXlrboI5fz6CTVUTUIh+tOG2V9jjlEaXV
	 3MaEHc9Uivd1XSx5uNXNDg4YszjbL/3Ji2FEdEOYwMHJtURBjXy8SZyORpMckHQDuwRYW
	 3gdbAJGOdPRpCwBHblPIlPdtq7qcpcqMS7O416CsVEUZMPGmP/67MnPql66FnK2vEc/Y0
	 Ofdw4qzm+OaqPwfnnPJaC+HEwo/HSNRFwJUJ0woMctJFtBlQtz5wNkUTmMaoPYVcnqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lgRujLhM7aR6VRvSTbk9XkBfkSIfH/eGE4TngqXpp1E=;
	b=aBWP1OlemfpL54FdgG5zzH2WMQxsjKvxo98/Zj1d02cvDhFRdVxcXNIdDxVXadAwgXD/
	 wKy/fU/wulw2tiJrf6uvg2ZbOOH1XOr67UPeZe8P/zQFuqLIIScJ0RUYrG+V+iqGKkxQa
	 tfbebqNRYHYrePwlnY5cirHAcTw1O0H85ZfsBfFR4ylaozvjdwm205HzaATXxoumdu+Sg
	 ep+k/iyQK1B2+Xpq1zeqhRhGrJ7rvkxaoBbRJolxcwiM6Td8NXsd2XpSoLotJW6+T167q
	 jeGM+FUUbCW0EmkeEGtPbPj1evaY6mCt0sU3eBMzVTNWA29P2m1CvHiQRoZ4m1fTKXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Z8/avGax";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CgwFvYvN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB007606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB007606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z8/avGax;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CgwFvYvN
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3f2Kl2286833
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:59:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=lgRujLhM7aR6VRvSTbk9Xk
	BfkSIfH/eGE4TngqXpp1E=; b=Z8/avGaxPYf7i/fs75JxOgAN4CSCHd/dw3tmkU
	mnH59LmqLh/VrCZPNS8y8Gd8C+SDzifXX6KYc1EC9IIC7Zouho/oLgLur47//la7
	y9dbhqqd0CP5D5RKK4SN/9i16Xqa8oHFtlvdPN4IvooYog/4tylte0fVc1QMlgEi
	dRdOUO2EiGjj/IwRSksmuSIqb8R9teZz3N+hRkCFgfS+Vebsi17GdIJlcnLKGmCC
	ZiqjxVRZoU5/k3lRgl6Wf+Ao7kAnq41tRbsqCTPprDNHxXoIfHkkUF5WxHfcNHWU
	CsZot8H1TcRJpV7WsGDtkXiVcHCf0daRW9UFQeaEQi2me9Ag==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq49ah-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:59:48 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389cc5fdf42so248218eec.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 19:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797220787; x=1797825587; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lgRujLhM7aR6VRvSTbk9XkBfkSIfH/eGE4TngqXpp1E=;
        b=CgwFvYvN1wmPnPxcaOQln7uNMsQLO4MDt+qG040UhC3lRMw3Ldy+mvSv0WjRIHfTFt
         slaxvAa05XxBNMvLetZ7IOyaFuyJwsA5gjfzpDEc7Oe1x/s1NAbq6ewcaMF2HGAtVNwh
         1cnKHoMW26QStoBAPi/D9n60mUxBSHlxjlzUrNSl46uQY0Tj+yh8HT8H7ti141yEYlgW
         18J/8jjq7l+pxJVPxeaV6tIYpdqWiLJuUxycPAHqVJ4BXaPQjNSjquT8d5ITaQcHjkXi
         P5aBMCj2lFss1nJFMQyJkEgF07vN3OnXVfo0dlPjnuIq54F6tkXlXkPqdrRgRNXLaH5z
         rn+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220787; x=1797825587;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lgRujLhM7aR6VRvSTbk9XkBfkSIfH/eGE4TngqXpp1E=;
        b=iumAfnPK3G1nOYb3iBADbiS81HMCzVThlVZQ8A6QyE7ArNabx5rTA2uhnWHoFO4pUT
         Amq99PGFCKPD2wHN+o02awWv3e2M44mHjmSkGQeJnwUGhPH3hmtIqPz8zTNIzhm223uP
         PSjT/EYKFqri50c9fw8IMLjOfPndITPhwg0FtjdnsVbzEgoONQpqa+DY+CHdgTMyYp4Z
         2RMcoiJm0gxNKh6PfUfQlJAu0sx/VlUACINufTrIGiNKDKkKEO7C8k3qvF/G2HH81/op
         ichjYFWcYa1AGN9xokbgZXaBCVnD6oaHyFHoPOesw/HdsF4nT3GyOa6Mak2OSZqP+MlG
         QM/g==
X-Forwarded-Encrypted: i=1; AL+hErFV0HBoVNDzdjWFE0Lxztdqd9Rngp2DidQrUtoZpPLqSQjaMYwwdwtz1chu7eebS2R/6TprPg8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHafGgR7oYVqYRVl6hH8pvTgfJw4D9UqdP4iLcdizXn/saqM7PS
	6f3UYsUrst1fX+oCX/UgJ4NHUfRF7B+5+nqXYWPw9P8EQCkW0Q0apZoNGTJtkEnpSZNiNN5DsCn
	VU5bLZngVgiVP7tK6PXI0L2JrsRFDCM+hZazFCA0QFTHPi2E5yCIHt+weVz0=
X-Gm-Gg: AZFdTZf18J13LdzzHTcdnq0dGE86IyxE371XdJ2uAZPBVBOI3SnSW7WRn6K4P+A1BN+
	eI5NeqjTaph1+KOuMQLsyDppUXFhYRMx2DoeaxxYolnfwDweZPdEfiVSXaBvzkda1+8pSZOC9Gh
	ALi4zMxfVyZZtI88CeupdPHOSC10exGs//qE5YF0YErZf0ArVmZpLobC7XrEerb4srAugFYcsBQ
	SgL9jKaJ4QbJheNmD+mF/ae2E5+w5xw0+K3YIB8r0bV3iCHjXk6Irj720aWcD0zeZbY9+RGF46I
	tuLZtkJ54xCxcrkw7FgSHEBWFSsVUnZAGByT+yLWlSS9sOwvU/eOJN3uY/au3tMJiDrQ5NP/VOY
	zIyQZ4lglguGFM+ZHyE45HG59GpOiC6mDPeLBxfh2/2yZUOGOQkFJgsB242a9A746jSbkZecUjN
	2LpydFCjpVj0/b/lWiD6yD
X-Received: by 2002:a05:7301:78c:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389ea3ee7b8mr11686583eec.0.1797220787290;
        Sun, 13 Dec 2026 19:59:47 -0800 (PST)
X-Received: by 2002:a05:7301:78c:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389ea3ee7b8mr11686555eec.0.1797220786798;
        Sun, 13 Dec 2026 19:59:46 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm41139905eec.18.2026.12.13.19.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:59:46 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Subject: [PATCH v2 0/2] Bluetooth: btusb: Fix broken HFP over HCI data path
 for Intel controllers
Date: Sun, 13 Dec 2026 19:59:41 -0800
Message-Id: <20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAK1pH2sC/z2N2w6CMAxAf4X02ZF1EgSf+A9DDLsgM8JwBaIh+
 3cHGl+anPT0dAUy3hqCc7KCN4sl64YI4pCA6prhZpjVkUFwkaPgJWvt69q1I9NlpqXSPNcFQrR
 Hb+JqL13qL9Ms70ZN2/lmdJYm59/7qwU371dF/q8uyDiT2Mi2ECd9xKxyROlzbh7K9X0aB9Qhh
 A945B4jtwAAAA==
X-Change-ID: 20261209-fix_hfp-d94dbcd06d81
To: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>,
        Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zijun Hu <zijun.hu@oss.qualcomm.com>, stable@vger.kernel.org,
        regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>,
        Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>,
        Marton Toth <marton@martontoth.dev>, Jens <kessmeier@t-online.de>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfX8pqq7AtogDlN
 S+sinJ7Vpt6x6GWJfrBYgFCmiAQYo1jkZCVwqZbm5K1M6/g10DxgOxQaVn7xE9aARVpzwjYeQfq
 ZY8/wiNsvjV8By5ZgFdz/rT3E47cDHiTkpg15dyKFEEqXOL8TLlhnEUVnez+mObzRzY7WMElVrX
 NOCKk+OmfdijX7LudLsRl+rb74R5/iV5Fj8XhTSpZesuD86Wu8O2ZTsw2IzGKNLMBI1OBchBGVA
 Pv5i4oov+EVs2/98tygkm+dlAHIjTdFQSoTPnT7W0BBuG7OQHU5wsyDwOT6CtVMPonic3VFXWTt
 8QVusWkrOojsd3lRk20enRCb+nQzaK/ME75/rBF4eHc4lxXGAdV3lz9eC/Q7ArD+heEQQaVU5qu
 AmlQRDa3/0uRmI5/1uVboC5epxotrpF5bKfB+IbCHyw/3Al4jbWuNSo8NUmtFCrb58+GrQDfwC3
 sJWtt/IBj8eIDwZdQzg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfX1VlDDHqtMlA7
 XEbWEVfq1plh+tqjiBKDYwthyawmSRuWTqh9nOj7WSdINs9O6PeZGkyk/7jPc/aEW0Q+5hebuMc
 pvORBqpeIY9PNo5dXO+zIL0KID2/6JI=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1f69b4 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=kORdjwJBanyN1-aTAjMA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: S4F99fQP7Xr7FF6O302bXoVc8BTbQzQT
X-Proofpoint-GUID: S4F99fQP7Xr7FF6O302bXoVc8BTbQzQT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140015

This patch series fixes the regression that HFP over HCI data path is
broken for the Intel btusb controllers with the VID:PID below:

  8087:0aa7
  8087:0a2b

Fix by introducing HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE and applying
it to these Intel controllers.

Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
Changes in v2:
- Only set the quirk for the reported Intel controllers (Luiz)
- Link to v1: https://patch.msgid.link/20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com

---
Zijun Hu (2):
      Bluetooth: hci_conn: Introduce HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE
      Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers

 drivers/bluetooth/btusb_main.c |  8 +++++++-
 include/net/bluetooth/hci.h    | 12 ++++++++++++
 net/bluetooth/hci_conn.c       | 10 +++++++---
 3 files changed, 26 insertions(+), 4 deletions(-)
---
base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
change-id: 20261209-fix_hfp-d94dbcd06d81

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

