Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220791;
	b=5Bn3HrhmidecLSUEdi/DVjw8djfNF42qCbIFlvh/DTFwkaqZIPbk37R2hHB079xPgnPb
	 IrRh6DTwq+CHdM+Wr81g53TbW4vRLyNmR6VjH5izwf2vxh/fGxzqZhDyr4LjYgQiJeLX2
	 dq78qlArZY7WUN6RbtHmsDDCV4mkkA4waSasGo1HvrPcX25gL0vh5MUD3T3jZVvmj+XqV
	 tw8aX7VapjEs+7OK6K5wZIG4zQ/r77b+NpUdORhy6M7WcLpe3wIbS7Glw7mZC2vGc0bU9
	 gHsKCYbK3YlH4PO0pMix6buBk6joctnFYtnWOPbXbbV2+I0q9B+e8b89VqTT4uw+sSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OULnTVnt0doawlQi+Fm8mY42PjecEvy+/CRCCPppBFs=;
	b=svNmAYZLBQBtPN8tETZvsbqgXyU8OuTaQ6NCXE2d3UjBEst1tS4TtEhAbdkBBQ70vis4
	 sRMavtP37XkrE8LGvTyQtIFcy/MLwJye1iq5yTSkw1LGd0a76hI7Rx5Vh9ie/oW3mrcIG
	 WVb5gIWFCfGuR1WfdQzc2E4uSUGO61eYoCuqFdy+gqmXRm0Lk1U8vHITY4jY0jmaWYnhB
	 qQJenWlVH2E+U56M0P8DY1fpe65sWHMRidFeqeEcM4xq+rv6xPiVMliX48SykQXkAGTuF
	 ZM0y4pQM5ZVAMO31Xs4GmROtqGDXlymgFnuR/yszT9i62tOMrbZpyKEFI165iyt/wqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YyrznTRF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bmixqy55;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445F3606A334
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 445F3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YyrznTRF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bmixqy55
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3f1uF965648
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:59:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OULnTVnt0doawlQi+Fm8mY42PjecEvy+/CRCCPppBFs=; b=YyrznTRFkloH5BYX
	+4ow653xlgltR6AhnJDYCEOU7oAfsfrqfOqbgUkjz7SXazRjD56gYoflBI8X8lkC
	00xwSt2JmR1qmen1/omjdjNdF0bhKE8Mi/sPF4CihR/HWYyUTmH1VuEFy1DHQ43A
	A+soBFQKQ7y1t8AJd3hseHDvah6nGVsosQIp96yRR6cG17e2s17A9VxnLoKgdoW3
	DR61o96U7y2hGlAd0/FEHfXco8l9xH90+Bxd3m7Yg8De/1ReMoQAh2k60+3HEYna
	QLZ4egar068TDc2MW5twdDokprVHlVtZU7XY6Nt4uNpxtQpqqGMswLaXxurWQp5Y
	7hgiQg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykvc92n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:59:50 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869ab689c6so344579eec.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 19:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797220790; x=1797825590; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OULnTVnt0doawlQi+Fm8mY42PjecEvy+/CRCCPppBFs=;
        b=Bmixqy559RZKKOVPQauAF0ux2MNHCV1bjeTS0M3vlgVywhjvOrGKoW8zsNneZJnWxf
         HdFwo+2Uu1v5UXiOmdSUlk2ILBDlFIZ5Y0QaYLWinBu4lESNnAu1gHMCxHnxIGRRqmAD
         Y9Z4MFlkGJc6XeFnthyZuXzTDhdu3CKSCgBpL4bOB/kuJ+sezKRLguFDTggng0B/yOjc
         LpGQAckMTW1b9kZ2FdUKae4Q/7dZVoKyQo/qaZDwiCCNPHKClcsHoXpBRniAduZV8xP0
         +ioVTwJ+ggyMTRXiCnkE97OYr182lKsfKdmJzwdJ1DtNAUHzQGaVKHE4j/P72Olq6yQM
         +hwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220790; x=1797825590;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OULnTVnt0doawlQi+Fm8mY42PjecEvy+/CRCCPppBFs=;
        b=cbFXs5vybhu5kKqLCBLPvLF78u5IsGL2VbmraiTUpQclWCihwfKuLLewNufSR85q1T
         iTN9RBiZDsXofc/RWpGYR+G3M5Cyp96y3Em4RN7aaZ2ihCRy2Jou97RFTbzrSiONLqBW
         vYtXVbwO0jeTXhViwumA8cPCZRBfqlvTL6knlT6LZECcAzPwTWRn2kDC53FAuwBz4ySM
         p7XMQDd/p7XMgOXzLlY737vWf0AzhIHccgi97CxzwJ99Oas37MIEomdQZnwIKGc8m7Zk
         Hqyposyou6j/fEZG2ELPJuq1cYewR40xtw+h+s9H/5h3UPtO7lkry4IQkrMV10BQ/w/p
         PKyA==
X-Forwarded-Encrypted: i=1; AL+hErFjkWXTYJvcEJ9xx8SbFwKnvfqfNft0N2ylGNL3F0jY6wXM3jrzdP4UkFAChFyPNEVTZXTSbI8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGim0twsfCh1ZwGZzOc9bgi07ECsYW44rRasXGZvM6/gW86YfUm
	ngxEiN1Bj0UWrF/vnGtiKy7gsF4ih5PrFPjNKUR3Cb2wSk1VI4iUVbadnDxWlYx/0K9mOhhivhW
	W1rO8VLVyECKmBhPz/v5JiohC3SbaOkzW7JyvZNt8HZ1L4Cm/yyJscg/+LnQ=
X-Gm-Gg: AZFdTZcyB4Wj5YOv5k4aLEai3ImbJoovwgR7NVmZvjG7Cb75PbN2sGEV87paLsySNd4
	w4rH3ead/m8wIz4L4/gghuOm3QzLVlvepAg3q+tr5fBEY77Ng4KNKTlaCgkJ04aiJ/heSSHb3dI
	KI9pnfXtgsv4rCK0N/meFLEBr83rG9KQXN8f9wavtT9Hv3OUTJikF+fza4KzoXUy7Oag8qa4Xg8
	EVPvB8vvCGbX9g8t5JpONz1oYpG6QGtOjn9SsngBivpTRFJC81TTs3uoIik0gFz0GW0zcgd4IOx
	cGV4t5uEbo3HMNz/fCXuK48dWY4544T9mPWtoXSa5zJoND5k4vg/2/IWJYitPB3MYBjUeXIub6q
	VAbs+pDdEGp2u0SS3CKzEngYdYIUO0YJVWwIfDzCbwwp4iLnHdw9AVcTOTYJisB/n5G0F4xWqcI
	Nc396v+MOnXGCx9/sk6Nh9
X-Received: by 2002:a05:693c:4505:10b0:38a:2ad0:29eb with SMTP id 5a478bee46e88-38a2ad02b4cmr96755eec.1.1797220789724;
        Sun, 13 Dec 2026 19:59:49 -0800 (PST)
X-Received: by 2002:a05:693c:4505:10b0:38a:2ad0:29eb with SMTP id 5a478bee46e88-38a2ad02b4cmr96727eec.1.1797220789149;
        Sun, 13 Dec 2026 19:59:49 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm41139905eec.18.2026.12.13.19.59.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:59:48 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 19:59:43 -0800
Subject: [PATCH v2 2/2] Bluetooth: btusb: Fix broken HFP over HCI data path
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
Message-Id: <20261213-fix_hfp-v2-2-2c796cdbe391@oss.qualcomm.com>
References: <20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualcomm.com>
In-Reply-To: <20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfX0lIhiRO9vu/E
 WeQ+Wl3SQQAoFAMQuOn67hJVhFxuu5DDEyYNjwrDrNBAf5gX6d5YhzagfAnJoJUhlmCdVLJ2eDo
 1oQhEL8hRVnAHKnZrMJERCr1UltwLN0=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1f69b6 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=6ncXGzZuw1nvRTHHxtEA:9
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: kNA79yNX-l3Yq1WoRY5rX_W8-KTbs90D
X-Proofpoint-GUID: kNA79yNX-l3Yq1WoRY5rX_W8-KTbs90D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfX8EowNCInxIzN
 w7OPyAKC8NVanIZrmIXjjmFeQJpaRwDHaEXz1eWqkwQvEXIzMG5S5Uwl4CQ+TXlc8sJaPqnyxo3
 ae3DeERi+7WSiKiPIN3MYGqZvX9FF7Y/uIoNH6BrgZvOqXaTb1gvumDUw+UlLVYieQ8+mdfBY6H
 BUzfKtH/kWf/ZTchgPA19lqKi0Q53QSLKzp6hYA6o1mzBaIFLBhSdmXJb3JKrtyVl4oRbCVplS/
 U3/Y8FZ/xpaWAns96PQUVDlVNNyja5RzN64pVtoW8eA7WRhIIej7/n6bJBC7lxNZ1/Ssie+L/jA
 KZmFwF8lfjmNZhmkJWJId0CiG4BMlImYBa0/680UYgGjPZq+M3PtZSh/H88s1LvKCnkHvUVDD3p
 t4Kz8M4MJ/VUThNFGE5h0Xagu5XlmbNgLf477D8YhraPiJ3At7ZdDSMGL2zLsN3kDt5C7MXgvaq
 ufxD+DKVPbuWDbdQ3cw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140015

Broken HFP over HCI data path is reported for the Intel btusb
controllers with the VID:PID below:

  8087:0aa7
  8087:0a2b

Core spec requires [Input|Output]_Transport_Unit_Size of
HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
but these controllers reject 0 with "Invalid HCI Command Parameters".

Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for these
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
 drivers/bluetooth/btusb_main.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index c18844e3c5ab..1390dbd0988d 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -65,16 +65,17 @@ static struct usb_driver btusb_driver;
 #define BTUSB_WIDEBAND_SPEECH		BIT(21)
 #define BTUSB_INVALID_LE_STATES		BIT(22)
 #define BTUSB_QCA_WCN6855		BIT(23)
 #define BTUSB_INTEL_BROKEN_SHUTDOWN_LED	BIT(24)
 #define BTUSB_INTEL_BROKEN_INITIAL_NCMD BIT(25)
 #define BTUSB_INTEL_NO_WBS_SUPPORT	BIT(26)
 #define BTUSB_ACTIONS_SEMI		BIT(27)
 #define BTUSB_BARROT			BIT(28)
+#define BTUSB_BROKEN_HCI_TU_SIZE	BIT(29)
 #define BTUSB_QUALCOMM			BIT(30)
 
 static const struct usb_device_id btusb_table[] = {
 	/*
 	 * NXP IW610 (0471:0215): the composite device reports Bluetooth
 	 * class at the whole-device level, so the generic entry below
 	 * would also match this WiFi vendor interface. Ignore it here
 	 * first so mwifiex-nxp can bind it instead.
@@ -523,18 +524,20 @@ static const struct usb_device_id quirks_table[] = {
 	{ USB_DEVICE(0x8087, 0x07da), .driver_info = BTUSB_CSR },
 	{ USB_DEVICE(0x8087, 0x07dc), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_INTEL_NO_WBS_SUPPORT |
 						     BTUSB_INTEL_BROKEN_INITIAL_NCMD |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
 	{ USB_DEVICE(0x8087, 0x0a2a), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_INTEL_NO_WBS_SUPPORT |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
-	{ USB_DEVICE(0x8087, 0x0a2b), .driver_info = BTUSB_INTEL_COMBINED },
+	{ USB_DEVICE(0x8087, 0x0a2b), .driver_info = BTUSB_INTEL_COMBINED |
+						     BTUSB_BROKEN_HCI_TU_SIZE },
 	{ USB_DEVICE(0x8087, 0x0aa7), .driver_info = BTUSB_INTEL_COMBINED |
+						     BTUSB_BROKEN_HCI_TU_SIZE |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
 	{ USB_DEVICE(0x8087, 0x0aaa), .driver_info = BTUSB_INTEL_COMBINED },
 
 	/* Other Intel Bluetooth devices */
 	{ USB_VENDOR_AND_INTERFACE_INFO(0x8087, 0xe0, 0x01, 0x01),
 	  .driver_info = BTUSB_IGNORE },
 
 	/* Realtek 8821CE Bluetooth devices */
@@ -4768,16 +4771,19 @@ static int btusb_probe(struct usb_interface *intf,
 		data->isoc = NULL;
 
 	if (id->driver_info & BTUSB_WIDEBAND_SPEECH)
 		hci_set_quirk(hdev, HCI_QUIRK_WIDEBAND_SPEECH_SUPPORTED);
 
 	if (id->driver_info & BTUSB_INVALID_LE_STATES)
 		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_LE_STATES);
 
+	if (id->driver_info & BTUSB_BROKEN_HCI_TU_SIZE)
+		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE);
+
 	if (id->driver_info & BTUSB_DIGIANSWER) {
 		data->cmdreq_type = USB_TYPE_VENDOR;
 		hci_set_quirk(hdev, HCI_QUIRK_RESET_ON_CLOSE);
 	}
 
 	if (id->driver_info & BTUSB_CSR) {
 		struct usb_device *udev = data->udev;
 		u16 bcdDevice = le16_to_cpu(udev->descriptor.bcdDevice);

-- 
2.34.1

