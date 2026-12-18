Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615476;
	b=nFxo6UUFQsB9NY/tNNxhAh+raYMc30+YFuYwAvluFN6DgybeHbIbCnPv4y/xax6KV6ox
	 J37zLFIKDP7OslSmmymf2NAGdqIHILJPmf0fQYeWu0+d5wqNRQf7tPF0BhfvOXQxYtFZY
	 TOjY3xd5BdR3orVTADLMSDzn22Nwh4+aXuyr4k4klrFLDueq3y25HaUiDivXAFiePMf1L
	 fzte4V8kSdqvhNJcKoFlBJlaGwoghwM+XzHbruBF6x9YkEKfLDOVl6zzTeQOd68mLI8TH
	 QLXOv2gs1ii1tYL0Sj668ryDDpwfz5/Y4e+H9IxjirD1y26MCDyc0XZAhsTfg8UT6Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wxij8UoasxR1pPWG2IQ+aayDBsJ0tjizETEHYYHi6XM=;
	b=qtRRkRjo6vbvN1di8+DGw+1oFD5Sl9ucZyvwdvbn2GNIXgc7wroC0t00AjtffWGcLafF
	 ccoYCtsigw3ar82DuKXcqjWbkq/RZ8XRDwonifnDprTypmKF30K5yr1Ts5AoGA5DUFZu7
	 OVyOHZ71VRmO9YFjsZNWNTzYLWPxHBoIQxYmSN3jW3hIdvTC3QfH+DAcyYfiV5irOnvsx
	 D17hqD4kxRMjJSrf/dUBLnGONP5LAfizE4/hLPHAehQZRpz+5eMfVsaWbCYJFel6Pfb8A
	 WwC3phC194q8tXBa+yDxVFIukeuNvPuxsnu02L1MtAUhCrrpTYvMVwGt+SyLRDQPDIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmJZmUaA;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC914606A32E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 17:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC914606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmJZmUaA
Received: by mail-oo2-f10.google.com with SMTP id 006d021491bc7-6f9b24c99b6so696919eaf.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797615475; x=1798220275; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wxij8UoasxR1pPWG2IQ+aayDBsJ0tjizETEHYYHi6XM=;
        b=QmJZmUaAsZHV+zz/LAx5y/fa4shL0ynNd6J2d/jjQsNM4A7MRh97P+X0kK5QQzcRyU
         3a6a74EKh13iDuuRKkv6jRTZLjie4nzLvLAPw60rUPWEhAzVaNhvRxi6Oiwnig+x0qVX
         blByUknMi85wNXzoBwZXpSruAlFLRKkmbBOoOoYdk57Rxq7g0R3Zfw3vAJxEQ4CiP3zh
         HdKj+sWrHld3RYZ3df6GK5soqCE3dEptbu4wxHUoPt/p5uWhc7ZNBshBz0ncu7WIpy/b
         LVflpnk8xCn5IpmZ/bOS7KgF3N7iGMTs/aeoaccnWatlRzJzhioghFJf8mmXh9gjX6Th
         zd0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615475; x=1798220275;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wxij8UoasxR1pPWG2IQ+aayDBsJ0tjizETEHYYHi6XM=;
        b=vbdZapyWy0sM7kcVt5+rruTXrsEaBf5MoTB2V2qBBnhmNWJqyXz25ABH4QDIpY2No/
         DNMkItKzALyGYARnhQ/eLFm+DSDbUqfK+MporcGkkzFvkGdTebV6OjfqBx/AjuhOKJC5
         Hlq9TX9SdINMR3kta+haetHHUpmwMb3SC5UtjUMTF+U09Ovrnx6h13uhg7nQY0S5E4Z5
         FMBh1VurefVt6QnaLFNz4/lyA5642Blf0V8/f/U7vseABe/KhF1epBnQiFR/q3C4X83w
         93NigdbwBocRzP+q/YMITw8IQNTlXxZ2CPw12rKAoAx+WARK6KdqNO3vLCvZfALM5Kgo
         7tZg==
X-Forwarded-Encrypted: i=1; AL+hErEJxkM6IN2upyQG7C7+2KRl35NoAu0yJd0lZlRRG39LrIesJsbRj7+P9EFBHnm4dYxSWlfeEHc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpJ33WTnukWF7UlKgo4+eottCiQJtw2Xre7yCIgiNrwyQRKJzR
	xqnEBKc36BSHUpvzPx5JYHldaRn4u8HmqjgN94XeKva2mL+kTlp4kRCn
X-Gm-Gg: AZFdTZf2Yt/EBr29kgP+6TjpREiTMbhDqq+Kpxg5+TgwuUL0LWkyoSOvPYh0/6oq43/
	gkK1pBfIqqI5ZO2Zx+iS4/Rpfhyg4/nKs//G/7cmBW7OTnGx7qqTXGoeXfDb1VmDJNnpSLsrOQY
	xwQ7bjj6lk3O0qpVjVmKaoE2PjBivnYdeT9Cfhqr1OBxwy0xoWjh909j9x/ryGhv2KX0iDSRg4W
	LpYUxgwnN2j8dk/33HZBkB7r+AxK1ybyiSNua94tQbsZ5FJrazXOfVF7AhUGfW13PzsMCO5xBIW
	ZhO/D1WNFdC6PUklYrfKx1mEVgQp9Fi7gvaVQH19v9ai9tE46WMKoxaqvIDnx25OpdT1eS1UpEA
	VURgUv46XFRf9uDC2k/QQ8nVbRciFxb87qVkh+BxcbKlR6VbwTJfXL2CEfkk34Fyvl7vFz4ZFNW
	NWODgHK6ww/SsNbBEZPj/P+I/oZ/nkzUJWw+FHEuJS/GkPSp4fJqWTyZhRWMnymZfPRu/f6RRDK
	OvuxqTgzYx0HngKvhFMrZnkSkzUhf95xyTOJ3y7/1lah+wg6fXEWayiicQbLVJP9fvHaklMMkAT
	3cT/2rrEs84K97aI0rJnGjKiEtV+x1QKAFaSyJwisbDcUGsyGd3TTKsFSVpt9dBrx6g=
X-Received: by 2002:a05:6820:150a:b0:700:52ae:7e4a with SMTP id 006d021491bc7-725da69df0amr4084215eaf.71.1797615474709;
        Fri, 18 Dec 2026 09:37:54 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::591a? ([2600:8804:5716:d800::591a])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa147cfdsm11226863eaf.2.2026.12.18.09.37.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:37:54 -0800 (PST)
Message-ID: <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
Date: Fri, 18 Dec 2026 11:37:52 -0600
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
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
To: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Priyank Rathod <rathodpriyank@google.com>,
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Priyank Rathod <rathodpriyank@google.com>, Lukas Wunner
 <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>,
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Krishna and Priyank,

Thank you both for the reviews. Since you're suggesting different 
directions, I'm not sure which one to take. I'd like to hear the 
maintainers' preference before sending a v3.

I tried Krishna's suggestion, and added a DECLARE_PCI_FIXUP_RESUME quirk 
for the AMD Phoenix GPP Bridge [1022:14ed]. It clears PMEs that have the 
port's Requester ID, and waits while PME Pending is set (bounded), and 
leaves any other PME to the PME driver. On my 16APH8 this does fix the 
problem, the dGPU stays in D3cold, including across s2idle. When the 
fixup runs, Root Status already reads 00030009 (the stale PME plus 
another one pending), and it clears both.

Priyank's concerns about the quirk are fair. It would apply to every 
system with that Root Port, and it doesn't synchronize with data->lock. 
The port only uses its own Requester ID for its own PMEs, and it's 
resuming anyway. So on other systems, clearing one costs at most that 
wakeup's accounting. The race would have to have a real PME queued 
behind a stale one at the moment of resume, and that PME would only be 
delayed until the device sends it again.

The alternative is to fix it in the PME driver under data->lock and give 
anything other than the stale PME to the work item, as Priyank 
suggested. That's close to what v1 did, and covering the suspend 
interactions there (a runtime PM reference, flushing on system suspend) 
made it noticeably more complex.

The alternative is to fix it in the PME driver under data->lock

I'd like Bjorn and Rafael's input if possible. Would you prefer the 
quirk or a fix in the PME driver?

On the pme_poll: as Priyank said, it polls the PMCSR of the devices 
below the port, so it wouldn't clear Root Status.

Thanks for the probe() note Priyank, I'll fix it if the fix ends up in 
the PME driver.

Best Regards,
Ryan Brue
