Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798171735;
	b=tzH8HQFQ0R+iFe5Cv1QNKleTH13BQbdQNhYqLwy0qrIJZktWcp7CHHr7oHMfv2GpeMC3
	 dcX1de8SqX7Tq8FEktw/+l/uWt6KfIgceWwTwSCI7WfAddEDcSziieAroA9v3oMhqrQgb
	 LX1iXtMdH7cmTISg5uC4A0LC3vDlxmbGQ7RnTjvre/dZRLEVuBqHSEFLLQvO+EKxW+SiG
	 oPTOFV1XYjAKWn/7fIti76AJDqwl/ElMijTHpki6yY/NRWOF7wk158cngXlaupE6lFX1Z
	 6Flkes71gWcdbktKnI6MZ7YNRtcCyN2usD3dH9YbTc7Qfm7SYSgPezZT7RV1HVdqdGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171735;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W2+xHbKS6KNJETDOJSilvRSB8AyDJYeDCmrftdMNzg4=;
	b=b69AOQWpMIgWkzbfTRczQBbCxHnOukTNvpVGGLbWm00m/I9+vCakx9NOXRWq8nWVyR2F
	 2Z0wOClZqHzmmmNvgHOu1cdoR93vpr/ZoW5za/rB5e9ke5LU3wEimaS14i9et48e9TBXu
	 y8Gtac4bkobJKFy9hZSlRwKGPgLdBiwQT4udWfmt3QY4VRJGzHN9L/IKPqnZp/wJ7V28c
	 bocl7YwcwAyCHSH9xSxDHesZckxXqtPXl7auO8Ncjyi3+vOse7ufGMTvD1xmIrdoAaKFa
	 VNH3nX79N904WxnOMZnLu07y7USKiiv5JMQtqwP9/xKpKZF8A++ztjmeBSqh05YTUUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B3mLVMqY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NncZ8Ypt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D4E606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 04:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5D4E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B3mLVMqY;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NncZ8Ypt
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP418QD2100225
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 04:08:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=W2+xHbKS6KNJETDOJSilvRSB8AyDJYeDCmrftdMNzg4=; b=B3
	mLVMqYE+UaiIku0nZmol8t6l1eToPgmIyUTMYaT+mkxhHaJqkNVZHHjNddeYr9nO
	wgWriv89RgliE6POyKsLt7hiLmLbzX2Jknk76K+DrBWMqttEwNNSWVYia2vzpS6k
	jKGfVhgU/d1Lr34OLyj+CP3jgGxfH7AuXjs6tVO7u6GjhkVg4cZ+0KIce5KQONAD
	YdegWnVp6E6V2UvJzbvI3dzI+9zvYQNze+WDE4GPJZaOGzVql5Zv9eEHRZdu8wX9
	mPrbrBR93GYmX0QWMIka7fPU7swQjwjmgfUiMCvpthr94xEsEsiUdZpkdtNwI+oK
	CODqDmM9PznHEztUu/4A==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js8hfh38f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 04:08:53 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b9156a9ec9so31481717b3.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 20:08:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798171733; x=1798776533; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=W2+xHbKS6KNJETDOJSilvRSB8AyDJYeDCmrftdMNzg4=;
        b=NncZ8YptrHQEajXqugxhLp+SX5OKHXz0kYAsaO12KXzEIjcvYQHmT4HdGueXWfmiCR
         3Fs1A6JG2aL+BQutUihJ+jbL2AMyJfXFaFOvaQcwhg70CZy24r1Sm2KvffehlBb4RVlk
         bAjBDv05oQkrM34AcJ1nLKPKMseNQkdmd0VN3Q/MrvGK+z4TUPf6C9ciIZGW0iEVE/Nq
         kSlGg4Wr5FfkBC/roPFNq8o62vahMmNz/HZcsVFqc62+wTcXKoyxmjBCF2BKz0ZskXSh
         VP6Yli4Hk4jYu+ZunRwOhKLMpExOIFv5qpbWYh3pxd+Woum6+a+SY5AHOQTJ77KxtmHT
         T0lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798171733; x=1798776533;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2+xHbKS6KNJETDOJSilvRSB8AyDJYeDCmrftdMNzg4=;
        b=A1Mk8v/LP4o9bFE0kknzrwyHGTColMDETXg62pzp/NPyjXWMGJucFrnNuB+SzESlG+
         LJJHh3HxiNGGan17oPdi3j/85IPqukNtA8Oar7xQG4byKMw+TUTnSYt++7rpo+Xfd/QM
         7Xfm/QJr3nHA4wuJXBF4hra0DZJZAX/LzlHZVlvPAkm5fbt3FNYqHJTum7TG8MtU4B66
         a/Ln1nXwjlXjzkTN1d8HHf3umWFSXT/h7IQuwDrDn5xjN4LatmIRjsCfes0jhXaZkYn5
         EoW/XGEWhwqknVsyYgc+eFPECWWv2MGUHULLGxGjqTJFHT0WhuyM6HSIdb0nmZRwpkLh
         Cc7w==
X-Forwarded-Encrypted: i=1; AL+hErHb1dTc7fu/ZhUxhlRpft0z+ViRMEWOKezdECEW9+zAQ34x8SsJ3TgOc4vXLclTc1aLw6pZK6A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFM+h+7coo/OCjQ9ZmQ4mPWY3L6dlkftwWO84eawQJsLHSUXMiu
	vhcNaG20YlUzu65cezZ3N1bk6bkJoSEk1MVmlV1OPpOeWRez/gML5BDeC2tlNpDMY/TwBjwwore
	06doOGbWc7NjT8fvjX8EWZtn02gp5rQv0dsUVynVstb56YGAQo4IbiN2sesmEjTjoXz8=
X-Gm-Gg: AZFdTZezpPr6mSGFSC8zdEB9QZswuZS4wdswPSAngmBo4/2UTHVuEgWcjBRBnq4gwNC
	V+YdpvMWmJf7oDYGLNoTsxPSIsUbQbgNQElaCTN3S4Qv2bjEx1XZy1S+PUnbwVyWNHOSbN5MwjM
	5cf7Bji47UD2HODIkAmEdRpzuBSMjanvTfRZso08WkbAX5aPKf/2vcM5LuwSxGbLnIos0uY4kXW
	LyDxH0CU3Z4m4xniPCONsTDslC7RkGld9462zsp0DrkBvAG+1GVaqXyVEEixcGvNmlnwuZ6jRfJ
	xZhIhrETCML//hxUhJZj36OvvRAP9FUyD1nqYMRAl9DajxDwg7VLWUuThQpQIH8hcrLAz4HAhVr
	lLWubt63fEs7JNK1GhTHcSnLYOFyVr1t4FVeiuUlU50RH/lB9ifXdmipHtgWtCFmd47RmbA2iXu
	MO4aUl8e0YUHMKP0wZw/IJb86gQfiSQRct/P8pxaXEZz55RJ9ZfS9VyLY=
X-Received: by 2002:a05:690c:c504:b0:8b9:22d8:5c73 with SMTP id 00721157ae682-8b922d85f98mr31919987b3.12.1798171732820;
        Thu, 24 Dec 2026 20:08:52 -0800 (PST)
X-Received: by 2002:a05:690c:c504:b0:8b9:22d8:5c73 with SMTP id 00721157ae682-8b922d85f98mr31919847b3.12.1798171732270;
        Thu, 24 Dec 2026 20:08:52 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ed0864sm84996307b3.26.2026.12.24.20.08.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:08:51 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH 1/2] media: qcom: camss: vfe: Fix out-of-bounds line lookup in buf_done
In-Reply-To: <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com> <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 23:08:49 -0500
Message-ID: <179817172957.40631.18136805511450976821@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxNiBTYWx0ZWRfX6McEw+iJgjjR
 PshyuA9TjZIVf+qHaNGjATR9G+jb2g4w0UGYFSeNFiMu8e83+ShUssmuhd4gTV8BTwSmNOryEOt
 MXadecm8sMtBu9BLbfWGNiPmM+RaLus=
X-Authority-Analysis: v=2.4 cv=OI+yTiaB c=1 sm=1 tr=0 ts=6b2dec55 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=6jbKIeu7AAAA:8
 a=EUspDBNiAAAA:8 a=9tXNMWR2cBkxS_csEIwA:9 a=kLokIza1BN8a-hAJ3hfR:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-GUID: 76vsBGYeIBaQ1kOI4sXQtwqxc3VDdMB0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxNiBTYWx0ZWRfX7TMqH+7d/nfh
 U/7BNT+HbEtCxdqHFtb9SWKvl6Ib7oWH8A+1/Vnfnqp4jqlg3cNKlCr2bMXqZQWmNIyrkY02xny
 Gm/WP9EkjzPBhXQ4GgMAooGYHrEwTAZHct67kOllzyG9PjgM+QyeKDIF7arf3zbJq0Uoxaq/G02
 fQ9qbczuILwCO2pD1GBhFDpIzwXKas22f/LiWJJ3ZhUUZ6+Z4Dz2/x5WWokmzsjHoJisAN7xHRR
 zmGRC8Q8Yfg5MPd4xcp/WXwXLhvB7dJxxNPy5bI0/NRofrhRAOzIeP3UG87QAdAsfHCX58DKa/T
 KYxiun/AsR6kd9eRI9O3zr7yOf7MINA8pxKr+9G6J+qIAfndNc+v/DNF6MguuerwZ3DUOhcZvuS
 g3TksV4c5u2Ic9HqxXrPvZybRTu6jtsKuO4NKgnQok6dOWfGAprzalyp/QQh7aAkaiGnIXZtt8X
 /Gl3jJVtna7jVCv8eYQ==
X-Proofpoint-ORIG-GUID: 76vsBGYeIBaQ1kOI4sXQtwqxc3VDdMB0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250016
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

On Fri, Dec 18, 2026 at 05:14:38PM +0800, Wenmeng Liu wrote:
> [...]
> Move the lookup below the existing VFE_LINE_NONE check, under the lock.

Stopping a stream in a loop on the Lemans EVK crashes next-20261221
within 300 stops [1]. With this patch it survives 20000 [2].

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>

[1] https://lava.infra.foundries.io/scheduler/job/750517#L7291
[2] https://lava.infra.foundries.io/scheduler/job/750488#L7409
