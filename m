Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166053;
	b=Rm05PSXVXwTLp4ZRleEzWc8/EaKKH0wqJcBFgabyHMGLH3eQmemoIA5FTSzBJUERFdtw
	 +5+yWwWIUKgtcbKuFc6FW45eoV04YqrAZ2mxx5rB6p45Yy29VwQaOY13+MEogWn6cCrzJ
	 Z9iJcmj9wh5j8LhQ8RC4W6Lpl2IVQEF0QA9AWxPEINqR9kZaurup3Rz4rI+iwWfHmF7OD
	 ul0VyFI5K5zg5uM2nsoxV/bUX0s8tGPmv44BqW65QKOzGJLFFCsUY2VVN/NrO/ZNXrXPs
	 d57XqC8USaPxUVyfwMFaG6pq/4njYdwGgxj/uHQO/jp7mDCRotOtHWz9cfkyMu3OWsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ThoMQ2oL7QsFn5QdxsBvvSr29FMQMajifPq2nn2xB7g=;
	b=QIv3mxZbdzrqdnoLs1qw0IktY87TN/EkoC0nnSM4waxGP2Fml0u1nRL1jYbI9IuVLJKi
	 Qyvls8ZLzE+N3yndzX8Pbljj1eYPWvEFc5Al87VYEkjMa7smXJQGwTvUqxLHdyDtbXBhP
	 JoTDeNPbZi6qtnlp14oLvz1dwTxPd7qogvE1qaFUEOMM/5bZVAW4ep1wFTOcCaofXv60v
	 ToClwqWbQo7x7gRC8vWgYHkz4+Ps4OQPPFjlOy+9XvOgdcMItkIlfbzptIadzlJBVSA/j
	 nae60do/tb9gBOqfYfVTygZd1aIIKw9hA7weDfQluk0n4wRR7GoxSGjY9Zn5+p/ScsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrMAyP1S;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B8C606A680
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 12:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12B8C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrMAyP1S
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387609bc451so2123023eec.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 04:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166052; x=1797770852; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ThoMQ2oL7QsFn5QdxsBvvSr29FMQMajifPq2nn2xB7g=;
        b=BrMAyP1SXRVtaHfUYVBf0zBp/4emfPjy9TvPXs0dH6QrFJXEohKbl7U1fgELFApf/K
         l7ktqLXs+2FEJQjVcwwRQNNvKve1uvRhIUA1YhM6z4yBFlvK5L9oMiIh5d1xF3HN1H3Z
         PPJSebyZ4p0bqT+FheTkFbi0UYyML34XBM0xcmXpvAIyQCw+Hw7C7rS9BAFC+p4fUUoo
         WxtZLB/LPB1V5RunnJhR+rhnDUcP+xnsjckfU6Vsfkwap/UknaM0DSkPW92fsxV5QvHi
         OS5J6TeJGLzRDKAEHtgtqwUMlSob8BsV2t56G85NMyu1sXry2FZ8PGOwsc4azudYccpn
         A5dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166052; x=1797770852;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ThoMQ2oL7QsFn5QdxsBvvSr29FMQMajifPq2nn2xB7g=;
        b=GKPVovQR05NuykyrOQCod4SWgwgTpaLSJUkq8GPfXHG/AHXHrO0fLctgdTS2Vlq8H2
         sbO580BMBHRsbGGdyF5NPGMorfTlL8QvrQr6G8GyZtU7gp9DcGTyT5cGTIDotqtt2gq8
         F803oXLsFbM3PKYQKWlypMZzmlpJvlxJVdsVGqATQUceZyJvMS2Y0AwIt6Y53+sNSeeA
         0WnQz5RD1R5g4BHJnp9vIPwcWODPPjEP/2w8ZjLBXGAioN8AHcKRuhZn/p9GBiMSCUB3
         xVDyyBTQ0kzdwjrix4nzwKT8zcAzgtxL4m9K+AACYdaDbpIitKSQf7ISf7UXVAI/ERGm
         JvYQ==
X-Forwarded-Encrypted: i=1; AL+hErGtD2qc6O6/8mmMjt6CLfUpxHaOzXmnzpN9AASn2CnXsHG7ioDnjKAEh6svLYgHiiO72409W14=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZgTOIAchz9x1nwT4b4Z6C7NC0Givma1CNsGr94btcFh1xu2VT
	JnNnO2CBaDI9YgOM35xi1kz1plhPMKBI1M8oqL8qxHz/x29tGUjm6eD/
X-Gm-Gg: AZFdTZfuvKVZfOouzwL3fnXQDltU1rffgWyBtnTWd5tL/IbRPx96pzv4WGcofKURhZD
	fqosHi8txBP2JjnPsUoeYh26rKDXzGk43WAEg3rCwo7WJBESIJtYBHTvLv1lA/Tl0rz/uVlLSPw
	7yL204ze9vmBs1VNdYy3dq/Q9VqxAwIJOdUnbpUpKCllqGtCvPDnTmRGpkUKVC4BV2t3ZvfcqJ+
	pPZIND0g3BLdC8Xu7mix26aKOflba5/WZsgWw66cTA6MuPVTUtzS/qFw2z37ne+z4o3L1Dm2Vg2
	FH+rG15m4Q+GSDasJ15bcYngG0zMlQncNdqhokBEZ8Ch0FI6kWv6ukHucpjr44Nt/qWn+txT8bX
	vEBFoFMvQz+3cCrrEkOlmZIrf6+IHMcrfOzlpg2xw4c11uD1I2REPaEyYHHUc6CzYULpL9j96py
	hWlCM4tzQw1wZtIZuN4RL9viD3AEE//KXEqjOn/Qdh7czMZ33H0Ul6k+PRU6+46/Mp/1v/9aK9C
	rCjoisln1SiTARK60viYkHcFXGxbXOh/RlqRX2soNcdkJvXYf62q0DU6sTNGuBrpzQtP8nSeTkm
	VqeBd7b3pIs97mWOXhWUu3jM/e2QpPZW4sPOt5U09d2Yt+Em7SgV4flYy59KCo9F96RQDKq1Z9m
	N4ZXeAMukEIvYdwqbDaQuZwIMRQyYxBIOADg=
X-Received: by 2002:a05:701a:698d:20b0:1b5:4d7b:9ea8 with SMTP id a92af1059eb24-1b6216c00f8mr3530883c88.20.1797166052087;
        Sun, 13 Dec 2026 04:47:32 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62f33632fsm5585036c88.4.2026.12.13.04.47.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:47:31 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Hans de Goede <hansg@kernel.org>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v5 3/3] usb: typec: ucsi: gaokun: Defer missing USB events per connector
Date: Sun, 13 Dec 2026 21:47:00 +0900
Message-ID: <179716602067.49732.13724476436304219675@gmail.com>
In-Reply-To: <179708174101.96393.7071592579081158475.b4-review@b4>
References: <20261205002923.1370-1-getfeus@gmail.com> <20261205002923.1370-4-getfeus@gmail.com>
 <179708174101.96393.7071592579081158475.b4-review@b4>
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

Hi Pengyu,

Thanks for explaining how the first USB event was used to confirm
that PAN notifications were enabled.

> We need one usb event only, then the fallback is
> retired.

I went back to a November 24 trace from a pre-v5 test kernel on my
MateBook E Go. With a USB-C to HDMI cable, I saw this sequence on the
same right-hand port in one boot (seconds since boot, hex bytes).

  426.140  USB event 0x22
  426.144  0xd3 read    port_updt=02  port data=09/19  HPD high
  455.891  connector change (0x21), unplug
  457.919  fallback     port_updt=02  port data=02/00  HPD low
  508.789  connector change (0x21), replug
  510.815  fallback     port_updt=02  port data=09/19  HPD high

The driver saw no further 0x22 in that interval. I can't tell where
the notifications went missing. Retiring the fallback after the first
0x22 would have skipped both reads. That's why I'd keep it available
for later connector changes and cancel only the pending check for the
port handled by a USB event. I agree this deserves a short comment.

> If the port is already in queue, should we refresh/stack the ddl for
> the same port?

v5 keeps one work item per port. A new change on that port moves the
deadline to two seconds after the latest change, to give its USB event
time to arrive. Repeated changes could keep postponing the read.
The trace above doesn't settle whether we should extend the deadline.
Would you prefer to keep the first deadline when a check is pending?

Best regards,
Lee Youngjoon
