Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229828;
	b=fQEsT+vMLH3b0Q++rDlFF8LfMRy/rs7JRS2l3qUDHEmGFOCoovJaHzN8Bpt7+1gEyvYj
	 2n/LOo2LMPxHInRlm+TQ3aVeKWyISe6NAvkPqt+ZI6o9dT7UdRf9r3dm2xudefuN5Doaz
	 eFG1fz/fb+w9bS/k0usl3+pyMu/tocY2jfireYxTnEbQTpQPPLVozwIlz7meHIZuoYD1w
	 0bbghV4yqNphn9BpVw1B/B3zgM0LW8534vRPS2xBIvsu5IIH2G6wNvBPMb4QFuJfakwlW
	 RTdvLQo4rywfto2C+2XN0eLthqGPq6ifGD5U2sbmog7HqeGlLmMuKBDfvw6LxoiZfaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IPim/UUNN5eTDuHfR2x7eGmpmRIAoYakMxA1O6te/G0=;
	b=di8ZUIYK+f893EEZvgGAWj3d6LQZe01n8B8IaGtYRJ+43ROalGO6xgJreGqTnGdpkN+b
	 0CUGdCYsa664eUK7RTTNX5kd33gJCbyuUtETLMvK58u5IDhZ1wylu3v/DBji83g0aw0VD
	 6qlNZEoPhNGkw2s+h7XmBcDLJoqP2G0vh+XxNLq6fpfdoPieh9vPwwrYTiJIadbmOw9vN
	 Z11SO6CkjlcLWAe7tNXKvV4CwIeAgoRkFK/kxttN7zcRhKz3NpcIHsjS9FygK2VoW586q
	 aLG8Pk+zF2hiJ6Buiq7Jr6GOCXcvnPGyGyYETQZHN+AbyN4UMq2PMyxJ1PrW++uYMew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NscaM9Vy;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD18C606A32A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 16:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD18C606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NscaM9Vy
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdb2893531bso7151461a12.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 08:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229827; x=1796834627; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IPim/UUNN5eTDuHfR2x7eGmpmRIAoYakMxA1O6te/G0=;
        b=NscaM9VyhoJnTVCfkbddtN6WwBLGLs2EEMpsM6N8keExrnHinXMUwZXrW6hRJi5Du5
         4Gf+1mDDOnlqamPJH2hwxucMPziqVsuHAi2tSQlIAehMd2OxlViCqZPgUyNrp3U7Xi6C
         5+7n7D/8s/Bc4iyP7VXLlWtgHHdUQqJF9Z9cy8wniYnB4bm2GY7+KXwysELDyNZUH3N0
         MPy6AGhUbTnP4xVBycfTuwOn94o4lIp5fhTQZYtsiwpki+zUD4y1wRZE3S82Mpk6rZZe
         LdZrqTnbJSDJG21pj8rMB5VZSqymWhssgzSRpwiB1iUOGgAtyvX313mq4pdEnxaSei3q
         9iRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229827; x=1796834627;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPim/UUNN5eTDuHfR2x7eGmpmRIAoYakMxA1O6te/G0=;
        b=FgRVzQfp8IxSuWG0p81Musf38Z7g98o5nlM1/hWH4zYsWB+Re2Bxqf5t0o3gTIPYdF
         9IiEJQXHh9BW07y64yScdtnaw4SVvia5UVdwoGGmX6WEi1O6o7G+s0PCHVVsq/yQfhSA
         zftda4+V7anzzGayhne5Pzq7LRkkK3wfTkF1EbkQTeK6BKyqZCAcVigATKwwWbMFLbTh
         Hv79jCwVwaljFBKDZ514toxTyGJgymyEyCBjYqnykwyzrf3wOMpwBBo6O7Nw3AjzPyHN
         s3eCOpr+83+m17Y1C44IYM+YpEMz0S+HubSHxpCtV3LrX4Fomkxvi57pCDeUtP8mfaEX
         lL/A==
X-Forwarded-Encrypted: i=1; AL+hErEHhtS1s3CPWsynPyBdeZgK4uzvBHrNDftm+TMdDnTWTs4QXODYiT+Ht9wU+BoNw8g5IDF4b3w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9C+jrOwx5FtE0z/2C6kfNrXSC7SuzhoVk/jU/hlWHaiatoNc5K
	CE33UTjrxXXWUu4Q2lL1eTbhfGmfz5AZXL5Ifn8VGQGVlUSHLLjAac7+
X-Gm-Gg: AZFdTZdxpmyrZUsIKd2p2mP4NTLaancw0MTuELxbM0FvORhhVTHKhO2oCydE/Zwn0zT
	QGvCww40sBbDSVYhxcvwMugyf8TbC20CkjGVwiePGg3b2rQofW7qHyr0zwWkJEAVSHvBEHg/7A2
	fYn+RN7g6/pCFmCyawxl4w7ToIcXNAwLLFje1NkoHaY/aE1aF3+amvI/FT/s9rlP+DoStR/B7ch
	Bd1nO4EoejahDHZXCq+XbPwNo+ahduVQwh510HTp2YrbmJjz2NHb/IKgVb2bjJvDQME+G1GIGHE
	Pb8RNSK+HhLSWz4E3DdVKof4VfpJIVDn3kLGkQqhZYxgmUUu0+5ZpoUNwCUHJ1cFky7aUdemCPy
	kwpUMR1nhPaAfxfZyYAlgoQUY5zK0bVYeK6s2Y/qEQCxpWqGPNKpruYPwwa7wKMGEUujshKCh1y
	LhSLJsV2M5TYucM+SGgig5D12P+oh0deSZ3st1a4zqeBZ0zVxWfkIBXUaydkyIziNRc4n69pFjB
	3pYW2tgFYbWpHT9oyrOCe5Xk01gHARhAcIY9wBxPNaohq+KKw32oTENHuo+cxBPpzroGb1blrlw
	tVffOkvj3VUloJZqhMyTpdxqvIwpUh/Q0pVoA4kP0Y6pwzIwxP3Jde3/ebyPrjc8y9tJyO9hW+1
	Kt/8DA2+Odb9D/Q==
X-Received: by 2002:a17:90b:3f0e:b0:3b3:bf8f:9cce with SMTP id 98e67ed59e1d1-3b41c905c98mr41922242a91.35.1796229826876;
        Wed, 02 Dec 2026 08:43:46 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d96bd3sm66432919a91.12.2026.12.02.08.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:43:46 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 2/2] media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is full
Date: Thu,  3 Dec 2026 01:43:11 +0900
Message-Id: <20261202164311.745594-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202163100.GH3157946@ragnatech.se>
References: <20261202163100.GH3157946@ragnatech.se>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Niklas,

On 2026-12-02 17:31:00 +0100, Niklas Söderlund wrote:
> ... This check while also setting the new overflow flag will return
> -ENOMEM ...
[...]
> ... Which will be propagated and returned here ...

I do not think it is propagated. The block handlers ignore the return
value of the write callback and return 0, e.g. rppx1_ccor_fill_params():

	write(priv, mod->base + CCOR_COEFF_REG(0), 0x1000);
	[...]
	return 0;

None of the write() calls in the rppx1_*.c handlers is checked, so
rppx1_params() returns 0 after the buffer is full. In the userspace
model, with only patch 1/2 applied, 700 header-only CCOR_POST blocks
give 2047 pairs written and rppx1_params() == 0.

> I don't like adding a flag for this, and it's not needed...

Understood. Would you prefer one of these instead?

 a) No flag, keep counting in the callback and check the count
    afterwards:

	if (desc->count++ >= RISP_IO_PARAMS_MAX_PAIRS)
		return -ENOMEM;

    and in risp_io_params_buffer_prepare():

	if (desc.count > RISP_IO_PARAMS_MAX_PAIRS)
		return -ENOMEM;

 b) Make the rppx1 block handlers check and return the result of
    write(). That is the proper fix but touches about 170 call sites
    in rppx1.

 c) Drop patch 2/2 and leave it as is.

Thanks,
Hyeonjun
