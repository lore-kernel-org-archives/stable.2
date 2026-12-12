Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069590;
	b=L6xaepC5muqbTEl+eXTpTpUl+f4CnqpqfNjKrL5OnaEYGl4RHvJlkOesNtQN7nAo2Yzo
	 y+FmEX3FZwVxNryh5dH28zaDpE92zDdJjLpBFvru1Kv5BVzP9sj/C/HtOszluookC6sXf
	 8KOgPgCGCE/wFV/YErKrPHyHlcrKgQBbf3TaTtf5jO2aaJiE/blBYFDDJYzsiZ1Bzofmx
	 o06JC3t/+PdS/Pyv6CmGP9CWAvDHEouZhGUT18IRChRkqltVRUG6bc0SnDZHZDUrk5Vee
	 lcCDDgY8kWou5bukLKBmSQ+/vI/qoG4OIOYmTDLa7A9b1CBNI2RxJ2JzxF/YAOSKQkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sEQh5bzbd5J3peMFpcQFiNlUO6AniD75a+qvEAe9q7w=;
	b=C7s1x9HqT3ti1bfhiShruhalgqaq98faR92bVj5ltqza5vLF7+ol70trzwcvmTgvucbA
	 HvivPib+A5mCBIpHvI/BPWfI58Srxgf+4oVn1dRsG0NDeuSwWg+BvbcppoyuUwftLH5uD
	 MfscClCGMdGfbRxw2JWAfIZN7hrwLsXgeidODucAigfgvVq4OTOXFE0dHL/9g3fyVxWm3
	 A2DkxB88y+m3gse0bDadTAvScQq/AygETLtPQL3yBUuS1tijgOfiwSbIr3tow/nB/QL0X
	 Oep+sylZOaqTafVQ2UGAf6U4rb/Dk1YBK+xGJ5O3Fbgjpy4P++fYUTXxVcFY6CzhpeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPjhI5SY;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C472606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 09:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C472606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPjhI5SY
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso3686658c88.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 01:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069589; x=1797674389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sEQh5bzbd5J3peMFpcQFiNlUO6AniD75a+qvEAe9q7w=;
        b=zPjhI5SYaQuYJirK1602rmbOjyeIMM2zqqK2CtyX8tuIkQAoBqwfF4+2ggCIg0AaV5
         bj2TBBaC7VlIH0CUprJxhbsvo0xd4LovVV9I8t03Itw8WTSkLYl4H6+kj7M55MOzDHwQ
         t7C/EyyNyfSq8OfVbYm0h8gPej5E3kPnTP0GGJYpNOFd5sOtTeQCX9Lh3tjQBjM8EbLn
         hHyykOsUR3wHI8viSJBKvRB95dx2WcUYetFAS29GHIgmNul15yy426LHUkz1jNXuRSXS
         EsANBr8GAsJm1KLVfsRRm46UOvd0BhtcxCJD7QjTOy5j0iLhalSTNb+9VI1RX4+QnMyk
         OtcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069589; x=1797674389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sEQh5bzbd5J3peMFpcQFiNlUO6AniD75a+qvEAe9q7w=;
        b=u01Ati5WXlIiDao19avPTiazyrS4yoDCf851ea0mm5sp7/5+zt20HJCnWHTIx37Iqg
         4Q9Z/FGcs26rwysOLb3EjTkZSEzojAuBlPqGfhXVS/QH+w7cJN90ht2OpPyTKCW8fxCO
         9XvscgBDgiIgbRLd63U4eCr99ZS8OwJopDbKbdaJsA8UwuUz70XhV4y02lj93CVLms3S
         b1NBjogpXzFF2jSM2nuBdMf4eyQ82o7xICyuPPl5CGFDseUMYEzshV42u1r/tHbB1gmM
         PuyDfzICNrsZy0xiL/e6JUu+j2H2BRSVZWFuUlyHTPGl1gEjMhiV9zwCghCKOepnlacI
         8kJA==
X-Forwarded-Encrypted: i=1; AL+hErFz/oaHynYiD3I9jixocVypJ3+DiudigbuOZzzGq1nyRyWkYqWPJgO6YzoVVVxD4D/dyr2feJo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xMgoGqmQUOukBNcGKUJAK5kmL7QPzuFuP/pqeGy8NtuXfBhKF
	THJaZ4CXHeePZBGPZaFfp1R53HC5FfAmMV7r5/7NR95EzWvGToMISh8d
X-Gm-Gg: AZFdTZfl/sQErQaU1AsSq74G/GhaEVlh3dlNl3CrEFshWoG1+FeJFymPNJnWBD20cdR
	eIv9kdjv8MaxqoXiv94fcFKwlz+OmFwz+aPbx32yIKRjOp7IZEI9d3McIeVxvPw33NYtYgakeAi
	19o87xDczrJ9o7WVm1j3P1QAOJWOt+NBjD8qithPnDBOyr5do8RZ0r/gvX0Ac5t7taV70SIymzO
	tmywQ9CY4M94NP3cC5lw5K9YbfaDSrMlrT2cQ8ne2T3VRNEYlG0RHOJ8bpmPJOX9o1hw86NoxIp
	aveJoQaNRYEnfDbZU/WlOuzRwIAWLvRe+NVDlfOIhqaasjz4fDJJ6PDaEvExrRMrG7QaDzni17t
	FJhPleVSedcej28rto7XG9x+PS2UJVbqctiBILtXkAl4DoFyTb4SioZ9FNF3g3aww8xXevv8rgJ
	Pg0/KiQ3deGHa85rwDnIhenjzc4/QYrrUAi6LoZKuPjKrJ3lKW0ObrdMHjKKEzOBiG5P0abtELq
	QwIyElcZElvfazNJK7RL+fhkb4PZ93dd3d6O2xp/6oFb48GyzNjLKBqh9/PlQy+HQBwK1ZuBNiU
	K76ei7Zg7hf2uawmoN61lqcp8qlj4z5bXe3iBUAJ
X-Received: by 2002:a05:701a:cc41:20b0:1b5:ff72:bf58 with SMTP id a92af1059eb24-1b621bdb00bmr935102c88.28.1797069589482;
        Sat, 12 Dec 2026 01:59:49 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62212396esm4619395c88.5.2026.12.12.01.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:59:49 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
	gregkh@linuxfoundation.org,
	nkapron@google.com,
	ruslan.bilovol@gmail.com,
	pavel.hofman@ivitera.com,
	linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 6/6] usb: gadget: f_uac1: fix feature unit and AC header descriptor leak
Date: Sat, 12 Dec 2026 09:59:18 +0000
Message-ID: <20261212095918.113346-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAGEkeHf4vACSvKFeMp5eS+Jj1hz_FxMfYqtvd94TcYQ=DphodA@mail.gmail.com>
References: <CAGEkeHf4vACSvKFeMp5eS+Jj1hz_FxMfYqtvd94TcYQ=DphodA@mail.gmail.com>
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

On Fri, 11 Dec 2026 06:12:48 -0800, Hungyu Lin wrote:
> Does this part also fix:
>         https://syzkaller.appspot.com/bug?extid=debc5c305403f180c01c

Yes. That report is the f_audio_ss_desc entry pointing at the
file-scope ac_header_desc pointer instead of a descriptor, which this
patch removes.

#syz test is currently disabled, so I ran the syzbot C reproducer
locally on next-20261127 (arm64, QEMU, KASAN, usbip-vudc):

  - without the series: BUG: KASAN: global-out-of-bounds in
    usb_copy_descriptors, from f_audio_bind(), on ac_header_desc
  - with the series: no KASAN report after 60 seconds of the
    reproducer looping

Thanks,
Vineet
