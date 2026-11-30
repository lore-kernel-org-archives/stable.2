Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051249;
	b=es1wVmzl+Kf1pbEwXqiEiJEYBHQhVgbVCFLSNDPbGLRuU1ZgdcpqED7eVi1SpoUCHyAk
	 X8evSvl8HJW3nSmGokzDgRUxBQ+OTsbjNwxYcnoDdo0F6GI+S541O3W4NTUfiltnzzZ7z
	 t4VAQ3n/4O2RmGFiwMQ+qpYFQTzPAcq21r3qFjACsXWL9FHpISuLC53VG82lAWZhDrxws
	 Mrl4qgcG5Yi9lmAAaVRGQeQ29+TPD/M/p3YwjqTA5B6k2EhDRkWo4SPdOo51wlI8rk6DR
	 h5345qEbjWfQrVYRXLO+0JLNIgiKhOG/cfkrNIkqB022gpGUdI8oGw98g7nM6l6L6GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051249;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=H0vdYBFDzAm77FuyEkBoroW60Zmwk+k98KOG4Cq1OgU=;
	b=Ycv/q7PJ6bDc1jxRK4C1r8HyJQlq+SW5YeXkaHYpwCFkyRYGqp4SXqmad9/BpddGFMSO
	 7voNyb8DWCsq0SvycD1njDGLy+co+ToQ6qraFv+6PZmuXmd1GXsBTtVCrW6T+/iBKIgkH
	 LXphSWjpOSKi9oGpAuQj2aADgfCnO8q61PPAykUR+wwxhZDqrQDI0IrfxfBcrrtmbUbj3
	 +C20pr7YmHuFKba6mA7LnlVRQudHULvMNPLIILr9zWueLd08btwoz6Xffw4ikzhPvCOtS
	 hybdKrXqK1oetsZZkkkpTxtCcaopr15UlFK5HkAXCH2Gd4n+cYEUJuYmmdVCXXymVVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PzZB94zB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bfQiZhCl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB46606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB46606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PzZB94zB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bfQiZhCl
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD89sT2348433
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:07:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H0vdYBFDzAm77FuyEkBoroW60Zmwk+k98KOG4Cq1OgU=; b=PzZB94zBAxT0Fl4T
	P0RIGyHh4nD96qbGERpiESoP2WZvRjw+x5U20MExssEA6GZ6snAKVPKAHOF1C8gA
	32X0rrnzX766uXjj3Xxv/O6ZhJivyd6v1Y0o0LMEVZKwf/2vPaZjtwVOqk1g+6Yl
	llYQ+Yq80QaLrSBUWk2OMKGCa2WSNFdlOJAaV7Fo4v0H92If9iuoCV1LcO8hwr2d
	cn47UQRZFJTHv+Ft5EJd2qXnHL5j/1I5CQvsryHDykPvl5tdffFU1zYcMMItiI3j
	44w5u/f7Y3JkdZlmbwPnTfGILgilb6ljzjpvV7VM1dQLGT6WmF7mRm4uF1I5+ilt
	cikMQg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793h55f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:07:28 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b587df8d13so227737c88.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 07:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796051247; x=1796656047; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H0vdYBFDzAm77FuyEkBoroW60Zmwk+k98KOG4Cq1OgU=;
        b=bfQiZhClhT7BS1KdFPYg6tfEHVuPI/mhL40VP6nG9NqZk+X97vM/k2Cf3x0JmyjOww
         xebp4qO6UE9MEZgBDZxYx4z0Q7b6tbWm7hNJr+24xCslLLbs3G5I4E5UVmOayCeNvydq
         W3D/Ps8Wj61QCT2t7DH7RLy0ueySVg3OuwAbA6qn30fI9LQo5kYOStnh4u3ZwqByiEKP
         1y9yN3cMLrXc0femAeagbUdLLRSUj9dQS5Z2Zhrhwton7ks9xfwtvuFh5Ge4W+TBoO+D
         2+Q2uNx8GTYCMwSSnkCIIliWLHBy53qaLdjI/fkyQhKZ3Kp6YX+ZJU6Vz4S37oTtxC9s
         kfOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051247; x=1796656047;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H0vdYBFDzAm77FuyEkBoroW60Zmwk+k98KOG4Cq1OgU=;
        b=Loy8ytP+4ltSySZBfGbE35RH4pniYOGzte7pVmx1dqd6HMm4NYJ3oDTaWDcGQgXnce
         5JtVdKVH/YiQD4ZJngx9qJ/1ZcqtmVhDq3J5d5eArpGBdX/QkIp9+jmziL2A32D7HYCO
         2TTP/KP1rBJ2ndquYoX16k+uiZyLtpDAhvyI6XT0vfUOxaZlL0gWEZONMherkt3AIubC
         JSgPOliHlnkWi3X074LPlOiI1g4b6c+sBzl5ksfWoIjnUCoRRtUrjyEx5j1SezC1KOE9
         Xc531Buo7kYS8fIIyElANbF/9NsUzgUk4e6AT7LzVUeGAX9p/ozY+8w0a0yltB2eowjP
         tpFg==
X-Forwarded-Encrypted: i=1; AL+hErHs7UscNSyAEirMtrDYvbwResiNraxehmvVu9aQ6SoQABYRpELyAcTwzHkYEoXl1T7bjbw9eII=@vger.kernel.org
X-Gm-Message-State: APuU4Z9074BnY0RRYqLQnaLFJdmVxFeGIie4Q92wjroYSsUQaPiIPRYF
	drGCqOexUU6TAV3ydC5SyO7Pn+KUk+UyRFATaVnAvseeXvMIFgCkoFsAZ4+Sy4LY5Iuu2n0ElMz
	UWKlYtLqtzHCh4dNeOb52394QHkJdL0CbxgGHIMIFodSJWdigIpQmeBd4+1A=
X-Gm-Gg: AZFdTZcARxu5bY//Gb8gu54vcKXXh3HwUKpcrV0oWG5xX2zhFdHvTzVbZjKjEIMAEVC
	jNj/QmARl4jAnzu8PP4TUXgGt5vLBYktfEBW1P+TgoTpLfe/BI+2Xcz1hrusagh0mu3gnmrhWPX
	nJAT9RbEGPllk4kFotKg7KQVZS2+nvG17DiKZXuMi6HwuliaP6ij42BUF8BMp75MzsLgUnoUAK8
	QpFgDN1WmKnKFPMpZfEzpDEZ3tgC+cwWKasRM2boXuI5HfWA9M9FeTD+PxkrXwdvgKdFS2cXrNO
	uwHZzob5y3QT0+l/EJ/U3RF+TtyJCYeXIvlJKPb4RCQGuPQyG+qwQUeTgTt6HFUCrxsAQ5MlqFm
	6cI6BYETHxKO1WpwirBw7+nQngla4llSieJDANAgJhRxdZPzKg+s4EpJy5wCKBAr8BD4AJmr0vB
	A9R8xechJX/JXbgmR0VoUMvl4bfgRzMNwc0g==
X-Received: by 2002:a05:701a:8459:20b0:1ab:90a8:87a2 with SMTP id a92af1059eb24-1b5524b0f73mr31268892c88.11.1796051247241;
        Mon, 30 Nov 2026 07:07:27 -0800 (PST)
X-Received: by 2002:a05:701a:8459:20b0:1ab:90a8:87a2 with SMTP id a92af1059eb24-1b5524b0f73mr31268858c88.11.1796051246615;
        Mon, 30 Nov 2026 07:07:26 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b59d8c0cafsm24803646c88.7.2026.11.30.07.07.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:07:26 -0800 (PST)
Message-ID: <91b3b23a-a819-4839-ab0f-93b4511618f0@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 07:07:25 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5.15 028/319] wifi: ath10k: Stop unanswered temperature
 reads
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, Filippo Falezza <effeffe99@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sasha Levin <sashal@kernel.org>
References: <20261126144006.732901931@linuxfoundation.org>
 <20261126144007.376524087@linuxfoundation.org>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261126144007.376524087@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX9jcaetyZyGMc
 F/b1jvf/5TddODjIgOUA/wc1W4KA8KzKHxYcCuWSpxKM01ebl66oGKFk37LYY1WtarYlGB2vkOM
 /mdwWjNjG/cOyC5smXpe8xY+PXh3RDQ=
X-Proofpoint-ORIG-GUID: MtKJpI-vgeYPY7HDkm7-LB42P3izVsn-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfXx6qQzh0cnKnS
 GKARQhsK8G96dSQENwU0p3LFpduVbZXcLk8jhSIQLKjIyloeV1CTIw+zzvMfFTOjJQoD7gbp+m8
 rhwxoHrNkjy8x+se81suE55Jl8wATaSMU4Gx7zQBw7SCGDSlaMEbv0iS6St3NYSxZci5kFHXG+k
 mK7DitpxvNbLnBXAC6AgrQEDsp1CONzFVA+QJuO1SRgdBL+ZN7ZUH4HpYfYm4doJVrYSgg07jfR
 FJQ3B0dx2TFngVdkGbQ6NyfOWcc7VQmBdRjx1eNgp4XtuxAc/vSCIczyWVyQQVcr5wtpfz/lIzD
 VGJ2Sfe+necKbl3VD9LEleBXuWo/REh0RQYrJMMBHSlP+SR/Cr/qCmsVAnPcuXzvzJ6kzXblrav
 dJOlp6yZOhCI1JDl6dDN+19D0Tu6oXgwINN9xJtgMW6GdFDdi3i/QqLMlsQZV7Ukfiselm7RgT8
 6GwbyDL0XpeSJmj4xiA==
X-Proofpoint-GUID: MtKJpI-vgeYPY7HDkm7-LB42P3izVsn-
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d9130 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=AFs2okUD_9vnxiqJAYcA:9 a=QEXdDO2ut3YA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300060

On 11/26/2026 6:36 AM, Greg Kroah-Hartman wrote:
> 5.15-stable review patch.  If anyone has any objections, please let me know.

this was reverted in Linus' tree, please do not backport

