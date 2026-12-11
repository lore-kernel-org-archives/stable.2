Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967071;
	b=ypTGKOvib48SD+cn28DRdZJ1wOGB5uATKzJUKwaaW1V5uVmKLJh3okItAVxOU1yUBVmP
	 Er8X3aX5a0/oa3Hs+6sgw10ixRDMPd/LutDFzOd0xqKpbO/eGXb0lxhEwxfjN+SU7KH8o
	 PwC2Ol7XElBVpS+yrMl2kzI/Lm3g/q6DUfy9mDLQgCQOej/QwRMa4ru+cEaOfC6oZOp5I
	 GWxg4b5d7J/T1sxC2R8wzSTI2OdyyoMKIJAhBKXtXw6PF2TYrXi3LOh0NFZi+JIIaMJK3
	 ztrn0yy9Gm1/wmm2qkosGgGzlseAklajtMPfyTh5t/wx3Jen0JQYxjUHIjkLxjJ382w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967071;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=D24q/6DtWAvpWZIraXwLv0ccXVHlKpGLpYDCHlfXY94=;
	b=RsEk5ibrwVk8i5um3lmIw6c+0w9LBuNh/id3eOi68J2pm+KZ+iZM30kujSp7wzpGquCQ
	 b0RefW9T6r718F35Zq9NHUwjBHDTOo90DAZwL/YRg03USRq0Fa7x2fvk9BZpzuRfLsGaB
	 MhF7m6WJQ1SKKaSyB1kAYFjkEJvCWl0LzXv2/k+Vkkpsp/bVA7iVoub7BoZaBfSIKngzo
	 6Nj04U8+C41MLIUA9QCRHlBl3exVs7q1eTxowZMyACFbFhmIpplYPyAza7YVUUU7sIdpf
	 3zbLGjuY8riwWWzF1QG5Da9AkWSw4bh81DZH65H3U5OXfxx3A/cwaOo3ipOzpBWlKlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=igU4ctZM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="bHDL7/Le";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C19606A33E
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20C19606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=igU4ctZM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bHDL7/Le
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uJrn3343331
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:31:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D24q/6DtWAvpWZIraXwLv0ccXVHlKpGLpYDCHlfXY94=; b=igU4ctZMxJdNGXZ8
	m8VGFW7PYr3VGZla2QNidbyg586c63/3kCCZsWLDWPKdpmdIhC/xPPF184VRhqHm
	T827AK2phpVSiBGfOVQGboAoJg9tC+FQ+nzD3dG+AQQj7i34JvxSD+3hn26AUVa0
	pl55ajmxs6ykm07oSQHswpc2Mu0XlhAIuZ415HOGgsIBWin0IGjA+n/UwDjFnRIE
	tDn+DObNsASfetGkTy8FpUpju+xqaAkkW6LwE0ZPnlWL1LTeFWiyjdJ5hGXn/w2B
	/eOZgn3KqzJpa9dvoEE+ngLpG6PTSZyXZk3OMCYk51CexZK/P+IiidVccszsqZMM
	rEQPPw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw16bthb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:31:10 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0df40762dso42121b3a.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 21:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796967070; x=1797571870; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D24q/6DtWAvpWZIraXwLv0ccXVHlKpGLpYDCHlfXY94=;
        b=bHDL7/LeSTMAGNbMA2ax+b+32VFL4m+EmBzShUxc3eCeNViPbIbWkltnYoU8jv8Fqv
         asaOUhhMiVDRnxQ/mpAx169zQCpBbze/ocjkIjDuuqtg6R6TRlMzQ3I+QZrUosWv9Pr0
         AxkQRTibNNc/R1i5y81yktNqHq39NERfM0QfUDiWmM83fHXcYsTDtBwVZl0/0Uu6/Zmd
         IJ/o/na8XOwofqbc4uF6U8/M5XcIaPl0max3qL3AGWjCBcSH3ZSCIyJRBw1GhCDI8fMF
         u82tHe71jlqoNskHyfxMLHM+6xdEQZypIWJgVEOjr9yE+o/8DtWUEGUgsGiXZJPH7YgO
         OuzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967070; x=1797571870;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D24q/6DtWAvpWZIraXwLv0ccXVHlKpGLpYDCHlfXY94=;
        b=xbTt3qhxoqhevF2aBw5c0lIyPJKOe/u3bE0IbA0a2oTTb+5DG1M/k3bWrvkVK7AVhv
         szkbaUmbNzD7+t/Hr+W7oBrGxic7X6jbmK72wvmDg7CuTU/CALTdglxxoy27tkMwie8G
         0LIa6PbyFvPI7z6E323Q57ZCHnSD2KsJ/XyXwwMwpIR39YYh4gw27CK4qmPjqlx7T8Ie
         4LHUm6wq8Hb/rfrtKrdgXa9V+Bo17aBYCdYPuUUVFriHrMa04k+BNSN2xEl+Cj56Eb27
         /8vVa7pHB0hEw1kNJiG8L3gVNME8geO+LTYSZcoQRSXs5e8J1xYCw9/Y+ex9++RdLVx7
         eeHA==
X-Forwarded-Encrypted: i=1; AL+hErFZCCZbOLhPEGCbMexfwPdo5Ieh7ExzlvEPswnjOjH13Afgf/6f+FqlPsgmhPwFlRQP+WEAzpw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRNgGgSfW1E9wUafq57Hk1rCASBi7Z3RFxndtYGzuYcsu3FuP4
	gmEXLMfmM92rJbzRSVSaBRNzMrGhrseNP0wE6hZGk/G8E9Jr9MSOlV0sbE1d51k05PMT7MGxRGr
	OUHgPcCqJFXx2gBw11JXFftiNBBifvTO+1jLbCenqY7Sjfv4trFC4PdVjwJE=
X-Gm-Gg: AZFdTZeHHd8nHXR/02rAmO+/AlP53gDWCfulCXepRT3+0aW88d/cGVMon9zzXzC/5XO
	AiYAPu4kDNGGSqM636bPNhyo1rtg6st3zW1dkyFnqv5tVvjBCX15TQjOGVtEIzi7F/rC03py4HD
	4rmaJcfLJzJeDgoppI71z6LpSNZucSpUfsGBG0zuTPpNPJi8UFWIqommJwevItg1jNVE8AZRAvA
	8iwYyQ1wWiaEeQuLEsny8YtM9rEAJxyqex7uO5FBu3+bJ7JXyvQFk0ccexdgW+vrc8oB/G/VU+b
	K6kSIf3BalJPOKsrwKOLMiQC7rILGqRNviRBt8bKR+LTCkg82oHm93ShAmU26FKQrF2ccox4n2n
	74GqUkAVgGPwEdrSz0IBhJHkiqNx+CB0hsXx/vYRzy+B2X2Rn36tBWIRzfiZ6dNEfM+uBy9fM6a
	KQiNwPVW4Ryo4k/vmy3aXo
X-Received: by 2002:a17:902:ea03:b0:2f0:3cbf:743d with SMTP id d9443c01a7336-2f47ba00ebcmr27583225ad.4.1796967069664;
        Thu, 10 Dec 2026 21:31:09 -0800 (PST)
X-Received: by 2002:a17:902:ea03:b0:2f0:3cbf:743d with SMTP id d9443c01a7336-2f47ba00ebcmr27582685ad.4.1796967069138;
        Thu, 10 Dec 2026 21:31:09 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9763basm7959925ad.13.2026.12.10.21.31.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:31:08 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 21:31:04 -0800
Subject: [PATCH 2/2] Bluetooth: btusb: Fix broken HFP over HCI data path
 for Intel controllers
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
Message-Id: <20261210-fix_hfp-v1-2-b1abf827d314@oss.qualcomm.com>
References: <20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com>
In-Reply-To: <20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX37SYys77JaOO
 ZuRldwbdozFREaxjFemroqqa50PV/XCNErUrsscerT0vG7z9ZSU9P9ZQd2TsJXJcVA11w8iQjxB
 kEPgMwLXvj8z6rknaOh7A4mEIzLqdJs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX27o0gjDSW4eN
 Bb4DFobrMpqyzu0YP194Sv5HxfQE8H9tPnBWPxa/WusDpGjZ3Op7hEbd4xZWzpXY3i9BU8sjDZz
 UzDnVCRfcgsKKY81BICHdX2IEUho8kSKh59PI7CgMmtALK7Vpo0vuMC2VDgPmWihkdBMwvl/Wuk
 Fxk6XgZDWb4iN/WViBJmGHofGpL+EU4/bDiFhCxS61tfDiWlPuDW+gggs49k5nrNVhLsehL9FJ8
 pPdSh60g/idt7/Uzq8igJB07gPNobxflnVIt90iPLD5iC3rohJVymJv8QkoSJjsUlJXpBVW28EZ
 F6mqSg3Ueri1zqmeydIg8Y/Mt35OFy7hVdKiUTFuw22xSIl7g00C5iYBuCSvH/IOwNhUI0wT32l
 Yrk2MmCFFhkgy5UilSQVJ9XlkzXYkkIrDRrDpseLYGjbRx4MgT2O0qRbFZrhbOlEgWtbCeX/AQO
 v3IBbO6FJ1/MfqtxZcQ==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1b8a9e cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=YfAk4-xtS184V-HfxSMA:9
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: ABEPHMFPW2Fjkgbk2alf083RTok2Og4d
X-Proofpoint-ORIG-GUID: ABEPHMFPW2Fjkgbk2alf083RTok2Og4d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021

Broken HFP over HCI data path is reported for the Intel btusb
controllers with the VID:PID below:

  8087:0aa7
  8087:0a2b

Core spec requires [Input|Output]_Transport_Unit_Size of
HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
but these controllers reject 0 with "Invalid HCI Command Parameters".

Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for all Intel
btusb controllers, to avoid the same issue on other Intel btusb
controllers.

Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
Cc: stable@vger.kernel.org
Cc: regressions@lists.linux.dev
Cc: Kiran K <kiran.k@intel.com>
Reported-by: Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>
Closes: https://lore.kernel.org/all/2026120426-presume-haven-a398@gregkh/
Reported-by: Marton Toth <marton@martontoth.dev>
Closes: https://lore.kernel.org/all/1796755965.e9e408db17dc@martontoth.dev/
Reported-by: Jens <kessmeier@t-online.de>
Closes: https://lore.kernel.org/all/8ae088be-b298-4f6a-8919-ccf81ffe06aa@t-online.de/
Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
 drivers/bluetooth/btusb_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index c18844e3c5ab..0e4c42904f88 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -4615,16 +4615,18 @@ static int btusb_probe(struct usb_interface *intf,
 		err = btintel_configure_setup(hdev, btusb_driver.name);
 		if (err)
 			goto err_kill_tx_urbs;
 
 		/* Transport specific configuration */
 		hdev->send = btusb_send_frame_intel;
 		hdev->reset = btusb_intel_reset;
 
+		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE);
+
 		if (id->driver_info & BTUSB_INTEL_NO_WBS_SUPPORT)
 			btintel_set_flag(hdev, INTEL_ROM_LEGACY_NO_WBS_SUPPORT);
 
 		if (id->driver_info & BTUSB_INTEL_BROKEN_INITIAL_NCMD)
 			btintel_set_flag(hdev, INTEL_BROKEN_INITIAL_NCMD);
 
 		if (id->driver_info & BTUSB_INTEL_BROKEN_SHUTDOWN_LED)
 			btintel_set_flag(hdev, INTEL_BROKEN_SHUTDOWN_LED);

-- 
2.34.1

