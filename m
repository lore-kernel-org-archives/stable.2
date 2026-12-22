Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922074;
	b=1ilNBFdy7z/JMvJyCqCSuCMKhA/xb6MIPuWiRcIYlZCRaVMY86re35aey1ZePw42dNLF
	 3ValzNmiWiWX8U3sg2lIOENfECuRZLIGBIokjTE0NLFtVunSc2mz7XTBR7D9mj2AlpxPt
	 tt4ruhdOrbIdIbaAaIgXz/Xq4fOmOzh5gRKsixYJhvFkZm5RZeAxAUraLu7ZWPBKkoEpV
	 ImD0JMLzXXwhvLlr0xNMENoQfDDyhRaEAWDYLvXpU4qojgfHgGMmbFLSkp0/6J6sEZtmn
	 WnMRxeJfh6HZfQ8nEklVzmMdvQXCgjS/T8wqEIh++y68Dgd7PmdhkFNtWOR8Tpx/frA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922074;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O6ZeE/FFLviBpLeODb4gNWwDfePJDM7w68S88RnZ6rs=;
	b=sPc4/hPgOFzQ8aZb3wFEaku3ExipVJL+1qcj9BHSvMzHzuXJEx2HZ2T6eI7pfvVDba8K
	 5fOvTHvhwB+jZ/HyG/4j0i6oyfQ8Q9AIe9aWTEZg2JNADqnXBt4FINi08j2gTVf5Snpxq
	 h1e9DP5CjbzP9Fmd2yLQPzZ1pv+kO1o36vnByLD9LsM0mrQfsz8Qn4s+1YiOQ2iPHgipE
	 jFV/gwK5jihjOjkCVxbBou9uJeJwAFzd+N+5IYUQoK337j9PtHET6N8KY0PSJaFx2aWls
	 L8ss4S78XOw+e48HZQfP+hE/v2G4BmJnteWjGnNVlpnfEkywuykyjyx6qOS/Nvrt7BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SQ+uurXh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cdVzgmKB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49985606A337
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49985606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SQ+uurXh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cdVzgmKB
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VSgQ2289364
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:47:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O6ZeE/FFLviBpLeODb4gNWwDfePJDM7w68S88RnZ6rs=; b=SQ+uurXhDGsIIzbx
	hnqb3cen5Y1MrNmXOMFhfrUb8jsB4OtznKiZEH7NMyAvp8U6FyxhJBl1Kn3XWMV9
	E8XZqHrb9TSE93ImOV0B2nSWwoZ1EpKbMgcS7srylZaIU01yi8itpj9wOvpi7Xz5
	nn67rB2vvSrPBWYMH9pCUJgHSFYUe0POF9WIwk6/oOlNCtr9DnbBqr872uwRK32r
	7OlIar4eVMyM0FBeiP2Q5T9FTqeJxCpt5Y73ZYqIyrfiBx7rVJO4GgytNb5CU+34
	YJMhROMCHtLs0sChaXWT1bJYnSGmSgndzd68Gr73QKmqedGUireaEkjL1Fb/nDlX
	jQL7RQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqaw6hrc4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:47:53 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso459037b3a.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 22:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922072; x=1798526872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O6ZeE/FFLviBpLeODb4gNWwDfePJDM7w68S88RnZ6rs=;
        b=cdVzgmKBJoelfKjFzAoeW9/XdRsl6bk9XUIaA1cUPngbBe7i8ShiC6T7daptaQNu3Q
         k9HUuPfrR15SQqLMtwgOHeMY6Cuc3r8ta6ONfb+vFxibcVNx5pR91BT4pRsrdLRnQynV
         tbjmT19gPE18bZFRYjel4YC2Sh5JaCWz/MgFGa8AZfeAQ0ItbZewEahr/xgqg/bdGvRj
         lYpmBByq5uCtFdPkLPdjysRER79JKpqDarkh1PuNLrNxB5/bz0NYd2XEJSNoPDu2ELdj
         bgqIlW5F2aWaWT01xA7V22pnDvUdP0jLW6Kc0ikpu0rHnT+mWlnmtaJtp5lBSm2AaqrP
         QoCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922072; x=1798526872;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O6ZeE/FFLviBpLeODb4gNWwDfePJDM7w68S88RnZ6rs=;
        b=tO4zToXMJdr6Pc8O/gv/Wsu3LbzFNJZTx1oH1mZ9tvaWKObwPPMfN7UMp7M+lCJxc2
         6zY1piDmRNaESL89r+aMNKzz57lUC6OXLPGu2EvNZjOS0LOCcOPhj//sMOWph78jGSAF
         tEky2iuOAdm+K6XZSojsnoLpMwCugZD2RpWjdjeRRygMfJ7XvC2FChN/5ADhxUji8AJi
         jS4UXORGWGAWLKAjYbjM+LvrnxFbCse51tW8DnjXJG2s5l+HY0aU+bLrJ4npGES/KpWj
         NqcWjG3y6qGPelvsiJC1jZL5VJy+VMcFhWXpOLEzzW5GiJOTYk0/RZL4WR8DvCeX7yNO
         L2lQ==
X-Forwarded-Encrypted: i=1; AL+hErGAzPKf5XvCblPAmxJ8cTMdHyp7/efbJuSo7wTIk4EGj95S4aqXGFzWJ/DIRrcpjSmFa7uZ/6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWSXNS7anVYth6S3P0NCD/2pF67ISSTmPpFNpIuOxFNQwkCqoT
	6HB7XDxifCYhqNKUaAGA5/t2oIbUEO7LM/9qE7u7plX2ff/U8+s1aqRKo20m8KHxIzn1R4d7iIf
	4ypIc0sIPEf/eHgbQOGiRlmnKQz5Rzr8pJMvroDYn15AFGfXmnK7oVmqBJ98=
X-Gm-Gg: AZFdTZcyaTB+rvmIEegUavntxVqKQ3JTboYnthV44alznplMTdZkfVvRps5lknl8SH9
	AqZ9fbsv6OX/pK0juNhCAIFmoT8IcqYbL57BNV/nXeeFSOzIf7uX5ygBtqv9M4knbFE41BaVvyQ
	cZeEMlVwXiFtnl2iHLtG2CZz34XJaTc00f90MY66lwzz/eCybHSvH9QK7keEDtxKS8OLkznWuAc
	0EworWxl2nwRSkNTQbe15z1urbnsC6DkW5V0pMdyh3tGyHwQfTdFuayb8HISMI1VYCinNMkoa9e
	dCEm9vprCqkzBTi7YoAPR7Q2Meb6femkIXnt4QK8UjqdzBJxourglHpVAq7+sS1Tfq1sMy0aT3S
	ZOoaSCim8uCDKi4j/qdchwdBNa9a5xaRv+KaGCQJZEHol3EHDVnv9imfBzB8OJk7NkJiQ5Q8RqO
	QiIf6B9Dz5EHPcFQ==
X-Received: by 2002:a05:6a00:98d:b0:8f2:5229:49d1 with SMTP id d2e1a72fcca58-8f274dad236mr1153772b3a.51.1797922072215;
        Mon, 21 Dec 2026 22:47:52 -0800 (PST)
X-Received: by 2002:a05:6a00:98d:b0:8f2:5229:49d1 with SMTP id d2e1a72fcca58-8f274dad236mr1153743b3a.51.1797922071735;
        Mon, 21 Dec 2026 22:47:51 -0800 (PST)
Received: from [192.168.0.6] ([183.82.184.176])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b372sm7394441b3a.13.2026.12.21.22.47.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 22:47:51 -0800 (PST)
Message-ID: <1c85f83d-15bf-42b6-b9bd-ad5a457d62aa@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:17:45 +0530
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
Subject: Re: [PATCH 2/4] media: iris: Fix NULL dereference and leaks in the
 iris_open error handling
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
 <b0b65929-7c1e-44c6-ad13-80ac64719c55@linaro.org>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <b0b65929-7c1e-44c6-ad13-80ac64719c55@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=SPbXx+vH c=1 sm=1 tr=0 ts=6b2a1d19 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=XMoqhDnEokvW6Sy6JsM86g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=JXA8iiLMIP6R-1E2wPoA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfXy6U3+jrqtIWU
 h3DLcCLbh+Kc8qolLba3xFCKz3TUKnb7EFoxM7eDxNVdXpOOhQcEeNmsytMwKGQP8j77TAiGQQc
 +YpPRUmwsNwMoZL2u/uX3iikQ/1V/+I=
X-Proofpoint-ORIG-GUID: Fqx8IwTYiaAbTSTZMP30RWPbMVf4OT6U
X-Proofpoint-GUID: Fqx8IwTYiaAbTSTZMP30RWPbMVf4OT6U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfXwDeDS0VDBX8w
 7vg6dOmunmNvFlozmBVzwVWaDs1MBgMt+a4DnkEcOc3y8qPzHyX8ejn1P4pvidwXObcYmrkTNQo
 bE1ITqyLhesw8tEAkd8T1AwYq4FIZTD0b4h7ajE28xvPwcaLKln9a+NaPPqWd4g/weRjlnRMZw+
 Hunu+elqVhP6F2DxNqOXQP1DLXRBBQYIfWXBvfTwHwKg6EM05Qj1fok7y/hz+dfM4Hf5gR0+wWk
 oY3W855gAQeZ7DEEoetJT8tLU/ubfxUpjHlv2v1gZqtdoFDC/oZu06u7Ua7f6NmwgkLiVIEkmSQ
 T2iE5VKiT5c/Q8ENoFnRpf/SW4A0ppW+3cH/U40zphVlVYDuJI+tUrFSyLDfGy7+Q/HsSS+w+/V
 bGlCVRUr9wM1FepRHg+3+siLiI1u0uwbkiy7UE2W0ytA1cp140QvBY9ep0B+wTU/PbJCOzCZYrz
 ixY+/eo1WIwdZpcG52g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220017

On 12/11/2026 6:00 AM, Bryan O'Donoghue wrote:
> On 03/12/2026 10:22, Gourav Kumar wrote:
>> The decoder instance init uses the format structures right after
>> allocating them, without checking for NULL, so a failed allocation
>> crashes when a decoder node is opened. The open error paths also leak
>> memory. If the instance init fails after the formats were allocated,
>> they are not freed. If adding the session fails, the control handler is
>> not freed.
> 
> Break up your NULL pointer checks and your error path fixes. Also nice
> catch on the free() of NULL can't believe that code slipped in.

Sure, will split in v2.

> 
> ---
> bod

