Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709844;
	b=emVBcMDK+a1ie7mPZPaYOHiXEdC6JZ22cqHFCxzLWieaRjFgBEtr/psVhBcWJ6nCf9/f
	 BK7nvrL57ivJV3vtHwQCb1h2AU3MgjUuzMT5ijpRCyC7br/XCVw3VvGiBlwQBBMVhxdUG
	 k4+FgPl6BHWgDJiMf79b+lh01wDsQ+uy8o5eVSkcaybeRI3X+CsRw0zphu1S4VYxXic1X
	 oGwHL3mJ27T5R1mcJEhyODF/RqPl/lPmjT1pcvW5l+O4SqnVtlo8wRUFqHjcZ13aYpy+3
	 jWIr7PqaIn4zgkNbe2k4Rq/2WmDsmM80mp3m4Qj1bqVd7QTx41JvxeaQUToSyji6l/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SJFX+E2byzlbj1/GSB5N6ZGDSV/dz2aDlXtLrZSy4mM=;
	b=CIUlYAxoqlavkaS6Ec7/N2hjiftE/GzsiSoYTB/IF+xPoEEqldjm84c8Tv0jj7x6rtB6
	 aBWLceOuNq8Qwbr3cdQzW+QzvthLjn5H2FSiC71wNpc5D2TWytEtE8DCKP01gz2g1U6N5
	 wEHoNDoPa1Ro2EwCvvqE0lyGrxYAamFHhnlJ4GbRBIzcQuPtDSBgckHXG+UCyPNvsb5RK
	 UAzjHbugyTceBktH3Y4oKyV3aNqcahi327i0lGV4s+FmNBnzZqyKIhIpRDXrgm33ubBcc
	 b8Sb+IES+mOrqtKoPIMnzFfosPqDW/zr1ap49ZG8SCKjuhnTlK3VbI7Fh3zn+VVyvAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPlR4ZX7;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C8C606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 09:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C8C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPlR4ZX7
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso4359383f8f.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 01:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709842; x=1799314642; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SJFX+E2byzlbj1/GSB5N6ZGDSV/dz2aDlXtLrZSy4mM=;
        b=wPlR4ZX7Lu414d8i1bKnfJvx0fF5ErDYedio0RjhY43jHe3i1OuClSzA/+igSe1KDT
         OARaD+Bn/c8KEH6HCtoAPUQfVM0pLWPDycr2pM+6j1F8I6TzOd0cx3z5blq1gLrfYMxX
         Jt7Lw00Ml6BaX0rV2zg9dBI20NYLKbl/AOqhK/gcwpQ3KP0qCouVd90KTLrtMWmQ/ZTW
         x1qC9DERVQrhLdK83dOS5at+0rIiUbhAF0faRLXLBuBKyiT0bQvd0iW4FWZ1WRUYWs2d
         1GXWigx8vzIkga0/EoUUb48ZXrS6f5qee7OnvsPzO8Ix7tFpWQbvlFMyJLWWNii+CmLn
         J1YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709842; x=1799314642;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SJFX+E2byzlbj1/GSB5N6ZGDSV/dz2aDlXtLrZSy4mM=;
        b=EOcWJ/7Z4YLB7SFq21rH38ri+7+wVMML86Y1J5mjdWWGH/HpXCp8vZLcG1KIYWdeMJ
         x3IhQTsvcWZzM1UpEVIp7KXwHs9p8wuzvC/klyzLUNS9Hy2CsSKS1zFsAIcUJ2Gl0Jd0
         iEafQxizfzQ4PVbX970x9sJdqIzEIKWrFYKbk4X4jGgjCGDSDYWDVlkIl3kQEG3HmOOz
         vcruyfUDtFQNHKe1tAmr2tdmOdJZAo3Xp7SJWGhF394spA/nMpJTHjsTd9oN5e0qXxVl
         Rf8n+4ynja6oRMsmzVXugr3e0o3Y8UmE2Xu8U7kNPBhqwNS0KvzQBQqBjYRZ1IitucOJ
         K4BA==
X-Forwarded-Encrypted: i=1; AL+hErFftgAJGTqOll9vmgXCI63v2545ovMTctuFI61PlN41R3/SrMF7KONmXz9xw4X/5I3t7/U44+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHz6lrTFeyAJeugMzPTUueD2sP/2wtKqdkrKLfwQJkAmootPjAB
	qj1OjMywIdB1cKQezWO9rhLrOuIkMFLn0Mo0Pf5p6NijGYpcI/pb9Pb+
X-Gm-Gg: AZFdTZdHa5g3iGozDlw+d41l8G2lA92Q84gqFXLeLr0T62LXzg0EhdPti1UMm1XcJsy
	OMUrCCs0ijC4zeszlf8BwQsUq4CCSeEhe2psOf5lghrojniImUEJ/PfTIkFoptOOHMMypvW4xvx
	5V4UdjI5sB5ZikQZSNh9rouwcRXYdYUW/v8iSK5J/CgMB75LAJ2OaMnCDZWV2IF75xKFC2Ti6i2
	DsoLUQZ8/A87AyBEL2+IJwVQe5VXVHZKmVTpL4fgz1LsNktJP2yO4cR9c2Fg2hyTyxROLWcvHJM
	xpYSP9VKl1GKftkRxLPCANoHiKHKAhUb8InQdlo/Vb1ijhGZBt2GfPlf8oYLvj2CaTbU/VSpyzT
	cSor/ofRtBUpJsYFJ+7xLzLnrTL4eCldCpcHrsRfMmuDMVP46oyDzYuamHELvmaALX/obHD4HNC
	hjdB3yzwLnihF+J3EhcFIOS3lheQ6Ql3jaxQ+m1RKtSnAOIiob9iVVkhxt3tN6gykfXabm8Wy3H
	hwFbj9B0o9e9B6bcTpGgbbXusDKiMIzqAyWR6piPQQ1T/IuVsl0+tjdmHpAboWsdratnOe/MAqd
	CpnNAfr+X1iejnaOLPtEXT3RVIGHtjpE5ZbSvTKWiYWRUzlbZC8nqiBCN/G/Vzmmhq4DoKboA0H
	tJyGiZte3fzm0aFslKi9+tA==
X-Received: by 2002:a05:600c:3501:b0:4bc:1cc8:9500 with SMTP id 5b1f17b1804b1-4bdccf635a4mr535651885e9.15.1798709842352;
        Thu, 31 Dec 2026 01:37:22 -0800 (PST)
Received: from ?IPV6:2a00:6020:4693:df00:49f3:259:c12c:30f0? ([2a00:6020:4693:df00:49f3:259:c12c:30f0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1718a4862sm14991047f8f.46.2026.12.31.01.37.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 01:37:21 -0800 (PST)
Message-ID: <b39f9085-2b25-4d8d-91f4-c28288de6800@gmail.com>
Date: Thu, 31 Dec 2026 10:37:20 +0100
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
Subject: Re: [PATCH rtw-next] wifi: rtlwifi: usb: keep register buffers in
 separate cache lines
To: Ping-Ke Shih <pkshih@realtek.com>, Alexander Mergel <alexion4@gmail.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
References: <20261231084216.26653-1-alexion4@gmail.com>
 <9a3a1ddbc03a4045bf5b00c8be6796cd@realtek.com>
Content-Language: en-US
From: Alexander Mergel <alexion4@gmail.com>
In-Reply-To: <9a3a1ddbc03a4045bf5b00c8be6796cd@realtek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


 > I have discussion [1] using __aligned(ARCH_DMA_MINALIGN). I'm still
 > consider which one is better or sensible. Any input from your 
perspective?

Thanks for the pointer, I had not seen that thread.

Handling it at compile time sounds sensible to me and you are the expert 
here.

If you agree, I will test that variant on my Raspberry Pi and send a v2,
with credit to Benhua for the report and the experimental diff.

Alexander
