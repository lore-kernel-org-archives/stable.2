Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521405;
	b=RHQdOSoDGHWMWhHoe5icO3QQnWR4YLrYy2aQNILkTFhaA1ZjxmW3t07ToozZIGkNo3yq
	 KU++OqF5n/cGMty3S/XkLMWwWxo3/HyJkbueCc56JAGkIYPnKX9LeOuf694ewWexbim+I
	 9mzzvyAe1RyNKM21semdm9ZGTfy4dk0wEAw/YU840lylnGuLt8bj6xlkcabuq6GvyQjFN
	 A2BWONIxr1q2lWxsLcCey2MQ59ifWyaGmUPNa8E3KyxojgXwiROrATJy5Pgzzubc6iMnX
	 +JvOAPuG5tCFIXpYlqGk0H6Q4IIgCY1BGJfNA7yBppQtSXjm6awWZozNF2YoTvedZRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521405;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0uFNZkZHC/lRGaco3AH2SjFDrWqKkm2JYEgG3GPPdQ4=;
	b=hUIuqbsgdcM6RDpep3jxUkn9sXUBnV0TlZr5IS+Wo+q/LGLLR9drpw0hCN1MxhXaNBkT
	 VuIEsuOEFkkn5N6+0hdvS4fyJPw9tOgMpvrhlCnaCGsy2rlIncIghDUVX7ZdulkFZn5bb
	 IFJTG9x+z2B42oO8dyMI2SVxZ3hZxMKSDDK1Ildy4nxVP0MGr+LYHDAkrFHQjdrgCES2b
	 0rx63IlEEiJCAqvZsa8ScK0gU+Ws3wb0dEwI4oQHpAo9m4v7CZYceep+HGy4IFBXQv3Ft
	 6fvPrkoleAG1w7nR8mzqdtppavnfeB5mTX19VVC6dD9IkBIB3FX4+XUN8OnooFpf7/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Py6SPqb/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c9e3Ydtk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB0F606A680
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CB0F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Py6SPqb/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c9e3Ydtk
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFAmTN3795753
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:30:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=0uFNZkZHC/lRGaco3AH2Sj
	FDrWqKkm2JYEgG3GPPdQ4=; b=Py6SPqb/XGbwygcbaHgMNToNtRPJwA86/Rvujq
	t9SsiDMIyKJLDaZQ7tioncWoI09KXjScaUvveWqpPmvKutY73gnMBkp6JVyOVcDc
	fzKe4X+kJVsAFZ7UuvSiNvL86nBN/e+kRsIeiiqg8PdMYUuXAgLW4WHlmPP/QtK4
	V4AvlwSRYw2o59FE4VjYisD/DI9TiOatl9G4IPGw4hA8DZpVPbsnVLpIGJH6ppqC
	R3ZDdc96JZ4+Ukxvo4cKZ8x7TVPRHrSzGW4BIO/lemW+KK+B2YKz7iJpSNfhaQpM
	mmIDtXKNzYaPw/cJpG/CNx/DrIz7xeWRKCdlbjj8bNv+Bhtg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhwj3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:30:04 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94c92342b0dso125838885a.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797521403; x=1798126203; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0uFNZkZHC/lRGaco3AH2SjFDrWqKkm2JYEgG3GPPdQ4=;
        b=c9e3YdtkP0p9w53mP/TQNIjFz2TiMXbTxdDna2L8kKpmjaqm6/leIVCkmuTb3eSqGZ
         gqM4qykXnbR9PF3eQ3ANmd4yjeZ/U6AHUfnWppOEN+sMRUy4frXMXqGD1WVcPDA9Jhfj
         95nI1uI1yW5tO5YusjQlExjHrruyfHcmfNG8+JvxGrC5D/VFAXvCiFkozdSs7Yp0j+Uh
         2JSeXvAG1n1g7IkD3hb1YXf+tPJDU9gn70h3YgRywlkFxKVDTTygkQdSsOQ2+vqnCpUr
         W0xDVzV+cTIRJnG/Mxzt2TqOFLVhY0LGvKDDVG7f1n9aPs8YvHdQP+KE68XPFsGDjpso
         QA0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521403; x=1798126203;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0uFNZkZHC/lRGaco3AH2SjFDrWqKkm2JYEgG3GPPdQ4=;
        b=H1QAvqi/NZJCnlHUDiy+7QR+Ypvygu4EBPRUM1Ztcw+e28MCJXF1AVt7zVWSffo50y
         TQya2tHl1FXAqeMdbJQL22qCU0TS2FEVdyXQjzdSRbONsh8g6Z01wOOlfaJZNIkGRToE
         q4jxuxKkxYAXbUu+Qto2+OEGUx7ilaus8cA3IpHxxAkAzLNAIi5i67cTkoSO/aED3vlH
         fsyxRwEZUOGyetysdf7y4rkHvqcNJA62LZKkqHF4JObdYpr2MABMfaJTKrLTJ42uoZN+
         AK+1tese4sRaKR05mXzJmLaWkh2k5LhzC64PfG7MpeVkKy6jDTNKWxQEYV0Jh1sJAQkP
         yNyQ==
X-Forwarded-Encrypted: i=1; AL+hErFOHZX0xTeKJqTvC+nzY0Zj3KuQQZSZF9v1+pwmavzDE47ANi9wLzrZaGcwuJGUmngRPQ+CYeQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKZNIjLjz/2KPTQn8JcX84bQM//9NuIXdNfFCYMGEdPmMQ3Rge
	3tgB1qDRa9Q02dZae3aKAUsBmFmw4Y4bLNJOH7Pe0qUJFlJQeSZ6nQ4SumCSUaXRJjWtT9zImUR
	0tTqYLrwM1UVuf+gDFZakGBTC0I62ciKw7RLiUPRTSwrgf6647nX6NdcN3CA=
X-Gm-Gg: AZFdTZfXckhESU4xe+RFxgwEBv11lstIgtb2xZunVYG7Y/1TPVVgxtZJnVAWWVE5cPA
	HIj3lxja+YqhpL+wWm0288gc/ai0DRwzMYxaDCQvaQrF959DrwU5KpZn35yENGw3UurjQvRx8HA
	fTO89lWIeI14lbMPUfvV8DnYEiu3b7tdyRE3sEnqtol1jwg/uLxAN4xbPH1saHf98Twi1R/BcTd
	bOXU6wxKTSawXN5uS1FqBeiohO30m7+HGFl7XJjgjUVxF56qAnkMbCnjPuoie+VR8hIjkqcKJoJ
	J4BVK73/BS8jKSfH+WSeHGktNy4F19nkQl9gwoyuYEH9VOFNsuX7qQE+uI0ovNvX2yHoPf2jsDw
	lxV4tzqsUrxj6WMGORlPluEqYV9gNHU93KPzR3QZauKZDIp1xROTfN4EB+xhHZdlEcfANpkGTWu
	NLksqNw7d1q4IwGMvP44grsH2r1OORCHMsR0Pqo46+YZtj2OrWQrkRyOrPmc4Pxxvz4IXsVn4u5
	w==
X-Received: by 2002:a05:620a:948c:b0:94c:993a:82dd with SMTP id af79cd13be357-94f11149d4fmr278944985a.16.1797521402584;
        Thu, 17 Dec 2026 07:30:02 -0800 (PST)
X-Received: by 2002:a05:620a:948c:b0:94c:993a:82dd with SMTP id af79cd13be357-94f11149d4fmr278937385a.16.1797521401829;
        Thu, 17 Dec 2026 07:30:01 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm263171105e9.15.2026.12.17.07.30.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:30:00 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 0/2] misc: fastrpc: hold a user reference for exported
 DMA buffers
Date: Thu, 17 Dec 2026 16:29:56 +0100
Message-Id: <20261217-fastrpc-uaf-v2-0-e2a0130694cb@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPT/I2sC/22MywqDMBBFf0Vm3ZG8TKGr/oe4CDGpgWpsRkOL5
 N+buu7mwrlwzgHkUnAEt+aA5HKgEJcK4tKAnczycBjGyiCY0Fxwhd7QllaLu/HYdUroq1SaSQb
 VWJPz4X3W+qHyFGiL6XPGM/+9/zuZI0cptRLS2lFreY9E7Ws3Txvnua0DQynlC7UHlUCtAAAA
X-Change-ID: 20261214-fastrpc-uaf-554267346030
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
        Thierry Escande <thierry.escande@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1092;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=nM31/VTn2YD01j1cVETxIz3udvLigTJp3u6MXTL5aho=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrI//3Yyaz8ewP8xQvG0p97QZ1DBCzj2IR7Wk3o
 dS/VzSi2pSJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayP/9wAKCRAFnS7L/zaE
 wz8ZD/4mTOCR2ii4YVgV7BPqw9aypMNW9OOxVIz+FSj06dDC1DgLZGXehD1+w5pVTUflBsX9Bi/
 B9dY8DyywGrmjsk9mGSDJBTRu3hs9aIUbD03UCYYGV/CjLumOfAECg6EEMWh9ReUD+RRAGPapYV
 byUASAW9dJ0NfWSQ3IJq1RqQJIGQFYZ3oKAGUrKiYZlDqQhgdHvMDGqzi9S8nNo31XSCHLqXGDK
 9/SP1llWgB15Rxee2eQQX4p5e1FPo6cqXClPqg2WR2Q7wIm3caKEGlBII6s1t9fYIrGuVCYSRUM
 6FpqsrpafqZreHC8xj55QgbMt9bW8wil5XHTFpCZJ1AK+la+BCVImoXJDbnTkYafMb2KBvHiXqZ
 AA1CwEZXng6DMUsHfZV8evpHKf9Cu4Ac9Hu+tBrAfJ8I/h7Jz1reGUfC6n8MCLBjvBtMVcsYqx2
 Jo+1Biab5zn5HEkTVBCr72XGzfWmiMNxtCc4nGcv77vaKBzfmGloziW+/+ubkGoy6mqCnKjt0qG
 Ec2WzsA6uRMK02I/7JFdo04lvR4K1+c+5gqZ4xhSo/EZZ7qU6I2WrZKVDx5InDlY5MGSa8lSOya
 tN/DdPdauQQVLM7za1cGhGcqJCJeYEEZMk9CrGh5AFSN8SXWAuvsGtfuNmnrKl6fLdEebJoPoSc
 KA/dAoFR5PjaqMw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23fffc cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=I68pd5pf-YxvwJIoRd0A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfXxaLmSNa324gO
 rMP+Kvvw3yuqBdZcMS5NdM9Mo1fVG+9WzIRSH/mGqyvkoRvUJ9C9Zk+7pc7ShDyGDp2SIUNwDEH
 MEIsBXWfshnj7pQ84V0pEVKtzorxFTw=
X-Proofpoint-ORIG-GUID: LqstQKzFI6Bp76T0rojgbe212dzfjDIb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfX0SutXx4xZBXa
 k0QihVCt9GH/l9nl04InrbPRAKdaGzLZlGdN3OU6BW8gTL344rE6ElO/sODRtsmPjA5vMZWr1u7
 M6iFPhPHV7WkKSOIxXTAxCKp8O3Hzl9Q0cok2tkYnppjRmsd/0MlL48atpUOk0yZyGk12Ai7IC3
 U28FLUGLtAPmM3abBjNueVTSpLdwEgEJuZmwljBt+uJpJytKd4Ee60QV4D6DRNd+EcvuQZAz1UZ
 fpqvJygsW8IXBvlIt1UViqW35jMbDBnmslmw1V65yRybu/bqDUSbjhEe/tXIGu9ywgOeQkNjTPo
 c6kfMeHbLy4fY0xwQgsMx2EEoUXpuyTRCnMNJbPhul2XsiiS+JLg3E/r7BvPZuTTwc3UEQE4qet
 C5Q8spjjF1mJPZ6m20ngadq4TYLly8cKOG6jAjn2BnF4N8yEbR+1c/j/QLOWmBmL6OxN/ryUC0J
 okN7yGQ2fzcPFugmHjA==
X-Proofpoint-GUID: LqstQKzFI6Bp76T0rojgbe212dzfjDIb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170061

Fix two lifetime bugs in fastrpc found during the Qualcomm Seca bringup.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v2:
- Don't take a reference to the user for every exported buffer, it
  creates a refcount cycle when the user maps its own exported buffer
  (Sashiko)
- Store the raw DMA API handle in struct fastrpc_buf instead and drop
  fastrpc_ipa_to_dma_addr(), which becomes unused
- Add a patch pinning the module for as long as the fastrpc device file
  is open
- Link to v1: https://patch.msgid.link/20261214-fastrpc-uaf-v1-1-336423ccd663@oss.qualcomm.com

---
Bartosz Golaszewski (2):
      misc: fastrpc: don't dereference the user from dma-buf callbacks
      misc: fastrpc: pin the module while a device file is open

 drivers/misc/fastrpc.c | 24 +++++++++---------------
 1 file changed, 9 insertions(+), 15 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261214-fastrpc-uaf-554267346030

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

