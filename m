Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001649;
	b=IJ1ZVTABD7FYf7J4qbrdovJgn89no6qIouHd6NSH83VBte3ClFyJYocQueADBLg4nAn3
	 R8jpjTdUkCc1I+ZpPJoPOn6heQi2l85pHxfDDYIysHmDjPlNXD0FaXmfPWEFC4YQoOhpL
	 JvGkD/JZuCAfowuWa3mNwFpX3Z/+9RqfK0kR4WtjL4RlAOfTLg966F+cJ/fflZf7c0GHg
	 lDib6PwQ76iVpCwQoYO/pNUzpgW1VS16x+N0fvXqxg4NZnWEFMtO6nCDqb2GA8ooE/Xkv
	 x213LmzDrwow/OK5iuV2BgSdZp9ubz95vl0rqfNbpUck3NlPYmAR7mVfVzQeKlqew2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7xCBkHYqO6kJKJ1t+g7cyuZj56umEFSKQuEuo6up9d4=;
	b=frHuyZ5UJiI9h6AVbMnw/0oCvRd9B+5yoGIq9tGfJ8ODUVMDYz9jXjBr9QwCq0jxH4ze
	 FM74aeawf+kNkTgXjhctb4EXT/kWQi6/Tqn9G8VyYAUE9xApvzYzYOemw0aqC4oKMvgov
	 Vtw3VX82TolUqFq7NkCQNyx/MNvJsf+N8fsWK9LtbCJPWYkGoT6xCV6noQiYPHWitv62S
	 6+1o3VACaGOMjxbA04DNMaJUJBBOorhD7ljRpoGXRcaIRt3BYilCqVhcDogMIDtY/jrCM
	 Z9Revmcj+Tz6R4GaY9cp3zbv+dKnzOuR9lBrRwC38tWmxe6tNyO3WfrxERviYBK4BQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mxupE4Qy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HoIsjqRm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D963C606A327
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D963C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mxupE4Qy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HoIsjqRm
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvX61897100
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:07:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7xCBkHYqO6kJKJ1t+g7cyuZj56umEFSKQuEuo6up9d4=; b=mxupE4QyNUZNLn1U
	P6hwCpbA+thoDdMyLSK86vSw9B/YASPBgIpZiVdqYjwOgbHwKlTcoN9g+/fBwHcc
	xZZYwVyhT39H6cZum6L2puG505/8K8Xf7x66WvsE1sZptKDm+wDUL3uPCz2uT+YX
	GEvhZKybfFtyzVDafGAw895pj6jdGc7I/Jfh5JvAKozJXT6lSn+aWxAOpIc6BFJu
	6YGz6is3VXBcrfBdWzZMSoYDuZGZRLqb+WJH/kF5W8kpTpVtz/JjKANEEMK1wwnp
	fDyID3AxpdjlMF8MyjrSeT/FLg7CyVybb8uGbQfitBXHNyAL6crxB2IPaHNk7Eok
	nf8p/g==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91tbm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:07:26 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57e5918fb57so57521b6e.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 07:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001646; x=1797606446; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7xCBkHYqO6kJKJ1t+g7cyuZj56umEFSKQuEuo6up9d4=;
        b=HoIsjqRmn1sQe0PZ7HrIlCrPxtlkFFcgmH7yLUDLO2wC/kAz6GJMNrdiWLOygBLBFw
         9bX2bckWV1am/mIY2dk5le7d0i5ulpzvaKwfyMe6oV7Py0/usg0cSCgIKH1pGhBPNoDz
         6LE3hdwfwWj0uvCg6Vrke//5nnY3Dt8aes4HNp0z2wS09CnV/n/O7/Ur8o7cw9MfxUZI
         PDGjCO5Tl9ihKGIYMurucWJ579FX4zmR0d09OPj3JkTW1vN9owMopHYT974rvshJc9+k
         ijW2qtzz5NxXuS003736mB+i14vvOJWU/Gau1a4ArHbOlqUtkXZNtrdBVHUki7e75Esb
         jB5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001646; x=1797606446;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7xCBkHYqO6kJKJ1t+g7cyuZj56umEFSKQuEuo6up9d4=;
        b=I8uEC9M6KYER2KrZ9ZzX4pFQ2Y5jEcLVwHpYLxwjkLKSFABJsfc0toLQsoVRzsMFBW
         IqWsBoUguWOculekwLhA/EIDxgnyvqlZbtr490IuU6/gq5FWLpxIrinksMQcT+O35Y67
         L2fhJeFk0wxF8ScqGkuXkwGTPM2r7INkpQ9ipBvwn6U5u6HIwgYWzAbx2KU8RDil+br2
         wbFAPsjsJjcTVatqm0GtT910Iw5S25FtRoxloKo89BiS6hsEVliehQW/LPapCxuDnagD
         IAnao24a1iFSHPfy8UPUzX9IT8R7XJ+E6JUKf9qZ7h4efR44bYh2k5o7H1UV2NhG6XGW
         JJhQ==
X-Forwarded-Encrypted: i=1; AL+hErFBXC+Dju3lssDiAT07444v7F4kMMSL7Opl7g3np+LdPRmyfw+RPL/EQcZ7q0xKD2idaNyqG48=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CYNPvPUNBkt2V9GTUtdNDneTdHvEGc8p5+dSuvHlky1kvBNTr
	m/Kc6Fa9aYxLcAIk7pPkOCisINLT6HL9KSt5O5GHXA0lT+NPKVnanr/V21UwGlspVWngNVN3244
	vpM54eemGTEnQTKagA/nrtBw5dp6Pd8IAE2fOSrUsyHZBU28GiVVNiYH2BUqA02QxfiU=
X-Gm-Gg: AZFdTZdFTa+gWmEMmMGODMW8qzOGVgnZ8Sl33rCsA6H5UUEi5enmxL7KwVjQzohIqYk
	KdPXVRb+MRrdyRiiyB2EyWamMRC0NcKEvh7+uexkwDcKg3OWuhpdzWxbba9lgh8GJTc+E0yq6Pv
	AoKCZUTYRJoJZ8QUV82yf895+6SIqByaELpFl3J+aKd+6SeHAd1sUwAGbCtru3A+gYwy/LrjM6Y
	M2as1WOzbCZjgyq4ZqJ584cH1NE4ZP3vR5Qbzm/cTmC7C2VCZGmepi3zwtwRRe4r9tJx9qKCIVF
	4CvbTXssNgdQKMlcCW1wvbNUXzRlBwS0/U2sVLCWGhuV6Yd3Y2K5sKAInEXAcTkndDOnW5/RaHB
	IwqFPkMeFowlLsEQ6f6AxKXhCuq+FOgfIR3VVRPZQM00nyVQ1iL5Uc/bdJ9syKTtVKs3cGlA=
X-Received: by 2002:a05:6808:3d87:b0:572:f9ab:c2c5 with SMTP id 5614622812f47-57fc624658amr4030507b6e.4.1797001646051;
        Fri, 11 Dec 2026 07:07:26 -0800 (PST)
X-Received: by 2002:a05:6808:3d87:b0:572:f9ab:c2c5 with SMTP id 5614622812f47-57fc624658amr4030450b6e.4.1797001645464;
        Fri, 11 Dec 2026 07:07:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0995022sm90535666b.31.2026.12.11.07.07.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:07:24 -0800 (PST)
Message-ID: <5a3b9e77-6597-43dc-8e89-4d039333149b@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:07:22 +0100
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
Subject: Re: [PATCH v2] remoteproc: qcom: pas: Request stop before tearing
 down GLINK and SMD
To: Jure Rebernik <jure.rebernik@luxonis.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org
Cc: mukesh.ojha@oss.qualcomm.com, val@packett.cool,
        linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261126124207.2665762-1-jure.rebernik@luxonis.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126124207.2665762-1-jure.rebernik@luxonis.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX+ahVWEY2nTHB
 GbDiEE4LdENQdDATbk6BddYSmvLGtV0rC4sWQ942NNqrbAfDBd/JqZn0MCDO4OOgCr3//AMc9bg
 G+/uygGQTnohGcTmc+UPJr4Ht4sLiZw=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c11ae cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=AJ81uizOjVZtwfvo78EA:9 a=QEXdDO2ut3YA:10
 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-GUID: C3ujR8DuJ6MqDQEPmKRllhbVZERZfSSd
X-Proofpoint-ORIG-GUID: C3ujR8DuJ6MqDQEPmKRllhbVZERZfSSd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfXwpiHkYKXYDjT
 LZu4Ofy1CddZXC/KfDvWY7JGPDg03BcXnyzYEPX5zHM67jvXOVbD9HvL8POJ0I7+lFUJaEY17/M
 nYdNL74/7txzZceuZdCyhLGLXd6uBwj8NymjO5V15cY9c2oCYGxDeJOZqfGUHbeE/plCC7neefx
 CmTud7Ylb3C6qEPdBLsf7Y/d07rfvpg4J3t8Rp895JXlkzI1B6VGQ937BfLFWPes7tmyTK5Q4AP
 tlMcGOq8XUoNzPKod36THEW38JCQToE4D7c6n2Ga+xfITFpisr589WRkjdmVXjxrPeBmE3LHf3r
 DR1Lhy3LFmSC6EMpE/3up7MNTTiYMQV6SPIqtPcTgpGOarXCFezNLyc5gA2hn3E6lP7BBCPJiBC
 de0PqGVsOdfwhCdLQMlPe2JFsHO7soe5sPDAC67Qe96BRWZ1L7PgcYrrIL+NnojccciZrgeCOGk
 iroCaTvbGjSsgR2EUPQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110060

On 11/26/26 1:42 PM, Jure Rebernik wrote:
> On QCS8550, a crash of the ADSP that the host reports, for example
> through the remoteproc debugfs crash file, can reset the whole SoC
> instead of restarting the ADSP. On two QCS8550-based boards, crashing
> the ADSP about 4.5 seconds after it had started reset the SoC in 19 of
> 42 tries. The system stopped right after the recovery started, nothing
> more was logged, and the SoC was reset 6 to 7 seconds later.

I believe this is correct.. and a number of my agents believe so
as well..

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
