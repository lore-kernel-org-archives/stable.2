Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967069;
	b=iveJUOJ+V/f72HRBhxBvfP+pN6V9kd2pmP9pZSQKElLbv3JsxO3wolcM9VjvS2oCLFiN
	 4TMyZ8gIxXqH8LeaJOEW7lEjsZcX1wYFMVN+V/egHTUX44yto1oQsiMVj5S0QgD1bgzKg
	 DuYmZegd3FxrcgwFJKlFge8CEHqlfQfkqZiuj9I/QhTDyEYxSdfiwRPRyRXgagL1DaOk6
	 1XK4LPpqm9SnB5v8mF3KjQc6JzjZAdWR5RhU5qWZqGaEegr7HsWG2MlFMgROPEqB9Pm0T
	 9t8BaIoKlPJxwVJclFdxLivuR6MDtHM9tCstLav9SkfSZBFkz/cIaQP5XXzhdAphVSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DTiTg8v9JduacEqYyzNpcT6WJXS2Ce17DMX3zpr0zgY=;
	b=1oz7NJpfZiT2jD5gePA81hpgbQxawLq7j1P9k5CsQyAC9v0j8d27Swu/WFzeiRpVY3IU
	 ml65Qimf1VSPt0T5S1eDsB6jwTzRELUU/xkSPvDobAotpbcpBemlq0vi4rdnxP28wFd23
	 IVqnzWlXBqKwj8QLIxeK+zVUfEY5OsjakQEEB6wHU6tAksHf5arFHR5GxVpVRsAIlzOEz
	 1KeuEADt7/R/o2eLBCab5T+wcqXWRLo7hC1aN9xIZeVBfx6W7wpWe4DIk939hyBCOhe/X
	 Xa7CDhBb2iOP4apsVmWJkyi5ooIuE9zihXfzYnPsAsKzXUplYcGzMN3U1ntAJXZG3kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MhRalblP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GlXkIsAm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D49606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D49606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MhRalblP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GlXkIsAm
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uDWj942996
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:31:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=DTiTg8v9JduacEqYyzNpcT
	6WJXS2Ce17DMX3zpr0zgY=; b=MhRalblPUmafDCTFeRTQc69QvgS3jwIJImMcVV
	PTICflSvI5xVeSkhU1MypQ8RooXgoXFwKFuLIzAQ0W0PRbcpGLy5eEebCnJ07+7d
	WF93CcNaISwqG215rDL2ufWxCW1mJoIm+iZTgcTMVvnNWMGNA0qaPIZqHwvu+McD
	0WEE62q2ieBHjpQ2K546cG4p2t8PkwS3RAVyTNb97qR0EDFatNH4mrtQdhc80lUd
	OhtUHsaNiwU6yAf/IxECxgD75onnpxHwgNu/ydRbiA8MIUTBC2miSPxyjO7oJ0sy
	KV5+AUfkb65nFWCY73o8cBtysKdTGFuVDOKmXUl43CSYSb2w==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s4gk1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:31:07 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0df40762dso42104b3a.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 21:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796967067; x=1797571867; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DTiTg8v9JduacEqYyzNpcT6WJXS2Ce17DMX3zpr0zgY=;
        b=GlXkIsAmlqdJV17l5/L9jOaYbG1S7I9dz8NNT3eNFM3AgVPZuWJ3Ah/V/b6HSKKur1
         8fC4Uebq7rZwWO9PtfOPlg7L5f7f7y1QdKOci9U+56VvslzTH80U/ZCRebOdrCII1Y1P
         dch+qzKZ0r+yOx3jiRjNgzGyqp45j0q/Jjxsc8dX43ptZFq9ZoHaoA/C7+HAzZFc/oql
         eE95zYJd9JpTdmsKgiPXU48wwO7dkjDD08w3DlJHreonssNplciQSkIAeOFMEdgJL4AX
         jsyoFnk2yEhzlfKirCTTmnfA0thtJloc814MUT2iZHOH6s39LUoXBhv0To5d6meT3kvT
         rrog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967067; x=1797571867;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DTiTg8v9JduacEqYyzNpcT6WJXS2Ce17DMX3zpr0zgY=;
        b=MptzrvXytS5g69h8gypfx+7XEDcCxvo5wTB5C29XJ0KEUgBbnvnj/3+M3FW/drY8iq
         LiO8C1RR25VFVw2jsbX0lwJgd0pTtquN65oPBdUlY5P77w4+BIt/FQYQ71HUKP7gewQR
         RCW52M/TfwOuUAN6h0cGHjIztQ/98Y++HFsUhQaV94ymILFimWcsq7gLk3pZodEnO0Mj
         wVBHpNSFHVydNNqoZDLc8NusRLAEPkULjKOPZcEVbmpShlFUTbWF/UrpKqdOOKUZU8xD
         qaDAG9B3t7VVpSJ2R+b/TYwqI20Lwh38tNZHHEy/f3PqPLhFwVQ47GG65JdMlZhgTAz0
         M4xg==
X-Forwarded-Encrypted: i=1; AL+hErGiLpXt72+PMnGGv1ok5YI7sbyxWUojbHhxq0YYrzgfcA7P75Zaha3g1J168xifM7PTd71WFNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjmvYC4MmSnd/Os3F7gBRi+VvPD9RdznAjos/4wcYwXymqDeLk
	rFj8WghttM1niFYCnfSbI2jInQj+QlRDKMuopNMX6FU7YuBRmCDnQoMHrrNwyNDbKr0lL2wh4ci
	m4usz2Q/ViCnYPG56RMIwr5+hddLYM3IRxPoUFgqPsP1KpFLeawQ8qTM1qPY=
X-Gm-Gg: AZFdTZeslbKuPD1AXqgcFRFBZXBEmn+z0+KxpL9JELQcB5InLgduUt9FBMPwoZ8Q0Pf
	gD3E1D4Fx/uPAjQXm/Z7wVe7j/flHxf43eaTZ5+PpQk0r47W3KQ1XplrEVQrgi/nyGR6FR96FJd
	S+xMWS0jBCQz9QctdfShUmgachJSl3MXvuKezAYx4S7TW2gTdKN+ML0KAA51REP8h8A5NQB4Va9
	l7KYb3U2rU4E7zqvmdBkzkZMWskvIM9HZ6bSJXz0Fns8BMzSMbIPgkn3vpa3x7jO6HWcTY6csWa
	KDzvhiRteRzFZcx6d1iGotkbzJHsv3sS2zXFUJLcQbxnrMg8lQhYvxQAcwHFUaHTubxjZwUUZj5
	Pv8DpCJxQg0EBHMiUhMOSJBTJ/6aEBQZeZ+e0xZqgFPWNXDawC34HxhCOR83YhVlFk8Bh0Gaz/2
	nCw2KEYe3k+QD4MlKxc+Fq
X-Received: by 2002:a17:902:d2c2:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f47b4caec2mr26735605ad.0.1796967066706;
        Thu, 10 Dec 2026 21:31:06 -0800 (PST)
X-Received: by 2002:a17:902:d2c2:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f47b4caec2mr26735255ad.0.1796967066273;
        Thu, 10 Dec 2026 21:31:06 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9763basm7959925ad.13.2026.12.10.21.31.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:31:05 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Subject: [PATCH 0/2] Bluetooth: btusb: Fix broken HFP over HCI data path
 for Intel controllers
Date: Thu, 10 Dec 2026 21:31:02 -0800
Message-Id: <20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJaKG2sC/yXM3wpAMBQH4FfRubbalhZeRZLtnHFcoA0peXfD5
 dfvzwWRAlOEOrsg0MGRlzlB5Rm4sZ8HEozJoKU2SstKeD670a8CqwKtQ2mwVJDaa6AUfU9N+zv
 udiK3vXO47wcM4Gg6awAAAA==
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX1jJOsobKQrzE
 Xtx2URHH6uv9D8R4RSS5wUWxLd4jzs02fjF6/0oGp8+fVhpiw8i+BWdTMDeWUXIMpz/LXHf2xQ1
 xsEv4kOyWcUw+nhZ4F/QMpsnfTvuGc4gkGDaSWv1y8alc8ejkAqFwrtkuH/9AR+fMFcfCsAO9iL
 WPk938gL7Y0Fs5xHmWIVbu5zznaxCtQiGVFznOW+k7Eao4SWcmaixnTGqKm6nvveamIjtR0LsXl
 2flNYeG1MPpMR0T+aHCjWVXhCcjIlMPH8zSKd54OzVWr5yc0rdkgGcw4TaG2lihkO75AjjENk5h
 pMonxBIHp0wSTJ2mlHxVDLC8qMeQAoTtt7IprV87blplH9vAyPN5U8yPfZXRU4sJ2nfhxoUwSLJ
 +FiTRNbv+ucF6GK/I05eOq6v81ChTMaCGzDn8OqphmkVO7BDBBXMVIwAed68WDxc3Ow7e0asnkD
 XCkNlcM8joUPP55/dnQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfXxt9VD4F+wUnf
 Pbnw4GBwClMhhrFX3LTOfeN+JAQuUL2aBEJN2ODfGAmLapf/qY0t0Hz8H7vPNwfcQFULHCtpLQe
 hXb3W/PeOcVtgjg2JinCZZa1Wg1dSes=
X-Proofpoint-ORIG-GUID: Uo3DJjdt-wL6VrQSJHyajRuhGugAcn2a
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1b8a9b cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Wo8ZT-hw9m-wPg1CAPUA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: Uo3DJjdt-wL6VrQSJHyajRuhGugAcn2a
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021

This patch series fixes the regression that HFP over HCI data path is
broken for the Intel btusb controllers with the VID:PID below:

  8087:0aa7
  8087:0a2b

Fix by introducing HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE and applying
it to Intel btusb controllers.

Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
Zijun Hu (2):
      Bluetooth: hci_conn: Introduce HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE
      Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers

 drivers/bluetooth/btusb_main.c |  2 ++
 include/net/bluetooth/hci.h    | 12 ++++++++++++
 net/bluetooth/hci_conn.c       | 10 +++++++---
 3 files changed, 21 insertions(+), 3 deletions(-)
---
base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
change-id: 20261209-fix_hfp-d94dbcd06d81

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

