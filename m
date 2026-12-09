Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809739;
	b=OgR9nCGHZGCpWcliQY154Ga6Du2/p57jjyuROftrCiK/i9jgjKKnTPQItNqHtN5d8XIU
	 TQsxQb58Be0USXn6zZPKxFsDkYbufbqNXWjtSdT8ubNEkK8Z3LubrjSt4UNhfI8mHwG8r
	 eF70QXIwLuLs6Iua8WV7Zxo58bwKgEnBE3Nb2ZIVxZUAtzTaFJ/H4xscAr1aPMq5F71ch
	 Ez5Pdt3d9FxTrp7iVFKJ45L1qxIewvchCr7I98WzyHYtkg8Z/4KbHfAuIMScVbOHOmx9j
	 HSjfAD/fuLrqX7mBaHqWqFWT9y2OAHyZjfr00Bh4tcI1+pAC4+vpgUMtL/+DqEz8BPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=K5CMp1TONgKrywdBFASpF+q8KjhAHM39KemmRpgT0mk=;
	b=X9UzZ3c94vSP1lkrZcxkTuu4F5BwQRKIT820G6xf0C/iKUXo0wvTDMY51xX7m7z03APS
	 eXTviFqfXgrIB4niJGdRWKJZsvntY5uMBaJvno+1cbhO7ZMgHhA2IhVMxHdhUudxnRKGO
	 rRi0r/xmuVBT8hj1PYbK+Sfx5OKC7634gXPHPUSihAwg6VtViXP7bd/EQR3KS6ITC7WH2
	 aMFuKP7WYcnRdu5eSxCAv0ye1U3cpQ7Soy4ZzFulutcRJUnYLwvt8P+AlaiapSJK4bJ7n
	 YZKQyPgo7ZAQ6TCt3NvmjZ+8XnHBexR9NMfODGk9RZY0AsjAVbXRmdEzCgJLhqn5q5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=li0QG8i2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G0CohdQ0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 099E9606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 09:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 099E9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=li0QG8i2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G0CohdQ0
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aSDQ3334547
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 09:48:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=K5CMp1TONgKrywdBFASpF+
	q8KjhAHM39KemmRpgT0mk=; b=li0QG8i2ahCGyNssikM9/ATX5+DRO6Qg+yrBnK
	sU7LQl9fEA68MLbbosN60ZVlQXxeefDQHQ+nUR83NSBM6qXKktBRkvZ/QAPNGeb0
	J47MIDCdEstPi9Z8kf7dS8+LkmjPRMlDNdPmBkPQqPHvGWZi7FDnfR3gqQZEhIFS
	pVaSaZEyfFyKPwQr2gXgAVYyD9nVJsgLssq+HOSWyFRbxCgwytbSivG3nbhSmKH5
	Bchjuu3la1yiRlaey8Hgs3gqsKMlbCpl3BI+vhcRIxcblf/ldHgWjfd1I53kAbU0
	2v+/du5SyfoKC98RERK0PaRYyKghAwkMUlxluFwwbQt6SfKg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf22qvx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 09:48:57 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db1f873d2bso343712137.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 01:48:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796809736; x=1797414536; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=K5CMp1TONgKrywdBFASpF+q8KjhAHM39KemmRpgT0mk=;
        b=G0CohdQ0EuEveWhUNkRKlilMQfGOKnXNdIzuABHRm2/VE4gMGGcRs+JPfjXEGwSB8C
         6BcAv6mLHMvyFDGl0w+wWB0lW7ZK86IxUjdtwo2RFRLa/+cvRPAJQzzrTXNsqwczzPcg
         HdMYebmCjERNJxhEcJo+PHCjJAY8uSg2AxF4mSEGgm/mqKAqGc5l4lRPK0PJX8Jheuxk
         stGksZ7QbEj/A/hSE4od7wSnGMvt4gTuWD28XWobrFIlxERQqIMkPcvaX73IemOR2iB6
         zSCOsk0HBdKlVauB6ctcObv+fMyLUEfOwAWiz293GaNPXMD1wv4VMN0jHyd1imF1LbKl
         nipQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809736; x=1797414536;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K5CMp1TONgKrywdBFASpF+q8KjhAHM39KemmRpgT0mk=;
        b=OpMd8uqgyXh10XvwEpBP5AqkDI7Sd4T8bGhvJQ5lsjUJpDb8o3xSrxY0vxN+6as3a9
         d6imewlHL7QSUH5kUQb1/8lf5qNeRCA965KdYoDyUSHSlHO65cizxycTKGx6Llwlnr14
         cpNI1EgpLq+w2NDhIHwyRKxJHJgJRTRrUKRmpWiMdLo0/3cS5ND4wT8HRSkvP/mMpelz
         A3P91ldGLNZjUKdXAFIUSHHZdYWU7mETpd2sDsuTpmCdQWKzbZU7SqyCwtXK++o9qf+2
         YYPh9NPPH5H7+zEY54Af3/Q8/Ha7s4solqoSNzgZWtBPZpGCZXT5owg01cqofGAWkfBg
         EZWA==
X-Forwarded-Encrypted: i=1; AL+hErEY5q53nzk68oJDtxu0PtdJNEKuUgeL+Rmi6InYFvzXfzUHQPKBIuvEM3ovMSf76Y9AJoge2Ac=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGyK2WkSMwBYK8Kxhcc/i4N3tCXHmoDBWxD0lOpw+R6XLEjlLh
	VptXig1JoycbuamIerep0w41HaMZ5IaNfLM9PIvy2w2s9N1XTnZMfuAKXhIIhSOvPvjqIL3pYxc
	FG+B7dmY3cf/AWJdUdZ9fgLpslHFYdo86whZoXmgwaXskCPKX/Eh6i9D3OkM=
X-Gm-Gg: AZFdTZeVO4lDwMaUdU5VN8aQPytBYAL3jpqaoiDt5SXxwg/B/1UnxOGw8I6CNTaChwO
	U9c2udGtjvqnYlztyJZiA6/gimFhLIYRIdb8WQbhVoTrkRhhR7bWLAPzMRmWlSg8RaSh6cy9yZ1
	Spg3p70ej9uu24ZigQhYDAaPK4cMbzo+CAwgCEJZs0Zii7iM/lH5w0pgKyxcC7gux0jvHS+DJq6
	98wznCpZVSPwD7qHFvbfKeCGMPo+frw6MQrLF5sJpHkW+7Jj0u7Zufzr8NEpLL2zjvlM4yXxSuW
	VFA1ZUBMCC5pMAtHqwwpHUuTKM8UrtQuc/fuK7XLBIowJv7iBXxM4Nh85BvOPJ15Ge+PX9q6Hau
	6ZO0MheqDOdDjq7gLoUY5PWhO+vZx8P8eYw5K9L3DUoOpRQLH2Fjj8xtA60vitY7cDgmGugkZz5
	xA6bixJpj0BmxyXtcSDdN2f4gPew73AVZ2ZZN8qhZMJx4tzb8PcPghFIimmujXRn0=
X-Received: by 2002:a05:6102:a4d:b0:7db:320c:8f3a with SMTP id ada2fe7eead31-7db48fc13c2mr729515137.27.1796809735975;
        Wed, 09 Dec 2026 01:48:55 -0800 (PST)
X-Received: by 2002:a05:6102:a4d:b0:7db:320c:8f3a with SMTP id ada2fe7eead31-7db48fc13c2mr729509137.27.1796809735513;
        Wed, 09 Dec 2026 01:48:55 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm4888695f8f.56.2026.12.09.01.48.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:48:54 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v17 0/2] crypto: qce - Split the crypto driver into core
 and crypto parts
Date: Wed, 09 Dec 2026 10:48:42 +0100
Message-Id: <20261209-qce-fix-self-tests-v17-0-7845dd46b078@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPojGWsC/3XUzW7cIBAH8FeJfC4RMzB89JT3iHrAMDSWkmzXb
 KxW0b57x0na9QEulkD2zzPMX7xPjdeF2/T97n1aeVvacnqVBfhvd1N+Sq8/WS1FNibU6LQDrc6
 ZVV1+q8bPVV24XZqyEWstyDUSTfLhr5XljQ/18Yesn5Z2Oa1/Pn6y4b77j6Met6HSquQIUCGlY
 vHh1Nr9+S0959PLy708pl3dzFHyXcmIxDnjbAuXXMtAsgcJsStZkWwN0mjy4LIbSHSTvHZdiUQ
 KrloHtULAOJDcQRp05/aaiLynylRdHkj+JsX+ADcvUi5zQQ8hVbADKRwkhK4URALtyfjgYvKj2
 cWj1D/xKNIsAfAW2cdUBxLo/xRoMF1KutaKZG6YTEhEo/4AbhZAvyyAva7gkiNmL62OLDxY2D9
 22JM+U8Jk7Zwp8cgyR6sfBmkdVNCz0+AjRg0j6xZ2Kas/RNjT7g2aqkkmQHpk0dEa1LXn3Xi02
 eocgh2evTtaoW/tiWfDkixDYEMv8dfPC2jl85vcZpevW+h6/QvGBvO36wQAAA==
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6589;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=UywkUlyCAwVVQq9uupDWXjcGjaA8HH1qkXKhamDlbNI=;
 b=kA0DAAoBBZ0uy/82hMMByyZiAGsZJAXI6sgynujoNKZI3xhZhyVPp1cBGh/INN1VtaOBeFFHt
 okCMwQAAQoAHRYhBJHlEy3ltUYde6Jl/AWdLsv/NoTDBQJrGSQFAAoJEAWdLsv/NoTD8BMP/RKV
 zhHPTXM361d5Fi4pOeJtvgbe185gG55qoda8G36zVFqwymLV2ziTfgdP5q2+AaEjTxN+01Vrlui
 +BJ6JNLb7/KCQ2tQTNBdZPfECbm05hqZldotKmmYZQFU5EQVFBcYUCaF8zU24wnmdB06ml/TcVP
 dTqqGV3MwM8Pk8wgO2T0C/ssQ//JxRUAvQrun4xB3e4Gk8Cjt/ekmOKI+9E5VoIm859RFLPto0b
 6Z8eg3SHLW7XDdjU+yM6PegI8nxEfWhL9nZv8C+NVC74avong0XIsecWa/w+hhJanNo0N+su89h
 jQKXwyzcgF/heZ+rxl8+J7idauPJlWOeCmFkQLxdZ+mjorzjsRg4mN5gRPxQLAL3QxSDnnAYM59
 d0pevH/rd6itcUj+g18oHjWycgpuXNA/WfCZl661L/30XcjrIdwzFnSb4+KjhE4JXCR2/NpCv0x
 3uLiBQ2uL3vtorRElaaGgzFwVbuyDtf3xhtcsbVFamqo0K1U8JiZF1FS31X/Ik8+A80F8oON64S
 gOGJm/xaMGUyxa0h2lHO1/WhxAZoiZtM0coozqGWWtCm+mz7/60nWwHnaYAIx9Yw6Eu5yP5yXay
 XZr3laaYOGrrT6fc8hscBIO87o7Clv3xw/sExvrv6oGIHqV/AJ6kr3wkaKxZ+JGQplv7mb3SeiE
 FINj2
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: qdUM0kdrJ2vIxR2jg1F8LtKLT041lkPl
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b192409 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=4lbP6F_NndyZ5pvQ1wQA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: qdUM0kdrJ2vIxR2jg1F8LtKLT041lkPl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX5Np15iSbcPg4
 z6CyyJR4H8ixGmgVOzvrGGIT+4YxTbBIs2JuxBkIpVkCGgW4T0S/mq/muipuP2gY99Mds6HiV8K
 sU7PU4pEaGlIo6U99ZU/p8ucUaBP7zuuTgr3exU4ieRlCTO5tDEyYKC8qMKSGj7f7lodIhzWTR8
 IWa0aR7GkoGmUQxQmY376yKlkQBCS8bcT58xIWGKVg4MB7FK3Oshg9+l4cNrXvv0PyquGo5LgU0
 OXwF+snWv+R08IDTIF5mE43yvqItA3omkfrNlKPNBXctSt9oo9XJ4O78Q1miHJ0koJzfSCsqiB1
 pEZaDjjihmk59RNOmLxaxcFadsYLCXhqWQVs2mZ7KCGuHwwdKfB3WMsuEMxRZtsp08svpIBu0iB
 9joL6xsozVdbmGlRdEbY8lrmQ3uOk8zzaEdRB0IHD/eRQhv7Y5zErDlRhPmcAeqJWlYpxCJKACB
 6qmsmLcfhJlloEAD/Ew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX/dVuvErxvQpH
 BfmvRhZvqHk5/S8nBT9JXZ+zDrq8fwxQlfDEEEts4o86MfImdqW4GbO3YBf8v80X5zJGTYzR6Po
 Vdmb0T0yiiAohkVUvUh2me34v/MXfww=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090035

Most users don't want to enable the crypto features of the Qualcomm
Crypto Engine driver. However, they still want it to scale down the
interconnect votes to 0 when unused. Additionally, more features for
this IP will be supported in the future (for instance: for secure media
playback use-cases) but this functionality will most likely require a
new in-kernel API.

The best course of action in this case is to split the driver into its
core part and sub-modules providing additional functionalities
registered with different kernel subsystems.

This series contains a single fix followed-up by a commit spanning
crypto and soc drivers doing the actual split.

Merging strategy: with Acks from the SoC drivers and ARM-SoC, this
should go for v7.5 through the crypto tree.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v17:
- Make sure to destroy the auxiliary sub-devices before
  platform_dma_cleanup() runs (sashiko)
- Link to v16: https://patch.msgid.link/20261208-qce-fix-self-tests-v16-0-e3e69a35148c@oss.qualcomm.com

Changes in v16:
- Grab a reference to the parent module to prevent the auxiliary device
  from being removed while crypto algos are being used (sashiko)
- Fix Kconfig helptext (sashiko)
- Link to v15: https://patch.msgid.link/20261207-qce-fix-self-tests-v15-0-3724c40c8844@oss.qualcomm.com

Changes in v15:
- Make the crypto auxiliary driver depend on the core QCE driver in
  Kconfig (sashiko)
- Link to v14: https://patch.msgid.link/20261201-qce-fix-self-tests-v14-0-7323f051aa50@oss.qualcomm.com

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
 drivers/crypto/Kconfig              |   9 +--
 drivers/crypto/qce/aead.c           |  12 ++--
 drivers/crypto/qce/core.c           | 119 +++++++++++++++++++----------------
 drivers/crypto/qce/core.h           |   5 +-
 drivers/crypto/qce/sha.c            |  12 ++--
 drivers/crypto/qce/skcipher.c       |  12 ++--
 drivers/soc/qcom/Kconfig            |  12 ++++
 drivers/soc/qcom/Makefile           |   1 +
 drivers/soc/qcom/qce-core.c         | 121 ++++++++++++++++++++++++++++++++++++
 11 files changed, 227 insertions(+), 80 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20260610-qce-fix-self-tests-492ffd2ef955

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

