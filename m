Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201053;
	b=xusnh34QsQ8lpQ+cOgo2d2j2hMmmJdFmuuF3a3pNkib+YL8ctmwGEaDQgWW7YmJjDuMN
	 Hq7GOtMcHqAj2QhWBkH+Lc1NJAW+JkaoiIvlXvfamQjzNjXALQJSVoBviWtdhx8NA8KWA
	 qLk1L306M29dSfXuNPU1y3Vn9dgw74XH8IrnkLEJ3eI1Iz43hJ3mwYRbCa2VlUzw5mA4s
	 fTI0VsIRORjLENiWIAOH0YeeBEWcBW6dAUFGBWIbVDmsL8SFe9iEw11DrzzpcfzBuwU3a
	 bkW9siJpFE409Wq9lAiazEVnJuzCfra7gd9cwev2fT1eAWRoG4JjzO5NYpHcg8kYzCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201053;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6R4xH0SnTclyUOB+CTKyMGicFNmj0DkrHn+gHK0aKto=;
	b=iUe57fcy9ax0b7l5ViXrGb5JYjMTRfH7Qn546XbEs7x1YcnlY+FuebsSXHM9PRLE2Ikm
	 bKiJhDVJ9K48F5M77I1ByzFMaI5FM0GpUlK/BBvdjvcr5O/InuHVrGnnq6JtIdZME55lL
	 nqnQ5SbsNbhWfP8ZO9ULt/EP8JVUHG0bLAAEppmFdWgXHRy521SwR9BWeWh6F1oMdV23X
	 a2gwSNLCld/CBV2X1ajIGncBeS9MV1kzPNl1MDp9G2RMbf4OfdJCtYmUJoNys5GRYMgUl
	 6y8SwMJb0j4lBKzVht8/m6D6HmBsKjNieLaLgY9UtRs/kmtw4QsrwlYmHZIIdszssXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SdTC1OnX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WMjt2sLt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49987606A323
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 08:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49987606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SdTC1OnX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WMjt2sLt
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pBal3684840
	for <stable@vger.kernel.org>; Wed, 2 Dec 2026 08:44:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6R4xH0SnTclyUOB+CTKyMGicFNmj0DkrHn+gHK0aKto=; b=SdTC1OnXn3Mi14DK
	SPM4VZBqutdjUzN41NwW/JDs8ktAcpY0StFA2xedoOqMfg6tmYdDNhcZyKC0x8kX
	/5p18d8xbNTgWd7yNH0G+dFNJ6d6vkUB3m2GS6Tgjlu87XdkkBOW7ireskjkuB8W
	R1jm4X4EXZ+Nn6Muwz0TvL1B+c0ushAwKfXVeokXK9/EwMcBuM4TyohowyezD33f
	/vJawBVIuhJBkbR5gjnLJmOgODitTv1+jrd927D6cAwFZ4fQBqZY4AQwPolTzE5T
	RKCBlXnID69d0DSUS5ZAjXTw15OW3Z12j7+PS8mdJOJaTY5GLBuVhustt+ZMvBMG
	JTY+XA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1anbs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 02 Dec 2026 08:44:11 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93cb7f9bb86so2429924585a.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 00:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796201051; x=1796805851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6R4xH0SnTclyUOB+CTKyMGicFNmj0DkrHn+gHK0aKto=;
        b=WMjt2sLtd5EmIPeGcbodai9d32VWrBo75tiFmoor3wn/SKeRw8xbU8qNRAOKxOzPTI
         AafYr1+S4YFwqoGCJSIii9vWen3lBx9vaU9RnIedHs/vV+z2+Omf1icyulDbnmtKIjyf
         +yzT6zAhBT1qTmQeTeAwUhAL9yHNPvQMrzQZCz9aNcNk79fP5vHomCi/or8z8EMWoV7s
         4kKlKilgYvU9yjpeoxJkFIDXhQm+HjLj54PpuCIMvT2uSTQDf9ECQ8nhugBh3Pr4dFcM
         KRqZeCHZkpu6V8PMfu4BSzT3FWPUwghFPlAUeYpk58mxv+Pvn7OdUSQaBb/G3dL/BRvg
         WcoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201051; x=1796805851;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6R4xH0SnTclyUOB+CTKyMGicFNmj0DkrHn+gHK0aKto=;
        b=xKuLbE/yTTrRfBzmXRy0fw23X6PrM+lp0EbqoEdhtroOkynZsyh04ebrixiDClEOHO
         YolW4Ze0k962RZoK4Oim2K08VRfMxAmg362AK+f7xC/RsgdU0RRdbr9lN5hET81lyI3w
         8lswsoOXKLf74YxrKwzjq2CERxTaAs5XmjN0kj41jJqJJWeHISEMSEXC3N92xYl+KhfB
         rQs+oaIQRGSfiUdQJcN1eUrzw25tD64cesdr0tsL7iF2XhWDtim3+zv0NneZqZdAi83m
         bqAopmRc5oNxxxu2eJrPRZUfAN/bO+58i05qfmXS+mHr7AkaTkoe0+mGz2kDJLPiPiDo
         yQ6A==
X-Forwarded-Encrypted: i=1; AL+hErFGepBV5YZpzk0vt0O1FvTktLoqyL+78YVCCyWEIf4C1FI1+Ve+FgapPH01Qv4NxTwkrIWmNl8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zY5H3Wbf4aqTi18thcPN96DMu59+GgatjqN40/jD6JfaO109C
	fq5WPkKhsBUS/K3z7C3Eh4n/EFjl9gfCvKpJ/Tql+/7E68DvQU2zqQwO8uUNtPK6+kCKfS1hYdE
	RPAOvPzQe4yYzn6vx9iNuBmRX7mb2/4qiMdc7WClfpX0m+HjFVI5xt2SqZjA=
X-Gm-Gg: AZFdTZe5YMiuLn0HPO5Da3f4jSDAeD+R/kZqIR/DEKStrTagKEoyOmQ8+/HRc/5FWmY
	tmzPqV0Edu2y9JYUTQROM2S73ITPfvsxfCOppAPYWUofimLKCgLQUUcBQZi97DeUkFEr3GiIDNc
	yJUe4PTDbTLgKd1CepjGkvFW2OGGFqOv+aBjJb/DTVeJiXCECeAIEV+A8DFy+aLXYrNcVRVQWdV
	56vZBCKo70rVS4+ruLdjL3swTssT7WtGjUqF0arKbiWiPY7lP1dBVAihDuFIWK9CIzwCoYq7N5C
	eGMRTamy33hID13/SUVct2d09y0KaPrPXgmnA4NfeLVZXOK5MC9QSRiq4eKe5rr87y2CUNGFgxH
	flZtHP6xzvt/3ph7VVSzH6rX+o02NrOYkQr8YHR+PwEoyev0VUY+mfYqjVp/fPsagAx7W82Omjy
	ZaHGDDIIfa/0en1CN7zBCDbW3U8ETqF4UNjnQK1j1LEqKFWAsAWNlQNw8kMFgA6A==
X-Received: by 2002:a05:620a:6487:b0:949:9a8c:7052 with SMTP id af79cd13be357-949bab1577cmr6362723285a.70.1796201051439;
        Wed, 02 Dec 2026 00:44:11 -0800 (PST)
X-Received: by 2002:a05:620a:6487:b0:949:9a8c:7052 with SMTP id af79cd13be357-949bab1577cmr6362720385a.70.1796201050991;
        Wed, 02 Dec 2026 00:44:10 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1702283465e9.14.2026.12.02.00.44.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:44:10 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Lin Tzu Yang <rongh7426@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] gpio: virtuser: fix one-byte overflow in lookup entry key show
Date: Wed,  2 Dec 2026 09:44:08 +0100
Message-ID: <179620104642.5811.13679014746531220694.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201024151.872725-1-rongh7426@gmail.com>
References: <20261201024151.872725-1-rongh7426@gmail.com>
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
X-Proofpoint-GUID: FsHDgFsp3pIx22pT187eACmJZlMocZw5
X-Proofpoint-ORIG-GUID: FsHDgFsp3pIx22pT187eACmJZlMocZw5
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fda5c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=qhrrS3U9tUgfuVyvZU8A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX5u5SAhWucWpM
 7MR92MhJXZWRDrV73Nb1BA/nAu/Ao7QJ+S4//96eZCh+LF3lw/13OqO7lG3ygpow/a8HlaFV8BZ
 +1y2o78PKs5iXHB9zqCJsujLFvM/a/UYs4urF3QOLgLwtGOm3W8ALT7miQhQFFZiDbjDpZcnPoc
 fjy3ITJIDyQfIqd0FM6w6Ih35gGK4glb692MjmLRGyB0qMXiq9e3wxgD0SJk20LOzDmxXS7Agcp
 B7VBPyZpU6YhWE6wnO5QxLUO+x7CtgOhOKywCi987y+NLn1tJGr+QpNCTW/lEcvix3ps2GVCWeG
 uPtEMZ0kifdSnp5rSZAZS2xm+15YqtQCpJaZKrMPpF2enU9AAHwaSq+Qcu18RWi/EV9R6qlLTLJ
 h/D4CbBrDNRnFOMTBVj0esvc6iji9juiCZ61eMHxVSIsOQYjZp7/IaRk+tYocfy2eJpq02AjqEX
 jPA1HQvxF7DTYtDVolA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX5kqeaPMJPvpU
 hbEBrIKhNE55fKH5YlobAc8qwwKIhXPuC0pLpuaaV/QMTRa+1hcnhd3c5H419Y8i33t8InO9l3S
 Jv0j/iJvFIsxQWZlPXJuDKLqml+0a5E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020034


On Tue, 01 Dec 2026 10:41:51 +0800, Lin Tzu Yang wrote:
> The key attribute of a lookup entry is a configfs simple attribute, so
> its store callback accepts up to 4095 bytes and keeps them in
> entry->key. The show callback then prints it with
> 
> 	sprintf(page, "%s\n", entry->key ?: "");
> 
> With a 4095-byte key this writes 4095 characters, the newline and the
> terminating NUL, 4097 bytes in total, into the 4096-byte page buffer.
> KASAN reports it as a slab-out-of-bounds write in vsnprintf() when the
> attribute is read back.
> 
> [...]

Applied, thanks!

[1/1] gpio: virtuser: fix one-byte overflow in lookup entry key show
      https://git.kernel.org/brgl/c/b300b1532925ead6b1faed7f952c738dec2b9f68

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
