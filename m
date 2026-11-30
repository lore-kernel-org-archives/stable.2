Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051314;
	b=j54+W+HvAjoogltcNGBXE6zBSAtqH1yPh/uuEFMrf0UyV0iDA/EEDeK/7DMN8acnyL9T
	 KalLO4WTnktMZpLYnPMiZynmFgF5AdomL9zSRD5+sgnsWk9FZR6t6rjAhzOf/VT/AuFg2
	 keiZHlinMlyPyrV2U0t48qfPmhlPi0Q3/qaSH5dVa4Hu74ZnwzgphL2zZSD6N+waCJiJH
	 +VagiXyAHV6YFuhJa0Pb8PnXGWDxOmjt64VLroYoFP6NE+8oKjYLKkNSLvGmVcesTpRrM
	 zz+WkuA+5b8m+henssmL90BKlUVZGCI35glioJNT1MXagxvIDSTIcGVDZG0Hqb89+3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051314;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=voKNeGCfjQ/RUEKB088mfJSbQUo0HXAkc1H/W5IHZDA=;
	b=5s+e+gcbnSFtzAwyfxSJhbv8h8fCd/VIPTG3TUP56t6IU8ZGqed0w3oy1APHft1egPa9
	 AzRclivRf3j6kKqTDdp0TB/CSOq+sr/x2I2GmD7QTly7s9zrl8kInqiQmHIcHDuvVEgIL
	 mhoXejYlP0cmvPUaw/y8U1rg6KCle4YsNwvwrs6vB7ZNampFxFGUCDmfdfEvfk63lK2S1
	 V8LcSFK2R6YjDvACXIJDbO0//rv75d5AcN9zTuwMs0n4lk008hOO5sGftEGWGqoSHW/GF
	 0Q1S8hULmpaKbpXe4ESBp93oVjJVD3jYyvHwqyt/TWoKqEelk7bh7V07A6pH6xOWoOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1QrrnL2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dtEBtPJA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A331A606A32F
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A331A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1QrrnL2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dtEBtPJA
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD9ajv220621
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:08:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	voKNeGCfjQ/RUEKB088mfJSbQUo0HXAkc1H/W5IHZDA=; b=U1QrrnL2mC1nbKyH
	jHj7f4oZaT9G7pVMQlVHiZyCgQrxO1JSb3Cjn3zMKFp2jeFWjW5glTvIush76LyA
	zfjTKNWjW8N4nH9EBVOKnhiWe/lBD9V1EtUCQ2l+Gy+9UeNkffLBviWAmJxYTPxF
	+YZDPXk3XBb0YD1nfvtG3F6tYXd6CSOz36mqYtiFGn0U89HWk0Gcczi6R3RCSmth
	xVXCoGEB4+QKuPekgkdqL/VJ3vjm3Fc+92Z2JYS/scBPu/hEy7ih3l/bOX6y2CnA
	+v3ghbx93INGGKdfym0zleRyOazPy+u1O36odttnxjap10rFsOhdWcqr+nUqgAzl
	d7b7og==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyke8x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:08:32 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3854627c1c8so13733866eec.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 07:08:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796051311; x=1796656111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=voKNeGCfjQ/RUEKB088mfJSbQUo0HXAkc1H/W5IHZDA=;
        b=dtEBtPJAQzL5gJLsVPi7I7vPPUPhPg2VwI45HzWep2M4xHz0mlOUA1OIAf+HlMKk49
         J35+ZIjvfGsXynWtcwYPtq0n99C0kxOptRIooE5pKSqlVYiF5e3qEhSxB4d2RJz9TIPS
         I1SxAsDjjY6/E2RlbZp7it8iavi7Z2e++vnk7rlbO/RC9YBAcYZi1mwxHOFIY/1bdGDM
         l1VeGiZ9kr8tmi60Oas0L3D/IBwJTvDIo8q7um51bDcJnxY3NUBms31+YP1cUi9KsW8N
         udTOaejpcUaBdeRgvPwMx7zNAfv7Cbwj+M70nJE7OIeo3MkvCoib+fWs7iLwGHSdkTk/
         MYxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051311; x=1796656111;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=voKNeGCfjQ/RUEKB088mfJSbQUo0HXAkc1H/W5IHZDA=;
        b=QckPp3s6zVQFnq/J6VhLFkFITOjW6EYrQI8Y7fReMjLejmy4BfcnuTroomp7/pVkuE
         M6A0Q+XMZsxmFXALyq083g+h4B/1O/pDagX64ZBSj47BvRAvZBvOO0DPA8NjeoGHxMGP
         8fJLOV+GXVzVyErGGHD/jlnZk0Ckt1gw3qy8v+0DDKYMD+gwNzwimXEM4rk17dpjlmUT
         sSC4H/UUI4Hqww02iTDnzMMtmLFgsojpiv5Y5a/3A3EkhFYvpP/RBM77yvjhMUUTd5s+
         Eh1Go//NezuzIWAhC/FVLAobEDysdEYqwSo3pWFG1AB2g++uEEi13kdJBZq3DiExuouK
         CN/Q==
X-Forwarded-Encrypted: i=1; AL+hErH5FnxQ3gj3yn+SaOXYEAhkY1aswrZJXu7xBcPTFyIx/Ep+u1IUNKHCZ8y3vKWThHF96EEsPBw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Hs5xF17afClDM/rirZp6LfHIdeZRUhKGnyhX04Kj+CGOSG4p0
	b7hAGjKGQxY/rddBxTvpGhvNybwHurtdlfhvWnneXYxjJugfQPPvVCNqsQ075dJYyMuYbKU6Qcf
	p3EBhvWMwgyHnSuWJAF2IGkoxQTttGr0athLsHZzytDSJYddD4Uklov+hyk4=
X-Gm-Gg: AZFdTZf+wdZnYBsUjyeuO2OYBTKZaDz90gXnXxSNdy8WUYOAu84k930vcgKY7boFqja
	mCxBqROzOpnievTtcMsOWmvOPmaNMCwF0KmIqBiBTLej+OEag+ye/lu0b66GTU1mliN0SmFCeD5
	46T4LCDtbfBkvFcqD4+f2CO0KAkZF5dk6JoPIyZKOoz/kBEwGgswnhdZwetdgAkQRx/pWWdYnJw
	VVuf17GUwTTswk2JlD3OjQHCaoFNpYr3dUtVKKgT9cOpfJJuAavgAovSIvrofSAdWjp/5ko7F69
	xZ6XhbUHvLy2img0E+MHKdKScIcCkzqCzC9DzHk+OU7VOvs4P6YqrBmiKQ1Hzy+vTG1n801uvxV
	CGNKyOQmDiBC3TNAGWV1MKmOg+SGy1vox249C71jkF/RLe9k93xok4IWcXQd4YgFOFu+7LoCY2g
	Jd+2yWyJcuZ+s7iS1Lqknj/NhRYYwHpB2hNg==
X-Received: by 2002:a05:7300:d40e:b0:386:bc40:1508 with SMTP id 5a478bee46e88-386cfc4cb54mr16457245eec.14.1796051311037;
        Mon, 30 Nov 2026 07:08:31 -0800 (PST)
X-Received: by 2002:a05:7300:d40e:b0:386:bc40:1508 with SMTP id 5a478bee46e88-386cfc4cb54mr16457169eec.14.1796051309507;
        Mon, 30 Nov 2026 07:08:29 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm95410848eec.16.2026.11.30.07.08.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:08:28 -0800 (PST)
Message-ID: <c1dde98c-9573-4826-81a0-353115a3aae6@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 07:08:28 -0800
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
Subject: Re: [PATCH 7.3 0061/1005] wifi: ath10k: Stop unanswered temperature
 reads
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, Filippo Falezza <effeffe99@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sasha Levin <sashal@kernel.org>
References: <20261125143821.729802100@linuxfoundation.org>
 <20261125143823.169938067@linuxfoundation.org>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261125143823.169938067@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfXy/QY03NJ49Tb
 OYcK6Kd9Pt6o8bggfaTq5CwErxBmOKjCYf6OocK7UKRfR/81RzeFYjqrfuSizfYGiXvK5OXl+RR
 +uxdVpMDoOzsCYiFH2Be2wyR2SV0FBcdCVyizbrQDOsD1USMpd8yaMmupdIHI8bOTcx825sYzCt
 RBFMaB6g2HFedvOcGKX1ynOwlUobzDs6tlKFp+ksaRj1WL4SXTS6CyRmsEEz6AeO4uru61jLK13
 ii8f0UXJhHHKpjF3P9/d/PSac6V6uTKKIajD0IVtZN/DGlCx6H0B/8TKR+WxLrXtKBK06taOdLg
 SvYIES2ag83a5hSUVdqGKAkdIn/kI/7eCCFtlke7BCaK17rhVuzKHtcMt2OGPKGwMxjpzmc0wC3
 gyMzaYfm/6CaJRoQ10lQCc99S8u8HF7BrJQb/4scTPx8vwrXVR3PvKQQ+pY7yuOUC4SkzANx164
 1qwJAvLzwDWZeodgAbQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX/4rayxQ/HMfX
 J/ovVQm9LzRQVD/QJEateILOXLSoTAkDA23h63slts5E5D2YtL6Yc2rn75XoTNL22L2We0jaMwc
 thIUO5tOM8o+d+fwcTnhGSefbhbAF6A=
X-Proofpoint-ORIG-GUID: M5VB0iWsNYrmzHSuaTL2usSykoqQLD-y
X-Proofpoint-GUID: M5VB0iWsNYrmzHSuaTL2usSykoqQLD-y
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d9170 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=AFs2okUD_9vnxiqJAYcA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1011 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300060

On 11/25/2026 6:23 AM, Greg Kroah-Hartman wrote:
> 7.3-stable review patch.  If anyone has any objections, please let me know.

this was reverted in Linus' tree, please do not backport

