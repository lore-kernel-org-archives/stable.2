Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141226;
	b=LjRMbZMSoLOAsdU7JXWzz/kBZTUMcqq6XiyGgK98Pd9tAZbVvxWPBJib7Na1OcYvQWlp
	 ggpNyHMjaFGSt9vFKpMiKEKnzjjVgToNH8gLjs3U0VuYa1+Iv/7GyuhwjONt+uJD56qV0
	 AWhEVwoTJBcq9EEWxP/gPj4XtJ0wjqqaBUvG08lNnY4Hi3Pju/ztRA/JFjDayWQLUZgW4
	 eYP4/XNwwK1szdfmHDTNOhFwvR2laL6+BnCSp+VC/9Bu3Y0xHi3HErEsvq2yAwwi2tRI5
	 Z0EcJ2EYIdQFPCfmsUo9MsLbauecNKsi7f0Zb0UJPDE20vpAfWhPuNBXdkCvq3OJBNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141226;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fvJoJAcnIX2BD92aKFsDmnZ0VMEySdzpiPElmIJhKys=;
	b=a3cpdWvkqOHKuTDPkGs5e3sU9Sgd3SLzI0Ek/hRiD2zUh89JI1K8HHXf1tMfTVyGmRkZ
	 gSC5lsaNsW5nlbmnDyGdtXdtcn5ZJ0r7d8uaXhhoK2jQEU3HJrCf9gsTgHAkH1NMLWZwT
	 EubtzvvJfTq5FI37YV2FC6zfR+kJE/+nF6p4obOKOCRIhqrrA6kmezMbWdr83vR90HBMl
	 zA10DHnRMqcJEqKTh8Fcfw/kkbLRhjtYHk1wVNJ849rtZ7L56rRA3iUdRYVmdfvzR9GXv
	 K1dWNOj819vXI8wLs0644d6CH8JWcqfjea6PpIy+rvN1V9y+Jy4i0TjJnsYv5x5+QtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Rbjoil0/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JfBfEbmx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96462606A325
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 16:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96462606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rbjoil0/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JfBfEbmx
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6ukC2101044
	for <stable@vger.kernel.org>; Tue, 1 Dec 2026 16:07:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fvJoJAcnIX2BD92aKFsDmn
	Z0VMEySdzpiPElmIJhKys=; b=Rbjoil0/Gy4aZbDqgiOMDNn+VL974dOIfR2+Kf
	DjmoV6zDdJSNN/l63Y1Hzd2lTMDO693PjNSV9FgCFEYBM98iJhvtCtNcXRVJPxjY
	TIuFLpC8KY+JsfuyKI7JDtpA+ktwGwQ8Z2/650tsSh7r5Be1FbLE0m7woNLvt0oB
	lBP+oE+V+WmQgzvTaPh8Io0jE1uGUc659YDHlND1kl/zg72IlSOXe+6B6e6i2fqO
	2i1U/oWgICcU9jln5805/jmLDu1kHEq9bJKdkAwb/MTcbSryDP+YNEokbkJ3vTX7
	TXWU2CrXUUAPlut8iHRpaSoNGrHvDcerCBXZDCAGcoetv+NQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4tr3d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 01 Dec 2026 16:07:04 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-836caf085e0so153118377b3.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 08:07:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796141224; x=1796746024; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fvJoJAcnIX2BD92aKFsDmnZ0VMEySdzpiPElmIJhKys=;
        b=JfBfEbmxbrS3fcKlq/amRkkCLEmuzJCcZ3hmKvkiaUuDROXcdkcQ/X/EGL+DdPfsFO
         zunFxesXuWSaDfGA27Jvh0YSxZ5rvuIl+LbCx4leTRwRhcSoDPYnKaYzDy3u9WriJsmY
         jSzJnt+7jq+acNubsAPVfuRfIEEj8jIPZjfxqZVqbKR4JlKXcnX7qhTl7+feVtJVzEbi
         225EaoZIEGCFj8NGPxOSODNRa16qLS/8PJFRfASRZeq+4VtfqHjuwHpPHfpukLlvsnKf
         kdYwDgZYzPXy/FT60G0mmA1Nl6l8uYgb+KU2tLowTKhrtMUlaGNUDr+qSkSrfWmUCYyc
         K0Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141224; x=1796746024;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fvJoJAcnIX2BD92aKFsDmnZ0VMEySdzpiPElmIJhKys=;
        b=uuK3vyE2V+VdsfwBRsydCjex4wJ2bzXz03E9BSnS8lOBSAY6KJKZHdsaRK/sglDIQ4
         muJNs1CsHnO0+hl/BJt4RwTk/om1JvoYz/4rYeKdiu/xWmREA0nTP+TEWD0gTW+L1BgU
         wX37n0LrsEw4bArhQZmPL9TlJsRv22z9FfdqPhDXp596xZ/enMJjwGwGfpxvXHpHKfkq
         cbvCoNMrmAYhTIl4ReGZeCV0XTY/AGcK+K+VfY7zfHxe3pI1JsYOI30FDa061jbUlUlc
         8q2JpoWx5Fk3gmEVECeXC8NuoRoDbQQ2QXSmF6qNiAUgjiwbt7+5fuvoHHfklZHbFtXp
         +ohQ==
X-Forwarded-Encrypted: i=1; AL+hErEtFBki0VEkGbcKQLKu6dGZqfR44tV888m05Q+G+W69/biK+0DTMyOcLO0garVji2V58ZbJPTI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sBAlrsejqY8DE8bn3yKcMi3qS/tHOX/7Yf664B5yXKAQ+XIxl
	UW9OdO5R+Z1bTRDe1kyJWqZvjMO3ib78TIaaa584TT+GQkwCMXyOf3NGvBtcd85+vSLn4rvL6rn
	fUqtYnFwQlNxXauaC2bOD+XXdhr/GDfl+Ll7phYNuTVDPEA5IbL6Idc8VYCw=
X-Gm-Gg: AZFdTZembYr2SYVaBKdVc/3Qd/1u3pwf9aixgsb9eNBZSDCTuj9FKfqt4Ko/t7JV77W
	ZtRc5yzKiTOloEBSENPM5M1yeL81mslwa4JIDypA6ViNW+e7TAzXphd33lxsR1NiqAThzLG03Ru
	OgKQDwtcDRzUpHpGkq+Ta/hzlihk/xtr47G3HFO4vP5PWb3uTNrObO1h+nHpSVBPNAZ1nRKLIhB
	mS/Ck5Dw8/JUGAf87Aoed6Qot8Fknvz/PwuLYviZQMH5Y+JJVfeyLMPGtC36/9/h2D9JmIGHl5z
	7v5esmHgx18zACKofYaNw09R6Ec+htWAfnG8zA/F+FQjxO1OKReq253ZFjfCnWLZShGc+l+S2p9
	DflLXm6glNarn2Y+xQGON/1E43nTbZ3qciq18RZzkqqcYoS+NCNo+siSBfkNEP+p0f/zWDGZV0T
	C/g0KG/OlNnU7WIaXOonk7YLiAInPj86d2Z3ehxF1GbVRisDEg6EUBSZl/ry3AS3M=
X-Received: by 2002:a05:690e:804:20b0:67b:f394:1d40 with SMTP id 956f58d0204a3-67df4404d5emr10212492d50.50.1796141223652;
        Tue, 01 Dec 2026 08:07:03 -0800 (PST)
X-Received: by 2002:a05:690e:804:20b0:67b:f394:1d40 with SMTP id 956f58d0204a3-67df4404d5emr10212445d50.50.1796141223149;
        Tue, 01 Dec 2026 08:07:03 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm846888285e9.0.2026.12.01.08.07.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:07:02 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v14 0/2] crypto: qce - Split the crypto driver into core
 and crypto parts
Date: Tue, 01 Dec 2026 17:06:57 +0100
Message-Id: <20261201-qce-fix-self-tests-v14-0-7323f051aa50@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAKHwDmsC/3XTS27DIBAG4KtEXpeIGfPsqveousAwtJaapDGJ1
 SrK3TtOH/ECNpZA9uf5GebSFZpGKt3j5tJNNI9lPOx5Aeph08W3sH8lMSbe6FCikQakOEYSefw
 Uhd6zOFE5FaE85pyQste64w8/JuI3burzC6/fxnI6TF+3n8y47P5xusbNKKRI0QNkCCEpfDqUs
 j2ew3s87HZbfnSLOvdryValniWKEQeVKMWcGpJaSYhVSbGksuOgwYKJpiHpu2SlqUqaJWeyMpA
 zOPQNyaykRjqz1KS1tTqTziY2JHuXfL2Bs2UppiGhBRcyqIbkVhJCVXIsgbS6t874YFu982upf
 uKepYEvgFVI1ofckED+UyChr1KcWgrNfcPQu6B1Kx/A3QKolwWw1OVMMJrIctSWhSsL68cOy00
 fdMCg1BB1oJbVr636ZeDoIJwcjATr0UuoWNef4ZzoeOZJP/1O6PX6DY6wc28HBAAA
X-Change-ID: 20260610-qce-fix-self-tests-492ffd2ef955
To: Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Eneas U de Queiroz <cotequeiroz@gmail.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Eric Biggers <ebiggers@kernel.org>,
        Demi Marie Obenour <demiobenour@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Russell King <linux@armlinux.org.uk>, Abel Vesa <abelvesa@kernel.org>,
        Udit Tiwari <udit.tiwari@oss.qualcomm.com>
Cc: linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org, Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Jesse Casco <jesse.casco@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5291;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ufr8PZ4q68mYnJYvU4Y9jsoYolo6ifoHHJ0OC87Hjio=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDvClV4EXl7k98+9U1GJ/4C+u1LiOuAm8V8fyX
 ZdUvKkk9AyJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7wpQAKCRAFnS7L/zaE
 w+ZWEAC4P82CUDw8A2smKsmaoBeICFlaO9cOuQOIyrSgvCng20qKgNzv6yn8s17GJvRl7GhNDqL
 UwIcT3Sraj5qbbb5DmtWhXLhgLGhcinUaT5WG25O4knnCt9FmzvEDz4if0YxXh8fEI2Mg7Qyv/W
 /IeeRU6o1bh7DLU7rrDp+jefQqPvY7straRfKVvjebiJW6dOWGblJr90wAAH/sQBg7q7IPR63T1
 7xxNM+ZUvwiCzQskUwsPtcPqkI7r8jui7dBwbMJWNbhJYi7JyrnAoBlhv4OHIocu8tF7nFMlzCf
 71hFsYsNfgJXy+Uhqq6aHO6cGzRnhyhgxEg4LUOVxxiGZRhbHMHP6cX8dJ5YGjN22vK2DjQ+FU+
 j/Y4VulI54hKsKgTR3tWp3t3r51QYztXH8wD5Pun7tWducfb3c3DJxLnTthuYgMI3Npenku7VB4
 Kmbk1Z8gngOcdXe90aEp/Wo6Xa6hTam4EEjUVF8kJv0mNuuSOlASE6/hN/6A3+yhNDv2zKYbsN8
 QToF6BSRCP37rhyhLwiBxZkBHTRBsQMbHLDVLHxqCSFd5ERIwRYtROCQ+XJ2EZoHwM/l5iEeQNq
 N36dgRYQWjcFKHV15s7TxKDfdMGOMsbV1ginMgkksbXKG+HP7jBAx53siY55ZSSF0G8GVTw8jER
 4WMabLdVouG8OOQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfXzOwLAg5POveZ
 9RMPuorWFzUWssBY6egk15jjF3B5J9JqO1gobpRO5nsNywlR4onoYBnUSrOAnY9nurUsFA+x/Gb
 FOVpFh7Subq1pdnaXKA96cLmVeo8lbg5ORRu95C2wZaZhXmDhSJMXfI6tRemTD1dACELa8CaQuB
 HNwV3xcfKvOYJZxbCs5tSLD2l3o2SfbL/PzOcTsRmpdR2osaMF9vEO+Buwi9jKmni3GZ6rPoEhg
 4qoQ1bsw7dA6a5fCxqJwdlVn2yhzHmy4Z6lyP3m/HSYLVqRx00Zhp3SX7GIJcgdzxBinmcHqZTu
 74iC5uZPsIS+pqBClSe5wlzQPCp/DVfH3DqZB2QNmr0Bs3weFD8tSjQgDUnKwhTaSuiiSmfuvVC
 4enlGG/nkIa6f54NPlJZkyKgIczNtfz7I8EWpagqgW4WBDD9S1j0ovcKuNIi9bI7/Fr5AL0vxty
 ZXiMhGhDPCdanszkwKw==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ef0a8 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=wzu_yjjtnJo_jeqIb-EA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX8lRdAHSWH22D
 /Kg5Oq78Ybam+coCYb9utELEneEgzLUn/RHdWU3IxLb9vKEamcpHXdk3HbbLeOK44s5AIw9068e
 7t+pI2smEpw/aTsNBtCmvWSoU1UNEc4=
X-Proofpoint-GUID: CtGbXtDsLeO2FWyQVAuW8VoZfYF38pyb
X-Proofpoint-ORIG-GUID: CtGbXtDsLeO2FWyQVAuW8VoZfYF38pyb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010064

This is a revision that squashes the previpus 4 separate patches into
one in order to retain bisectability.

Merging strategy: with Acks from the SoC drivers and ARM-SoC, this
should go for v7.5 through the crypto tree.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v14:
- Remove unneeded MODULE_ALIAS()
- Default new SOC driver to 'm' on CONFIG_ARCH_QCOM
- Split the runtime PM autosuspend fix into a separate commit
- Link to v13: https://patch.msgid.link/20261127-qce-fix-self-tests-v13-1-80b601792901@oss.qualcomm.com

Changes in v13:
- In order to keep the history bisectable, squash all 4 patches into 1
  and update the commit message
- Drop Konrad's R-b as it only applied to one patch
- Link to v12: https://patch.msgid.link/20261120-qce-fix-self-tests-v12-0-b5a2a44bc5ae@oss.qualcomm.com

Changes in v12:
- Correctly check the return value of __devm_auxiliary_device_create()
  for NULL and not IS_ERR()
- Fix a comment referring to removed ICC code
- Assign the auxiliary driver name to the auxiliary driver structure,
  not its embedded platform driver
- Link to v11: https://patch.msgid.link/20261112-qce-fix-self-tests-v11-0-b86a65ee7107@oss.qualcomm.com

Changes in v11:
- Rebase on top of fixes queued upstream
- Drop Tested-by tags from defconfig patches
- Tweak commit messages for defconfig patches
- Link to v10: https://patch.msgid.link/20261013-qce-fix-self-tests-v10-0-57162a38a554@oss.qualcomm.com

Changes in v10:
- don't pass a NULL buffer to sg_init_one()
- fix byte order of the imported hash state on empty finalization
- don't recompute the CTR counter in software for every request
- reject skcipher requests with a too short scatterlist
- check fragmentation for empty CCM decryption requests too
- don't use a static loop iterator (duh...)
- initialize the return value in qce_handle_queue()
- Link to v9: https://patch.msgid.link/20260922-qce-fix-self-tests-v9-0-b1aa742e79af@oss.qualcomm.com

Changes in v9:
- Rebase on top of cryptodev/master
- Rephrase Kconfig help text changes
- Link to v8: https://patch.msgid.link/20260921-qce-fix-self-tests-v8-0-107537869a72@oss.qualcomm.com

Changes in v8:
- Add a patch making the crypto driver *not* register algos by default
  but only if the user explicitly requests it with the provided module
  parameter
- Use the "offloader" name for the crypto IP instead of "accelerator"
- Fix device module table issues
- Make the core driver use a list (despite it only having a single
  member now) of child auxiliary devices to register to make it clear we
  have the intention of extending this once we start the work on secure
  media playback
- Link to v7: https://patch.msgid.link/20260910-qce-fix-self-tests-v7-0-cdbd2718af14@oss.qualcomm.com

Changes in v7:
- Add follow-up changes converting the QCE crypto driver to auxiliary
  bus, adding the core QCE driver under drivers/soc/ registering the
  auxiliary device and removing the BROKEN Kconfig label
- Link to v6: https://patch.msgid.link/20260717-qce-fix-self-tests-v6-0-455775fe5f6c@oss.qualcomm.com

Changes in v6:
- Handle all zero-length HMAC finalizations (like imported state with
  data already hashed), not only the genuinely empty message case
- Add an additional patch addressing the fragmented skcipher payload
  issue
- Link to v5: https://patch.msgid.link/20260706-qce-fix-self-tests-v5-0-86f461ff1829@oss.qualcomm.com

Changes in v5:
- Dropped patch 1/8 that's already queued
- Use the pre-allocated fallback ahash for HMAC transforms (Herbert)
- Link to v4: https://patch.msgid.link/20260622-qce-fix-self-tests-v4-0-4f82ffa716c6@oss.qualcomm.com

Changes in v4:
- Remove remaining ECB and DES3 bits
- Pick up tags
- Link to v3: https://patch.msgid.link/20260617-qce-fix-self-tests-v3-0-ecc2b4dedcfd@oss.qualcomm.com

Changes in v3:
- Remove even more algorithms and dead code in patch 1/8
- Link to v2: https://patch.msgid.link/20260615-qce-fix-self-tests-v2-0-dc911f1aad42@oss.qualcomm.com

Changes in v2:
- Add fixes for the full suite of crypto self-tests
- Add Fixes and Cc tags
- Link to v1: https://patch.msgid.link/20260610-qce_selftest_fix-v1-0-1b0504783a46@oss.qualcomm.com/

---
Bartosz Golaszewski (2):
      crypto: qce - keep the device resumed until the request completes
      crypto: qce - split the crypto driver into core and crypto parts

 arch/arm/configs/multi_v7_defconfig |   2 +-
 arch/arm64/configs/defconfig        |   2 +-
 drivers/crypto/Kconfig              |   2 +
 drivers/crypto/qce/aead.c           |  12 ++---
 drivers/crypto/qce/core.c           | 100 ++++++++++++++++--------------------
 drivers/crypto/qce/core.h           |   5 +-
 drivers/crypto/qce/sha.c            |  12 ++---
 drivers/crypto/qce/skcipher.c       |  12 ++---
 drivers/soc/qcom/Kconfig            |  12 +++++
 drivers/soc/qcom/Makefile           |   1 +
 drivers/soc/qcom/qce-core.c         |  91 ++++++++++++++++++++++++++++++++
 11 files changed, 175 insertions(+), 76 deletions(-)
---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20260610-qce-fix-self-tests-492ffd2ef955

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

