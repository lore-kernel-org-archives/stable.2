Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724259;
	b=rBSPGlgCjumao/XL0O3iGIopB5YaJJeidieWoZV8oeZevQDNJYLuaUVST26qtDDkqrjV
	 UIKTfGdRN/JAThUG+pDkis1w1BHwtyg+AVRqveh8uKnx3PKi7CPfmbPDO15mc+u1HzMFY
	 bg7ErfHggu5TrK6tDluu72/muzretT7PQ0hhs4+5+I9pBCpnkyj6xj2Xaj+FM0YVVnN74
	 cRkEZ+L1wTNVTj+Iuu5Cj0HhNS6DDnsgqADLmw4Pt1g9H6q0x3ZpdPLmEZbzdQ79Qantj
	 0LQpn0w8TsGitTwZ4A8HocaAXifxaWchhc6h6Rr4AoM3NH+3WTGLlHx9lwUo8jVB8ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3PdlFsVEQjNV06ajaYPSFDyYFHH3xo2lL9EPwIuVAzw=;
	b=gbmmkQW+nDtLmjNk7rrtPFT4srCbmNW5nNrkhozrQGskqhogPsO6vsdK1yfUIuQE7Ahu
	 DLJA3PF3dsnsDdV1KunkaxXpq2NZtCa3mMUe0Ni9YcCqtCbA4mOyOT+IH+FGADnzxeVcm
	 Q1RfqgNo4qvzBLmh6MafTDqpwP+xcEXlomjZbt1cX5glLe7BJIvRBhJ/iNrL7yku+sjqL
	 lft2gSH08x350GEbo8Yz8AyaGgkdpVjtCR3s3erDSvuyQfjiFXVNTaz7NsbMkUlVUOmKg
	 d8ZDOr0RhC4qQy3iUyYD6BxPFGfmwjgk34MtQzkstN4N8sqpc55ia+whMAzZ5CElcfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ShDSMuWJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z0MonjOa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33EE606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 10:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C33EE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ShDSMuWJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z0MonjOa
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886rft1745612
	for <stable@vger.kernel.org>; Tue, 8 Dec 2026 10:04:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=3PdlFsVEQjNV06ajaYPSFD
	yYFHH3xo2lL9EPwIuVAzw=; b=ShDSMuWJkYkYAjiwckMFjMMzQx107F4sYPnsI9
	ANwrCb9gKAkukHvieYo/c3nCEn2iIzrghzxjmhpE0Y8Jspo0HucN7O/Asxvc2HnX
	pxFsPa+/hfg6nuhB7WZRHmC1rXjrMgmpOpxH0ajwFvw55AKb4jkKJVSSFyWmOtPp
	P6Zvo3Ks8chc7oPaYAsMXd+P2A9ybo4hb0+DIgsI9BVEjTWoDj2ym62NuvPxqlHo
	uGmVhBRXP8UJgyTKTia7mUYSBe1AVAf1Gf0BTTHXZ4r+1dplfUJWQGNVL8HIFAKu
	ZDin9fzJNMAx1FWjMi6DTIumPw5wiiI4m3Zd+xfBrOxvvM4w==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3erdyn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 08 Dec 2026 10:04:17 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so6657471a91.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 02:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796724257; x=1797329057; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3PdlFsVEQjNV06ajaYPSFDyYFHH3xo2lL9EPwIuVAzw=;
        b=Z0MonjOa4MecRn6hLK2jCDlt+6X6VPqGN6Y4kZSquZCYNYfrmBwoQ03Pns4VypSGWh
         /hCZjXXJn7+fy9gyRjBT1/vtikiXW/5XIJFrrerEfH4siVRDSrRbIdcQSGHFvOkKRfXi
         gjCLBYgRrN0YRC/Fqzz008fh6ZdSy48R1aKnpWKj31g+swPpZtJoEWI92CTjYC6m/Z8b
         HtPQgWSYJ9k0PRdLpKPVvvHStWCY8A9zd65+/LdQjGuDEO4sAfe/9UNMP+sDicnPi0Xx
         WHP7BkWYGpHmv+QG2ZiAd9aAiCY77cVPT7QzZnuEHmf1jxcq+qRPdGqxHMLreBthskTI
         zHPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724257; x=1797329057;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3PdlFsVEQjNV06ajaYPSFDyYFHH3xo2lL9EPwIuVAzw=;
        b=uf6hDA/fZCGIMkfddkCvYdB4352NmcI4FKpslTOAKSOTsZC1Rk3hRnsWueCEWUid5L
         8DZpwQbQIb0pdXYThz7M+CChKkp/SlZAR3h8liGMTgCA0mBOsfNNH7kgjVfc4c4k7xGL
         cGLnie+W+1j1TqF23OwKs/e+r/1fYQtspdZoGMt5jyPvUECMUppUgD9YIvONMYSd4CjU
         FvgaMTaCL9RIJoURq7SgqUN9UwxXjJXErb3TzQ3OhPimCxPbjhBBtX0dgHYODRGZRo90
         vj9d+fuKcbTsWZw3Q4zgc3oRcnQUGouIKhWd0jGuixkRxa+FqA8liczZyNUbIPPtLtgy
         q1+A==
X-Forwarded-Encrypted: i=1; AL+hErEHYnx362ad87oN1ACrvTRtPagTV38OVEppfH8xkrdATj9j/TryO3OWXlGQJjvrASYtUEiK2hE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG32r6Fkyd092w16WXc74+6uzqPry6E9oJ0GOi4L63O8xzycZa6
	HxUKiAyNmZk6P7d4UWoF/0tp/wOFbjwOUUr4xtuHHWY1GdHcGbM4CZOEoL76/BG3ZTMwcftFE6H
	3NWne845sboXGQlq6ePI2+bRP/6u1qO/B3n0MLulC0Yb+GUPQ5xomb/8WiuI=
X-Gm-Gg: AZFdTZd1xPDH3CzcjyvH3aQv065jjryuREnucG849pQVQ1Kw9XRcmnYTgBSOU7Ph4dO
	9g6XpoaJpnUcCqUo488jhyeNFXzetkbWaom29xVlc5OevhFmEGRlJEV0p397khL3WSxxQbot1aB
	VbCSqsnk0SkHWxDwQcWDnRYN7jPIJCIa69tZjckSzSyvkQT2nEWPlKFNxZ6l0Y60mCp0fMeEaor
	gJsYcf9zmtqVJJZBYjz3AlmwUTWHoVrFTzCsTgYuqTqoRmSq0BF9/5L7zclL8ygl2I03Vf6d/y3
	KtZw8LaTXXQ8Dm/bVq+902tCO5WrAqK6zf3ikDc2dUUbsZf7gMyxGcXer00l00YryaQOlQBrVfw
	eKZ++u+5m37CLS/RD8KZuGj50DsBqILDm9Q0Nl7WGoThOh2MIDu+SLRz20FBcwB5/Ajj/uw==
X-Received: by 2002:a17:90b:3bcb:b0:3b3:ab74:74f7 with SMTP id 98e67ed59e1d1-3b5e0680035mr12159867a91.39.1796724256762;
        Tue, 08 Dec 2026 02:04:16 -0800 (PST)
X-Received: by 2002:a17:90b:3bcb:b0:3b3:ab74:74f7 with SMTP id 98e67ed59e1d1-3b5e0680035mr12159839a91.39.1796724256266;
        Tue, 08 Dec 2026 02:04:16 -0800 (PST)
Received: from [10.213.108.22] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e371f9c65bsm1569962b3a.13.2026.12.08.02.04.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:04:15 -0800 (PST)
From: Kusuma Harish Etamsetti <kusuma.etamsetti@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 15:33:53 +0530
Subject: [PATCH] soc: qcom: wcnss: Validate message header size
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
Message-Id: <20261208-harish-wcnss-fix-v1-1-16ad36317f48@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAjWF2sC/x2MQQqAIBAAvyJ7bkE9KPSV6LDYlnuxcKEC8e9Jx
 xmYaaBchRVm06DyLSpnGeAmAylTORhlGwze+uC8jZipimZ8UlHFXV4MnIg8c9wswciuykP/y2X
 t/QPgpY0/YgAAAA==
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org,
        Kusuma Harish Etamsetti <kusuma.etamsetti@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796724253; l=1607;
 i=kusuma.etamsetti@oss.qualcomm.com; s=20261116-oss;
 h=from:subject:message-id; bh=H7zjpfsTYbX4pKUq/6KoYSYKjm9ZBIDzSj9Mks4KnfI=;
 b=TTVJdgmiOFrxq7cnrIyucKLyLszxlcMgq2ngFzniQfIUy0rvwhLhn/J26X3cOSMC7VGUM3aV+
 GKJRSClKLDmB4y79GWtTI0TZufXZ26Zg5fXleJ6FbFu3uyqokk2gWOk
X-Developer-Key: i=kusuma.etamsetti@oss.qualcomm.com; a=ed25519;
 pk=fgP5l8HzvAhEVM1Q1CD+AykWgb0nWHPUKt1k1DpEbvo=
X-Proofpoint-GUID: -uGyFxnLyCsaRAORc-TcvxD4K4zpS_r6
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17d621 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=x8wJ-HsOgewZw3GjXdoA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX52XTELTJ9uer
 vnvD8GR+nJ4b63tLn7AbiTKmh4tpK93dwJAppsPTC9g8lvrMWHTObswG+7bFIouBM6B+tymxHfH
 8yETL1IhBc40t+OW4vs5qinBhnWZ2wc=
X-Proofpoint-ORIG-GUID: -uGyFxnLyCsaRAORc-TcvxD4K4zpS_r6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX9dXlGykLQLFJ
 TNAzz2jUO7jSYwWGy1Y/qBNMLFX8Jmlz+DnGH9f9bfPfJok22+n7TbuozFvCLGtVunfafMhaMBN
 4wGUy1mKcbxeg5fCMmlDvV56YkyheUWNlV7NEpsaFnfwMGgZBKjJyyDbjm71wegwrMecneXfnAk
 uYPk8RsmKAV4b3RH4PGGum13LD24jyE0/+IARkmJJ7+D5feRDn8kq16okmD7WrOZEcJrBTKEbcp
 rCCVLwm3IKb+FPMpW6GJCOmfaVAjN2X+BEkespPaPdORWPrWX5J+He7gsf1Nn5On/sFBc057F4g
 t7k45Jo8/6BmBn/m90DcnfE9k78/QZJnrtRTUfrAR+DDR5wr945xpCg5DWL+YEIqWN3cJc2LM5C
 jaN1Jv2Rt0VtyTVbwsbEQ1Vb4BZGXt0Ko6tmskVb3MWLpifCpCggic8p2qGpKI8fPTAaBK3M+KD
 VleuDiV7ffYTPU/KooQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1011 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080032

wcnss_ctrl_smd_callback() reads the message type before verifying that
the RPMSG payload contains a complete WCNSS header.  Qualcomm SMD can
deliver nonzero payloads shorter than the header, so a malformed message
causes an out-of-bounds read.

Validate the minimum message size before accessing the header.  Return
success after rejecting it so that the SMD transport consumes the malformed
packet instead of leaving the channel wedged.

Fixes: ea7a1f275cf0 ("soc: qcom: Introduce WCNSS_CTRL SMD client")
Cc: stable@vger.kernel.org
Signed-off-by: Kusuma Harish Etamsetti <kusuma.etamsetti@oss.qualcomm.com>
---
Validate the minimum WCNSS message header size before accessing
the message type to prevent out-of-bounds reads.
---
 drivers/soc/qcom/wcnss_ctrl.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/soc/qcom/wcnss_ctrl.c b/drivers/soc/qcom/wcnss_ctrl.c
index 942e11feba65..19b36353834b 100644
--- a/drivers/soc/qcom/wcnss_ctrl.c
+++ b/drivers/soc/qcom/wcnss_ctrl.c
@@ -128,6 +128,11 @@ static int wcnss_ctrl_smd_callback(struct rpmsg_device *rpdev,
 	const struct wcnss_version_resp *version;
 	const struct wcnss_msg_hdr *hdr = data;
 
+	if (count < sizeof(*hdr)) {
+		dev_err_ratelimited(wcnss->dev, "malformed message of size: %d\n", count);
+		return 0;
+	}
+
 	switch (hdr->type) {
 	case WCNSS_VERSION_RESP:
 		if (count != sizeof(*version)) {

---
base-commit: 1745cacf888d9be5893e00692bbca6259cc46fca
change-id: 20261207-harish-wcnss-fix-6ecaa2ee7d0a

Best regards,
-- 
Kusuma Harish Etamsetti <kusuma.etamsetti@oss.qualcomm.com>

