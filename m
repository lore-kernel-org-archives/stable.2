Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.67.94
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092620;
	b=SuelCvcJidK6HfC8jy8wVKOfx57yZ+xXkaF3Pv3wrqi2p3ZGRfV9l2gqAQSoXBe4G40D
	 mgXBiAF4O8M6poa1HiUAzqdBixETlzn74OKXUq2vpBU+lJvkQDaO/BN+HRxQwfsgWi6+W
	 yxlJ7kMabKGM3lrBHh6DKlWxfsTtT4hb6p4e3+Xy+T6x0R58Blsst0d9rlrNMljCLL6fJ
	 VheYDPi3QMX3iDgSh8CLwWvh8tPfz/tNSU2jTlxlkR+7TCd6ledHsbyQ3GUyBTdBPMDli
	 1KXXA3b5V/bJenmYnLNKBAmusaDtODP66HNA7lgoCpgBWucvfZsPD8ZZO8V91VzRHQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092620;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Date:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-JNJ;
	bh=qF2bvMNNg2yFKpk+1mu1eVxJFdLa9oHlQReuvszC6Fs=;
	b=pGh35fCzjXTP0kd+YvNioZ3+P6RKSnnPjaOsSVBt3llBsXjb5PpYxvubyb7SX/s3ReLp
	 wUIiOOzahkEz8MJ2ylT0OFv4NzSBqvY1AaXr1tjXcyyO4zowULyAJo5YHzzKTYsohXofX
	 V6GuDZrRSBlpYtRK1dzPMnY54jyOCPN22h95UoAkEwPJ/3fDOH8gvo1MqwByzEzWoYEOB
	 qJxCBY293kJI0iaM9QY5pwspo7aaP7WhRtdR4GhN1ydby5xuV8WzgTQYjSLwP+9ocYBqb
	 /qq5GmGiAlnpcuGk2kvinqIn9CdxD4ieKcLbTL3F7yDTneH7f+76telqGzYBWzE6+aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaumeteruel.com;
	spf=pass smtp.mailfrom=jaumeteruel.com;
	arc=none smtp.remote-ip=57.103.67.94
Received: from outbound.pv.icloud.com (pv-2006j-snip4-1.eps.apple.com [57.103.67.94])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E915F606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 16:23:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E915F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jaumeteruel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaumeteruel.com
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-11 (Postfix) with ESMTPS id 71FFF1800576;
	Sat, 12 Dec 2026 16:23:31 +0000 (UTC)
X-ICL-RepId: 01a26b11-14d4-7f10-890f-9748474c1089
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaumeteruel.com; s=sig1; t=1797092614; x=1828628614; bh=qF2bvMNNg2yFKpk+1mu1eVxJFdLa9oHlQReuvszC6Fs=; h=From:To:Subject:Message-ID:MIME-Version:Date:Content-Type:x-icloud-hme; b=NlLyDb3RzoPJetI95+PJqTHVON4d92SRO6SXAxf2r31m4m/r1gem05G4iosxtOUHog5/0nY6gmBtCjOW3qDPEN/xps5tAb5AGNlJFbBT4Lz3MrAdps8AcRTdpFmactsE897rXZbnSQg+U1gxdBIL/hsb4UFf9C/EaoliN5tLmn5KSTdUv9QTbnJH2UFy3IKZvD9Wyuwi++lvWz/AXG9u731fqZWXbVAVgugGtV04C1KECMfIWP6ryZDsKCKVyGpcudUnSKIo76M4uM+v7mm/3C1RiluyIwrxRDrb6dRmrWuHAQRzj/kRCqvI1/2HqXpTHcOdXLQZwxz2YMkGYX0pMQ==
mail-alias-created-date: 1630005967825
Received: from [127.0.0.1] (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-11 (Postfix) with ESMTPSA id E203F1804803;
	Sat, 12 Dec 2026 16:23:28 +0000 (UTC)
From: "Jaume Teruel" <jaume@jaumeteruel.com>
To: adisveletanlic@proton.me
Cc: johannes@sipsolutions.net, linux-kernel@vger.kernel.org, linux-wireless@vger.kernel.org, miriam.rachel.korenblit@intel.com, stable@vger.kernel.org
Subject: Re: [PATCH wireless] wifi: iwlwifi: mvm: fix self-deadlock in
 WoWLAN key programming
Message-ID: <hylki-VTpibSnwJgR9Mdq1Yy@jaumeteruel.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 16:23:26 +0000
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2NSBTYWx0ZWRfXwGZ8nOLkuUCy
 kvL6ysEG1DAIWUw3GTgejYiZthaRDFBJU0JFNPcHYOzjBcall9nbKQOGCRxbBEdTjU+RGCNjrjD
 MnvDgPIzQHxCz8+MWyijWo/tB5EA6dIX0lnfHVZ+XuWIQ+LWNWTYOQkZExVD0yN/9vUqudOm3Ti
 8NvuNyb/c6puRoPPHnHfVxJeSSUVTb098c1bkmOuclkl0fgX8BCSyfM75UHdhFIyJBQKFioCp+6
 vWg5QI8BOBHMctPahifTrUuCBBEej9H6R2wisxWhY3pGPShS4QmErmDLBWecUf9tutH+PtMsW/0
 g8yT931eXkbGHFPfAtuqHYc0jt7g3HTMNE3jfDTNspKd8JxnE/x8Pg7sEyoOIU=
X-Proofpoint-ORIG-GUID: mqRZ3_Tod-5n2bDonWrI7cOU1ltwTBD7
X-Authority-Info-Out: v=2.4 cv=ANlVMUku c=1 sm=1 tr=0 ts=6b1d7504
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=FseGFa0Ubrda8wqeEFuV:22 a=LARLWQ_3gZdgqLtsqUzo:22
 a=n9WyvEjyoGh_mO5Rr4sA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2NSBTYWx0ZWRfX5Cg9rpcUkXWV
 7dRLB9PmwBw9FnA1rnbpb8EqlX4DaoRL1FvvJXWxjQSj6IxhuQoNKvYO3f1bidnp/2A6rgljCeg
 tFvXMLmhOCfwIO4bR25YF4V3FWnss/U=
X-Proofpoint-GUID: mqRZ3_Tod-5n2bDonWrI7cOU1ltwTBD7
X-JNJ: AAAAAAABKmokHvjDFEts/dE+QnOFJ0x7lDYoUuLHh6eGwA1PHYpnZaoaODpDrxkyJBVEtZ
 Pco0nbwTqIWLYWo9FoFWmzepGVABTfo/zT5lErXscpNIqjv/ykwixneaMjrFKP+lkegQ0O
 uaHAdsYWkNm3lRkU1Kv+iylPj4rwcp7+921fnbna4kohCbFJvQhI2vENBh8Aion3aFczPL
 qlX/JjSvjUbxvZ5QS/gf4DuyZ09p3PyTa0hUSFA02d/AQNYeh1Ng8DaW9vjuclp1dIUez+
 aqxPzg3qqVcrmy2B3C3J6UPvM6cizeHd2hGrKPFLG4JnDtevFp5uw6UOlkrSZ/X16lMk2V
 dkfHH2k9+AZbCdpV8L1Xsjfq1xu40DFf4SVskhLm2I0ln7pMJdW4pMf9gnzPzkPuR+fj0N
 SBKGgJfoXqWjm6WvT01YdB6OMat/blKci511ehoieM9zQKZiTNu4WiwjVdONa+exeTEcnX
 GEh1hpvRUHbDY07NkmW0AoYVTAe8FOQeWRQ2ozoalKoD7LN/fvacMwzHSlH4djmRT1mmgv
 X/Sh/3SwonxPH4s1EWwEVBhoOPGnH7ri3IVWaHlZLZCI2j3H3Lrias9388WvoiqBmRLWPF
 rI2T5P2Dya1alXdkfrrArvH+ZGnfxzS22VEcpSAgrGe2g8l4V3cJ+Da9sutPXNVzFivFUB
 zaQfIgOa8mAUsdmFoRONIQgCC27me/PLryCHDbdG4ZEooaumlfJigy7Z3spRYn0MEhBRba
 ZUiReWLY9SD5AXnhvcj2VE+igXHDboUcpwijhoz4b1YaSdpZ3Qb0rmYMr6o++dIuh+9/vt
 ceFaws3QE26/vncNqqbrf8/gUT2PNM+rrcb0a93oE17nvvQ5qzo/EsKL1lZILxjC18JWMZ
 +WzPlwQOkoN4qk6AqT6bfWPJTTvTMI2QKQfjf8bCph8RxdR2NqAffMFousT3NlX1orMyoH
 2cvrfsgty7VDDSwBcunq+LSnXHVE8qFs4uBiOm1XTXCWlZsrjUPR2c1yOdByTol9b7hRAK
 AOlUFwvDKKswK52f237Fu94v8Al3Lc5PBxlldbFECt+z6huWSGBRWgFMH/mxx4BwAd/I4V
 /V8RBtMsR9Rev7w/s6FXH26avx0iG5f+7oYpwsXEKFdIoqZJkyvj9rX4JlZjeamkaqt322
 je43vYyAM1GRgloiY3mxKujlSxNdINGHm3qt2KX4AsWUK3T6TvRAO5FKgnbaXUsbp6wkqX
 M7VhHaB+3RhhRqNLFr8anoMKq0Iz36GjK2O/

Hi Adis,

I came across your patch while troubleshooting what appears to be the=20
same WoWLAN issue on my desktop.

My setup:

- Arch Linux, kernel 7.3.8-zen1-1-zen
- Intel AC 3168NGW (8086:24fb)
- Firmware 29.0bd893f3.0 (3168-29.ucode)
- ASRock B550M-ITX/ac, Ryzen 7 5700X3D

Enabling WoWLAN (magic packet) consistently causes the system to hang=20
during suspend, requiring a forced shutdown. With WoWLAN disabled,=20
suspend and resume work fine.

I've tried both deep and s2idle, disabling Wi-Fi power saving, ASPM and=20
D3cold, and changing the iwlmvm power scheme, without success.

I also reproduced the hang with pm_test=3Ddevices and pm_async=3D0. The=20
system gets stuck at:

ieee80211 phy0: PM: calling wiphy_suspend [cfg80211], parent:=20
0000:05:00.0

Magic SysRq shows a blocked cfg80211_wiphy_work task waiting in=20
__mutex_lock.

Does this look like the same deadlock your patch addresses? Is the=20
patch still awaiting review?

I'd be happy to test it on my machine, including remote wake-up with=20
magic packets. Is there a way to apply it to my current Zen kernel=20
without rebuilding the entire kernel?

Thanks for your work!

Best regards,
Jaume

