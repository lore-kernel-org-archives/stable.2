Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658504;
	b=c375eimqlDdnFiYipuRjeg8B7uiyr46kijc4ERI6JlzuevA8JRHcZ5yonkSMSohrN9B3
	 St7p6c8kSS+KqFG2TqGsTLmgEXYBcQZpAjxLXYjXjn9VQxmI+IdlnkPqbLFPGb5PO/xV+
	 +gJ3vvavD4MIZXIgCDdk/9Wj8fnFDi+CG2s184FQhttT9H36xg2Mk4LRXqVHLiDOlvX0i
	 kJZeDJKpQ70jBLPM4FY0pD+/PAl8ZYXtuT67DG2YYMefxyWTWjSf3aVkqSBeDlTHIp05g
	 eZDW2wyDtAHq0nKez1B2+gfyEOktUkN+xNyBxWKxDnhqj5B81eeH5rQoly2+nGQ/XpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658504;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Dc9cSDvzP6q9/lZ8AaRJ8DDmnh6RuYuRFY+bFtkyYrw=;
	b=n7XJZCGM9VMzbs6eyG4d14/buqnc9gQGtlqb4vaxfJmioLh44kqzQXAgc/Dllvu8Mts3
	 G7omCCghhVYuvO5BDOlgetc4HqRe3u+WI2TfaWkxceSDYsj9KP8vj8W7K20UuT5Q5QdE5
	 0V9pve4kLTGTKwLB4FQnHvQKhtziI18onBiS7qJq9rjWT3YAsSLuY8VDrpDIM9bU/qODn
	 f1MrhH6GQO4wcboGFBeMQqMapMLEhnhvxTIZ0OqwCV7ch/euE0eMgOsdilAV2mModz7k3
	 asZNN+/t0aHUgaijLCLcTcTXHUms0tZ2NvbeYpOaC28PHJy8Ux1gxJwrZGeYZlOUDrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="FZOe6/eA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H0GMYthR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E7F606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 05:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6E7F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZOe6/eA;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H0GMYthR
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2lBSo443788
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 05:35:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dc9cSDvzP6q9/lZ8AaRJ8DDmnh6RuYuRFY+bFtkyYrw=; b=FZOe6/eAfvRRgY0/
	yaRiSIxwPQp5RXI8SSOOSxZsAV5iHGKz/1kPeKO64BTm3y/u43x29nvkYqIn1Ch/
	rhPkN9CEBfKRMdG4BAOIDXNmnGjkQkt7XpCN6cSymwpiXpexJBHgaP/06L/eK/3b
	U/YEFP6EKzRkYV/ENO14giQLmg+eIz4ca/gbnc1F7qu7woFX0hF3Ip8uNoLI8/hL
	g+K0+/gjnajbxal2oiRLUhC7j1o0cQ82Of9Ba87UnEajVsy2kvB1F+FH84lTMAad
	Z04wxkOPLtXSUNEtqsrXdcbhxKYtHbyZ8iLyn+Zc66eLJa+k6V8hBzu5soaxFZbK
	NGt5NQ==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hrbsa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 05:35:02 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b7ce30b338so45683597b3.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 21:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797658502; x=1798263302; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dc9cSDvzP6q9/lZ8AaRJ8DDmnh6RuYuRFY+bFtkyYrw=;
        b=H0GMYthR/uMZJwhLnwtD/WZl1WBkpYxO9w5vdSiz+c27CV6AjpxCQ3dSALLDpTBeIV
         shKt4ZEy7Ky7Xcwvul6gXM+5oX+bFLLmPh5FfQTQrcDQv3MHf0LW4sRsaKl33zg4VSXj
         8l2Feoz4u74Ba+8B7FiIkeGm44y1qPJhhGIOp9QyQc1exdeFD6ZFOpcRJWO27/EdcYTx
         MGCGfXFEMx1rCY6YA3GvWXdlESh79h1r1nLZ+cMfTCS0/4j6d+9hHkrPpdmd4P0IIXgz
         HMGhqlkU5hGqUmn7uYFgRCybGhPvLaQvfmiYMxEuN3ec7onYguxIeAYk2j9GnlMUahyw
         OtVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658502; x=1798263302;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dc9cSDvzP6q9/lZ8AaRJ8DDmnh6RuYuRFY+bFtkyYrw=;
        b=shfLpgqjfQYWnViMPwgFJqVfOSmZ3+d2Hj1AE281a26bBIgSUJqBUtZQIryI70YdHx
         BJKfQfOehvAlTRPTHWIEuvm0IRK2ePfZjz5OWc+MPp1SdGyZ6wqyXynCCoQfeUtYXQHC
         pyX/J4/AMg5pz2nuQljAjvY8ZT3vcydoOEg+Buadoy/4o1UGI3N9H6An+9ENcvWDmyue
         IVwdvo4dzMtP9vx+cQMeoXfNbQpUk/nOnrWeKfJa/2UZYqv8MxAtvI6JDfFEQb13w71c
         lFPl4508rTFHmyX8kikGrvZhf6LTfKqAIybJ+eio75paxdpQHbCRuvQdNvqrtsCcX0O9
         UdKQ==
X-Forwarded-Encrypted: i=1; AL+hErHR2L0BiorSxLaLLWYzDh0IwPyoHtrZLJ0cSJo6EZTW5z793Nw4QEuOvo5AoNauQxd3tEf9FeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOBM3Ri9UqzHvIdxc4p09L4BtUCoh2XlXUR/kvpuN7WAuNbSM2
	FILwdCWOwKNeb5t6X4ArNYjAsiotRujbAa8Ae7/qxjS+J3itv8yeXgSpkZ5jjUrL05qmsMhC+1h
	du3Ltc3OhLyXOHCUFRDvZsbYq8P0kmfgwdK+M/nOTDsbKLUUTaxCr3zNxMOk=
X-Gm-Gg: AZFdTZcEFgZtIn9hiovxX915P0OQkoHuWaxSz1uctchnM+HGncPz7b9iSPlMuJrU3Ok
	fi4Ph1blYB1GAeFcoP3ic3UqU6BdKL/PDs/6aUIT1cpDiKh6sasDqS3sqLQ1LWJNpCnbOg1+xqs
	StLX+osax0/dbHkclrnY2294FtDYx//bItweIUI0InliqNRBBGDa0jB5pATVFC6o2zMaPkPD8gs
	8UfoYBTBGDl/b2BPs8AQolhMsY/iPt99BCaOfOuepI+QN0eQqGIN4UH3d19U5G0d6nDY0Nj5NW6
	iB2KeCaqeRVV2bYAtGw1CkA5T9V5ztO5rkOWWY9rtYnHhM517gn8t51E1zIssePk3HAtNeBVgxH
	t7wdgUFI0US05qYRM/7F4MmghIRM3lrY8E5a+kXWqBSYgxvzwZY+Su0cJ9wVHsq2yE5tDYNh2sU
	X1OG7pJf4KtiNnf4TzqABhflJQxHfhdk5YQTp2ijkJsTdpmRgKPOdqnw8=
X-Received: by 2002:a05:690c:dc1:b0:8b0:d646:95ae with SMTP id 00721157ae682-8b8e4d86135mr2368837b3.18.1797658501791;
        Fri, 18 Dec 2026 21:35:01 -0800 (PST)
X-Received: by 2002:a05:690c:dc1:b0:8b0:d646:95ae with SMTP id 00721157ae682-8b8e4d86135mr2368697b3.18.1797658501234;
        Fri, 18 Dec 2026 21:35:01 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fdcesm4886087b3.4.2026.12.18.21.34.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:35:00 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Elson Serrao <elson.serrao@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject:
 Re: [PATCH] phy: qcom: qmp-combo: Fix AON toggle register presence check
Date: Sat, 19 Dec 2026 00:34:58 -0500
Message-ID: <179765849852.99107.5765493967594283929@oss.qualcomm.com>
In-Reply-To: <20261202044831.3528405-1-elson.serrao@oss.qualcomm.com>
References: <20261202044831.3528405-1-elson.serrao@oss.qualcomm.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-GUID: 9UHBK5opyL0_wK5FVMGzgk1AHkIRcKzN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAyMCBTYWx0ZWRfX/H13GBJO6EKI
 hZaIKayOjwzgRjOLCxdRPolUUbsRoE6PdeSzvJdyvYq4kKmJir4paEbR6Jf7d+Wm/Z/R+RToF/C
 WUK8RM3KD9iF5dRLHahe/2w4sNB1KWI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAyMCBTYWx0ZWRfX4V0Mb7qoKqK6
 cRMFDRTwZCtwqwQHZaj8rD2Sq9scTvvKFUeOAs1nEKTeY4W1GeNBNYQ1xGDCEe9c0209MGzs7DV
 P5FUmVlYMez1gtwhCDcE7b8BiTWo8mc86WizaCzP/eJW1MHPTvtz6mM6S4f1WXmrmuytziTPuCC
 hvWa9M48Ka1Vc/u6AYhX3uAEUclu2jLUj6VN91I/5plQ7psQ9SRppHnrysquRBtz3ZtafDnjsRN
 dEX2zjWRxXdVQU4sQb8VslF8DhIuVJBCZC5dYBVZV4qdi6ksooZrypjoGC5CV7pL2sdySKpVUHW
 +d6QdDB8C2LXSy5cL4uTgvgjPUEIojqBxT+vidXxnoy8PhAUaHcgaYL13MhFhG4BBvVxOmHWhvR
 BvG/Dg28Kccewy0c35N0eOdDtPGCorG7oP3p0enH5v1gSseKyteCrzbq7MemV4lNeLzzvYqD2s5
 qpnh6Fc7U7r2DRiBv9A==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b261786 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=3D7MTVxNr7XaWXFEu6YA:9 a=CjuIK1q_8ugA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-ORIG-GUID: 9UHBK5opyL0_wK5FVMGzgk1AHkIRcKzN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190020

On Tue, Dec 01, 2026 at 08:48:31PM -0800, Elson Serrao wrote:
> The driver decides whether to clear the AON toggle enable bits by using
> the USB AON toggle enable register offset as a presence indicator. On V10
> PHYs, that register resides at offset 0x00 in the COM AON register space,
> causing the check to evaluate false. As a result, the AON toggle bits are
> never cleared.

Tested in USB device mode (reverse orientation) on Hawi MTP. Without
this patch USB3 stays stuck in Rx.Detect and falls back to high-speed;
with it applied a configfs gadget enumerates at SuperSpeedPlus.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Hawi MTP
