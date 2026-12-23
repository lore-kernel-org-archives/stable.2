Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021842;
	b=5A4SOE0Xdi/wh3X6lzs1Fa7aI71LFbv+y6bwctu3I2MbePbGGFNbqjA5ptWFtyqJTVYq
	 XrY6FXLAkxkumCzrNqLOWgJEag+dMTJdBHQfQ6SMewEXtSAPH7+Ycftx6YCwPb5Q1Zdv6
	 pHiJRHChFTd8Ocvw8A8eZJppaYZsg9UFLQPLrNlZUhTHRnRd5j+7YELRgWb3f9zp3QByJ
	 vmuuJjkV3IaSD+aOvxkzNwpHz5a/wzIH+ef3JqhElGZY5E8nVCj34NTQnhqaxvlVOhuSk
	 590hlK31RfkTTkEc1WmDcEQVlH8uzTJXqGTbD4pEKjEzJGk0tL1rddWihOQ3/wFSCzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=HBgf+e3jsjcGcYDOAAWfw9kYNZosopc2ClVMbGNxe2Y=;
	b=fMXfH9gv4XF7KXfWDcHJtXqI6lF3A/28cRdK5gWBS0K6ioJVnXbfC786ESXnE9as51NE
	 WIAd3fvE7VaiNPf6sV9pQiCqMzopH3vcGlcZ9rpbYJrE2HAMEaOPM2yH2BAS0vlvv/096
	 HTLA+W/OtZemy7UmR250rNPYeKCghcDRf050z756wsHDjLXzCiKbs5Oi2pdjfz1IQ7o7k
	 5shFEOGBovfh87ILSLF7fAZnkr7hVqRImQ51eMj2w5UxmSG74tLNih8GQQCbqBNZK0FKn
	 KmrBP84iuSCAlmnSqg6+VZQ9QUj1NG9aGVPPrskaqSRLoI2sUsl2WNdHFO3HSFaV9/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0IYmt5t;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A4D606A686
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 10:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30A4D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0IYmt5t
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-98fea7e52b7so751481241.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:30:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021841; x=1798626641; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HBgf+e3jsjcGcYDOAAWfw9kYNZosopc2ClVMbGNxe2Y=;
        b=O0IYmt5tE4W/A5QcGFxg1iiu5KeDHsWEdlOjJFhJCPWwT4iQjsxEp5U77n+U/ASS0p
         AdFx4rxAmIgXG3sp2Ag3Smj4YPDisA/GSPeisP6RWtQmpJ4iy8BMtsuigLLw9/eyf6QM
         lW2ymI9v8uxBzZXdV5G7VN9ZmjBW1wznBncf8L42TcOF83wEGIQ0VMReYjLTj/pVCzbE
         xOexU4twDah+rQvG2DtmMst5enYMPNYCLQ+5eKGmgkNRmgemXiL8wCti48NrFLC+PjHo
         fNHV9Lh1V2R/zvL4x4Rdb7l4B0TfzF/RdRztHv1WkxDrdDE+DOxNH8Dqeb2r/TuaJBfs
         sQ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021841; x=1798626641;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HBgf+e3jsjcGcYDOAAWfw9kYNZosopc2ClVMbGNxe2Y=;
        b=rYbyIjWEX3XlqIYnYwJkWlvB6UU0dj700iMtS1Kgmpfkkn61vzV2j+dqMZCmZbpUjX
         Nl26ks6JV/YxszjgWcm1CRlUovjc6dDiQFhCCGxF8Kn0mij9ApYJGC4/cq2OSP/zBif0
         N0GhvsjuneHJG8nRlRKot8MkMnt3e+MIxX5wq+3K+0Zwp2SyHGRq6BNGv6qedIfzEtyh
         INSH58IxMPPE3xBdeaBv8XAffq/y4WDcvrVkoDi/aVMbzNxASMm8gIeuONvNCIvCzAw7
         uHjGPi1e9Z+HjWGAfp0JnGm+9kLyUhbQuc1CskDryLzhEb6Bo8IsZxTCeAEqJD/eWmut
         CDlw==
X-Forwarded-Encrypted: i=1; AL+hErGb5OzzLtcSxGIKyB5nnowmHgagvj0JWWvGi61oX0jhDU38hzYK0KoxenQQRVRHc+NJ7j21wBM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGy5tfopwfV1S9GzufzuUtNiQ7m28WagPtgotXw98Akw7YIovoD
	K5VeE9Gq1vEKe2xTTJt2doFNxxik9h5Ya1OaApW8W7VHYUu9dRL5TH35
X-Gm-Gg: AZFdTZfcksYuYtmN8ZTgwKpcmk2jL3nK+pT0Qmu9b7v2jRxYjZDoRzyUysFrUCwr2q7
	zSC6L8RrAdD5fADzt8SaEOdJ4aR1a8N5waD9fEiYaWmhSt6nXnQjMk/El6tDkdTiBEQwNRs8zPI
	ZM9BtKgacC4T4jFx15ITOkpni8TQ5IxEpHo4uinVY7IK+6LoFhydSloT96A22ZbY/vlDtHXv6kp
	TOHXaOAM5eBnMziMa0L1Lnl88B79t/+kBpRpPj0WTxkocU8aG5RuVGgbbmu5veEwBAnhvuJuffz
	srL54oUh2uIMQHkw28FC40e1VkFUWEw7gUqigMWUBa4J1uOiIqYInV4EKhcJP7dLbL9d8CkGOi6
	g+cLL1Vg29OsVTxBfyFdR0MzMSbnLe3Akzo+zvu8xdJxeGt3ILWbLOZz3P66FUtt1BwfuQ+UvgV
	jEiNLcL9a+q4VO7N4YS+jPoUGFIK7Z+NToI9Qmf4E8oR3bdBzC774C7fRpbF+gqy0b4qShLH9N+
	qZLn5TkBdrw5noL/Z0UGrdj2LcIJmxmVJGCQ9eNuedNNnQKWTk/yxMr2LZKa38Vooikw1fWoqtU
	vHhuXTE99kIiTXYDnPuPfsXZ0ZsVjX5orBSWcT+1AW+ZvHQnKM5/UiqyKUU4sPnMxw/gFEmjrit
	2s1+KT0joHSE+2Gpt8kAlDV3dCLFzF0Dyi9sM0jsZCuG6xnjqEdfopAGzw5FfetL8214MfyZAxL
	jPppW5Ajzr0F5zo9x3FERu
X-Received: by 2002:a05:6102:1614:b0:7db:341e:8da0 with SMTP id ada2fe7eead31-7ddc0039ee5mr1944866137.22.1798021840152;
        Wed, 23 Dec 2026 02:30:40 -0800 (PST)
Received: from localhost (2a01cb20411d710084ab391666d2f693.ipv6.abo.wanadoo.fr. [2a01:cb20:411d:7100:84ab:3916:66d2:f693])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908c9b56sm4089143137.8.2026.12.23.02.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:30:39 -0800 (PST)
From: Jerome Tollet <jerome.tollet@gmail.com>
To: Vegard Hagen <veghag@gmail.com>
Cc: linux@roeck-us.net, jdelvare@suse.com, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org, yahoo@perenite.com, Brian Mak <brian@bmak.me>,
 vegard@stonegarden.dev, stable@vger.kernel.org
Subject: Re: [PATCH] hwmon: (it87) Select register bank 0 on IT8613E
Date: Wed, 23 Dec 2026 06:30:18 -0400
Message-ID: <179802181896.70096.2257902671314865134.it87@gmail.com>
In-Reply-To: <20261222190603.2223-1-veghag@gmail.com>
References: <20261222190603.2223-1-veghag@gmail.com>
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

On Tue, Dec 22, 2026, Vegard Hagen wrote:
> The driver only uses registers in bank 0, but never selects it.

For comparison, I checked an IT8613E on an Intel N100 system running
Linux 7.4 with the in-tree `it87` driver. The chip probes successfully.
Repeated concurrent reads of `fan2_input` and all three `temp*_type`
attributes succeeded, and the reported sensor types stayed consistent.
I can repeat the same check with v2 once it's posted.

Thanks,
Jerome
