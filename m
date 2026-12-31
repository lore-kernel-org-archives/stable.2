Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761402;
	b=XYrOKSx7VV/GNA7SdTdpQPap34elSCJjx1V/1YUAAHOzcdVkDHl/4n+bp2CY+oYu2Jqs
	 Zy+szxtaTLbsri4VD33H5ESpzrdl8QF4rUNtAXjYu8TksOJ/tDFQBcdg2tduKjdxhIV4N
	 2hzmsEsO46rHvkuN1lrlxbhB4GNqJmg82Wk16jAfSv4OeBM01CHd8l6sGrIXaPghTTWUs
	 XaW0qknenr9iMzLOW6zk93ufQwQ0PJ06oNjsT+JNsjO0SrNq26w6LKu4p6uuheM8TKI5q
	 7x5w/hSgd48wUT1BtiMXhZKoV4Hhhqp1s69LTYYytbFWF7WW7gH9DhbyOuNVL36WlOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=NoNf5z/ouGdOGP/3+UHx13noAmo14ECU1gb70HVvUgI=;
	b=3wr37eKGOrVjGbL3WQc5uUjHxde2dp22vFFiHTbSDy106aCkbRIokFOXFrnM2dio2VaN
	 zSSLr4morrekEJHADup5BanAfjdsvu6o8SOdRNkctfUCn4IwXT8v6HDIk29uohhSzLgIT
	 NO/k85Vy1uOTIi3sEodNblxwgkjDZbxzC6JCscz/PZ6y1Zey7GZhqOGqTzNmhpyiHCFnK
	 vWWxS/qZglM79b3MEKHkl4MkqEcMNMxgyCCpawyt1Y5V/t15e9AQV5CEyhRrWLCWyFrVV
	 EvcQzEBX/9j3GsNAW/b51C2KQIpoqljLvFW4QCE9M37gc0w9P8u+nNHAqYflXgK67dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z80Xswtj;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD66606A6AE
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 23:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AD66606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z80Xswtj
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f16f23042fso2223294f8f.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 15:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798761399; x=1799366199; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NoNf5z/ouGdOGP/3+UHx13noAmo14ECU1gb70HVvUgI=;
        b=Z80Xswtjw+tPOq+8oZYy2fcjTqNoqhgf//Xgts9b2kVTtz0bdHic1IwFxgHYotP2+C
         KdicnPIbE5Ms+leb4vbX8g9GhqHLkgX721UXYeHwk38e0Z3B+BTKsfDWodNxxR3r/lRx
         1N1FGtwBYqryTYkHb/41b3KcxBKoVzMkltNXUv2QeMopPx5wnyxmgcvbVMoSKeI8Z6eh
         7SYF6y69vOPeP3oVawzIeZPTUYma3IZ2d+bwh/5H169ztObK61dnbHKvMfmBf1fL1FjC
         Rsi2lGqbIBJhMP8zIhufIqNaaqEe3v3UWErd0hMWaZTx32Eh99FlDf18ii7Ny4g9UKtj
         CBsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798761399; x=1799366199;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NoNf5z/ouGdOGP/3+UHx13noAmo14ECU1gb70HVvUgI=;
        b=unTypK9WtVM10O2gQX5iAER2Gu9Io2Yo98jySj2pSX03bqbGeBuj45oIw2dM/zmZle
         MXKEViKtp1Is7zUu+nGCOPMSswRi1dAin8IhWsJW4IpJp0inrdqwgTtW6M4f58DRNdQg
         eQncHamHWHC056Ul6l6yyft7avZIM/tKxcaZPCY4/oLP+GxaB/RP3Ai72X7YhK2dd1jl
         yaImnb2knTy2iDAl3xMhjPd8YzmSDHlqih0UpLjlvXCP7IAEr88wIH0fKmQY5JBL8yOE
         C3dIpXIz6n8vIM+nGXHLvmvfLTl5yHg0TbS6tlB5r6/iQJX5Rl9oMdLmJ8UC4LDeaccf
         GAiw==
X-Forwarded-Encrypted: i=1; AL+hErHw/7Fdoc6xjhaGnLL4YQGSGXtinNiCraRB732qoD0D0KYsRAp+dMwptOFxddTKYjaWN80vQvU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH054qlapjBoT/N2DO5k9RbDULSF+vqjF1fg9CS1k7HwngFhH99
	uiRXN0U6qkPGVyjjZ5JmXOzElfd0upasUG5nuVhP/cIYQjOxUehr/0Q=
X-Gm-Gg: AZFdTZfHOIiToQIhWObsTZSCJgF4lf5XF/7YdRbMT/jaz0WcIEbWroTj5JnWbg4R6KB
	+MwXDuJU9Vf5t5DfvycyM7UMlEnQKEiSlCntxTpknjlMRpitWzL4wM17rsA8qhn0GjtXDgffUXB
	ny9sAkQ3IR/D2DRygKOX/GUMmOy66j8QggSqYbBeCxKW1pXKEj0hT6khpZyoT2d/kJBtNPUyGcu
	wRWAss2PjYkmvTue9raUDFB6V9BAIuSlPz/mXytPw6oeH1cRzsfQBQeg4IuGdk9WSGIRSxDZMiU
	YnClqp0mv1Jk+A1MU3KoDRphDt4H4W4N78PJdJ8lnbtzFsx2zJPnJ9WnTtSsjVQ3+l+o//fakJV
	B+0QDmiAfiL7fwh463EX/MFpd5eq9DIzXdpatERnee4Qe0JOar0VjPAB62h4YyOtMgDGiciXysh
	qAwuWVBOGOroyRt4lcaeUrqz/RpzTqpFXjKUXaEvXQ4RdhKTDZsaRCM+rT73Q8/R62fs8CLBXGh
	DRrlhNP/adg4BBiuyFhY1kVs3DF15g+8FEpAk/8XvgvrDCGVvnTyIYuwO0pHRSd4I6N/jLiRGPa
	/MNkbHvCf086QJtlxf0qMg20aIiUqJc0NGKLn6E=
X-Received: by 2002:a05:6000:2c04:b0:4ef:f799:cea2 with SMTP id ffacd0b85a97d-4f00e1e5afcmr46041947f8f.46.1798761399180;
        Thu, 31 Dec 2026 15:56:39 -0800 (PST)
Received: from debian ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm38955177f8f.4.2026.12.31.15.56.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:56:38 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, linux-hyperv@vger.kernel.org,
 netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] hv_netvsc: clamp pkt_alignment_factor to prevent
 shift overflow
Date: Thu, 31 Dec 2026 23:56:38 -0000
Message-ID: <179876139840.1340648.10609084652401466398@gmail.com>
In-Reply-To: <179874304956.3287.17606567406320262999@kernel.org>
References: <20261231184518.4045250-1-tristmd@gmail.com>
 <179874304956.3287.17606567406320262999@kernel.org>
Content-Type: text/plain; charset="utf-8"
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

Hi,

Answering the questions above:

- Discovery: found during a source review of the netvsc RNDIS
  initialization path.

- Not triggered at runtime. A regular Hyper-V host does not send an
  out-of-range pkt_alignment_factor, and I have no way to make the host
  send one. I only confirmed on a Debian 13 guest (6.12.117) running on
  Windows Server 2025 Hyper-V that the netvsc/RNDIS path is the one in
  use and that the unchecked shift is present.

- The patch is compile-tested only.

Thanks,
Tristan
