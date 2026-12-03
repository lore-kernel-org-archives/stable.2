Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294297;
	b=UgXS4Z8JjZxO9juOYnAoT9TMdysJtHgMmpOAWOKLUDxys4jI182/RNvKnr6NBvV+LLtu
	 l3O/Uh4udWbRqP2HQsqZFSF6UuY8AbI6GITkv8306xTRygW8LsNmeaHBOqGgSmExw6fGQ
	 cDPzhO2ewuaOyI8X1NaeHzG4ikwq6sFqeY+m3ItEmL0pVnuSt/ASN0p6MYFRiEZ6YPSSa
	 XSbA/EuydPcbbjYLKC2RmlzUaTv2dbozIl7r1CkVoPZOJDR+4owMNG1XbVUJ7QONO4BFH
	 L0GFxCxw2MWgkr3luCXsRnpzSXaSapunUvwvF2qmTCPxU1vgIl2KKaAw60ova0TEH/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294297;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S8aaTJAVNnrr6RpfXVOPFW3yKl+aTm1U+6Dzwt8scwc=;
	b=D7BuVMclnTexCLZriMSqSQIaoQ29KYnvd1+yP/KaIlr63ziWyAxohUgWPefWZmtH3/8C
	 1g8GqRb/aQFztrFlZg9wsM+g5h+RiNnKiKAiS8xQgdLDcb2h5SCI+omnQi8iTdKGUH7sk
	 /i8y18ZXpni/rp/uO5bJ1QMT6xCaRPbmUfohZHEMEvMqzfzYgaJJBz3edddCSs6sLPe66
	 GaDGBPAnjNnOZXQypjDAsRO47gGSUn38ZH9UeWevGxYm0wRIncW+CwWoUw7IRl5u9sQKN
	 vtwSFafgPxBVgBb5TdVLOLo7FUhuOvHna1y5kd4Y3xt1QIb2M+DLL8qDVmf3X6aN5AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hzAivwah;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aJw2RZGk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F281F606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 10:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F281F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hzAivwah;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aJw2RZGk
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGOoO1684259
	for <stable@vger.kernel.org>; Thu, 3 Dec 2026 10:38:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S8aaTJAVNnrr6RpfXVOPFW3yKl+aTm1U+6Dzwt8scwc=; b=hzAivwahgi6qgGi0
	fq2UdO+ZntYqXPWP5saNxX15OW1j5mggq6G/cNZynDOiLcQiTHUEGuxUnvXFV9E1
	zwn+OtVwZWSXXIF9ILHQtTSL7HtSxceXCuU6volrJTH1Dect6/EjRdYat/1VvOgi
	aY1wWU4Zx8n6P+X8d0Jd6Gi9FHWxc7QekprxjxOrMiNlOYiAI4NQlf5+LMPVRGiX
	v+exbc7t10s2FbTHvcbct4nJBNpmCMUOWvrwwnKhIhYGLnmwFxkT+LTnN6H9fCHT
	ndTv2FT61+i+jj9G0OdHj/iYAzCWBi4lnnGAJp5LkC/AFkTG3XEfBFV18uzh1cq+
	ffoNgQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6dur4ec-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 03 Dec 2026 10:38:15 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a7401e7a7so15942585a.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 02:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294295; x=1796899095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S8aaTJAVNnrr6RpfXVOPFW3yKl+aTm1U+6Dzwt8scwc=;
        b=aJw2RZGkisgExWgdrBlU2dK7a40CjXRwyitZOJg5Lsq0Rncj3dIhvR1fzdjA1dW248
         xXYwkBV1J5bg8T6LO7D2hYXEuNfwDzypjyxJJRYt7KFf6i74b3CJe4xcyPW5gW2Ah6Dj
         QpzhkqmNAJZnpxIdt9oK0pHYFicKmEl4X05YVVEKrveOJycLefihC02IkstWlUt2pCfg
         ADs/4ja+aSdqG5fHjMgN2n6w6x4GoHSTkRQX14AGkkNPmaNgjSBkzi6o9dKhPHmjJTFA
         dn/H9wOTjfH+DNqcvHO9aR5pZxJKuCXrSCXDapvpxnbX0s8VowjKI+sePaKPCBgv8BaK
         v56A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294295; x=1796899095;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8aaTJAVNnrr6RpfXVOPFW3yKl+aTm1U+6Dzwt8scwc=;
        b=jHK9rQSADAdlC7/jSURkeQ7Ntf70ss4N5j3WRW8HMLmmdq4Z9JWNRsZUfBSuu8Pqyp
         LzSrd9NW6wkSMHAUnmFjrThFDQwEdarKuAorKKh80+kCN1IcCrmkL4Ik9FZt3F97QAmz
         7Oi/+cUk4LhiZD+yEP9XXYDGXXtLFMGgsPSoeEYuu9unAIRWrQJX0gEKaM2dljukpmP5
         UC9effMHP4CNmsjxt1xgglflsRmhFa9VgE2Wg6w6I0m5cnCIpFINDQb3Ap+j1Vg8Z1Bo
         SFAhVZ7wgt6+Oun8DOVTZGhcnk+EorE8zt0VcLIE1kZhIy3I6mWlSndmxT2EsyK4UqwO
         OLQw==
X-Forwarded-Encrypted: i=1; AL+hErFNPQ/+txf6Yf1NeQawoZ02ZkQoeeSPqDg+Of3hwZyhQX1nBKuQDWdvUHHcNzzyFsBQYyDyWGs=@vger.kernel.org
X-Gm-Message-State: APuU4Z++p1A4kUnJy9uZa8OKmRo24HnAFHEaZas5Fd0NUNd+OFPJcyj0
	pnybIIJ+w2Tn8UMfbm74eSsif3wzFAerniI6soTjCpoTzosev94jFjp8x/zt1mj+Tbc+KGmediP
	1o/szilI1q1UhSwoF7/QpHA+7G+mnoM9ZJY3is8mJXNDdHcA4MUF334MKXu4=
X-Gm-Gg: AZFdTZdd3iPbvbs3EJK8F98ftvRtenFYnLhwpYESJY4zeK21JHr3nG/UKMIUbdl43c3
	TOnM8ZuIxS3puiKW9ZvX7A5pVmP4rkA1BnZPe2zj30uoawCQzYB3xsEjFVorK284jG2HKoRyfhP
	6jdn0bPK/Rvk3iHoOYhL9ptWcoktPQWiAtI2qMASYzGUeVqFj9UL7SGSxRjVW/RauI9YNUChTCx
	GzHE1JXUUoQ21ejvrplICrefA3ZIE+H6C4z8z2O1FoggCmr8amgYBWqkj+YgbAEpz7GTktOKae9
	jGoyYOTbFyqw3h1SKL+oPbQjD5U1hcaXJY+B7OXPiqpv5O6FSpcpFcJjwVKLa9aM+N22VY/yyl6
	/onr9vDlfGo078EDhfcYqeTrsBZxVGJYrraIAa6Sq9qOVmmuNC7S2v2t6JIuW/UJMoKNoeA==
X-Received: by 2002:a05:620a:a715:b0:949:95d6:4039 with SMTP id af79cd13be357-94a746b25admr201706085a.3.1796294295375;
        Thu, 03 Dec 2026 02:38:15 -0800 (PST)
X-Received: by 2002:a05:620a:a715:b0:949:95d6:4039 with SMTP id af79cd13be357-94a746b25admr201703585a.3.1796294294862;
        Thu, 03 Dec 2026 02:38:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35641sm17262373a12.1.2026.12.03.02.38.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:38:14 -0800 (PST)
Message-ID: <df7d4293-9a4a-4fa8-85d9-0fd0fcba16fb@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 11:38:11 +0100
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
Subject: Re: [PATCH 01/10] mailbox: qcom-ipcc: Skip of_node_put() on phandle
 parse failure
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Huang Yiwei <quic_hyiwei@quicinc.com>,
        Jassi Brar
 <jassisinghbrar@gmail.com>,
        Kumar Gutta <vnkgutta@codeaurora.org>, linux-arm-msm@vger.kernel.org,
        Manivannan Sadhasivam <mani@kernel.org>
References: <cover.1796286447.git.lee@kernel.org>
 <07e8f9f574705f164bcbe11e6842c8aec50242b9.1796286447.git.lee@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <07e8f9f574705f164bcbe11e6842c8aec50242b9.1796286447.git.lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Bj5pbt0gW_lHkuNeoXUUnIzesMFccvme
X-Proofpoint-ORIG-GUID: Bj5pbt0gW_lHkuNeoXUUnIzesMFccvme
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b114697 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QqGuhvugaMujWTeI8gwA:9
 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10 a=bTQJ7kPSJx9SKPbeHEYW:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXz3nSBY37zT1w
 nC+ffqCqgfj9oE9e6RWedYL+CYvy1EQBsYtD5dmPvn6iMjPx6gzEpsJnS7DGQprHDKWYAUT8Q6f
 tGGDLF2hSBZs65clElP9l+HXrI8ZugsZSv7GqGE0lKXQIMVhIBCo6IgKtRJm0m0zdBIlUmL2JjB
 Ao/0+Yg+ybjiIvSGL2r5HZpuWqMY6v9qxIBDFgHIh3tGmwCDzkzr/zsSfqtzis30BJGwbNEX7Bg
 74uC9SEOEfehX0nj/DyA71+XUMF0538osGqinyj8LNFeg2Yk8zB7qM9pHQcT09bFtN7sA5hJmSb
 IojOknSYyGoVYEmrHi8FWk1VkxofB1XmOQPRzfEkSjxBJx4MmBFV1dqUm3P0CtdFoB4zIGvOJcZ
 LzmYw5ubkfPbZgvJI0ZF+cMxpMqeD0tvk8e91TrgjlqoxSIzeXjEm3MpX2xmb7k/vikvxk9RpiV
 qC9iCnOnSy3Z5mn03PQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXw2nafDfsh8r8
 2mbMOfe4WyV2tjnorpzHUZ2r/z10ZzXqWboFLv/ct6nVWgB49UgwU1sv4j43cgFSWyic6aLObvj
 iZVIGYkI27IKv0LGHrB87Xtli61uN0g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042

On 12/3/26 9:28 AM, Lee Jones wrote:
> qcom_ipcc_setup_mbox() declares curr_ph on the stack without
> initialising it and unconditionally calls of_node_put(curr_ph.np)
> immediately after of_parse_phandle_with_args(), before checking whether
> the call succeeded.  If of_parse_phandle_with_args() fails on the first
> iteration, of_node_put() dereferences an uninitialised stack pointer;
> on subsequent iterations it drops the reference to the previous node a
> second time.
> 
> Skip the remainder of the loop iteration when
> of_parse_phandle_with_args() returns an error, and only release
> curr_ph.np on success.
> 
> Fixes: e9d50e4b4d04 ("mailbox: qcom-ipcc: Dynamic alloc for channel arrangement")
> Closes: https://sashiko.dev/#/bug/linux-2052db5b-c6e1-4da3-aab4-7612dc67c78b
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
