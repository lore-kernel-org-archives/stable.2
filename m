Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807497;
	b=lUsMBTgwRU5/5g3FDYZfOUJrA5PvN7BuptYWA6M509iMDQmVoObkG0E8ykTfV4RkOze9
	 jb9SzIthKxmjK85ItqjGPMmxXIXmIh3NmzCULn6fNDVQseSFrf9qsVfNoVFUGbQ86u5LN
	 GWdpIUadKQKiHxektd4J3DGqok3RwtUkHBmHByvZrRW48Sx6jMUmkvHLLS1vQ1W+qZvok
	 VT5fv3AqSca+a+IbXlNot9CBdUMsiT+7BFgoRoVayXHeHbSCMzmVaZ6/BNUNErTZRW12s
	 iEJY8fN/QgYOQXBDwd8a23Ep70HKau5TdWJBUq17g4LQN0DoukYXJrgWJKESXW49+pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807497;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VaXLdZNDEfBgSroZ4wniXzFIFsAD4tgDtodgjlqZr9g=;
	b=UFdfcwWwA7ORImAIt1MFjQ2339ydGA48zb6VGrkJaEqkkl5AgJYZIc4a71dV1C+Mg+hd
	 td6eLR9DPHh/Faf8ZputAyBIXz4z6/yqAV1nvOUjPldB8+L4oG1mYfDxo5+Azhk0xJyie
	 nagXh/7ifSuIVzlUlHWlBTpQY62yc++rBJeYan5QY2fTQERAxhDBQuguy7W12Vd+gk3Gg
	 K+77W9FRJSDY1Glp1uqgMjgsK2k2viiE94jPEB9g7qA0Lm2neL7fjO8R9ripvXhHz6X1X
	 Epj1GMcMbfGIPaGuximUhphhAt3B+BtlzlngFIEI8rl1nSbje8sfbWBY4HDvtmChghQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fuKIe/At";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jApaIe6E;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AEE606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 09:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1AEE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fuKIe/At;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jApaIe6E
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aJgJ3273609
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 09:11:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VaXLdZNDEfBgSroZ4wniXzFIFsAD4tgDtodgjlqZr9g=; b=fuKIe/At7vOIVYQx
	As1AN/ozEwfedaye/M9VW3YblGTQlGCbwohicBPSqtjBIyksQ9W5WEH+f+/Sv+9p
	GK3qygaT+i5dDIFniRKT6K8zyxBMgjmSx2gnYQD79vnw80cC+vL2gZSys74ATgMW
	S3HG9kLKKtETDLlFZhrjfDCS9eLC6VKNpRbmrlHyBiDcdq8KKR+6AILX1ZeN/4rr
	i51iFuS3ChZMc308NcBF1TvbsAcDG/j3WO7HzJMzoU2ai70iM8pm1Dxn8tdd6pEC
	GLstRObtOfy585y4JoZiOQhsUOLUjKP22jDcZ2LPMtPnYdDwODJYW0hRWND7lWg6
	AVcd5A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a9qnb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 09:11:35 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so156631085a.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 01:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796807495; x=1797412295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VaXLdZNDEfBgSroZ4wniXzFIFsAD4tgDtodgjlqZr9g=;
        b=jApaIe6EDU3lcrvWqbjVFNhs06nJsqqaEaliDfXNCuclKoAT+z9wRv0qAbvaricSFS
         PONYRpcrQqNxihid3NDiApJuJHdttdBvtHmUVW5Zk4PmHZThJxxgGf8AyrR7ftpfVX5T
         GCyzcjqtCpD/yzWG/jtv4IBmx7FJc7v2T1t3TGepHOYxY6Fs9yWg+JLSjRoZcyQCx9Ym
         JVvJbPGCOeZ4bzcgz2Fm8ZvxK1VKTTB8N1k4VcF6XrB1usKRJdrdLKSOZvOhqzpXblpz
         y8b1BZVQidRIuOCUsVTAR/poeVllUa4qtW7tQku2ZORtTyVWIXXl+xrO222BDwA8+1XE
         waLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807495; x=1797412295;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VaXLdZNDEfBgSroZ4wniXzFIFsAD4tgDtodgjlqZr9g=;
        b=OeNfut7dCeUmQpwFBDeTV2+7cxtF9ZjyzPVfeVddkyqVpmWybBhVV9MrPrXwOhQKmQ
         FE7iLb2A0hthjU/4ieZLebHP/BITRcZKnMagyy8tZZpR/41rAHknq/XSekVXF2wF4FBI
         4UVByj+he5yk1YO1P9SQCzTzLp+ztOWWISChxFO70TEVJMOx/uVTjcdDFpafHA78u5ab
         5Om1lP6Kq2XaaygPqUUEq6pEglgx4tu8NG/FtXbZ32wdgQjsv+sk5UzoTlVJvUHpu+qB
         VAU9qdh657tdMaT0OcKET5ror9yMDVpRWqau5fdMlwn82aOBrGqK69gktcm+nVtGWuKx
         LJrw==
X-Forwarded-Encrypted: i=1; AL+hErGMWRpLUzST/YEQkuup2qwPoSyOCc38uQA6bYtaFkW8Bcoyt0CL/i9uSRws99Nzf2lA9o7VEVA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PVIcY451iFblUzi7vNt9O6+bCwaIhzitShGCOdO4K7A9Jeuva
	c9ett8qUn0uaJVrumoubvyNuFgTXFgjO9rSRYXCfv0nSVq9r90mNNB4BUyI9ppP2H1LkgLL4Xr3
	U7xdvCSeOBYK06c30PbusaoGPLyoXmZeahEnTZ1zAm3wA1C31K47vzV1MWEg=
X-Gm-Gg: AZFdTZcldLKKLSGMy0j0JIy/aWGa/nYgRAPs2UNOjEX1aoKEPi0evN+XRbHCAqo2ZA7
	5zxz7pDDJ/vnXMy7JXsO//8Ue/10UzWE3cKtlC1Aw+1G5dW+jVLxsT6wPMfBx9bEPFHT1cu0aQa
	K7psYFeETAF9Mo6FXcsEcEkAyTNqrTIk98WPYfa7UaQfqzKMp3GnFzh1zfAgKHMb0XHMp0oCmtg
	HvvjbPv+Zq62hchl/UNfDOfYSU28uuN1bGhLFfQi4lVMIKVbSknyqq6uyG66i0zryEegfzeF1RA
	ZoR3KF6wMkVLbymHhG+9KSJmRBFzOY2QcIQApguNjCRwykUPFTqntqDielVB97Y6t7MgzvGUgik
	tSw6JPVWkaqAQ9lqi4Kfz8RPoIhNfWWD9CXdKSIEmbSzL4WUjxnLJS7DwJRpkjcoaUhZltB3Lpc
	Go98AwZMu8Ibjzre3uI3vcaPXbBSGcjLjnoPYh98HCJMglxhEsGuuVBl1eujibOA==
X-Received: by 2002:a05:622a:4d03:b0:536:458d:525e with SMTP id d75a77b69052e-55e7d9f061bmr24781621cf.37.1796807495097;
        Wed, 09 Dec 2026 01:11:35 -0800 (PST)
X-Received: by 2002:a05:622a:4d03:b0:536:458d:525e with SMTP id d75a77b69052e-55e7d9f061bmr24781261cf.37.1796807494526;
        Wed, 09 Dec 2026 01:11:34 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11ced1easm21137005e9.8.2026.12.09.01.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:11:33 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>, Kent Gibson <warthog618@gmail.com>,
        Linus Walleij <linusw@kernel.org>, l1za0.sec@gmail.com
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] gpio: cdev: fix memory leak in lineinfo_changed_notify
Date: Wed,  9 Dec 2026 10:11:31 +0100
Message-ID: <179680746623.8330.7474076147657705498.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126124751.3184158-1-l1za0.sec@gmail.com>
References: <20260922-gpio-cdev-stack-leak-fixes-v3-1-7a0c7a4299d5@oss.qualcomm.com> <20261126124751.3184158-1-l1za0.sec@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b191b47 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=b_j4O1mCYFW_sobya38A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 6fQ5T-aXmxRUgRaK2RA5xcY6ir0H9QCm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX+9Y8QREjPxJq
 Wq/Tdri1AHSr9y+Z06u5IBXODAg0Kn7dQeWsk3rLZCpxUETfPuimS8qkqbs182lx36zXn/dn6Qv
 9x+ONM9nI8Nz9OCJSK1dtc3WlqpsY4x9T2vnlhU7Z+rW+pKhNO7KfpbG3pIBLcRp/uY9DeXNHD6
 ixJSxfydS+JfDKXkiAvu+N3/nEsqh4oVXcIOPPnrBmkOQLr5DzO5actpd43QVFtWot+M+EPt9XQ
 iEDTdmPNkob9QMNDG35C+FGUJIaBzfvFkc7nh+5c3NARzTR/FMzykDcFw+ujJV2g0tTfkobK7FX
 uKuFmfNbzt1rynbcrQSR1AxNlXkhKuw7+NlCFMG/LNWRTWML9wvuWMpPqZ1VX4nilENBCp0yhnw
 lqRFaXS/kb8Vy7Vgy6wJ4rJvYNjcYnnqGbDkzvGjuHmdZAXi3MDjknHcuyFV6fkwdZnCZQKpiIH
 PdStiUMTuOSq24W0DPA==
X-Proofpoint-GUID: 6fQ5T-aXmxRUgRaK2RA5xcY6ir0H9QCm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX5YgVxZONvzxK
 lh8tfNfILjoU6QFdbfUAsJ2ncgf8Gi9YDOAMPmhUhm59QW8thHhpgV590Lv82X3qKJRGmSpKewX
 Xx9g99vsWRN8ysszxKDMe4Pq/YFBepA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090033


On Thu, 26 Nov 2026 20:47:51 +0800, l1za0.sec@gmail.com wrote:
> Commit 1feb5d39b05a ("gpio: cdev: fix kernel stack leak to
> user-space in error path") made gpio_desc_to_lineinfo() return an error
> when the GPIO chip guard cannot be acquired, introducing a new error
> path in lineinfo_changed_notify().
> 
> This error path can be reached when a watched line changes state while
> its GPIO chip is being removed. The state-change path may decide to
> emit a notification while the chip is still present, but before
> gpio_desc_to_lineinfo() enters its own SRCU read-side critical section,
> gpiochip_remove() may clear gdev->chip. The newly acquired chip guard
> then observes a NULL chip and gpio_desc_to_lineinfo() returns -ENODEV.
> Driver unbind, hot-unplug, or device-tree overlay removal can create
> this race with line request, release, or configuration changes.
> 
> [...]

Applied, thanks!

(This is one hell of a commit message for a one-liner...)

[1/1] gpio: cdev: fix memory leak in lineinfo_changed_notify
      https://git.kernel.org/brgl/c/b7ec917b515d0d3cdafc248d7b823b408ee1181c

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
