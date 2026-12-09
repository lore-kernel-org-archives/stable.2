Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782263;
	b=LXFZe0PBJV71K895lpeb/TyNj8p/ALse4U7pKOff4GGLnB7PXufq1DswPCpwnVevHvbH
	 0K7Hs3m4A4FkipaGzYsBQZVgtqS8MczkAWqzI4kE7o+6nSJbLtWGqGczfTMV6o392mLpe
	 pylCxIj2CcaCOeZez6TTN9uSlUTmxK5fHOmMF1HVYLtbRWW9oPCc8wLtOEdxQfOIJMxAe
	 tYmTglomAVth3Jc24GkebViSnmhCDY+LM75p7iZfRlgSbOOKv9j8716EBh+j3mWxpWPNa
	 ONThmM4io7idKY/2FNpc4rLgv/4ZdXU0iNcEUM26SuPMkmfkqId3ulkXbOxIjS7ksOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782263;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QW6ZqyHpO/c2fOveHCvyWCWKeSLrpmD8n/r4QSwnKeg=;
	b=J+XpJ5C2h1tqxuhQRay/GHqZzCH+HQZC8OKMSHYIp7AqcXXcIMoXAozGH/clWG4bWs9M
	 OtJ5n1F3grxh090SrAY2au/79cWFr8HuRuzPVEAEnIyZ5CZDi3jhRLVaE2Ad3AruGM9kK
	 /n3xvvSaTGmJc37kwHjX20ivwAUGKk+IJS0rTO0DhB61wZfr1FvvTRnE08rhtS3/sTlGP
	 XgsMsA83oXVQR7zeRERfl7/mI7TDNCqK8+uG9J+NDBoQF7F/5pdh17zKVyJxc9EV7IjpE
	 OGREsr8qBzoiH36Pn2VY+Tfgzo2EJtAMQ/Zuscg0Xqd7rykJockU+foS+p01YAYOo/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nyz3Z6zE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QTluWHmb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DA5606A330
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 02:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7DA5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nyz3Z6zE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QTluWHmb
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B90EgGU2291793
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 02:11:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QW6ZqyHpO/c2fOveHCvyWCWKeSLrpmD8n/r4QSwnKeg=; b=Nyz3Z6zEsWw/4tqU
	wXsYd+dSTxNgoCar9VCGKcIIYz/UHnxKdBAg9xeqvAA3GZCzW7gl3Vycs6oOiP8q
	S3eneS+c9jXARYHDcbPgTO0uJlPgMlO80T6sdgYp0F02rBZvJa2oAztQgnIcoLb8
	kdfghNWJx/B6cCmi1qcDMDicxPQt45GIyidRxwn9lUn4jXrnLsNbw/Y8jhqWVvpd
	SFqGvM6+jo12rCqeGkYhBbl5E+qOSoFpdkcjFltHkM8dUk3udcYryskjCeOuv3LZ
	Rw9oJ3+V/iuaGt1wjMaCfxzjWRQUbupBxYAQ0e5I5w03QBcP8RtjYtbahN0g92st
	xT8HVQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a8bma-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 02:11:01 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0a0afb55dso909535ad.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 18:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796782260; x=1797387060; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QW6ZqyHpO/c2fOveHCvyWCWKeSLrpmD8n/r4QSwnKeg=;
        b=QTluWHmbcDxpefdfujIvxwLxDAvsKm/AsZ/qo7YhFN3Bkxh5eRDhNfj3STrl6BDiKY
         LhEwxd8k9rtaowc77UgA0UTVMSlaOtT0gvKarLG7V2mCg24qFwFvTyPMfSfWEQ6NqrUT
         H3mH+fJRA1ghwtCsauwv7/XFxL4nQuu/BEI4xF17CIhYZNgDdC0+LRf2IGgGVRiavSHx
         aUoPEXNpMwiPkZLGreTC/0R680gtbivkBz9aVRSMsozHnErPcEZG917RXpc6sDSzmm3K
         9LLxffw+PwHy66g3pxUOaaAk4dy2OGPJEcN5otuOJF3l8G/MQzSAn/PLwwkgjCouL8RE
         pCpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782260; x=1797387060;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QW6ZqyHpO/c2fOveHCvyWCWKeSLrpmD8n/r4QSwnKeg=;
        b=Veah6KZ74/kq8LZ9m4dGKof+o8Cqylb7/JvbVEf0nUaJR53IIXA8wJOkTG3xtXRrpT
         yFl1d7D1/Bd7Ar7QnvlqB1h63ICb28TzcIrGQiWt/wKE1Yw6RpIai2R9MO5K7UZ7vKkD
         C6Z2qPMbD5ypDdHdimN7nKHeMY0gkyqHz1VVMgZ5D3r0RsAFQZSGoF9eHIq66ftO7SMH
         MCPk/1oOR8x7T9c89ALq/0tG3fYHRRPu/MDGgf5VKfbyJ85mWLW02hYLO7ewDM7wduHi
         5JuOd9RZnFfEjKGh9l1dffbhtbClAqGDwxdBotWY8IsmRdFbcvrXmg3FgeacGE4slheS
         w9Nw==
X-Forwarded-Encrypted: i=1; AL+hErHo3jHhjPlsNFEHvzfUimwaEJoA+1U1KyeGuFt2DbNsP/aR/ErMrbmVM9LNpSAP4vhL1kq5BsY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGu61xi+BTYZUbpqO8TAvbAp/JWluwM6twvWQcWJGAKzH6ZIgb6
	xwxUDjS2cA9kPYc9rXbQzC7pRF2g818mJMuzMHR3eP9nv9RtJfBszI335rkQxRtEYaOqaJQQrzg
	Y7nzOpms7++aRPe9iEici/zy5XJq/rkfjGpYIBPDSNeWwEXJRm0lAmT9/DKBrVEHX3Qk/rA==
X-Gm-Gg: AZFdTZeI9ozKdf3QDoUGUzi+x9qlIrVdN5mvezBYTHMHh/panQCiTfISq8dQsEbMxDC
	67zdwpIuyP9AIlE2v5n1I+D+tfbxlnTVv4+kQffeR2Hlq5sJxvss5t/W0z1YEtNpAPOBtVRTx0Z
	xknslT8QiUAIbOE7klFXt4/KxnozQ2WC+Xy4k6KL0x5zF3fAd9MZHXaCm486Ng90rHm8JAx0oNC
	BORVuGFQP2GYJaVI8OOc/j6ZebdennI13C9N9gxqNVhlQSNwZ6cvlqJeO69EeLcQRfDUdbLrhDs
	17cVTLBWBxzzrmRF7meU9bHJPQ5JfJyC7aqTcMSZ5PTYpM6aIgQizhsVLoh19m6tMswR+i4JVrY
	oWwkMiTOu/iZKivj/Txo7NemCXHpVu5i2f+4gBi79vI0NeG6UFIqnF7RxujcDaTm+BtMtOjFVIC
	gZQ20r9UVyKGylVTnnzggwxc1zztkHeY/EQlojNQ==
X-Received: by 2002:a17:902:da8c:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f42c33bf4cmr21875735ad.1.1796782260219;
        Tue, 08 Dec 2026 18:11:00 -0800 (PST)
X-Received: by 2002:a17:902:da8c:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f42c33bf4cmr21875365ad.1.1796782259697;
        Tue, 08 Dec 2026 18:10:59 -0800 (PST)
Received: from [10.249.16.126] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5cecsm5002495ad.37.2026.12.08.18.10.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 18:10:59 -0800 (PST)
Message-ID: <b7a2e639-de3a-4023-8a1d-30f3799a7424@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:10:55 +0800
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
Subject: Re: [PATCH 7.3 0291/1005] Bluetooth: hci_conn: Fix SCO/eSCO
 Transport_Unit_Size for HCI data path
To: Marton Toth <marton@martontoth.dev>
Cc: Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>,
        Greg KH <gregkh@linuxfoundation.org>, luiz.von.dentz@intel.com,
        sashal@kernel.org, stable@vger.kernel.org, patches@lists.linux.dev,
        linux-bluetooth@vger.kernel.org, regressions@lists.linux.dev
References: <20261125143828.554045091@linuxfoundation.org>
 <axFfOf7RbS51mN8S@x1.ze-it.at>
 <dce6ba32-bd35-46f7-af6a-84936fa2b7b7@oss.qualcomm.com>
 <1796755965.e9e408db17dc@martontoth.dev>
Content-Language: en-US
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
In-Reply-To: <1796755965.e9e408db17dc@martontoth.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b18b8b5 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=_k7rTUOjGS7FmVsflXsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: ALgjNX-iMKxwnAFNtCPqtk9v44479yuC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfXwaY3P3D9IBB/
 SaDjAnCNTSHdusZ7ScK6Re6pwcNAVzr3/hAQbET+P/UiN1HEp0jHsNg8uO8u7QoDnqraKQb0Ja/
 jTV4hVQlq+3bWrg0cd5jxSO9tnLtjAmwU0OHcXvH/VOUUrZgNErZQZQgHRKdP8GzV9/lxSFf0cw
 Xw6C8v5OIbNFLB1aSzRjlhUU2hFKrZXUEKYeOOq22RBOqZ1GCw9Rb5QILtVYfNmw7Bz8nWYEiS7
 IQesDz4v0j6QiJzQkMjjWnCFbiLBdfdUQqglghj8fJf5zEECuhK6Lp6bIayNZVBZcCKw0xTBggN
 ykrMrqTfuctgWmoXto61Z4m1rExQ4kHP8qZgvYTmOKGnlfFLA+n8hRO8pmgeUXIFMObdZQxy32Q
 kWfjYe3hQifP1/u0JkVwgkvPUh34sVM5rx+S/wBCI1gbsFo2Kt3H4ifCEQu/BZwd+8m3EgHTfCE
 kk/6e2jjqb5sxQrpytw==
X-Proofpoint-GUID: ALgjNX-iMKxwnAFNtCPqtk9v44479yuC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX9lxaz3dI8x8j
 utvsp9GMJOV3WFl2hik71RcnFzMqfMhke89woRYRC9iBr7BvCPobOsKQtzXPU6Llq/asBBgeBES
 ARoyoCNCskNyw5IlFn3TNFfNhxIjzdE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090006

On 12/9/2026 2:52 AM, Marton Toth wrote:
> < HCI Command: Enhanced Setup Syn.. (0x01|0x003d) plen 59  #382 [hci0] 1.728987
>         Handle: 256
>         Transmit bandwidth: 8000
>         Receive bandwidth: 8000
>         Transmit Coding Format:
>           Codec: Transparent (0x03)
>         Receive Coding Format:
>           Codec: Transparent (0x03)
>         Transmit Codec Frame Size: 60
>         Receive Codec Frame Size: 60
>         Input Coding Format:
>           Codec: Transparent (0x03)
>         Output Coding Format:
>           Codec: Transparent (0x03)
>         Input Coded Data Size: 16
>         Output Coded Data Size: 16
>         Input PCM Data Format: 2's complement
>         Output PCM Data Format: 2's complement
>         Input PCM Sample Payload MSB Position: 0
>         Output PCM Sample Payload MSB Position: 0
>         Input Data Path: HCI
>         Output Data Path: HCI
>         Input Transport Unit Size: 0
>         Output Transport Unit Size: 0
>         Max latency: 13
>         Packet type: 0x0380
>           3-EV3 may not be used
>           2-EV5 may not be used
>           3-EV5 may not be used
>         Retransmission effort: Optimize for link quality (0x02)
>> HCI Event: Command Status (0x0f) plen 4                  #383 [hci0] 1.729700
>       Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1 #382 (0.713 msec)
>         Status: Invalid HCI Command Parameters (0x12)
> 

This looks like a controller firmware bug

> The retry (#386) is rejected the same way. Transport_Unit_Size is the
> only field 3efdadae3a25 changes, so this older Intel firmware refuses 0
> there regardless of what the spec says. A spec-compliant default still
> needs a fallback for these controllers, e.g. a quirk or retrying with
> the previous values on 0x12. Otherwise this should be reverted, since
> it breaks HFP on existing hardware in stable and LTS kernels.
> 

I don’t think we should revert the change since it follows the spec. Bluetooth v4.1
introduced this command and states: “For HCI host transport the Host shall set them to 0.”

We already have HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN, which falls back to
HCI_Setup_Synchronous_Connection. may try it.

> I can send the full btmon capture and test patches on this hardware.

Please Also add links to these discussions for context.

