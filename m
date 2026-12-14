Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259768;
	b=G7mkSbUx7zpnCn4RDmpJsv3mxIaAeeDQ3rWPqeAcE/FKzEy/n6CeGMJvQQP/6iEMhXe7
	 z6Y7Z+jk3xfXEbs3pbu5aM3qwhlcb7ceeEmh8naQY59wt5t6Wap7V4azMucNQ21NpRACZ
	 B6yidVxbRHrt/C3yCEm0e1s0BEV1Jedlm8wYruVhblfJpmbAxtbfJ0Hlob9dRDqDIiWVj
	 K1b1z1gD9h/5X867T087lgTfEPAarsN1IClTba3Bdr9KPZ4LOjNyiilMNpGd0lECk4GHo
	 sCMpNkMYytuMDHxwBgs+7DQMEtFrCe6UuNMYZQ+nB0dSZt52YvyFt0YMkVsP5L3aWpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sUCz/LMzJEZh59laI3Ek6xEI7wrBWHkveBfsUZ2oxjI=;
	b=ZTjJuZPJ9mV4PBCmXd3UMQAnqSbbhYvNJX8PKPRPyIBKdJ1P/EbaVJVVCFViCKcbFETA
	 4jceL3/eEnOPYgSpILAvR59QuBFhBzQo6FkueBTzJ0EkTHwGqZoXwr9daGL+xHXcShRck
	 s7oxcS+8bv8LiPTr29k/oIosj09Po/Lax/IgKSTD0oMhrE1yrN2yTAuKlfPb+RTt+edlC
	 rWMOwCkHACMX/DOdf51F2f62mEVZVhjJoIl+ivs9OUGkD7fJfmwjbsUGKUyAeNRI5CleL
	 LujNfYRS0T7Umu3bNd9h8CdJoI7pi+f1M2fVz4RUd0KDZ6qBYUotOjRRRUNA1N96XUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWWloCux;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dXOTVfvd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F55760712C4
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F55760712C4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWWloCux;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dXOTVfvd
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjstx367538
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:49:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sUCz/LMzJEZh59laI3Ek6xEI7wrBWHkveBfsUZ2oxjI=; b=FWWloCuxCWAw6+wx
	nNku2kbbfbcoA2pFLY5xZKv+VK6Pzjc0oBCzPs9fY8vDaKOx54OwpDOghYg16O4W
	IW1nY1lktgEibM7sNt+UIy90aS2lGYp5H8XzD4hxbU+2do4CrFuUzf9CoNuYD4jW
	XCuBeBSwRRUIt4aZupUVk1mpXGZlWSxoHf5YhEVA8i1/jtwiPEqQ4ZHLtOiEp+b8
	zAMtJQS7g/cUhtrHHDk9RJHq8tANQYplSvpqkq4ggHD2JYU4YO9Hsc7YzAJ/z/Q0
	YO1K7T4udydIQc5/IFVVnmZnKTDK4CEERvYvxVQPgmsXoOsflMkFfF8hyGrxnRmd
	iNPBOA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2h9cc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:49:26 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d6036854so7703710c88.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 06:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259766; x=1797864566; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sUCz/LMzJEZh59laI3Ek6xEI7wrBWHkveBfsUZ2oxjI=;
        b=dXOTVfvdDVeE6b5iEn6CGAD9mvJ+LhVGeFBYz/6fSeV5ZAvaIXI5+/yVseg3w+6X9i
         jnYSYaacTZCrsKnkkuxrGoxwuBJXCSfAbo1yVj90RynmauWDFqL/FknyOBdRqVuQoDVL
         7ET7sRwnh+gZq5MDMjS1tlzGHYF5VbcM8TAThFxaWruKiPuNB2ujPrwne1qdbYwjR3cp
         6zO0uyL0qh8C48Oj7Sj5+y7VnMfBHkoeFXDU9Erw2uNx3oBvFXPz4I9g69ZMvXF4mU5T
         cN2dbYpc/G8dxPqSEVb/qsyrS9KPJLjSmgQg6qDAg55VlnhriZIG4vs5wl+7WIITJcBJ
         avyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259766; x=1797864566;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sUCz/LMzJEZh59laI3Ek6xEI7wrBWHkveBfsUZ2oxjI=;
        b=z9Z3TD1Ug9CCZtnFK1m0MxDRGdftee4sKDhw06yJHdziJZV6t6MzX/vH+4ro1CwFjn
         qAI0pQLbTzktiP/i9WSz1FFn0CQOVrVD0IKsszQ1rD3cabYQNqSN9QTiR0TS9tCoxCAT
         Dkqn2MK2qWZBiLjp//kjrKD2ytxGl1h41Mw614qZvFn88HYqzvJ1HLn3Ms6MGsrWWvfs
         zjGb40sw3074BEcqjNpa1I7IwNbLDHzMI3qaETif90iOLb/nbr4ZbU2xFK+JE/+SmIdA
         dWTAHaM/KBMmpbVwwWqoyGARapYYxTis8pvjJxq22lytj1amH3kkl/dLlwuse+k0Y+gY
         Dv+g==
X-Forwarded-Encrypted: i=1; AL+hErFeQ8ksNbrdkgAO3ttj/i6OxpLTeRRchariYOkmhYLysE2jg24laO9ew0hBtXVNQ15ixe1ysL8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wRaBP/z7k2ew5mjz6ARbIa2O9OijiM9qfVXxp1Y7392kjA0zw
	RVFConSnv/2XITMifAlCtJ14PxqEJWcbSve5ss0pp/fghjxIkhLbaTDVcV/T49JuBnkYBitBiEY
	3zziZsBrBO2ozTbsNsRfaH6i/PXJxfZEt6igW2XGCmTbVlOhBcYyOV2YDGrhoj/nN+Wg=
X-Gm-Gg: AZFdTZegRFXTh4wVYoJAujipeFjPaJNj9O2ROBR1C5iMTqpJidSGXqRr3E8wZ8lIy6/
	qpJ9S6y8aDky4my6zXJ08gVE6Yi8qBwh05zilZ14zf+V0eN4OQGExNPnEeCNH7XKVapecCOBA7C
	RUNtqJFH4llWfQJbj/sF7k8eQhb7wTH6voRsnyqircD1SblxWQ61nNXxKGnZ1A0v6dQ4rquobgF
	lKAkynl1ZBB5GMw709aduQfe4IPWi4dDjHlauyEdCIhyF+kVpTkXx+ovvPmdxwzgAOu71WKXGwE
	EWLIHo7qD4NG2OqYsHsYx0VcYzl9L+tBlcwF/u9BItS1+TR5EytaQz9UG+kHPYrCDR1l8lp9IXi
	0WNxfONel8cCPWkDB/8wM2SbIJjFTIddLxsQspV1y9+P7QHhN21b3UptIKudO4mn7xmoLOxKY3u
	hDWkX2yNlpdc1ih3L1QOnnEnbLSYljQKP8YNbq8g==
X-Received: by 2002:a05:7022:b185:10b0:1b6:2f95:597c with SMTP id a92af1059eb24-1b62f955bd2mr3640215c88.21.1797259766170;
        Mon, 14 Dec 2026 06:49:26 -0800 (PST)
X-Received: by 2002:a05:7022:b185:10b0:1b6:2f95:597c with SMTP id a92af1059eb24-1b62f955bd2mr3640183c88.21.1797259765508;
        Mon, 14 Dec 2026 06:49:25 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm22813952c88.9.2026.12.14.06.49.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:49:24 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>, Vitor Soares <ivitro@gmail.com>
Cc: Vitor Soares <vitor.soares@toradex.com>, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-kernel@vger.kernel.org,
        Nithyanantham Paramasivam <nithyanantham.paramasivam@oss.qualcomm.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
        stable@vger.kernel.org
In-Reply-To: <20261126175323.2390231-2-ivitro@gmail.com>
References: <20261126175323.2390231-2-ivitro@gmail.com>
Subject: Re: [PATCH ath-current v2] wifi: ath12k: report TX status for
 broadcast and multicast frames
Message-Id: <179725976356.517218.2068397706152894208.b4-ty@b4>
Date: Mon, 14 Dec 2026 06:49:23 -0800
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b2001f6 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=QzkqsynPb1MxUPNJpdAA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-ORIG-GUID: MpYbqsmWiC-3akFf2kt4AUQHI023yjol
X-Proofpoint-GUID: MpYbqsmWiC-3akFf2kt4AUQHI023yjol
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX97muAyxwMeBy
 rNwI4kA9Q3onclGAvNiLC7g31RDnfUGVjdHuurbquX8jpWcPzGVjEAnLh4pNbT+2BBOMQZMSJiI
 R7bJz9FEEhfGXlXxvexLPhk0AJ90jirLsqTQIYZgJRkjg3b668FVXLDDKfSn/EOkQLUgdaD6eEL
 7hknRmflRtK2+5z3EGrNQhDUF8TNcdTKtBmyQjrfdkz1jC+STNEp4ZThdwyfu7iB83943WHka0g
 fn7P8xu+RCjnMVlx03pdFvcwnHyiMy3MHQFtMZMUaN8eFq6dsVYv9LpIxJAwmjLIWDO1O/gYqbe
 BghY761W+41esccdVm0nxTHDT2fv1bCIU/eJSINMZ8d58rrDmYiWbI70J2GA+8ttLjk1+Dp9Of3
 nare+IsXeFA6YI/k2sHxUwixytPYiuMnRCr4PSRGjpkRKsEyYvXhF6fq5dlc0W8OT0P9JC+45ma
 AD6lIWPgJWV6SdYxEBA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfXy/UmPetZcyrl
 mqco2GFLnh0soz9yQyCGfQzritwjNKs4/VifzDO4VRrMgGSstW84f4q4okh7Ehbd9ejzdZLd/Zl
 R4Gkg6n/FbnCGG3dJNMrseey/FWLn38=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140058


On Thu, 26 Nov 2026 17:53:23 +0000, Vitor Soares wrote:
> In AP mode, once a station is associated, broadcast and multicast frames
> sent by the AP log:
> 
>   ath12k_wifi7_pci 0003:01:00.0: dp_tx: failed to find the peer with peer_id 2
> 
> These frames complete against the AP's own peer. That peer has no
> station, and since commit 981050b918fc ("wifi: ath12k: Fix TX status
> reporting to mac80211 when offload is enabled") a missing station is
> treated as a missing peer: the frame is dropped and an error is logged.
> Before that commit, the TX status of these frames was reported without a
> station.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath12k: report TX status for broadcast and multicast frames
      commit: 08b74cea6b1234f1bd23f02424322b2c23ea2bcf

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

