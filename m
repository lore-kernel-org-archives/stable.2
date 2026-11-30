Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795998033;
	b=D43muljplAjDdjdocAGmegz57Dh3paN6TJL9seARKGcJHQJlkwZASi8LVKEcjtf7MA7c
	 RzUb27Y+l7y+hEMFxjAKH4dU0rDy8nKFN6TLvqj8pl7Z/fIKWTzhVYZRge/4CN3b/KD9+
	 3S84uvNFkFiyEFy+vvKZFyDlXpX2RrKfBvxYWXCoVrKXqmcEPB6WCtrlY61fPYNi+w4Ua
	 6UOPpzdsv2aD2KqxcPSjsgcnLn6DsWP49AA84fCtsJNV7aYGDx1O+hWhQKj7uu4hPxeYj
	 xNnQHoootSgMsOBSfU4Y2gyCVhldsy+vntbAI8XvEvrIooRAyrdlS+bX9m/697ODvCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=+aivzp16wRhXp3Ycp5j6KAlHcqXF79zqRc6cVFQvgfg=;
	b=Dhxajq/20vPleQU91+BMgHNwBiRelainKm7k+zl7IfyoEFSSou8cAEyxjk4zbBnV/WAl
	 YCwOuWKfKEdpXauIHIjIHtq7qVF2JTbqAcWM0xGNGjzhl92k48XsYsWyJ7JFuyxmc/YtP
	 NunnXJ13DVIlkPIm0C8xCFtXs/9v1I1Cww3ioEK/v/1c0Ulg9rcIMM82VIYC+8e7Vkif7
	 IMkCX6XjEOUcWdCizowCSgzG9p1u8QtqFSKxvboBh2n9lhkqIAi4TqAY0u9Y3EVy150lD
	 5hPfbvUnkdWdCRcMTp7MFjV+X0/e/rFa6aUqQSmNvz6SS900mmxgANkq4ncl2ApY0Zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=RQxeCEVr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23528606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 00:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23528606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=RQxeCEVr
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-679a2b5fe87so8828291d50.3
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 16:20:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795998032; cv=none;
        d=google.com; s=arc-20260327;
        b=AXM5Ujyf+TRep/hr/YZD8OoatJv5Rgc4RLaEmVKBU3dzpis+LSmRwkZI9h0r0F4e5d
         qlqfjSchM2Tw06RH3AK6OoU17UP+BW5B2cPm+kGTlVYihWa9Gxzomw402helIcREmAJ5
         nAkZUf4RLvIuttnfav6pJUD4O4sYQEea3z1kQMPxnPMLKcbJl45att67YLIxcNIlAsYz
         5W/Xxdbrh1jTX5B2yOF04KyVQlrvvSa+i/ZPHqibmsxwRHHHXihwR6zulQ+2AzSeVYZZ
         AwOQrKK44A2METBJ1VAOZ23AD0BktmSsXQmbQ6yqIwF7KMOHgCbYSdo40Th9Gzg1PSsK
         91SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=+aivzp16wRhXp3Ycp5j6KAlHcqXF79zqRc6cVFQvgfg=;
        fh=0GQSzbd8y2YSkaA73Jq1MGflzu2STX7fxawba+wJ4aI=;
        b=Dg8uV/VCLqNedM4TeUuLPwKwsbLrBFAOfiUSo0l0B6fM+69L8l+BeLObFhux8gWGYV
         kMZvEoREF0+W+Z4go94fBpx5XNH88Q+4JGaYqO2sclRP8L8aT64jmevXGTCIbWJnAx8z
         SNZH/k93ieaNyB+/KjTtCic5Xk41SIRGiBpW7EqNEmf7aSaY2W0dy3p9Pj5+p5GYp2Fe
         vUZM3GGP41nbsUzpTeweI/YdouvyE9ck0YSmrSFbelRj3RKN9EogLap7mBhaoXIQFsBh
         C9eXbKFrGXTeanu4ICslzQGHx0Nc7Sf+uR8JrJb4FgmHdXYGAz1lLTrYAmvQTPngbaYb
         RfOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1795998032; x=1796602832; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+aivzp16wRhXp3Ycp5j6KAlHcqXF79zqRc6cVFQvgfg=;
        b=RQxeCEVrBIYpPIw2wepaaJu3zd4TsYo98lJ6rvWJUze62g1+LWuLiHakFD0LUyxzAg
         udFOo0Ihb7z4cLyhdi9OAjVK+BJObETKFQqJBHr/niHYjcNsMVGDqHqw5IEgDVkDeHVi
         p0RPuJKplZCW9QS5OKtoNkepac2i37uylsUvE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795998032; x=1796602832;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+aivzp16wRhXp3Ycp5j6KAlHcqXF79zqRc6cVFQvgfg=;
        b=WGuggexGrt+HHXJyZU+Huw6wVHGKnQLhc7RmFjCSiPctpfd2Ep6wXPFnHWtOQo1Rmb
         gVLnbNWLF8TPmCrQCk6LxCwmJvXso0vGN9n+gMctjSMz4Gy47Kj6Trn/ebztRMXKMmDA
         r8v1zh4EFfEtiOnZxbxCUxSSMTJm1+XXFgv9n21B2oNxo0tF+Q09e4V15K98ljHOfOyL
         miTA1kdOgUCUM0SSuMCVxBTafHx7qMyjXjt2i7fptiCsQL5v+BFm3qtZ031C90YNb3Jt
         OhVYb0PIYSvJ3cI10EyyeXHckllIp4xRlLxOAfiflya+W1A2h4mBn2y4pKotzl7JQTD1
         PKCA==
X-Gm-Message-State: APuU4Z/xL//ybSbWR/o5mPyKkdk6nPutsSei6eDZmMW5j95CQfwaK/du
	5C4fu5o2l3BzDJWTh7JZ3JLKAoDHFcT1Lwy3VtGbbBSrH8Ee+Wzl2BY/yBOWOwyfZHpFis6qbpa
	1t3tAlBYVehn3UwPqsl9qIfOviYeyIwKceLsSmdog8dOEOQS+A8sdmQ4=
X-Gm-Gg: AZFdTZfHmql0kWu5iBUzEwQ0x0n4bxwnn/T4IQIbA+pLGcssOmeQ0EZMqvWDlSUuDfu
	RxUKAKfXOVM/OMr8pzW4fOrXJxB/595sdkZ5MFyYDy+UPuweHQ7gH65a2igvltWGQnmeKrKXEyb
	DFn9GGMa1xTMou2NKWg6MIB5FfGeYMk1vBu4xGTpO9GxY3/6SXZIgT13/FsXRv6tYaU0MTBoad4
	6H+vVc6R5shPRocX1D3xuk9UAjipdav9Ox0TmOiXoitP7ecRTl8EkxhlEaShZcW2mI3YWG6vuXP
	0voP0jltbXq0EfsV8cG7tSHIn2SAakPyiYq2Q8phz5WbbEgaL7ags5IlvqYIiMe4UbyVKywlSkD
	tdoKVBp77siKcwT2eOLzsuPHqKYbnBIXN3gJYXmhexuzrWMQ3anq9PXMnKrlBdBAit7p/my+gfB
	ZHwOCn7OgSko4zKasI4bqrs3PjNhImico5ztQ2nx9ckd7aP3nZxWX5u02/tCX/yaqdPHOTZsSvV
	7CGvwp+uWquTCgfWdJqRmm9D2F8NEqbMhyk
X-Received: by 2002:a53:d005:0:b0:67c:8ea:be19 with SMTP id
 956f58d0204a3-67df44c20c3mr8631602d50.104.1795998032086; Sun, 29 Nov 2026
 16:20:32 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 29 Nov 2026 18:20:31 -0600
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <2026-11-28-1-daily-reply-0023@kernel.org>
References: <20261128-nvme-r2t-61-v1-1-2c1875964e5c@certik.com> <2026-11-28-1-daily-reply-0023@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Sun, 29 Nov 2026 18:20:31 -0600
X-Gm-Features: Aa3M54pu-2NbRzWYSeY59HA6gWvjVRGZ5WKkrzVFSYsjvFYBtAmyNG-4z3ADvPk
Message-ID: <CAFaZ9eq6=+xDDs36buZG76hc9fXaG157AOQjrqTR3ME735CjHw@mail.gmail.com>
Subject: Re: [PATCH 6.1.y] nvme-tcp: sanitize request list handling
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>, Hannes Reinecke <hare@kernel.org>, Sagi Grimberg <sagi@grimberg.me>, 
	Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@fb.com>, 
	linux-nvme@lists.infradead.org, 
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 29, 2026 at 06:59:50 PM +0000, Sasha Levin wrote:
> Could you send the 6.6-style backport instead: d6b3358a2813 ("llist:
> add interface to check if a node is on a list.") as a prerequisite,
> then 0bf04c874fcb ("nvme-tcp: sanitize request list handling")
> unmodified, so that 6.1 matches 6.6?

Done, thanks! v2 is out as a two-patch 6.1.y series: d6b3358a2813
first, then 0bf04c874fcb in the 6.6.y form, with only the 6.1.y
three-arg nvme_tcp_queue_request() context differing.
Message-ID <20261130-nvme-r2t-61v2-v2-0-bcb5d92ced96@certik.com>

Thanks,
Dickson


On Sun, 29 Nov 2026 13:59:50 -0500, Sasha Levin <sashal@kernel.org> wrote:
> > [ adapted to 6.1.y: open-code absent llist node helpers ]
>
> Could you send the 6.6-style backport instead: d6b3358a2813 ("llist: add
> interface to check if a node is on a list.") as a prerequisite, then
> 0bf04c874fcb ("nvme-tcp: sanitize request list handling") unmodified,
> so that 6.1 matches 6.6? This one open-codes init_llist_node() and
> llist_on_list().
>
> --
> Thanks,
> Sasha
