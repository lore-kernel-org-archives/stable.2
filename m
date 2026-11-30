Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051294;
	b=0yCTA3KytYghtojK0kkdWYcjaUBGcetnie+uDGiJ50r0wDY3TI4/dz3JPCrqCiQBF2vg
	 MHVjBVyUR/ToT91FWm54ingrLLRyfEfXQBvYaxB9kCkPqGpSc+VyuMZtUoRDPFTuh7Tb8
	 B1Ir9bJQLCICiz3XCFg74mMP1TKAglxUEc0iLhJB3JU2XhD43NhFRWhS7RABVP/4muzhc
	 ADJhx7JeCfwEBJosmMe8SeUM2ItD9C2R8vwjki++gYlST6hWlRH6KbL+A828D5dxTnobs
	 QK80GEDlBPEDavsJqiZQ65IS8q3kSNCVJcNXmeddUWhDQ/aC6jasY0bILGGLvSmzqpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051294;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:Cc:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oSVNwmpSa+8sCn1P1Z8uxeOxLghptb2ul0QqZhL0gjA=;
	b=BHcGBm47VmUc9kmKvWqcWNBfDaSRgzgJgmkazFWjrEMvegRo86m5QSCIRv9QQj6X7U8R
	 yD9cgp6Dw94YLMyUfj4kve53/aX3x1FGBszonTjYyh8L+kNpJpGF2/mixTnk4b/Cvk0nG
	 BzMRgC/rw0ttWo+TShkjV+2KDz3BPlIqR6A/LUu/8qHBTjYr1SFke5DKwtG/OHvGmSylx
	 au37mzxnaHCahQDkZsP2HL7jHMa802rBuxWJm3sm1Y5HBwaNDy1PjtLgbjODixcwCqSTf
	 04kaVQarOhPefkHDOG992si7ZBb9ELjPsrMWMnLr9RK8jQW9njJ0RoTFSm2VHJFGRSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ay2Zu38j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=frUqyJWa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C69606A325
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76C69606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ay2Zu38j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=frUqyJWa
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8Feg3703689
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:08:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oSVNwmpSa+8sCn1P1Z8uxeOxLghptb2ul0QqZhL0gjA=; b=ay2Zu38jIajfB7/R
	PBGzH/BHs8DMpagjT0KVLsIe0WuZ/f88GyhOFG9CkXueY2QdD16RIPZHFFgH6jby
	AipCQQ7vmrmzWdI2mjTE5ujrM4CAzo9UqNTX6HrlNPvuXNONdYXnLPm2XrLOpnWc
	9g9KO9LtGixKh5IUZk03Vdm2kyHzYWZMI6djas87c3lLtRMnPEC2r+cY4FTUx7zB
	sHiQ3javxcUIvVWLQnLSfeghCVRuPF5YechlGbxQMNBictSO6yd4Ha0cfy9fiBxl
	agh8ooNfIIi9cdnZxy7dSQUX7SxIwgwk92MImT4E8kQowPcJmYkzQVsjgKyR0wJ0
	ZrXjKw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xygxdf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:08:13 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869865a304so10943790eec.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 07:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796051293; x=1796656093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oSVNwmpSa+8sCn1P1Z8uxeOxLghptb2ul0QqZhL0gjA=;
        b=frUqyJWaElKQRSIdkpwMss0ssWPInDApRXt06PO1q9K8oz7Ao/kT3+LR0FACDtePNZ
         9rmgiIs4mXLBOOX1bGsEr0yaaf7Ju9Jii0nc6GiRcGSboV43Snuv3VKB2AtCpQQ6y2VB
         3wJGfcHzqzRnY/4XWLHYn4/DfShlh6e9bZ1t76DnvlztwdekdBtzkdHcMPOTHVZPm/Ya
         9CFKZBmPO7qfKMUc/3x9YvaFwOr/TeMt0Tcl5sLni5uXxN879aQ9o1umVyu/FjcbJTwR
         i5u/GMbbm2CAnQ/7FuSbO/Ot9JV/j8HlYUiXM733TeJEQjYgyMhmMxARWzuFXl0YH6Ql
         nN7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051293; x=1796656093;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oSVNwmpSa+8sCn1P1Z8uxeOxLghptb2ul0QqZhL0gjA=;
        b=lWdE0RO1d3GgREK9Z28yrZA4RvbQvQUUW/tZVXTDHp97mG/W5kScE2JI9ZmED2rAcp
         VetY94A5UjItQ9sr1KE6ZPvby6XzO+EOPHfz6rVcHnraqCrQJOA0fc6fzO6tYjmrnpkb
         enG265P6NoIjfSkzbRM3JhA3EABvkrWUQHRnQhDZM75cvhAz9mmdeYGAA6ZK+7PmZBwl
         H8CMUf7WURYxbK3IDTFu3p7RsSP+K9CPuj33EF/gJxLRtUJbxcFNlmPLWUm/VHYlUxJc
         o5QXKNYTadidbBTws8KqBpJdEIbkqFowRWDBHo3FqnFv+54W099fOZb/jiNGKDOxXF7c
         5t/g==
X-Forwarded-Encrypted: i=1; AL+hErGHCDU5aSiKJxOct3JDB4Y20cbSOHEChwZ7TLd4I81eROMkJeF5m1krFo/9xQwwtPUeE75D/VA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AKtCyvxH3ilUGAf9fmptskOgnd/6BFEbpG63/I6ACpQk1t7Co
	PBi4De3wCpdErJJpT+eIFQVpFN3nh0EvAPvB0WN1viRUAKra1lbcgPhAacSFxt/ha2v/+MXVVzG
	S5DWdCw7nOLBsTeyS0Ag4t/Ac8y01mbrEgvu9r/+xEy5ItX+Mnnr6N1jeubg=
X-Gm-Gg: AZFdTZde91c4V/ANpEvcrSeDVm1Ywa4QRD/NLRYgMNR+DEUb+PmiQ/oJDeRsV/UkaWn
	eY6X/nTFr8v1PfIPeVJ/pEXDexBakUiF7N2+zqciAlv3bavdQrxfBua9/hn2woPam12vllxIfMr
	xwnokJkzlN3ZfL/6HF6yzq4m3aYEhM+lz77W9dficJ64+Js61LgyVIFaJkmnIvt7RcsoJe4bxen
	1QW7gqwOPKaOHnNC7XPpyE9m/BOIbQ2n+8Yxy6GYVcZR+cvULtkXSuTD91vuprw5rC17tOPA6vX
	OzyvGHwGzmEjIcZ5pMVGP9RQDQ9472H4DfSOMEjsPXleFNbrL3QeYlqFwviutp3G1mLJ183GTC5
	KbQAGTbhTGMyG0PEORrf6shFd4DL+64vJyOdfChJkUTFQlz6pJzdlLbn5ErBF3KQi4c8dpIqqBq
	nTNg+bcwQXj3ky6J6dVe/8RfCz19tr3//4Sw==
X-Received: by 2002:a05:693c:8083:b0:376:6530:248f with SMTP id 5a478bee46e88-38570a3717dmr39097350eec.24.1796051292591;
        Mon, 30 Nov 2026 07:08:12 -0800 (PST)
X-Received: by 2002:a05:693c:8083:b0:376:6530:248f with SMTP id 5a478bee46e88-38570a3717dmr39097312eec.24.1796051291987;
        Mon, 30 Nov 2026 07:08:11 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm98874045eec.15.2026.11.30.07.08.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:08:11 -0800 (PST)
Message-ID: <37932d2b-086b-446d-b54f-c6abc959a1c6@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 07:08:10 -0800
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
Subject: Re: [PATCH 6.12 064/816] wifi: ath10k: Stop unanswered temperature
 reads
Content-Language: en-US
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, Filippo Falezza <effeffe99@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sasha Levin <sashal@kernel.org>
References: <20261125143849.205329330@linuxfoundation.org>
 <20261125143850.702242532@linuxfoundation.org>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261125143850.702242532@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX2KgFsyC2oKEg
 24oSafZmR+pgFDflGzO8gSQrEb0PT+n81CkF4MCBDThRBBYM9nnzERTv9tsg/UoB3Ww5nuPmJMz
 nj6k1qg/O9P7KGS51jghVHSBexRkGQ+2bQ7hdNysbFUo/Vh09e7i7DqIEUcGI7+KEAcx9WqT7YS
 tT60fRcizCMlMzPordkyDySalioWPSCDFomH7O37vBh5WEppyuqTTYUWCuDi8xZwBRgxuFzQifk
 nVbXxPkeTBeb4ht+owdxpFyvPtFvbNRyN4vhiQjlp3DMRBHZXzuHqXZO+94rwW1+7tzG/89BtfX
 MqVM7b9i90q9wmUq1ld94yBj1G8dknHCLykV5uNBBNVCYZxl6u1BWPYKKyczDuiHFkQfBR81HmA
 vO9FocRRY3/qu2SP5tHQMmx4RLgkU+ccR0Ga1tPeH+GiG0krTg2c1eOZfU5vgIFo/NKxLP5neus
 ODeM/+cBekAGyyN0tcg==
X-Proofpoint-ORIG-GUID: 4o-xkOj_9TsBMHZhJe6IZWzbInrFLZIH
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d915d cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=AFs2okUD_9vnxiqJAYcA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX85fhqYIQwL5w
 unF0X6vX4SX82uXNKKU9f+14vqKI6pgQz67g4G/8S7gTJ08akyaTxCXaVVQDTVAg8pD4mWAy5vu
 KwQDda6p1m/R4LIAbzNj1hxjUzPUmpI=
X-Proofpoint-GUID: 4o-xkOj_9TsBMHZhJe6IZWzbInrFLZIH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300060

On 11/25/2026 6:26 AM, Greg Kroah-Hartman wrote:
> 6.12-stable review patch.  If anyone has any objections, please let me know.

this was reverted in Linus' tree, please do not backport

