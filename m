Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798335297;
	b=QTNSO0kp6ZRjaSIxih0ayW7TCSeg8xeDaGcccCblkjaGu/+PV8cLNotS2xgzvYCOru3P
	 8QoromioKpJkQeYSSPnsvMoF2wXWxVAVDEJE0WayODDPBKT7/HeS3hiuEmzX2KrlObm/v
	 z9K+zWJEsPjS3bgBzfBZgBqPUK6QmA3YwUv45TeJ0Yp4+9TmYORh/JnkUgzeQNWqfPKMm
	 vM58m9Wxkod32ut8xpC/UA9yXynsYj1sFgWpOUfiWe2mvjWN2bBZlM8L391bdM+r/1MDh
	 gT+valVxPdzKx4WLwZjxcOeSUy8cLM8+Mk/p2B5eaIYnhMubkAlPVQNATeqaoLKm6qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798335297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sAIcCsS1R39JYIkrkgAtJWwPxgYHESo+oOYYzTDjRTE=;
	b=Xm4q+t4gE4baGt8ou/Vz13lmRzaghp+FxL5YZz4d1K0DfH3a5jgn/NYOmaMt3+hK1UNI
	 r/tHva5yp4bSobUtNEqp8nsaHGVxY+K/ku7q5qZQMvcP3k6LgRakZlhAmODcI4NnGt5HP
	 rCdv/gNzddZDTvvPii3zs3oxzfKqP3GvaZJLEZQPiepYtiQjZEN7S94QUcdwAC9GGb2L+
	 Nw+Ls/05AI8iwDlpyxRQFDwRhEZZF3da7Py5lkteW/do9W0Jfmvy/Y+7mqpNBqxDhUUw7
	 80COT5GeGmX0i9+VA7GzNa0V/7bTWt15OoUxpgU/y9WyMbgnPxUqzvCU9w2N2l5cIZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="yflpQj/V";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78053606A31A
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 01:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78053606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yflpQj/V
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38abd922fc3so6607573eec.0
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 17:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798335296; x=1798940096; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sAIcCsS1R39JYIkrkgAtJWwPxgYHESo+oOYYzTDjRTE=;
        b=yflpQj/V7+YA/dzsP7bQ26U+MpUmwU2LachArmvyCfHhJtNUApIzq3WCsdkp0KejVh
         OHJ3SNH/s4opW4EWL4zG5QJhef6IDAeceb6mgmMTuJKVs/9uqXIHK+C2vtdeeJoPafeV
         GmsnwfI+IWnwFxajGPe12sFONmVxvsGgiQc5/BBEAJ8NyTpjrKLCJHhTkQ07LoqEx86C
         oj1LLdHmF08Afu65h4pzrlNZs2inDKzCpwOKtS3KqIyt2ovcbHi22oI4VO48x4JwEwKA
         c5NtxLr9FJmGP9TW2sp2h2ABCPPyzElyfSu7DV2oE3egZYdc67f03ewNJBZXntNy61eo
         dbyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335296; x=1798940096;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sAIcCsS1R39JYIkrkgAtJWwPxgYHESo+oOYYzTDjRTE=;
        b=jd2Fz/UtGF1smGDM9Zd/ejV/8FlH4ibf4dIv5DDYdJLtn36/wlq3k1KW6FIUjjE38A
         02iDYZcZMgp808WVPmnnt8BXaS7OXirHQaJykm55dfVLmf4c808h56GHuM4j0DVeNkNC
         cgxlIAy/LOcxhGNcwyDPmBkh589zrYLAZZcy2UMFnJ5gbWDhLDLnjCtoQJSnzfK+H/AQ
         9X8wXbN2ggjK8kmyFpmi8l/S7tMvV53G0a4MU5PNFSUrfbTpvnL/rPu1G8VpAGJ1bT6R
         gKKxyLc3Veh3esDZiL0pTTnVlzgwDYRW67nWT+P0bI8PqpwV9YtIOvThwev+okwi3btX
         PBfw==
X-Gm-Message-State: AB4q+uG3LKuFNapS+ZeHA8ih+xEA9q7ew4+dzW5yhs1SAJwA4/Y98HOd
	2MX7pbaT65lSuWG/xbOwpnVZGEGAXYZydvy1BiYAexx5MAbPR+20mxNl6KFDDJKNFOw=
X-Gm-Gg: AZFdTZf3xgqc68M19i0Bb0COnlX1DHy2N2n05IyXMj5xp8D35i4//sdV2K7x30ChgBb
	TpAU8MAuILbad6d1QQMNsz++nYmF5WlvuZ1NiTmMDFgRNGCTZe4ycoAd14pLHKfiGVrLWg4tEit
	12TIHQaHQiG4fhNVPlI0wm1aHMpPZmMyjl5IPAhuEFzNtY7+OD9YxUOxoMgoB/dmxM99rUqtW2F
	Z5/iuyooimhonS50oN5nKj3GsXGtmYjH53bGPoEEXdB8R2POqc+iyW1lDpVHFUFnK76JAogzHbi
	JfBV/pqsuPdXuubUwbNWKRz9JwOqntUS0u3L6VLQfGna1q3qrVqzhz/wUcTAYQRdul/Nh4TU7Aq
	tayuHmub/mTUS4azT8MZAbhte1WI49Tk/WlTlPFFtWUFBwz6xYYxLFAb1bEPFE4W8nWQFElb+BV
	a3PfE8gAOPZP5EE4ftPVpHaJkSwy1R+I6E5Q8VE/JRt5f4iHZG46wwzazRzdZx8lgawtGFEimyV
	6Wls/kKgxqytXq/6dkHGQ3ky9qp5alMhscJZH2ChhkP2Qs+evV1emVPlpIuNzuGBQa0Yb1a0pOE
	2NlwzGWaChhZ8fMmE3Wm5Yy2uZrbZifFK9NwXaguxPzyjd0Vomdey0XM2i/NDShAgzM/3b029dH
	tLs55bX6rlQ5TRWij7051R7sM+Rdfw/o8uct/3kC/6cVnraElbjhqK5XP8QUeGaSHT3PRNytbEg
	==
X-Received: by 2002:a05:7300:8c2c:b0:383:f646:9feb with SMTP id 5a478bee46e88-38b181e6c60mr21504956eec.2.1798335296358;
        Sat, 26 Dec 2026 17:34:56 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm72897211eec.4.2026.12.26.17.34.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 17:34:55 -0800 (PST)
Message-ID: <7ef41f10-2720-4b6a-96f7-584f6a566928@kernel.dk>
Date: Sat, 26 Dec 2026 18:34:55 -0700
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
From: Jens Axboe <axboe@kernel.dk>
Subject: Re: [PATCH 6.1.y 0/3] io_uring fixes for 6.1-stable
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>,
 io-uring@vger.kernel.org, gregkh@linuxfoundation.org
References: <20261226031650.3147419-1-axboe@kernel.dk>
 <2026-12-26-1-daily-reply-0010@kernel.org>
Content-Language: en-US
In-Reply-To: <2026-12-26-1-daily-reply-0010@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Sat, Dec 26, 2026 at 5:48?PM Sasha Levin <sashal@kernel.org> wrote:
>
> On Sat, Dec 26, 2026 at 03:16:47AM +0000, Jens Axboe wrote:
> > Here are 3 io_uring patches for 6.1-stable.
>
> Queued the series for 6.1, thanks.

Thanks Sasha (for this one and the other 5 series)!

-- 
Jens Axboe

