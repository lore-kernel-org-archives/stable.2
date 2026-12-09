Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813791;
	b=1vXRNu8N0kU+8R34cOqcT0WpQrTRinAdPz/YNmxGTahCsjrCrotPNuUg7UOncEHg7rTs
	 Aj5WL/YDgr0i+f8iwok4ZhdM+Vy3IR2BIpWHzkYqezQVKGPI9CuR98snnB0iOpsF96UJe
	 BTTA4tBixsWs3JbWRh9YKyYsMTnSyH9HZnnmHFEBTx/Fg4TKf+KQKfM22GYyLJ6+pDPvf
	 tagpMBFPuTQ0KpQFATW7zlJU6HskKP/YCz+NfBczMwEskqgyXGjIsEF8YmQYjsLKR24oz
	 sg4SmFHbLc2hY6cclrAbFDuchqZXVxcCUe1XYc+TZ/82jLU0zaafT6WWQrcBm627lqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yTucB7a/88IiRzAmJliJARheoUcm7MWkRLbJ/cGpOwc=;
	b=SkjVprd5RR50Lyluy0fqf8lfjlLp5rKYSPHo35lonZ9YlsJfUEkj33WFj80CMMhRorvb
	 arvuKP9y/dkLFGHQzLCNh0zTK3gtno0zPWQiePLrzpK3c10xHtMSfBm49ujhop85qO7s+
	 /kqczVd2ifkZE+QKFxrb/JhxXmo+jaE5Uj1UP65QRWiGZFmSihhSgkck2reqvsCBKymFu
	 Dj4luaiNIoA7qC2/w0kM6k4JcI1fK40S5LDtYgs/sjiMh9PwnIvnPZYwBHOslmfotq+kM
	 iMKnQwW2EP86UexeS7oOcPWSzxpSrrHiYaVaTNj9B5CQqGS4umrN1WxSnZcHoExBMPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B8wU3OBv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gdO5rFOJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B6C606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 10:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82B6C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B8wU3OBv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gdO5rFOJ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASW7Y3721494
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 10:56:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=yTucB7a/88IiRzAmJliJAR
	heoUcm7MWkRLbJ/cGpOwc=; b=B8wU3OBv+X3iRw9myy689E83zK6/RnQJnJNse4
	RMlvlcUPz0FHv+W7UjmYm911KnXkei6iYCCyV04VntIWJWuY054yprTzgLjQ4sEO
	Glpgp79nKUiw4Xo+uOLsSX4eYvyTU8cXtKYnHQaCOopYxKCW0UDsbFYIzOra8WJf
	GKIEDSGD8DYNZWIu7x4K9w9vpl1gSU6hz9/dKi7WtJDftj0Oolne+xYeZY4ScVsr
	3Z2VecnxFU7lRkBCwUf0eI1myvKHwK27js14AMHZZfCRwCsES2e+j3Y+ASG00J0k
	9fYkBHFP//WPSOJttRbk9W7IvOdWZWivoRb3QWktbsodPq6g==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf230ny-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 10:56:30 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e13604fb3so521788241.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 02:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796813790; x=1797418590; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yTucB7a/88IiRzAmJliJARheoUcm7MWkRLbJ/cGpOwc=;
        b=gdO5rFOJnkwZZgrgvKHMTzCXg4ZInh1NfuiyRSioAKgcFl+rnNIhQktuEkzmHrWvek
         Rr0BwUwDje3va6+wnNvDhYTw4j/or8UpSoTXk550Mi5BFhxofHFkPTQVU6VZhWjWSTCU
         5jyeqgCsZ2OU4+PKsRNArKdcH4zIp3mF4r3V+H7RRWR1cXIorJDOZJaH/05kq3oXeoi/
         9MsEId28FHsJmXydEF/SfrzEhH5CXygtNeXl6da8vux26a4878kXFvxSxvHTcfh5ShGj
         5ARVFueEdgSUGPRO4J/J1Uhgh8YRpWmRsDzMkRNsHFu5bCj+NWVrKzbGzXTnCN75g9li
         EH8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813790; x=1797418590;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yTucB7a/88IiRzAmJliJARheoUcm7MWkRLbJ/cGpOwc=;
        b=V3xyXhsZDJF8DrUpcnFdjN3RFwJgirdciCrDK5VC1MTPVdB4cheBdL0pyXbw0PbPvb
         MfnlZKwbIqRYpiquQIQP6dQHR+eZnGB6t0lvyTqFlzk0HBpIJ9yQCA51m/19F82J9Z8Z
         PS059KhUpd18yeHgfVaS8LY8M05tHYsTpIzR9N/9ZVe72RpzSP7Zoeltg1hER1PYn/2l
         85SsFPDTTKYAmJplXGbkj/wpl6pX3rEniXnB+lWck6r6wSHHiwJXQtSZrFFegz/5Hmg+
         Gggae3O/ADBGhIVmPZqnEPwfY2WnwglPd6Fl2ELJr30I9I8fT5G841w+64SIkrgi2o1N
         hTzg==
X-Forwarded-Encrypted: i=1; AL+hErHrItsSm/jR+r9spDsHoeCGijtPXEKLkQBsEoHLbNB0KYYkRKi9pAWkjsXsj0eg4bPcTpKxJ3Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6ZRgfJig1Ok8qwPXG3G5S4fxfRsQv2fRg+IoE/Vnh/xXJPwMf
	iKKXmHHw9vxridNCLob75NRCgJG01Ln8rnKwcWkMwOq6eIeJu19A9TITY71Gf4B/9MTzjCJZ06q
	/Vr5Yw87q71Ft7R7teRCHEIKo4JEQmo8ntmJ5PM7xhPlsu2cNkWpPHZMGDCWmyh1btS4=
X-Gm-Gg: AZFdTZfYC7SEkXjrqC02AdaKZl4zZ58n9qdN2M3fV9zXffBtyK9ZhYv9gztZHQgzQYS
	BPLk1O8TLIYNz9KPkgE3n+PjtTK21B7zw+m5/lodSGEJ9GWYExBaZvwfZfEOS0ICxGN0OnsOlpc
	UkbYfL9YMv4JW/iw3i2+UGDC9cOOfDKJN9nkR3llmqVqRtfTDBYOoDJ8KvOtD27XCQnFqaYtT2F
	I5RMPZmeXi4imTdQhxBYcrpEW3D0uHveIhQnNtve3+U+/ItnX4yXUJylGKIE4jeDJPtLGjC6pYT
	IYfiHUU3xH13ng26Y66LaVIqJrR6naIlX/edGdPSgwV6CTUDrwxuEXMbsh4/kxZJqVpGnvMMSoe
	MgTS1jY6UPl8C8MPikxE/pru56RVoEUuuOwDlBsdgeCCLgI5x8wKE6lU=
X-Received: by 2002:a05:6102:a248:b0:7a6:85d6:84c3 with SMTP id ada2fe7eead31-7db48ad0356mr709788137.3.1796813789418;
        Wed, 09 Dec 2026 02:56:29 -0800 (PST)
X-Received: by 2002:a05:6102:a248:b0:7a6:85d6:84c3 with SMTP id ada2fe7eead31-7db48ad0356mr709781137.3.1796813788775;
        Wed, 09 Dec 2026 02:56:28 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885a604sm5661829f8f.24.2026.12.09.02.56.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:56:28 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 12:56:22 +0200
Subject: [PATCH] phy: qcom: qmp-combo: Don't disable the pipe clock on USB
 power on failure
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
Message-Id: <20261209-phy-qcom-qmp-combo-pipe-clk-imbalance-v1-1-781dd2c7a772@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIANUzGWsC/x2NQQqDMBAAvyJ7diFJoWi/UjwkcVOXmmRNQBTx7
 w09DXOZuaBSYarw6i4otHPlnJrovgO/2PQh5Lk5GGWe2qgRZTlx8zniFgUbXUZhIfTrFzk6u9r
 kCe1sBheCGkb9gNaSQoGP/+c93fcPboNR9ncAAAA=
X-Change-ID: 20261209-phy-qcom-qmp-combo-pipe-clk-imbalance-ad28bff08913
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Val Packett <val@packett.cool>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.17-dev-bfad8
X-Developer-Signature: v=1; a=openpgp-sha256; l=1977;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=gFLLLEDvfE29zaqaidlhiqiI52X98+C3fE52tDpt4LQ=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGTPZhCjA3iJ/NBIp4w7DfpnlPLbeW5S00yUkQ
 nRflN4uOZSJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxkz2QAKCRAbX0TJAJUV
 Vq6FD/9wlONLVLioKw7eLn4LRUIAn+3VraipN3jzyEIDhtbCULeWu9ckI1X9sTqRv7i1TCHYh2k
 bskhwywOvNgQRnjdN3S0MDJf9Zjt9azC+E91uyQALvHP8bGaIHNTQRzPlqMP7FgvcjghacR5ZfY
 Gnt8s3kh9EC6Z35e8TGxvNTPhmLWxw5R+3fxn2u+6KYBjbhiAsHWeLdAyurNUTlT+gnWYApLs4x
 p3pPn1oEtDu4hzY4CtE/wXB/5pMkacTOXvH+FH2RFlU0/6HKPxKRKu6Gp0oc6U9tFKjyje+4p2u
 ZB5zqRvPVpiBVIQA2FIIU7Xk38i22m8vl2VqSZ+HjHcoah6x7A90J8sjAepMWYrVYnEPTlKz/8I
 25vFLS+cWyePgDyTcKBqQvGRK2GWIlH3HAlero8s2vMMejoBKcsowXTacpF8fl+L9VkJ4v0mX1D
 iH7sCO9v2qh1lQ3tjlnzqDXJdigXDH037kRgrLkTwz9MI3Z0L2QEKjoY26bDHi0tMICh7Kfi8If
 L1vCIcMaIw1HiqdVs8A/xLiAP9p6DjIFwxhEQOm/tF0zQM/maITRTBCsuGIGKaAFspSFc7G+kEj
 xxpxjlAuAahF6A1ZRcBgUUjKDdN/3LszyXUStNnDrKZ4Vd7nxQeZiCLwAwb/qAvNBZDSqPtKN+N
 0pGmBqDt4dNiNBQ==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: xaearGjmmlp9GrF5kQU_qTtSNKGlaKeO
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b1933de cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vi9RcSMTKAA1w_huo0UA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: xaearGjmmlp9GrF5kQU_qTtSNKGlaKeO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MCBTYWx0ZWRfX74D/NY2ljk+4
 WDo7KVNjqvWmKcj5VbPvJaoF3x+fXsD+M/YX2EfqOa1/6H3JcpT9J1XcntSnN7Al5DN+p8csqmf
 LqjYOrbkQby7u6j0w78AdJ8UEHpOmQhRN8/StP1SSfOyPkPAhMpkOMbPaeXj1/ijoAtA8tlA4l7
 oZkZEvy5HxLPg47imKM6Nlv8Z1OTbVnYE1At+yeHZ+CMhVptpyF7sycadVkuXRg7ZdpihsM2HQP
 NFuVOqhHPcr9QK+dngwxtaJg+ziGXjN8izL+jThZCRr310MFcVvbYJr0Xc6HcgZwTpxS8mlqk9i
 vlGaKWtMnTpNP3Oyc7kDrxrHhrcKudoBKAkePrejelgT7sPzDMsI+0RupwBYx5HXqYeTYkM9SVH
 2vCjRYPdyFcc7FUyhLUfJAxQAaFha1lUNziM30BXsqHSer2LAFD3XkFXKxBSS69A48VOSkEBgj/
 pVpeqew9aKBK7zUsObA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MCBTYWx0ZWRfX8jDop6+Lg4fH
 idLl6YNab+1VhNzbUXmSdawsiHMAod9Bf47Va1NSjVg2JLlDXoQXppIdankS7xbWVso6wwvTmrX
 HyrYZ4wffP/an47xUd7R4wGUlwCqWUk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090040

Since the pipe clock got moved to qmp_combo_com_init() and
qmp_combo_com_exit(), qmp_combo_usb_power_on() no longer enables it, but
its error path still disables it.

So when the PCS does not come up, the pipe clock gets disabled there and
then once more by the following qmp_combo_com_exit(), either from the
caller's error path in qmp_combo_usb_init() or qmp_combo_usb4_init(), or
from the next forced qmp_combo_com_exit() on a mode or orientation
switch, which triggers:

  gcc_usb3_sec_phy_pipe_clk already disabled
  WARNING: drivers/clk/clk.c:1259 at clk_core_disable+0xa0/0xb0
  ...
  gcc_usb3_sec_phy_pipe_clk already unprepared
  WARNING: drivers/clk/clk.c:1118 at clk_core_unprepare+0xe4/0x110

Leave the pipe clock to qmp_combo_com_exit().

Fixes: f546912bcac6 ("phy: qcom: qmp-combo: Move pipe_clk on/off to common")
Cc: stable@vger.kernel.org
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Prepared with help from an LLM-based assistant.
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 3acf28c7d7b2..bccf60846ff8 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -4410,15 +4410,10 @@ static int qmp_combo_usb_power_on(struct phy *phy)
 			PHY_INIT_COMPLETE_TIMEOUT);
 	if (ret) {
 		dev_err(qmp->dev, "phy initialization timed-out\n");
-		goto err_disable_pipe_clk;
+		return ret;
 	}
 
 	return 0;
-
-err_disable_pipe_clk:
-	clk_disable_unprepare(qmp->pipe_clk);
-
-	return ret;
 }
 
 static int qmp_combo_usb_power_off(struct phy *phy)

---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/phy/linux-phy.git next
change-id: 20261209-phy-qcom-qmp-combo-pipe-clk-imbalance-ad28bff08913

Best regards,
--  

Abel

