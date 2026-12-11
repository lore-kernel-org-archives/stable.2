Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986395;
	b=oDx3rKWhF2Mb8TDWTYC/KG8O7jV457e9ZfvyE3GBMNZ84HjrtGPl0Lp7HHkh08kSUsYC
	 ysTYG7C0+v1d3CfsZa+srSmGUN1NHAtdsgZxxqVMeeESrpmZ72NP06BCQh4sajVzJrWYN
	 DOJTrPSJS2Lkn6ojxj1TzneQ15Vxong+JbBiaPTl2vm/NF1rRLMo0tMa6QgkpbeQEc4zp
	 dXLXAn3LT6e63iDEXa1dS67MYmyGU8tiaLwiR0Yf7Hwg8nyy6nj1sZ2xVoUkTLGE/J+4T
	 rAgLqM7RjNK1x6FzDMJAX1xLg5w6i7+FjKT3OFdcysTYP5ZiULc6ez/1LkqCSDkc4Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986395;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=40t/ZzQ2CjXcYGKObT9HCo3qvVb+W+yu6t5rXPHcHRk=;
	b=FZX7GusDM0E7Y+5O4bDD8lnAxjNq+66Q5X6KYnEesJCT45an0q1lXSIKiULld32rAy94
	 /d/moLfsL8XdDP50D6ry17gcT7PVsbf8HY08xXfzlesJ4sgAbwNqjdOAPp9l/OfKZqxgs
	 VWqp4cayn3SrU3FMBx0/CiOfSI8yx4fxSxyevs//aeiflwQPyILx5JzL05WG/oJiXLRb5
	 7eNwFtZW5e9KKEOTvhJaYGgrSC7wKqyZDHexUQZSiMDrE9ltEk+QEU236Nox7xsW8YtFq
	 S16AEGBAwfMI013yvAOvMFDO2legPag81qfP8R4t51TSFXro5pS8UJQ5AMUVlm6mxzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eMCUSxsx;
	arc=none smtp.remote-ip=95.215.58.163
Received: from mta1.migadu.com (out-163.mta1.migadu.com [95.215.58.163])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C28606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0C28606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eMCUSxsx
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=40t/ZzQ2CjXcYGKObT9HCo3qvVb+W+yu6t5rXPHcHRk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796986392; v=1; x=1797591192;
 b=eMCUSxsx4gKx3WzFbH8EQENi76oWUb/8jZpp4V5i+CKQm6SLRyHKbBHKFXKLfuiHn95VGYDt
 d2FujpujK7f/5Rr3CYvahrfNb6mg/agnzJraqgIeBzh5UYcTEZIp+j3osVVtUnAGx9Ir8Hl+Rll
 zi8eOWmyUa730HTuRA5lhxAc=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a289fa0320f1e094;
	Fri, 11 Dec 2026 10:53:12 +0000
X-Mizu-Trace-ID: a289fa0320f1e094
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 10:53:10 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Luka Gejak" <luka.gejak@linux.dev>
Message-ID: <276310066216b4db13d4872d3d26b198e3ef2993@linux.dev>
TLS-Required: No
Subject: Re: [PATCH rtw-next v2] wifi: rtw88: fix coexistence setup for 5 GHz
 authentication
To: "=?utf-8?B?UGFibG8gTWFydMOtbmV6IFLDrW9z?=" <pabloriosmartinez@gmail.com>,
 "Ping-Ke Shih" <pkshih@realtek.com>
Cc: "Kalle Valo" <kvalo@kernel.org>, "Yan-Hsuan Chuang"
 <yhchuang@realtek.com>, linux-wireless@vger.kernel.org,
 stable@vger.kernel.org
In-Reply-To: <CALTviDkHCR6ZP9XfD2prjMPo5uZ1=BRPXY3he83fcVVj5OnDaw@mail.gmail.com>
References: <20261207073351.774514-1-luka.gejak@linux.dev>
 <867332f3-5605-41d0-b9b7-fd2da00357f5@RTKEXHMBS06.realtek.com.tw>
 <CALTviDkHCR6ZP9XfD2prjMPo5uZ1=BRPXY3he83fcVVj5OnDaw@mail.gmail.com>

Hi Pablo,

Thanks for running those tests. The rate does come up beside the router.

On December 9, 2026 7:00:39 PM GMT+01:00, Pablo Mart=C3=ADnez R=C3=ADos
<pabloriosmartinez@gmail.com> wrote:

> I do not know if the TDMA slots upstairs are a cause or just a reaction
> to the low RSSI. If you think it is useful, I can repeat the upstairs
> upload with coex_enable=3D0 (Secure Boot off) on this kernel; just tell
> me. The full log is available if you want it.

With Bluetooth disconnected, the driver turns TDMA off when the signal
is strong and WiFi is busy. That fits what you saw beside the router.
Upstairs, it picked case 7 while busy and case 3 when WiFi looked idle.
Those settings could still affect airtime. Writing 0 to coex_enable
pauses policy updates and can leave the current TDMA case in place.

Would you mind repeating the upstairs upload with Bluetooth as it was,
then blocked with rfkill, then restored? Please leave coexistence enabled
and use the same receiver and upload in all three runs. Could you check
whether coex_info shows "(BT disabled)" and TDMA case 0 during the blocke=
d
run, and send the full log you mentioned?

Best regards,
Luka Gejak
