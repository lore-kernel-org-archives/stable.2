Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869291;
	b=2vkaoLZErdltXvBMlTCBYFNVMsFfxk7Nm7+5QoNFhnxJma4D0LavmMVFYSOnJKwe+Alk
	 5p3CSFIQmOFF4jkIOySzBaug8n7e+qTJhRWF9/2Xourdbp842K9hDSHDqzo0jTFODqqMa
	 4eZVV48w81XuNzzGBw0hSmdclKaGslGnojaVO1xt857yXcaKwZbCzHIbhhsaYhNaU4DQD
	 9viEl3jNj+Z5W5uu/+/VbMXb0AnYxeAkQUh2MSPXU5CUQKC7MRt6S1mZGACVabRcZ2Hun
	 rUsBvowt3+f5fb3hs6C7e7YdHpW1bSBnNCMHNWjeka2KTStcitXy+Ro5O/L5BgOs36g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Received:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=h/zgUvWaki9lIsVPpraj3/VbTs27c1MbeNAV0W2CLyk=;
	b=5BN4eJi5rgeg9gEf3cqstyKJarl2cX1OEXzwAZRlKm8KC27yD7pgywl7Xf7/TuyBfyDU
	 3JLItWyfJl4ehyzYngbxI1UWXU2oSbhR2a1IcIjCNwNgUw7tHgCCZDM8r8KnVqJ0GG4sq
	 KcWBFAYBCCNAjQOT+ABDoVoa2oc6ls8d+rRL6OYVZ0wZUFjrAbYsGG9/7Ao34PrwYZcY9
	 2aP/C+FIyIkXcyJxzG34rKhx9f0felKsvGlqweug6OhliO5DLrA7Qz1w0/f1fZw/hdHK6
	 5SlsE9M6m4PvtWesPNibvRvJqYshgHIWNxGOL84GiEuXcKd0hcw9fxXt33m1Pp1Rwqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y5heMbeb;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B18606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B18606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y5heMbeb
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0621eec70so14268175ad.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 18:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869290; x=1797474090; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h/zgUvWaki9lIsVPpraj3/VbTs27c1MbeNAV0W2CLyk=;
        b=y5heMbebwmMxw/uj7FZbjPR1P0bwHIAOuf2qqOj3fGAIdOSOo2VyN7bW/isvdTXY3x
         AOHPBiAODjqg1jEm8utoLOfCNYYMKxmjam+PJsDqB6djFRpXca8NQuhJVU4Om81Hdtrg
         NkZGj/08bHXW9n1jvexKmAFOl/lx/aqTkqE8BLCSq2GZXKeDixBYcWLJP0KtsYy8uWxI
         4NpsSAu3fWS4VYejcUMFMUNzz2GbzqHlPCtmtktR/c2l5cfs1Jnu5xVqwzXmtk/iB1ZF
         t/ctVAzFhyt2smMVVEf/Jb/wPWkJhypmQpWyB6MXYJW8XE/9+SnduvmKo10Q8ZoZ7yxr
         vvLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869290; x=1797474090;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h/zgUvWaki9lIsVPpraj3/VbTs27c1MbeNAV0W2CLyk=;
        b=dMflE4Iqc9s08WYKuAawoK1mVKbTpCc+OBZxwszqUn6jOOz3fSWpmf3ABFODum5gY8
         xAH4LDVjjxpPSMNHRswb/r5sC1N/I2EeCCodvFDWKCPf9vaGx59FmCI19gHHfSqnQ4gk
         yAuWAq5sksnBTZVhSsVtdL/oLP7cU3RPpk+0fEPj91gVcme9Cauj8SPa2m1B0zEwr/Lo
         r+LR6d9mEKyRusk9doeiJuA0jYOJ9G0eLZ6WhSzEaI0brC1tAkfkaViVglLXflQpGwz2
         xxW8AM+0a1kmndGM0L12KFmmQBmMgi+75sNJ3HcBTBI02tvf4oWAj1WX4xEWDPxFY/Rw
         CO0w==
X-Forwarded-Encrypted: i=1; AL+hErFLb/M98y33JNYeyzZszLgmhEn314ZsaB+FlvGIIMW+j5qEggZpf0Z49wo03PpXRBI0ogqGkuw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6QEKYxajphmOYzOf7Bs9ASPV3tmrpYi4h6L4qf8m+3N5UNI7C
	DVorKe04MQAuxZ6ef+hM3moDHNG/L/Z/dAEE/iLSPh3TFAf3yYcP/d7/
X-Gm-Gg: AZFdTZfYlmnhvIv99GIWM8o4h8ENC3WnpprsPaMzZZATU5/Et1iht0+gpbZbX9nWv3M
	fCYZJ2ot2eW3PLcrCRe3vSS5zhdaNavw9d2Hfyvrq8dyADCgjWj55CoGpSZApgA7F1HcQugY3dA
	aNkmBWLjpsLsMjcg14rxJ3qD2Bq1GDEhR4UMfktbngckgX79YB8j12EnmFu0s7/x9sfItfB+w4A
	BJLUVcRKsaUPOPV1nhBFay5WYV8zl1oC5ZZc07fb6L1gtaWaOb9O4f2syv6X8XmnPjwwPxoZhYz
	EVzNTLXYygf0ALS0DqugCweo8KiZLXB2sG+CqXOcIVMV0WXOEn24kTMOZyh9NxvjXPSIQMXagyN
	Q6E6PLHXBJeRvcCD0cVDAs+gC38hvpXVgI/70OmXJAlLq/reyLn6gq74GBOZe44kIwvyhKKzy2m
	R2xnZH7ZFZY8FAhiMTlsmw4lVG3dU7vBOtyCQtL/5HLloUPGSsTDqoPzxckAEKRycT/DOHo61Lo
	1lYfvq21WMsUPrmFrhuWkVv5QLeVOzXHZf9qKabtdOJjYoH4iTU4Ku8u/y2NQ/tYl0yFt/+nLVB
	PxPJidKo7X51pcJlATCpTBY5DYAO8bfsVtDIUP4WpVOFFHsNjumJdG7c4bOZuu5LRfqA4OA=
X-Received: by 2002:a17:903:350c:b0:2f0:b56f:d865 with SMTP id d9443c01a7336-2f42c54e7dbmr52490935ad.31.1796869290100;
        Wed, 09 Dec 2026 18:21:30 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3dcc3fsm28243715ad.43.2026.12.09.18.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:21:29 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
	by twhmp6px (Postfix) with ESMTPS id 266BD4163B7C;
	Thu, 10 Dec 2026 10:21:27 +0800 (CST)
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Alvin Zhou <alvinzhou@mxic.com.tw>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] mtd: spi-nor: Ignore octal PP bits on < JESD216F
Date: Thu, 10 Dec 2026 10:21:19 +0800
Message-Id: <20261210022119.337822-1-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203154644.144198-1-paul.cercueil@bootlin.com>
References: <20261203154644.144198-1-paul.cercueil@bootlin.com>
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

Hi Paul,

On Thu, Dec 03, 2026 at 04:46:44PM +0100, Paul Cercueil wrote:
> Octal page program support was added in JESD216F. Before that, the bits
> were marked as reserved.

As far as I can see, the 1-1-8 (84h) and 1-8-8 (8Eh) page program bits
of the 4BAIT 1st DWORD (bits 23 and 24) are already defined in
JESD216C, not only from JESD216F. Our JESD216D parts describe them in
their datasheets too.

With < JESD216F, parts that do support octal page program would lose
it. Could the check be < JESD216C (minor 7) instead? That would still
cover the case I reported, the MX25U51245G is at SFDP 1.6 (JESD216B)
with these bits reserved and set to 1.

Thanks,
Cheng Ming Lin
