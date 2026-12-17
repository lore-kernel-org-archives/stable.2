Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530530;
	b=l0NBdV/Qcp+yv8lBOsLQbW+yB/J1e/hiTITEHknFUMTXlmvVy/r49X1qkUFTpdBrzXG9
	 H69dSjer9+jZTfzhUEdb2tGj5XSkRKb4WdAeD1OrEi94qbbFfOX2sDrq32Z4OVMYVM+Qk
	 ZgK1Gj6yMcgzA8UJGsF3X9NszHR4Gl6JxMxzp1kAsR9ooRLYOlVlrSpIaxMfwoULeX2i1
	 Ov00O2tjuPgA8XYGfG2AJjzinLv2FQgAM/7U1YHpIMJDYCFKCDxjdLaJrdjadD4fitKve
	 YP7YxYHDyO1sib6CxnHGG5W/wnCbcRmZ7wt7SsdbaTdcUFZO0cJU257XsthEC8kCofw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6SGnuRo/eN5uzZkD7KcJUGSYUPCZkywMzhXVm6LGlz8=;
	b=Mr+I9BXla7L21jB2T7wsDUhxe5oUqRk3pOm81bvjLNsV9BkG4ty8CQwX+Wi3IMLxTJ7n
	 /X/rzrZeimU6JLfBBUln3u2KAPgj6ElW4Pt7zCu/lnyFxXFKca+GYpJhRnexCP5gsRM9/
	 8nKM5QSlwZ+Tk05yObU96yRSpO+8UnqR1bmEzlDOcAYcMrv6dJd4oCSEApvpaMeCJ+L/i
	 O8y0YbBQaPeizh23Cfg4QictHlO13gH30sG0+ZDuSkphsrVPeUZxBeEaNaraMb3933tcB
	 JpmebXxQ2n4p/XurlGjxpLJO40R017raDUBw3uhdYJLfbBNVQgMWT8CluQ5j7Q7/Exg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=woguHJyW;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE423606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE423606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=woguHJyW
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso574193a91.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797530529; x=1798135329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6SGnuRo/eN5uzZkD7KcJUGSYUPCZkywMzhXVm6LGlz8=;
        b=woguHJyWLFOoDNdJmadiCDOSvj54Um0KXZvqjiAPaarFSerKPKt4GS+H4ZgG1gHQeK
         vRGQpS4XU2lk2/gBEsKEr+SoxHKpf38v3tL+KURhNT+Rpf7tFSC+Vjkg9WcyL20afeQ0
         ziEJyJtuxxdCFjDWYD3T907w043Zl2JnY5jWNr9piMIwvQbmFo7YtsTN19UnfHoBP4u8
         3CgJOJQfNr6RTsg2380nou9XZMu8tEB158iB7NgiTnCeEsz3HaISPqhWeIowhAz6uvK4
         udhojfTnEq8UheyWgcWr0MOMT74mqXcnvBLjyJy1LKp2LT5yg5MlMa9bnesm8XbcA2PT
         dgXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530529; x=1798135329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6SGnuRo/eN5uzZkD7KcJUGSYUPCZkywMzhXVm6LGlz8=;
        b=mcCL3TAEhi2hElb+5hnkasiyeVCi6NNXkoVIVdW2/NS7mKDNVTsBf4rTcSIFzVd16d
         wS7WH4bwuNnHBxSei+olBZrmfuK6k5XO4/z9rlyOG7i6PddPPxdUjJJBv4Scm1wllmRs
         95katMIehLKIapmGDpe2m9aR8+C4Ykd6dJJejQfD8vSyR3UU3wv7OJbyOfUtP57veirA
         oFCM6DyGR4fKVF/gstVU3NWbyYYrjGNv8gH6UqcBM52dWr27MYdYqhMLIwyHfbuRppZp
         7UVvpyXGTjeRM8mqjSfZR8x00Li5yXSIvlHIpZLQukX7BxM3Bs53NqNBNZDjJYrc8gVD
         P7eg==
X-Forwarded-Encrypted: i=1; AL+hErFDf93M8m93FLtZbrAGwI+21dJa2/K6JIKfR6ReskvtzocJHJMhmEOSKoIeJH58kiHwxtBIa7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTNfiVglpKUOE8f6AcB7nyqXR2vAx1s03GZckNNh0EVbDJ7XIo
	ua7quSl/ZdNZRdT0kyfRxPyh7IrylTRx3nP/3hvlbgZG7EtXpmwsCm+fsJWY507a5XVBypkKzgY
	yt0Yh0DYKUYAXSxeJhzl6jmq2Jjk6Lkbggzu3
X-Gm-Gg: AZFdTZcZQC8/3f/1KiB9uiub5xgZ+Tz/T8n1Rg3A9RiOi71Sy7jYlcxgbDZr7swStp3
	paLLj3pDx1Hv43o6e5YrKTeWRmH1yHrBNVjYWJ3umvHxeAOnwjYyHJ3FVtVk+HlgZoxAlfsVLzi
	0QYYTQLeeAUR7RV8QUakDq7Mcx6M3d55rC2ywTDNfv0gXHdsmAwIg14vpxTKFZzzm5QpcRk3wBT
	1zNcvXIqwn6zAdTyzVxJR8nA3I5bac2T+hXkleuAK+6nikffhHpOf3GaaGH4RJldfNW+rgbBXZ3
	9ZA/uSd5tmnMAhqZY6xii6GLu9xBawEpyoiGawGwP5PSu46xyEgXbaPndWst/ycIvegpAWHOpGh
	ZNGos+bUPO55tuiTSapfx08gfsz0cCAGxRg3A2YeKiMVzRYyh1g==
X-Received: by 2002:a17:90b:3b48:b0:3b9:59e3:55c4 with SMTP id 98e67ed59e1d1-3b970008834mr1794489a91.54.1797530528795;
        Thu, 17 Dec 2026 10:02:08 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9898faa1asm44770a91.3.2026.12.17.10.02.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:02:08 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 0074F341873;
	Thu, 17 Dec 2026 10:01:38 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: jlayton@kernel.org
Cc: anna@kernel.org,
	ehagberg@janestreet.com,
	gakim@janestreet.com,
	hch@lst.de,
	linux-nfs@vger.kernel.org,
	stable@vger.kernel.org,
	tmenninger@everpuredata.com,
	trondmy@kernel.org
Subject: Re: [PATCH] nfs: account for folio support in nfs writeback congestion
Date: Thu, 17 Dec 2026 18:01:37 +0000
Message-ID: <20261217180137.857570-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <19443e5bf4b3c9c6d03d75f29ee8a472a03979ca.camel@kernel.org>
References: <19443e5bf4b3c9c6d03d75f29ee8a472a03979ca.camel@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Tim sent basically the same patch Friday last week. My set is taking a
> bit longer than I hoped, but I'm getting there. If it helps you guys we
> could take Tim's patch in first and I can base my series on top.

No strong feelings here. Maybe breaking this out of your 06/23 and
having it stand alone in your submission will address all concerns: easy
to backport, reduces friction merging your series?
