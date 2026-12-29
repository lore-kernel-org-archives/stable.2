Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525122;
	b=HFUrr3NhDCpFYjFFflzeVB4n4Ex4i1gXugROwKTpkYJT0I6aYAA4AhFBGJ/O08UV+w7l
	 GQ7k4hv1IWCugdu9gx9ybbn0N6TVXLVJZvTZHR/0QOcVikIFctCmUSSHS3f+jVNFLpcS7
	 y2wV+zghKLSFkav6juTEw3qprC62myV8z/csz/lwMD74K/Sl8PfIUAf9ML/phR1ZnSh4b
	 SjVl9s+1Flp5Ut8/kVsLcrt0337uuf2GyqSHrDeb3QAMhUGrUx8M8CNt+ZwM8wifvLn1l
	 vGjO+6Z/BTkfk8wIsKQ+BYb/skaft/EJQ6/5yvr+soSSfj85Of2ujFp+GN5iv2IXnfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UFfEi5MvGcUu5wWysafjM7zPZxUxHUbcsXOIjwaj4C4=;
	b=NTtNGOcv1BZGgdimGoktW4oeJ9w+AbYJBkF3mSq5/Z+Jr3E5WFSz4AL8UgL7XQsf+ou1
	 JMvoWKaU9RvkErMpReeRsgjfUgRLe6aLxVgY9QmRcNuv198o8Qvood2ml26QUKHvYmPGS
	 t8tE8y/NJ3xHslcNt0DfjGdnojJuDa/zNjuS07fKkKvzFBhcnA4UUE+06qmYYePjsP9+h
	 IGfuCRwB5mPIysC2OMDWgcD6b+Rafp3BxKsbXweZC/Llv/w+L71iFMeoYCrWYJzZh8iL9
	 td46PpbLDtNktLKRVbgfIRhjHaAyPOBbVsT/1xY3o1kLhtOM9lgz8ykhXUXZc7tjDYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J7JX/1//";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A567606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 06:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A567606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J7JX/1//
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a3a7cb097so11218035eec.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 22:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798525121; x=1799129921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UFfEi5MvGcUu5wWysafjM7zPZxUxHUbcsXOIjwaj4C4=;
        b=J7JX/1//35r0qX2AwuXPXHOCLlx7d90srmUFmhD1EK+SAM8YJa+YZZt2nT3nLPxFyk
         uTCZFnHmQ8vPQF8QSyeHzZZG90ZczjZofIyKikrFbZ3VYK27SJneA5U1ML2gqSCFD7/1
         oZmtKV4MCNt4kI8hdl4LDu4fG2fytcQkUdz9zfVeEULTBpbZUW6wds8rPQNyst62G2Pu
         UAbpc+8F+90YJEtooUKg8RsIFRWjymSuNAtp6+SRF1X9Wo+X5F823VpdkveXz9GY+sCe
         ttpgFDwIzHAhBKj2cbCE+lOupdZQfRcMC8lCrxr43q7nkrS5r+E16ppBWO65acIa54r9
         gQLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798525121; x=1799129921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UFfEi5MvGcUu5wWysafjM7zPZxUxHUbcsXOIjwaj4C4=;
        b=h1tvRuFWbQBqr+5dtGibEDyg7xhO4DMC53P4GAGTvww02fPL5JZZBF5cJcdRqHI95F
         o8z7BgWTOXZ87JeVcreHleOzxJEO6h8a6FTwpwf1Fn8+x0wSOQkRCpS7H7h7wMxCOf3d
         jbFWPZPhjYvzJIErJcPLGOyNwQg02ENFb34USAPbXaY8J92zALAMrR6B8o/XFFaFKjpc
         jKMs/0k2ApJb3/62cjS1zAEBWW03N9InFtBort2jguU2YE9/gekH7m0Yz5G2iGqOzeVp
         JFZmCSsCIB7LanY0eteMkydgzoSK2zLuxG04AwAp6LmidnDQ1dkoUQvnY8WpO8riswtI
         +hqg==
X-Forwarded-Encrypted: i=1; AL+hErH0oo6BfUEEdt179dHdA0fthWPS5pyCXe4TqasRpqyp3vf/W0gcLZv38UtYy8qjSx2GiCiOIRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEefQcV5zReXQxKnYhsA1nlVO1bcSmbVkUAOyb4Jg/hi1WblUxH
	YA5cPiGgXUAME03mdp98s78m1ubxuf8haa40Cm7wrTTfbSD5gYathPd1
X-Gm-Gg: AZFdTZdZ+qWWDVkwIQJfcyOfa/xbachmsswLdwA5uSerzKy+8Cwr8U2wkVPQU9Rq0c3
	FJVRgJO2cROBHMZmMRQ6lcOyWqoH9EZm6ETwXIUajRWvPk4Nn5h9VsKlzNI92QTaDL8pVuCO20W
	LHwRTabfsPEr1O3ukvHgieUM7qzZsxvfLZnxHxQq+fQYGk7ce9qfT0y3xSAszIKoVg9VvyZAmdk
	TpDBnkVWKT5mf5zwIeqMrjLbtX/NNEREx9+IpUHFWHjCGm1g6z40NAMRj9h/r/3EWZJ4Z+C7V2z
	6BrxGB0N6xCpY6vmYCjeHboSnzve2JFjZVKTPCPvIToAqpryverP4BUPt2kbXPXbFGQ4Qzd7/9q
	9LWHeoZWU3kLBuS1Fb4zJvkQQAbLPd9CganlWhSjKU8vVLrWlX9b+4isUrGa+qFUX8cjtWL9+rT
	StSkFVnBrkV/I7GEHdHrSVG61E4Nc/JDHPLq0RrUYacjSxvDmHr4MspMCnMf2ZyszbJbAYiY/2M
	LKlhY8iioA0HU4kSSYp213496VJ+Hbrc1k06rCt1tK+Le+ifz8yjAQ5iHW3sEoQ7Uoiq/EgYu4F
	yTbCf8U6PH032tSev1K1qgA1k90WJoCVugCnXK3pnq3/mmVev1PBpTPwMBV4YjTeKZQ=
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id 5a478bee46e88-38d19f9e322mr23062696eec.23.1798525121017;
        Mon, 28 Dec 2026 22:18:41 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm59535806eec.12.2026.12.28.22.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:18:40 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Kevin Hilman <khilman@baylibre.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kever Yang <kever.yang@rock-chips.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: fix vdd_cpu_b suspend voltage selector on rk3399-firefly
Date: Tue, 29 Dec 2026 14:18:25 +0800
Message-ID: <20261229061827.354-1-yaozhonguwl@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261211-rk3399-firefly-vdd-cpu-b-v1-1-1e2a3b277fa3@baylibre.com>
References: <20261211-rk3399-firefly-vdd-cpu-b-v1-1-1e2a3b277fa3@baylibre.com>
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

Hi Kevin,

Could you clarify how you checked GPIO1_C2 and whether it was already
low before Linux probed regulator@40?

I ask because Heiko dropped the same selector change in 2018 after a
KernelCI Firefly stopped booting [1]. He later reported a pull-up
on CPU_B_SLEEP_H and proposed explicitly selecting the pull-down [2].

I checked the live DT on my working Firefly with Armbian 6.18.45.
The SYR827 at 0x40 has selector 1, and its default pinctrl state
selects GPIO1_C2 as GPIO with bias-pull-down. The fan53555 driver is
bound. With your patch applied to ec4bfec84a86, the compiled DTB has
selector 1 but no pinctrl-0 on that regulator. The vsel1_pin group is
defined but unused there. The U-Boot v2026.10 DTB I built with
firefly-rk3399_defconfig has no pinctrl-0 on it either.

I haven't measured the pin or booted the selector-only change on my
board. Could the fix depend on the state left by earlier firmware?
Heiko mentioned SPL and rkloader as a possible difference [3]. It
would be useful to know if the board revision or first-stage loader
matters before this goes to stable.

[1] https://lore.kernel.org/all/10782218.jfpm9omiT7@phil/
[2] https://lore.kernel.org/all/20181204124653.3872-1-heiko@sntech.de/
[3] https://lore.kernel.org/all/5740207.Zs2D9gmsc0@phil/

OpenAI Codex assisted with the archive search, DT checks and drafting.

Thanks,
Yaozhong
