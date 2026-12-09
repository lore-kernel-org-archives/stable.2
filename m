Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812283;
	b=IQXucwDJ3ebUdnBm4sPdsNITQJoVTUitZemTIrNS7s4hdQs/+JKbMFbhOSViTwc9wfBN
	 vkz6Yk3RhOCjf9lAEzQGQrQdW2OVK3DBWmLZMCFgdd9heMfHr0j6pWUbNXgvhCNscegJa
	 XNr7PzbtXFWclWTDayRlaw5l0KY97+mMv4FbfhXk4zDuj+i3Qq/03CoQIQKe+9umeXt2a
	 nfaqadlZVvfIezGx8q/EeTHEHkfQ2gZARMzpbtfycY0xYFt9GYOUfKVehzZJUdZTwBXAF
	 Wq/OcIkhQdRLcD8wMrRQvNCFNr6eV61gfEqL3QShZEbogH4ieN5cukMjrTl9m6ccxZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812283;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g8de4ZW1rV3FcprwMhBMrniNSI5suM/fFnWal+z7wzA=;
	b=0FnxprjUIlN0RL3F9J3zXfUjqbWIXOwMRm9PnwCJD55C/DdadEvJX47ajgg0BQ5hcVW1
	 HVcovMq56w+VKp+QkrXgcGF/GpEDICFQ0VAtqT+0kw4L+6wmlEHDohXZLGeAR48+ih3G0
	 ZAedg+BB1zHh+3lEptVkxp5bS+UwRIyOrBlQj7kxUxOpTUzhahDNkynxe0/QeLi0NnBRp
	 Nk+o3h3jcV2LxQkwAblcnjCMG1nBWwTRKnGdwze7cDkoeugqz2zqXCph1xIUz13I9W0/0
	 IypjIDmoikHxz1LHNr8mpf2/K1LTTyetzuPqfKOKHsDviLd58gRXp6x+0W1XTGzlaSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HpTGBr0O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kdO8ozIu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CD9606A684
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 10:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25CD9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HpTGBr0O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kdO8ozIu
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASnli2234460
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 10:31:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=g8de4ZW1rV3FcprwMhBMrn
	iNSI5suM/fFnWal+z7wzA=; b=HpTGBr0O/+yeMiGKNIdKiDCKV0Ra+GW0ghha44
	hzAlJS/wjUZtv+q8hjZkTijBYox8QVzog8scgODu8qz6gMPATegCzCIeoRTn8PZ2
	IB/CdQGT4mWjHcJdfGjBta/lwC5avLlorLY44j/V17W1eF1CW5V1UjDzi7h5ahCJ
	E9VKy525Iu44L+vYuwINj2G4N6OEnU9wbwajz1/Rr0ujxEavz0/kmnt/XEPJ7mjA
	HAwKdzag0AWE/VCDArx5SeLXVwdPtScR1OoCyCkNMQiOFh0r6F6DyK8mHWILRpTe
	xCijSfbOMJfd8gAvZ31435A1z8PDxRqLDB6cvejd32NGoiXg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtchreh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 10:31:21 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso776949a91.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 02:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796812280; x=1797417080; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g8de4ZW1rV3FcprwMhBMrniNSI5suM/fFnWal+z7wzA=;
        b=kdO8ozIuEK1vrLo7a+M4gElrdZx0XZkYBFz/UkagwrIu4lWyo08chq3F3997EL75+i
         QH4CGgFi0NkG781W4+SjLpPsrwFbQSLl4eY/qlcfuy8IMywWMC4SQSxDtRT2tcuaKoSU
         A3xl5UlKyFxkgfWE+DHND++Qu6dycSjzyLeB5o87qOUjUjoRnusyCpJ7EFcAyeclKBp6
         WmFDDypqv0l0CaSzHiDYmyllX55tk/voB4qe/cLhNtgbBL+EdnydcDrywcrJt7cK0fLo
         uMbTcVQ38MNok17koREv7PgoB3PjqkOOCDA8n58CRu9T/QAsMnFumGmx9z7SiEkhubEB
         KQ+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812280; x=1797417080;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g8de4ZW1rV3FcprwMhBMrniNSI5suM/fFnWal+z7wzA=;
        b=Lwbo3uACx2oCoCq3TJxkGuakHomz6RQEGrcdKysD4nNjKvk1mK5SHl4dJ+V5YmkEZ7
         pBGJjdqhT5nQi1gJgSQJ74R6YtpL9gm128EnZhJioHyM1TTz74J8yWpjLIxtykfCzH65
         90kMUERYzz39E10njLmXKSLgX5g/PJ5FN2q9hJicNaunzq+6FvkAJsyOKCXYi7cBFOzP
         shHe71W5/sAZKF8nT44YOed1I9xoNxmaBS6s5bAQX9YNVntt0fX//Bi8olEOm0C0NY/h
         MH4lqGhFT6USNug5LQQ6zVmh46CLZ0dw0+jpeN328hV4zyzWBmN54D6W2mV+I+aHi4vx
         cdSQ==
X-Forwarded-Encrypted: i=1; AL+hErGTH8ljyDaO+gmzVD0i8DMykih6YTAZfYA5UX2XFrRVZhmFGrHqOpjC8w5bfJ28BSshgPH6IcU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwjV+75uSfYdAownCSqwDQHvb6WEeh0IYuEG/D7fKIgnmUU51/
	g0MFaGHEHPjXxUO675Hv23EPURdY1PqF90V7xLfq9KcDQWgzdnzaHpzRcrhGwjYv7HRbGpBFqTV
	huQ2hkQmOhvcBpFo9nH7g3lik0fiKbE1Qm9CcqWalHMjocjEpxCOV5leectA=
X-Gm-Gg: AZFdTZdyhjerne4ObV5XKs43CzJiZ/VBE811VzK9CRLQQncG+9jPMJQnynnzgMs0UTg
	xoV7Nm0PqCmYx/gw+S5au+wVJSSSojrlQpDn6g5mtgwatTg3GeR+p7vBqpezolCv3kZ8Nq0hq8K
	19ZUzFgSCaQMamxaxMPxEGJTY8PX+GPsOFnNJYWL7jf1ZXQCBDZiGtsIsGuD3dKZWws/kuryrhK
	NceEl6R2NI9ZdeLv1vws+wZgUvth3NfB1roFk1SBkuYwhPCC2t0sRZF3MmmgVXmYLYiDggv555c
	RWUDnWezp6FmXRisXnVc+CbCpwN5l1qvGacCtEmpz9F8huxieRuZI4KHEBeUlZACTxBr/fUXmM/
	roiF1XOzu5MFMgXDl8m8yxfpx3rK+PjWmS1Iaki7M3eHczfd+QzO0bgfuaZBed1Vv/a07PdSPwD
	VHUd24s6k3SQ==
X-Received: by 2002:a17:90b:1d04:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b86f59700emr2322179a91.12.1796812279725;
        Wed, 09 Dec 2026 02:31:19 -0800 (PST)
X-Received: by 2002:a17:90b:1d04:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b86f59700emr2322172a91.12.1796812279267;
        Wed, 09 Dec 2026 02:31:19 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d37dfsm1438719b3a.19.2026.12.09.02.31.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:31:18 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Subject: [PATCH v2 0/2] qcom: Silence expected GENI firmware load messages
Date: Wed, 09 Dec 2026 16:01:10 +0530
Message-Id: <20261209-silence-firmware-load-warnings-during-probe-v2-0-191c705985e5@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAO4tGWsC/5WOQQ6CMBBFr2K6dkjbVKKuvIdhAe0gY6DFDqCGc
 HcLnMDNzLzkZ96fBWMkZHE9zCLiREzBJ9DHg7BN6R8I5BILLXWulDbA1KK3CDXF7l1GhDaUDtL
 lyT8Y3BjThj6GCkHLk8ovF2OdrET62Ees6bPZ7sXOPFZPtMOqWBMN8RDid6szqTW3m7VUf5knB
 QpMlbtaG3muDd4Cc/Yay9aGrsvSEMWyLD+1eM4D/wAAAA==
X-Change-ID: 20261124-silence-firmware-load-warnings-during-probe-20516994cd0b
To: Mark Brown <broonie@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-spi@vger.kernel.org,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        stable@vger.kernel.org
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796812276; l=1446;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=sNfe3LWr+hOWSseRwWUgg4Yzt7hHI9EuQsFDdvGDsjM=;
 b=yR5ofTxwbi7TSxiriPCB7mac+nJaJyW0xaJTnLImHdOLsXSBmpZX0XCr4AcSWxfcRhL3qjjAk
 f8GrERX1D5/D4orOFEMltqC75CQREQkx8PVW5R1Cg6mOm1GYba2PBwe
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Proofpoint-ORIG-GUID: khYHRHtoEEMK3EW833LzSZveiC6gF3BP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX626YWqPtV5CS
 tuo2ajQeGt2Sod3tI3qfoGWiL2e/8nxee+1bCT0eM+ZgyjypfDYdIoslDg1MEMjmPMyUzIR7fyt
 gRKfD/+xRychWijBYGUdGRDnPeJuhMA=
X-Proofpoint-GUID: khYHRHtoEEMK3EW833LzSZveiC6gF3BP
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b192df9 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=ILhUbDlmDgnjGUV-vWUA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX/ipEIU146Ntg
 HAHCmKtI+sBtvPerA8Jt2oDzQlgbm54/FFl1FyzCWWGJCvXe6tQ6k3HdCjSOB/0AGHZLZ4DLY4R
 jIqGrPGhlMAVsu5hQ2NzROZxSlZVGRcPs9PzHscxEZvI2tKy/ngZ+lLnNs7gAeuRH61zPSiYeoa
 9b89SYSOQ7GDlNKnvhcCfFFFF+/5/jtnUIfJvrjA2e2CFBy7HWk17/dyo+R6SdbcDeAhm5MbljA
 GSo8Ja0KkDURuM1fRYYWcWjKfJgOLpHozAGjhgaoH6iBBu7mjMEi+xzpYVZ+9J7IxzxX5m9CLgU
 IBj+STdgmuz7ttKsMD/VAXOKB6ObIUPlBW50OWms/so4LsreJ8QlNMrZfQjEIiWGc8ItgNxlpLh
 6w5Nm0EOlaYEFJqPAIQdQ+T90seVquslmgsMTEXJJzAQnw1z5Q5i2Qko4Xt5DwfWMi0q047Pe/v
 gxatA90tp6R3q74z+tQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090038

GENI firmware loading is shared by I2C, SPI, and UART drivers. I2C and
SPI request firmware during probe, while UART can request it during port
startup.

Use dev_err_probe() in the SPI probe path to retain a deferred-probe
reason without repeated normal-level messages. Then use
firmware_request_nowarn() in the shared helper and return -EPROBE_DEFER
directly for absent firmware. This avoids deferred-probe bookkeeping from
the UART startup path, where it is not a real probe.

Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
Changes in v2:
- Add SPI probe-level deferred-probe diagnostics with dev_err_probe().
- Return -EPROBE_DEFER directly from the shared GENI helper, avoiding
  deferred-probe bookkeeping when UART requests firmware at port startup.
- Link to v1: https://patch.msgid.link/20261201-silence-firmware-load-warnings-during-probe-v1-1-4b6df2408f4e@oss.qualcomm.com

---
Viken Dadhaniya (2):
      spi: geni-qcom: Use dev_err_probe() for firmware load failures
      soc: qcom: geni-se: Silence firmware load warnings during probe

 drivers/soc/qcom/qcom-geni-se.c | 2 +-
 drivers/spi/spi-geni-qcom.c     | 7 +++----
 2 files changed, 4 insertions(+), 5 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261124-silence-firmware-load-warnings-during-probe-20516994cd0b

Best regards,
--  
Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>

