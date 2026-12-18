Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587895;
	b=r5dQ5p/Jn+ie2I7suwUAIqsK9TY1bW7iD2y7EqRiN7y2AaVsBsOy5/aO3gguyLXt0Rkf
	 mKgW/XmfIzL1gDpCkZyxaq4XXAq9AUBTrcilGv+49F+KA8BHP8bwVo9SgDxIgzjU8tko7
	 tWal0K+zFtagGWgS8tBbWyd1mWf6vhumFO6Ntyjg3zxA93Yyztf/ufrDADq/I97Eyssc1
	 lv7+BwQMkL7cpt4G1m3Zc7f4SqRx6S4Rc8LJQUlj6xoexorllCgZgZ1EZC8Cx3igtGS0C
	 pwqoWmIIYc6zl5NtpupGyOgxDMpMGpZNjt20z9VgRAkgxnx4HEncKXXWZS8V9e3WU9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587895;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cOQ8nAoWY5fey3W+nvk1utk2q+gtJ6p0E4OsmpPy6tU=;
	b=yrpf+Z3TvcYBbvynnPn10iI/JnvIkUJQjgCYC6iYOCe+AiXQODYrjQO29bkPCTWFP7+O
	 Ojv0CUGq/5AryZl06Vj3gkm56joqXQpeJewmdI/JQA+mFDS47CPcD9/f1zEkz+hjd57Za
	 qXRUmuS4VOvQ19Ephsxn+yb+FLgPNOZY298nHhlOuLQfVoW0mfOamZcpV3Ik4wJrZMMGf
	 4KwM/0+ySnJq3gRTe3wk0oIspDaikPhL+HpPu9Ub5TwVG4hx0c2ZA1SwbpvGU2F+nVs65
	 DLtbT22IIvlNHELxWyiWJiqQ7atNPFOgfj39YKdoWSWZCgGbdKLJuzAN3vHH/rrz9nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P2i9nLJp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cbvAJ6nW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DBD606A33E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5DBD606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P2i9nLJp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cbvAJ6nW
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QOQe2637415
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:58:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cOQ8nAoWY5fey3W+nvk1ut
	k2q+gtJ6p0E4OsmpPy6tU=; b=P2i9nLJptz5+ahnJaaWb6JWFo6HTTy6TwpUTSu
	2WdREuLjP1wiYP/EM0IOfYSvO3bPEJiN+Kou8STxoqLKH/6xXjlTMDMSkgGJVcgA
	DN3t7DDF/RaqJZfzYnk9hlmClPwvz4o9iZWZzPUo0s4y8zyBIqw7HJFd5K/oSemz
	DyyQi4s4ociaAqVk3iU2l1kbZAnBkTMtRAy2pzxRW0BqOFh+nvKFb7RzDdGqLWy1
	37buwmT1O2oc1DIYsQIl4NVYuQMpQal8XW0D64US9ueOxn6Z7ngOK+s4ptO8YM9w
	E574SpQr31hPqQzC/86tnjj64pDRWT1fEWvU82KUzHSEY0Ng==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp8830t8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:58:13 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f3969a2a7so306941485a.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 01:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587893; x=1798192693; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cOQ8nAoWY5fey3W+nvk1utk2q+gtJ6p0E4OsmpPy6tU=;
        b=cbvAJ6nWcmP4clDTTCc8qP3RItM3wfWIlUfwQkpvF5FOd5I20aLF5NxwEQFQGlOVxo
         sj2OGpC6zHjZyRh8dGu1h/9CP+IXfKwk9B+BsC0yPGSm5f2KTNKrOeHsbZG6l+G7FAQj
         2y6li5NG1nJuDePQA/9xNK7DuNR0E+kemwRmOU2xx9Et7KUn+thlwbVmklnoyc7B0VQX
         cwMDU9VDqyJ4xIwhMmVCM+NIJeFitdlIHasyL2TxEOJ8p0ZcODwUAkAAVOb6cjjmuopi
         JlQWZe/TQOXAaVZWkUnh9fGHfzLq8TMvZqhREsX7vdUcnloc6ze/z8UzEHCl+QUzfQra
         0bbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587893; x=1798192693;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cOQ8nAoWY5fey3W+nvk1utk2q+gtJ6p0E4OsmpPy6tU=;
        b=B9TBY2LAUHP9L38PiUXFXxhc7irQpzL1uTwopZHljXFehC5SSYedEfR4Iv9VxGF6sb
         TfvrGqxIKDLCHRYW55OMnQCF4ndbf7MevmFQvSXCWmv9MXFmB2QfZZ5gL7yINlcNVbDS
         K7p+mtH8+zzNBXdr8Flnq3hs/HqkzrmVzNkUm1Mc7yQAv0+LyzSiOMXiiJdU6L+TqIBV
         //T2dQo5nFE8mEBtOZrr7GfY/cgIyTkVCz9QExZCURvT1fvZABJuvblnb+d0Q8aSKk+w
         JqKIpA8TGky5+JJk0aGJBFfJ3kz0wNjdYz4SN72eoL9r0d8OHSaxpDZ66Hk3H9Js5qNu
         whhQ==
X-Forwarded-Encrypted: i=1; AL+hErGw1PK7S+LdP4/LKBW2m3iXiy6/vO/ZOhCPfcc83wAph7GoP6hxcTX3XYrTUoONE7xpXzKBNMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWybyLbe+QRJW7Cy9UOpjAFUicr8FszOeR/YkzS73fMyhrChda
	+fgPIGPhU5I0xOA/y13VNLSqfjicrc4eu+XOhW03Zecm8FaqrhT4ADg+YEv86IK3SNxeCr/+V/F
	qdUPVj1A2dtRikEL1o25d99p+oQWYUm6sEgsiFAV5c/x98HSk9CqogkHzuis=
X-Gm-Gg: AZFdTZez50n9RvnJ6cX/HPlg5JOJNcozTUOONT/AsGCU1hEbjON9jVkjG1F3Y+1zg9p
	xDhdlCCFL7a0iEJi802kottF1u5uIbTxDLvMhTVd4BBxUVXZUp56W8/+1UCv2LZHbP8wFF7Qq8I
	siifCbUv333s0BzzctzW3rqndHQivbAvlkkVXs95C7NhncQUk45AQsr2ZFY+CMWRlM5ED8qhPWC
	MCCTWgVOFFLeKgyEXdaJ305O1CBBb32JO1XkTGaRNHVOU1o9AgATR/hngAfd9UeSEiSsIvkB8LS
	hUJPS9iuAY/PPY2ErIqCez0ksanD9YjCHrur+If2I2KrH4d6lVpEzVOvfjppTNMicFrcUE/cPYG
	0H83UV5yidHOISpxHZCHEM4YXJOlYG3fRp1CXzkCHVLJvx5xhWdCRe1peqodn88rQynyaVHxjfd
	4Vy9PL51jcVK+l
X-Received: by 2002:a05:620a:4005:b0:94e:49e3:a01b with SMTP id af79cd13be357-94f0e97a19amr891789685a.5.1797587892722;
        Fri, 18 Dec 2026 01:58:12 -0800 (PST)
X-Received: by 2002:a05:620a:4005:b0:94e:49e3:a01b with SMTP id af79cd13be357-94f0e97a19amr891786685a.5.1797587892204;
        Fri, 18 Dec 2026 01:58:12 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecab643c23sm7349222f8f.12.2026.12.18.01.58.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:58:11 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v3 0/2] misc: fastrpc: hold a user reference for exported
 DMA buffers
Date: Fri, 18 Dec 2026 10:58:07 +0100
Message-Id: <20261218-fastrpc-uaf-v3-0-9715b602b5fd@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAK8DJWsC/23MQQ6CMBCF4auQrh3SzpQSXXkP46KWIk3EYguNh
 nB3CytN2EzyT/K+mUUbnI3sVMws2OSi888cdCiY6fTzbsE1uRlyVAKFhFbHMQwGJt1CVUlUNUn
 FibO8GIJt3XvTLtfcnYujD58NT2L97jtJgAAiJZGMaZSis4+xfE36YXzfl/mwlUv4S9T/BAIHi
 5oL4uoozW2HWJblCww8hrfwAAAA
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1278;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=+AdMY5TAtVQ5qBoCZOO9Qa+kGJxNSEUbHCgppls/3T4=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQOxSgevBngwmdmfoEm/qDmJdAK0pvFrztHzg
 EU1p6jjHOaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayUDsQAKCRAFnS7L/zaE
 w5B3D/0Qu71HzNrAchlyqMsu5dwAJ9OeDL0Klo7h/F0BKZoAmGPtdn2bakuAh3XTERgnfNptiwX
 AQRpI/oAWn8ZkBsbZmtHXUQXMqClcOU5nWDVl5eyfgLR/GZqpVcpuOm+qZzdsNDqES/EBXI3DhV
 ReUEWz6Nu27Mbkrc7wauPOVaDyL8gSXwROVXqNPQlOpS/CLgi2mYDu6XnAR8H0kakc9oCBfk3DF
 9z24yBX+/Ror43SZk+KoWC2grtBI4eLWEsftU+f/vC4e9dC1dDSzUjITPo8AwH2R1IiF3GGocCg
 gPeIBK0mRIgObrcIErCNNeBrh5MTnp6v/KpEOnmpS9erIfF64DFMszKNsKcZ6D/pPuq3JyfigpF
 YvY7mN9FD6uti3GLS3ALslvWcdEOvmqX34WtKouybxmUaRcg6TA6k51GDPfI/h6uhUid2qK1IHO
 DUGj4NQjqm5Q2wBK/x/VaBVQbmiKKMnUHZmNtftgqYoi0q7GxxlkDjRCJXTs7qXez0Dc6xy87De
 TNTXzBf568MMA1fZ49/nCKGjOy+HZ5JyRKo7Zm+2YLgRNvss8v82mQU7cnAsqTsUPxaeq3K9ji0
 intCYCWTQPfaVXty1Ro05vXwgTNwRkFqdffsPCyFRmcHnwcXg6jqyMtTxE9akb2mg8xCnCf4tv2
 P1tSE4+qS8xWyvw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: D8fB9_BOy42K_xTLJDgcEJmTmKeJFRhH
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b2503b5 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=HnW26SmT9QO_DAj2Gb8A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX0i7SLn37EXUq
 rchxI/WPxMQpePB2eSt4Ps8RxgTxJmkC3UUCoCzmWbfp+nbtMpzG2Eg26ckF1l7WiUY4WpCkdAX
 g6t9JnJ/W65OqkNfDKaIPGo6gHWQuldUWNwDITi5VlBaU1ytEvZKgxtIPV2iK88pEFn17ZFuell
 qnFmNZY5hgpBz/t0lsjlpmOTjCydj74dD02I1tGrTRwEABm+TlO3UIE+PzrEJ72tY/nik8M9eM7
 wfRytYW8OJZ0Sx591wVDYyJNkI5AzVgP1HQRlDkVdFvXnpRCHCPberEyzf3tJ6fVLxcKlpc+O6W
 ymC5rtL4dFCvBgi27HkvJz2P9x8WXdKhw3cKkBgfjm93S9UOHGFVFuCpGq0MgWG54CZNlW1CxHz
 TXgrKW7fnRNmtcI3mPDHkGvPqzFOJ7AWH2FtbLxKuIpQJx6swuYwp+de2qMJ2LBcvtkqBzCY8MH
 q5zlgWRfan/38wrJQeA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX/KlXugLkX5ii
 E7kucnijBujo7+buRq2bzmnwo1QXpJ9ehCSktf0vw05LC3z87i0BE5eAtD3NRDMrMUoTeAylyiy
 VUrktZzxJRq9+Ux/iDUuZtW3PAoGfAI=
X-Proofpoint-GUID: D8fB9_BOy42K_xTLJDgcEJmTmKeJFRhH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

Fix two lifetime bugs in fastrpc found during the Qualcomm Seca bringup.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v3:
- remove the fl field from struct fastrpc_buf as it's no longer used
- Link to v2: https://patch.msgid.link/20261217-fastrpc-uaf-v2-0-e2a0130694cb@oss.qualcomm.com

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

 drivers/misc/fastrpc.c | 26 +++++++++-----------------
 1 file changed, 9 insertions(+), 17 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261214-fastrpc-uaf-554267346030

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

