Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401624;
	b=PIyz7AMswQS2+VmMvFhsL/Whm8n+hGI41P1OBA3d01cBovEz6oyQsYmV47AdmVEJF99I
	 j/12PWGqo9LqLTQWSbRWIZvcHsVQJcl6xZvQMY2lfYTUGNYxEgQ150u05l5waHkkWTncL
	 UJeHF8mH0bcGY2LWY6e3O5Yb8g0MrYchzPSG0C1z1DG45u7a3NGdPHbRqqJXN7A3jc+Sc
	 1HE72sf56RHIX4p2UBcZuPVl1EYOLLCzM/Dgmh9ZHoJ1Gw4NyplgW6rl1Pb9yce1BLsa6
	 y0ZkYTXdW9669C3+rwMME0ljmw56/OEh1BSArIsVlhsRCcfL3GOz1RoUHQMckPfkznA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401624;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cWiEv/xOGMT1dIA+4iew/g/BpOsGMeNfR9ciefPWcho=;
	b=mygorMPnsJMirtPJ510WbI6Tr87nIlQeRfmLAPlEcOogGPqpi9F/BuE2KxDYey6tMd6a
	 bdRzngqC4Fv6uel7Hwcahyqe3lQchjnWBTXvUZ1H8lirgWIUooFXu5PxviS6sNMqKpFDr
	 VJBISiop8dLnas1P+BWRHjLZ9RTbhWktPoZDs6aJAyCnhjArZdIEY/cvemBXYk0L7MLQW
	 RLwl72eXaCyHzoykQII6CK3134n6YjcuYK23WaKiZ8vefrCxcyrHvBTvVjpcaO4RlrL/X
	 x+Magy0QdGcYHcgx0v3XUJdcYomdQ3Kl6K/rUAIWF1cAcWf5/n5WtvoF3vQ+xGGDKTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TnujanJR;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE862606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE862606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TnujanJR
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG20QMV2335648;
	Wed, 16 Dec 2026 06:13:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=cWiEv/xOGMT1dIA+4iew/g/BpOsGMe
	NfR9ciefPWcho=; b=TnujanJRNRRTgPztX4307c/Cc3l5sSEaQFXudpcjSZN/bz
	1V0dSZTqh0kjnmLoiGKE9ku/1HPLVsiLjFtvMVciB/kzWr/6MrbdSeD/TXHpuqDE
	0T4AHRJ7yZAwZy/dxixaMYFtPPjAjsF2bOwg1gUPQmEUHM8fEj+PjuBxpbm7JguW
	4gOgcexqo6DjMoIOhFjftsxPaFMDSKzbgIHRjqggiHCFiRD5dzQXaoPYQVpWtR5p
	+j+a4fdKY4qPFdrfcbCIFZJc9ey3Tv78p5wIJyeBFUqiyWNgKLZcFLRPhHGfpWeW
	XUu1YMUPB5ApgiVr31HUDAzh0lyWZnaIy316K0zA==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbksmr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 06:13:29 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1nPBw2658088;
	Wed, 16 Dec 2026 06:13:28 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvn8c1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 06:13:28 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BG6DQmu33030554
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 06:13:26 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7F1212004B;
	Wed, 16 Dec 2026 06:13:26 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0E87820043;
	Wed, 16 Dec 2026 06:13:24 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.124.217.150])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Wed, 16 Dec 2026 06:13:23 +0000 (GMT)
Date: Wed, 16 Dec 2026 11:43:21 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, Jan Kara <jack@suse.cz>,
        Zhang Yi <yi.zhang@huawei.com>, "Theodore Ts'o" <tytso@mit.edu>,
        stable@kernel.org
Subject: Re: [PATCH 6.18.y] ext4: return -EINVAL on hole in
 ext4_convert_unwritten_extents_atomic()
Message-ID: <ayIsAZXX7mwFBjsB@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <2026121513-banshee-crux-7cc6@gregkh>
 <20261215152854.3742477-1-sashal@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215152854.3742477-1-sashal@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: I9tW7AyrGgIjN_fG4JlVF2sYTTtS58Qm
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b222c09 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=bC-a23v3AAAA:8
 a=VnNF1IyMAAAA:8 a=i0EeH86SAAAA:8 a=VwQbUJbxAAAA:8 a=bFMMg8HDCdV-BwZCqIIA:9
 a=CjuIK1q_8ugA:10 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMyBTYWx0ZWRfX7uWWXNcHtOLY
 DWRyzmUPmAoId2qvbc+f1nRmxo/yJVx1pc2yM+2sDqYUmAmxKXR0Yaozvde6UVQIvLH6+YNve+m
 wxYteZ/uvxtQeZazSM7OkHNeUMcerICqmMTi6iW1YgFxoKLUQLbwXw0YEGKrKDGrkV9z8Q6TTdj
 +iDN0Vsl8f6fBB4b6FU5KbYYPrM12y/YQkUjEC8Mp1p29hbUV1pYoXrLz1fFCbvt8l9THb5xsb4
 EUpvXUma2mom4qd6bycCkJkXpTCGaF4VVN5oCZ+Gpiin8/pnJ3iTvTozGuHoJ6x4SIMFKRoPA/2
 yRkRRJ6+I9HrEmsEkkpMtoOy0bPWnebXBQEml3Ji4kYFzLzxOBSkDJeXwbqscHC49I8cl105C5N
 DkjSQsV1qSfymZbeNPXWPFIzw71XpP/AIm1X0aWV0Db5ToXqtTkKJgs2flnXPCczsZvObi0XKs6
 VWVkBvdIfq1jlHSHTjw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMyBTYWx0ZWRfX01a2D9+AUCFA
 eCZgcojJrNDTPGx51PeUKNypwVbOW3jqWo0aR3x5YjTh4Q61RVlJp3f4/DtOZvHYOugch18Jo7/
 WkNqGlwRJmhp+OtEukZEneCrMr9EUw4=
X-Proofpoint-GUID: I9tW7AyrGgIjN_fG4JlVF2sYTTtS58Qm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160023

On Tue, Dec 15, 2026 at 10:29:21AM -0500, Sasha Levin wrote:
> From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> 
> [ Upstream commit 43fd15ef7deb3fb6dbf749112c80046e3c1926fc ]
> 
> We should ideally never encounter a hole during the endio conversion as
> that indicates something is wrong with our extent handling. Still if we do
> find a hole at atomic write endio, ext4_map_blocks() returns 0 which would
> be returned back to callers by ext4_convert_unwritten_extents_atomic().
> This can be wrongly interpreted as a success. Fix this by bailing out with
> -EINVAL instead.
> 
> Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> Reviewed-by: Jan Kara <jack@suse.cz>
> Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
> Link: https://patch.msgid.link/20261023-ext4-atomic-endio-fix-b4-v1-1-f91feb0b9613@linux.ibm.com
> Signed-off-by: Theodore Ts'o <tytso@mit.edu>
> Cc: stable@kernel.org
> [ sashal: Changed %llu to %lu to match the unsigned long type of inode->i_ino. ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>  fs/ext4/extents.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index 3d08489438978..650aaff397643 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -4974,6 +4974,14 @@ int ext4_convert_unwritten_extents_atomic(handle_t *handle, struct inode *inode,
>  		map.m_lblk += ret;
>  		map.m_len = (max_blocks -= ret);
>  		ret = ext4_map_blocks(handle, inode, &map, flags);
> +		if (ret == 0) {
> +			ext4_msg(inode->i_sb, KERN_ERR,
> +				 "inode #%lu: block %u: len %u: "
> +				 "hole found while converting extents for atomic write",
> +				 inode->i_ino, map.m_lblk, map.m_len);
> +			ret = -EINVAL;
> +			break;
> +		}
>  		if (ret != max_blocks)
>  			ext4_msg(inode->i_sb, KERN_INFO,
>  				     "inode #%lu: block %u: len %u: "
> -- 
> 2.53.0

Looks good Sasha, thanks for taking care of this.

Regards,
ojaswin

> 
