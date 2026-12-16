Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388292;
	b=Hrp8bHgewipmVgdLmwGZEq2l8Jrs6lZmDpCNNDHWaq+YpVNdINmRWXD5lPHcJDHxIvAH
	 LokGgAMsC8mPPo9ZgZuXHPF5w5rRhgC3735obtXgOj5LMlHAsVGlaUwl5NsnZFtpD/meK
	 9mqM/AHrMwpTFE8lhfICiiyZfEz5mQy0Adn/DIQHYYoSNf0satq/HVShsbmXQXjMWnP1m
	 8h0kgCyIXL1LLY4erTtdUAgNSWyWNPwA5C2QTsQQrQ/d/1NSD1JoQ78yjXxr4bA6KUi+L
	 SH3famHV4vfWxC1V+h47wk1E8Sjp4z5YQC7KBXOwKx+xoJ1yEwgfwDGrlWJfUgUc8xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/jH5UBEP8at8zlx2yc4K+mYE6Pl+vD80MuCv5cFppIQ=;
	b=STSC3Wkn4ELvAAvnX27oIaIQl4cZPMGRC9EbwIHhCye1S9/1C6LFyH0IiEvSrxSef+hd
	 Ck115iEtLpAurRCJy0j84f8eptXPFSQ9iNRMIl5fPXAEVSCDFMhffNxaQm7f85d1G+nUR
	 7OZ05jbjEFcib3T1DpUYYt6txQXr5xAZ/WtnanK3qeRDj9HSQZ1luIjBa9SrtOKJvz0Nz
	 l6N6x++cCtGr5TXZR69PQWa9LKvFA7ZGSji3ks2R6a203Ryz6afmOcNP9TCDV7g2tGrZF
	 5Mko6HEX5GXMAoUzDnlzvYnNBNDMJ2Oc+JR9ShDyU+UbyHLuYiU2qx/KUftlWcNQvWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j+FmH35H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hdc0zN53;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A85606A685
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A85606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j+FmH35H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hdc0zN53
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG23wFA732647
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:31:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=/jH5UBEP8at8zlx2yc4K+m
	YE6Pl+vD80MuCv5cFppIQ=; b=j+FmH35HEoUUjs0g7Lvs5cnqPmXG/JFpV5QuSP
	InT4MDkcTV53iLDTrPlyQslz20W7/WrCswIV9PFPJNSxNlrZDwTBWFrxYUG4Mr2f
	Ub+vuufyDhWuylbwYvV2CbgE8skPGpY0jEYqe5CdloWWSFQWIp7eJF1qArJfcf9s
	UUuioK3bikVizOuoH19WPF7pQZ83kf6jDyGtx/QWVnBrXBSqc1R6yQgQsFmOyFkh
	18G+OzT0+Yp50Gte3A8Q/w8wH87agukJl1O/3gzz8DILmr4GhV0ZymU0Pr6/RGMk
	zfhIRBiLV6nlnCIWQhAxvXdOKnLL5kohGbeTFi+uKbYpg6lQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjg2vg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:31:29 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-313c7315becso208991eec.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797388288; x=1797993088; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/jH5UBEP8at8zlx2yc4K+mYE6Pl+vD80MuCv5cFppIQ=;
        b=Hdc0zN53DErY5JElnZU709CtgaNH+jwqrvnF8Ae8x4mCnIlfEQTIrAv0wROP1qIlKx
         3as0uSrxQvXUMDJKgG7k71oyUba+c/g2VFIV6PsWWZhBvdSFOK60WiR1vgvFnmQfup//
         G90SCkhVmd4FF55R4WWcLhTVLSU+8sA/AvwRgW4Nyju4fN/JmZIOwr09fhTIdeedCOXA
         BqJCdCeoRH+HRtSi+Z7nwWrOCNhSfBdu6ZQdA/maqd5odTFCOtmK1muTNPM//Zz9Oqyl
         FaIjazN0xcsREQKsWZeDvvbu+HO9P4tquBB5Un0xOJHr17o/27TcW6sNJt+givL+8bIX
         fLLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388288; x=1797993088;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/jH5UBEP8at8zlx2yc4K+mYE6Pl+vD80MuCv5cFppIQ=;
        b=Tf+VqF1RhQOtmPJ0SRZbUkRHAJWD3MhLVCDUjDIKqCTDAGbNpBneiDsIpN3SU6Ric1
         z+nmg1kEB7XnwZOFhCKv/58MzIskJcA+w7QJUhyk/0nv9+VA9Kl5xOYxXuRhYro4T3FZ
         U+1uNfO5aSln4azz8pE82XevhqIjuka2S0V5fGVJ/7jvb21LRXHs2ecWKEDCR8Vj8opZ
         290d3Az38T6TXW3PmBZ/a3MzpQ8EaNLYt13Ugf4ubjnLqn23hPLZ/FdN0u/95dohPmsP
         9le75GHZG4kunihzZrYYRbWaQZi8I8QXtJ7a8mB4JupzyrCh7NmIKkzTy+oeJ0+HfBVN
         fDbg==
X-Forwarded-Encrypted: i=1; AL+hErFvp/CtHFYTMmTNgO8Ifk1jlmShPjvs20Y4nZECuRTlhGeeb7zynLDfeJ0U5BiHOjud+FKNqj0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFbsp0DXHVNhAsooWwlqjqgcfxibVznN36LoWu3xmKFuDF+BVY
	WJcYqfwF3+IRsMYBCf338VpvGchn9+H2IdmTm/yNFcN4HysAsKMUO7/VxyoLLAzXcdUxEcdigLS
	i5paW4BnM/0SWxwfdmeVguMHPzmdNDPvN+Nh8VrOIGh//g9xcJMoekESUgS++IMNjFNQ=
X-Gm-Gg: AZFdTZfPaXuadj861HsnVuJ/VnDBxIECveuQsLBCwGSrtbfnN2zPbBfksRaXD71lR2b
	Y6vvDV+/NR6mA3p5Vg3xfblfyShxAub6MxW+awJMSCEDJnLQuRdhwAuVmJjSjhA4KB7A55obo0M
	NkZnQCbfeDuJNMkoHvc3IYjkJk2ZZPhLQbgr3djoZmbyQz6+kBX3pqzyIBp3JA9wRf1As5/61Wp
	4mDOAQfaXjkCNqJs5ZacS82GN2rTYfdDXSccNC1nSyAfSx5sXw0T8OGZSWQhfVIz72OKxc9yZID
	1AnOEkDbT2myTHJjy/2GUzs5i/u//U7Y2y6jvStdVx6WniVYeWUYuOfNwK801Ta609nGI6FojQX
	5wSEVKETiGeO39QOH2LGG+XqE5POEuDFPH8FdCpGl8Lel2j7E+fYKcMOZpta4CiiI5CvYO8rUq4
	v8gHV9K24gd0YpoJb7eJ3Z1HZHRLdgVw==
X-Received: by 2002:a05:7300:24d4:b0:386:a698:6755 with SMTP id 5a478bee46e88-38a53e3edaemr1929870eec.0.1797388288011;
        Tue, 15 Dec 2026 18:31:28 -0800 (PST)
X-Received: by 2002:a05:7300:24d4:b0:386:a698:6755 with SMTP id 5a478bee46e88-38a53e3edaemr1929819eec.0.1797388287204;
        Tue, 15 Dec 2026 18:31:27 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9ee9sm8469164eec.7.2026.12.15.18.31.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:31:26 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:31:25 -0800
Subject: [PATCH] Bluetooth: btusb: Fix broken HFP over HCI data path for
 Intel 8087:0a2a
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
Message-Id: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAPz3IWsC/yXMQQ5AMBCF4avIrDXRUsJVRGTUYCyQFpE07q5Yf
 nl5vwdHlslBFXmwdLLjdQmQcQRmwmUkwX0wqETlUkktBr7aadjaBBUKxNLkRaqzTiOEy2Yp7F+
 ubn67o5vJ7G8D7vsBhwP6THAAAAA=
X-Change-ID: 20261215-fix_hfp_0a2a-aa9c67354b5a
To: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>,
        Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, regressions@lists.linux.dev,
        Kiran K <kiran.k@intel.com>, Adam Reeve <adreeve@gmail.com>,
        Zijun Hu <zijun.hu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: r6_uvD4AuqZuXrw9zl191dXZtP-vEze5
X-Proofpoint-ORIG-GUID: r6_uvD4AuqZuXrw9zl191dXZtP-vEze5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwOSBTYWx0ZWRfX8fRh3mOPesaf
 GKc3a3LmNXVPS9AvQQKr5jxFtCjkJWp9zmMNcDuCD0hHqYv1cOBb6xeemLihMiC6Oj5xpZcUYe/
 CplXBh9K1+flo0avAamaGK9BZ+QTH98=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwOSBTYWx0ZWRfX316AQ9v9Wl8i
 0UYhBzraTCpQKCYl9bbaaAqW93zukr8ks9kzRE6XhnHxr1YcVJhkOge30TsDZwMMNqbALlPu06/
 o8eflyKysPqyKWlTF9jweHjhI3qnLRcG2zAwsidwFwOBV9rhJqHrL5GU5/9EXC24ovTQLXoRpcH
 lQ/yeV5/zarxNdeMhh8KGzZgiH7VJ3ts5U+eOlrh7f+Q+TP4l0Na/4vCHKgjoNA00q48qgC5kOw
 uKdmen0Z9nNY8VXrsggxRAFMnQ3seXoX436KlNfoykUqcxb7PIwElfmENCHvdriDW5OEUh7vcTT
 Nk6O3oDk90+4v+PGnxbhifc2azGLNleBIBedj1o69E4bDq/vM24iAK6aYKPFOy0dEko7MdIPwW9
 knKcGw3tdGrXa5pNFL0KPxb+fpY1SZro4K41atPyFd7/K8zw1g+wbIKkvDHYyoSLidU4Wkermuy
 3n5lA5cNfY/9axHnS6Q==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b21f801 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=20KFwNOVAAAA:8 a=QyXUC8HyAAAA:8
 a=EUspDBNiAAAA:8 a=VeEMSDxWN42OPQ_70g0A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160009

Broken HFP over HCI data path is also reported for the Intel btusb
controller 8087:0a2a

Core spec requires [Input|Output]_Transport_Unit_Size of
HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
but this controller rejects 0 with "Invalid HCI Command Parameters".

Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
controller.

Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
Cc: stable@vger.kernel.org
Cc: regressions@lists.linux.dev
Cc: Kiran K <kiran.k@intel.com>
Reported-by: Adam Reeve <adreeve@gmail.com>
Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@gmail.com/
Closes: https://bugzilla.redhat.com/show_bug.cgi?id=2596766
Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
 drivers/bluetooth/btusb_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 1390dbd0988d..c92bd5eacf03 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -523,16 +523,17 @@ static const struct usb_device_id quirks_table[] = {
 	{ USB_DEVICE(0x8087, 0x0043), .driver_info = BTUSB_INTEL_COMBINED },
 	{ USB_DEVICE(0x8087, 0x07da), .driver_info = BTUSB_CSR },
 	{ USB_DEVICE(0x8087, 0x07dc), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_INTEL_NO_WBS_SUPPORT |
 						     BTUSB_INTEL_BROKEN_INITIAL_NCMD |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
 	{ USB_DEVICE(0x8087, 0x0a2a), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_INTEL_NO_WBS_SUPPORT |
+						     BTUSB_BROKEN_HCI_TU_SIZE |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
 	{ USB_DEVICE(0x8087, 0x0a2b), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_BROKEN_HCI_TU_SIZE },
 	{ USB_DEVICE(0x8087, 0x0aa7), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_BROKEN_HCI_TU_SIZE |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
 	{ USB_DEVICE(0x8087, 0x0aaa), .driver_info = BTUSB_INTEL_COMBINED },
 

---
base-commit: d01a7af308a4190533103debd3ac7604c3189018
change-id: 20261215-fix_hfp_0a2a-aa9c67354b5a

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

