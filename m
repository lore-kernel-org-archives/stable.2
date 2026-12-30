Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798599787;
	b=AhBcByDHkFwON8D0gqcfQmib5H19yd9bw8kLIfT8tqhM0CPfb8hB1EfAtFFklZGtjwt0
	 GBQJFaX9tovHy9BaRcwHp3ae5h6HdEOWgyyt4/OHnVkT5ypawgnoAlbX6n4Se9WQ2I+yH
	 P2FFnjXG3gevRxkthXIpwCFW2MVzfzlEjYUHGpTmOrsO4KwOXbfyOz9G/KDmFlRTe0Ba3
	 AsaL+EvplMn4BU1fefy5WZUEF7ihWQbqFLOTyIHyPQoBRQuBrD3PexT+9bAgneumleMIY
	 MKjxDssgOJ5XbeOvC+7OmNd0zIEKTV6Lr97Wm4SnBDnGZLpgH+euPvmykJZeTXH1low==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Zhezawv8KCdahPD3niqqYfgrpK0p6m/RpUeBPjmoUKI=;
	b=1ASDu7KO7s9UXKMu8gz7OUiew4f8JLdV0pPGPuU2rPHS49kBES+WoV6vhJTWn1YrNQ2c
	 RTMlHA+PuGLGiR46S9SR0lEOAGKLFuiW1Dmj7nvTNy7V6yUj7lY7hk/nik9FSpsSliQyv
	 aOyZLKu/olWIKrZaxvGszIEIgTN03Ai/DXXlEF5O2/j+86aPFeHr8jWdBvgl43I/w4h84
	 eqQFna8V4suCTQPRF/ei+0R/v/7V005EGyv+yRHaxElULeqfJ4LId8XCtOlxxSL6ZYmsW
	 0Ydu9wpCtVm8ywu/ADV43BEXC5XTz1FAeHbby5GW2HHiRKHyRJO0qx+eI/O+8PQXMkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZ7YstJW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B71A606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 03:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B71A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZ7YstJW
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c56ac34384bso964242166b.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 19:03:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798599785; cv=none;
        d=google.com; s=arc-20260327;
        b=E1q+xZQyRUxVUc9trbodC/bBdiyYCuSQ54E/PMolpXmRcpJxJ9GgKVM0JqqpxkrvkS
         aP+hT8Yk5kgZpaP2w2i7J1iDR8wohKnjZ/bSisN6j2jOhvY/Yv28W17Y2l6gRfHowCbO
         URQqN4SS0i+UuLlUX2iIRFXyyC5qI0fFgoynW2FGcSV/Md02vSxBTjBvPStKAgmnHV4s
         fwmBSUfWMXhNt6ry8aVstvSvGyneo3Z6vUVeaapF0AE4aW+Sif5lvcPAC9kQsUwJdS00
         hGEhb/2vxhHkw3nfJFhSOt2G/JJwyUXrhRHn+R9jn0Njr6D8xjEG2RCWbovVu97bnsCF
         0F7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Zhezawv8KCdahPD3niqqYfgrpK0p6m/RpUeBPjmoUKI=;
        fh=astDt/QA5r+R15QJxhOr6h6rUeo29zvXrQd9lOmTVcU=;
        b=GiFNN51zGbRDKH1WySd0/SuBh9G4aPzZjefMyvmc7sYgNESgH9hTw5/s7gf5KY/6dE
         oghzNL9JQ11l3xh5/flfk24KkGESig7nc0Um/YUouwszGfTxZ37znRDWDglgvsXxE1ZE
         bpLhkTb8fOz7dyGjszGFyoFJlG/qyZP4TvVZHFTVJww3kbawrlih8FDlJQ++GjpJ7Fik
         BnnrpGbVHAJNUdAPPyFN7SHAHrQTmzD0FW1KG90yeN3doc0eu9y4QZjpw53C4lcdqbng
         51/UZmZofhCyR7F3bNZg9V1o1JcgZTbEHF31/dy42hCTdWDU/u4auO1BesffTm0AGkOr
         pYMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599785; x=1799204585; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zhezawv8KCdahPD3niqqYfgrpK0p6m/RpUeBPjmoUKI=;
        b=cZ7YstJWA8WNdB5rFe2SWjpspzHfcNvQPIR1Mm+bRcuSjPXtEcZSaYWg36VW6XUAvK
         HkUyyflH5T5gVG0X4K7niL5vGbDGUTEzyKUCt3YHpt3bYhb2Lgj15kexrF1n1L7Y/Y7m
         nJfVvuJSvvk1WivsLE/W2tccoqNTUqmOEvidITiac/nuiQTCV6v7EDSv5dHmHgo/XDm6
         O/hO/eBLzoHzBrOr/5GaH1DQ/XoW/TQzw8ium0H8JtA0mm+aIVQEzSY/3rUeZaJPRiC1
         NV0fovdGFaT8sQ8ilg4XhrQKSHPoc24fLbosGcfHKZpJY6hCp9rM3aiuOuB2rwmACrEs
         Veew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599785; x=1799204585;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Zhezawv8KCdahPD3niqqYfgrpK0p6m/RpUeBPjmoUKI=;
        b=uuVhpvGT8FhbxXxPRSNmiLSiqufL64tfjbQB7uMANnXiT343ayNpesXarkEi++KZMa
         iIGbsRfJBrUWEW31o2Nw6qIo2paLI1/V3eMqXGRHHQ9X6Vm1IcXoX2uWvrsf4bd6nlGd
         l8MhsU6Fz/JzTFGomYa31afVhlk8twczFd+byttnOH9T+UAFQC54IuGuKcKhoFcndH5m
         Y4tPx5Gb/pw9TRZ8S9UJ8ets2xpkkF4AscD0/jlK98IMO7UbT6Cmri6gSPGJykjgd3+f
         wm1QW8UfUnLjpFVuFcViCb7ws6a8OPwPtur5t7yBTm/sU3VXuYbaBcbPGnjjPQdEyyXh
         TqUw==
X-Forwarded-Encrypted: i=1; AL+hErG4bK1PLciD2xqyjYs8wzGOJPKdFYx6cMChEm99vV8KgnT17dlMvwkUTgXiKn/TD6bqKieGFfI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyYNDF1j5L0g1yM7verIZ5HqPZt2N9zNjh1g02e9gWuNR8zmOr
	8l5jBQGwmuVV+pQS3H5o0tQf7V67Y5sRdxrzn6cYo91p5SRGgW+oMOUH6r93QkNRkILKcFzjayO
	PWgxCrGyLwaNMZX+fo529UGJfIMqqjS4=
X-Gm-Gg: AZFdTZe3gbWmf3RcnPA018jp9wZdJ/zYnwMBXv4rS2Ro8csrokWyTaYLgdTnjftGqBQ
	wTxUFIbDeWprCLJ1ogTksac3MrxyeXK3PpvPdn80nXg0UFGhcKjxccLRmgViYLLFsp7drQ2NiUB
	fa8Top3l5svoH0IcEo2VV5HUhV191dfcT1EdvVVG+eEByHYS5nnZov9Pz9fGFGgfAYpZJoA8fwX
	ms/E1miVR67e9dJLKvFYp/G/rDFhMd8lq0KhqmfHrzZKSl1b9FNx7IaAfC7BEcLDypwZLNtI1ar
	ow0lDM3KmUuF6HjvrV76IHVyfgBfuugdVMIRUM0kgwHyZ9zb/fr5eiTVmDByZN6H39HMDolQbG9
	VgVJulZAvFHN5EDlTdB26OnslmkntZiWgdww1HkrLFnhdMHqQcwKH9IenCXEtqPlg/oWcUCjJCQ
	19d7Q=
X-Received: by 2002:a05:6402:1e8f:b0:6d6:a9fb:d5d5 with SMTP id
 4fb4d7f45d1cf-6d6a9fbdb07mr8307827a12.45.1798599784780; Tue, 29 Dec 2026
 19:03:04 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179789462207.15228.13611865095687990943@gmail.com> <179856790261.2757898.15253633021806116856@geekplace.eu>
In-Reply-To: <179856790261.2757898.15253633021806116856@geekplace.eu>
From: =?UTF-8?B?0JDQu9C10LrRgdC10Lkg0JLQvtGA0L7QvdC+0LI=?= <alex0plays007@gmail.com>
Date: Wed, 30 Dec 2026 05:02:52 +0200
X-Gm-Features: Aa3M54pX6zYgcfDX3oaiV-rXdureYSJyMcsNJuqXSS4Lkt2K7yIwvyf4t-Wxwn4
Message-ID: <CADv=UDeLo3aiBtDhKi14evQ_BEcAVLbqxKH9Kgt3deKr2yUoJA@mail.gmail.com>
Subject: Re: [PATCH] PM: sleep: Fix deadlock on devices added after dpm_prepare()
To: Florian Schmaus <flo@geekplace.eu>
Cc: rafael@kernel.org, lenb@kernel.org, pavel@kernel.org, 
	gregkh@linuxfoundation.org, dakr@kernel.org, johan@kernel.org, 
	xujiakai24@mails.ucas.ac.cn, sashal@kernel.org, mdawid@gmail.com, 
	matthew.leach@collabora.com, Hugo Sales <hugo@hsal.es>, 
	Arun Iyengar <aiyengar1990@gmail.com>, linux-pm@vger.kernel.org, 
	driver-core@lists.linux.dev, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Dec 2026, Florian Schmaus wrote:
> With your patch, 4 of 4 attempts succeeded.

Thank you for reproducing it and for the detailed review. Thanks to
Hugo as well for the testing and the first stack trace.

> submitting-patches.rst now asks for a tag for such commits as
> well, so please consider adding:
>
> Fixes: 41112a787f91 ("PM: hibernate: Freeze kernel threads after image preallocation")

Agreed. I will add it if a v2 is needed.

> An alternative would be to restore complete_all() in
> device_pm_sleep_init() and keep the no_pm check in dpm_wait().

I did not do that because I assumed it would bring back the PREEMPT_RT
warning. If that is not a real problem, I am fine with it too,
especially since it also covers the case Hugo described.

Rafael, I can send a v2 with the tag, or test the alternative on the
affected machine. Please let me know which one you prefer.

This reply was prepared with the help of an AI assistant (Claude Code).

Thanks,
Oleksii
