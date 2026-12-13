Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797188299;
	b=yvjolX+nKiQ0e2iv70Z3A4bcNSD8jZ236WIGA813vv+VRv8/PFDpBb+MeRlb0/161+GI
	 VkIXYaqCdMfHPqzgMqRNo8KWkTfXQ22Rlsn6a3qepmu+b2lI5HgJyRmeLZc4m4KcdJAO8
	 iTFWYn7JgZj/cLQrjf6YUmwgTgjz3azhJQNnn3ZPbRe972ebCm9Bw9R4RA2dhg1kyozm1
	 D2Az2bkbmY0ftUX4X5uJO3f9c3iDWeMsIC9eaerwu1NWaGKX46xhepdJdY/loX56W0YS2
	 FsqxJd0lXNFxvLQTZenB+Ry79QBeQ8/oaFa/WuZhcjppCb+4es+0V+QuhPxPakUocYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=a7d5lGm4OekhIOinHe4JNyy6sZXPdMRTfnXh9RsqGVY=;
	b=ZdeFaAL9A6LbZ4q97hSRMPF0j3GPm1CNvbFHq1yIgelxa4nXD2re2eDZUMg1XXd9OXZ1
	 3IsN2T20egKsE5RXadc4CGyytzb6KZ9JFVJ6cn8eXftcfU7b6Yrf/iRlGRWEjrI/OafqT
	 Y+NZFIO5DPRLJ5Sv3uGkO9+mqPDFuNKXcGAxO5R18axTWkeut2zbKdYr65vVB23d0bMw3
	 ee912OxXiS+Cj2gRMfgxawZhuEHUsRT+bvlLtQZO3qwHhmCwH9JONsxz3JrFETyc/Zwix
	 D0GumBNgW6i9RcmDUwG8q+Y4fdF7QhDaTSrN2qFP9rb71mwj3ZGVyQEO2RGoq6VnrjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UYofnmu/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FEC1606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 18:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FEC1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UYofnmu/
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so2867925a12.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 10:58:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797188298; cv=none;
        d=google.com; s=arc-20260327;
        b=anwz2iiuST/L+IIStrYiDHPbxyUSSDjEb5SalZEZjp0mBXf96mdpwCxWCGd1z3vm4/
         FVc8/5WMxFM92NvaogGrUXJyAI9oqU3qc/t76+VfpJTgFhaGmaG97jKwGCJO/soxtZpe
         gNHzuaPXpJ9zCjXVjkd1LvzIXcfZGOE3lqgioJ6rK2k6NKbPbSFJTpy9O1hvFmZwjt/u
         SDt8EJLvn7N/1rXH7ZFe3Y2pw8EqR6K29KrgqSGPIyNtT+toTPjCSAAzxt45pxTvCaMF
         zoEgfDSrZzrE24OeMbBZoWKF1yt3heZTpHmyZV6ljlaYbEuijtbvmPLUnEVdzlZU4mh/
         XfOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=a7d5lGm4OekhIOinHe4JNyy6sZXPdMRTfnXh9RsqGVY=;
        fh=rQPmVABRLor3eYGL4bqWf3EcfENpSvTbFx/gMeRcq/A=;
        b=rFb0X8OfLiaS5C/LW1dY+xVqUSXRUrsOHzNSAO3ECHGQqWYashMTl/o1itgJTA4k1j
         nlBrFGl9mBIWYzYU8eQIHN8MotgFHcAWgZLAcEfSm+la3A9wX1rDxyAJxzCAkkPnIpnl
         OEH+WmBMejaWFB8TabeiiUd7jRqPOcMB5ppbpC7XSh0uFLZ75hGE9wwlMUYSBJ2p3qNc
         kYFog2fpMGjDT7AKEXVPF069Qb+6FVEiPZ8/BeSPcBPB2WpxYQ6lhyNBC/dNFD9r740t
         HhFcStELlbunQ55n/zPDM3QXUG+s2pUPkNmmgtHQMjwpJym6qEXJ6RSXTeNKwOGT4LqZ
         cF/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188298; x=1797793098; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a7d5lGm4OekhIOinHe4JNyy6sZXPdMRTfnXh9RsqGVY=;
        b=UYofnmu/wZqoRdt0T6lJTDuARbNFyXBCb8fHqHK7f7wSITxxJAqoGq+8rT0IEu+ReL
         AIBKYUCpJEE9t3Yi02M22zrcu4jSSVwB5kWrwWS5WdNpdUz819O0ZjEPUsoh3EHFLFSd
         FRJDWs+By/FXVjgtphrxWnf95/AGqXV9pxRD77lcQKW8jYlj6ybSNOc4seU8YOFA2Zo9
         w6Vjl6dzK5BAEvg8ArV5brsipxvEPdbvyTj+Xo2N43xueNeo+yve1eB2KUhWvKBJEKSr
         bKEynWyHj3mHwoMjCMa/bBn48wtmEDAXFLxMCQE8PStggOt9lyG4Xk9gtajlPqiCYwX6
         +J9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188298; x=1797793098;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a7d5lGm4OekhIOinHe4JNyy6sZXPdMRTfnXh9RsqGVY=;
        b=WgYpiiTP7uu263u2WtlNlsgYvWMwIAO+aO8v9Ch23fId2U8cWtFsY0O4VMjdhMRj6t
         LqJxF1pgvUK/Elx5/mnInhbGrQslb8wnA3vixCMCiXECVWZydmn/6qaXD6CBe8hfL1rJ
         FBVX8gkVuY2ZTGfDzVOl9mCk7tdQdc0DghSF5jcDQ17MRlTjL/OQ0GA52+QMc521C/8M
         A5hbwNrwaEhNFmuMc/B6gCdj7VBweUNxBcb4EX6nJk9FBTChDAb/VKOGrCyiBGUMkhIq
         dRVj7evhW5PHpKo8HMwZiyT3K2e7RNvTxwZnDMbTXte/x1ePn1KES9bPd7Yt6E5XpkUm
         Oanw==
X-Forwarded-Encrypted: i=1; AL+hErF7TgmgHFEyo7tD98zDwpPPNAjBmB6UgBZJuVm7ENIl7kbuJXuT5Ym11daEIjqnuWibM7wAh8M=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9BiLq/lzu7aUI4z5v9ILiKY9v9QjYFx9k2GuwViqjpLXq0dC8
	4n2GXQbjR7sFOokE+dRmhy3cUSVJ7zEhaBqAjcAnNfTxcVwqVU4X/j106DMY4xYmUJFBa/jF2d8
	btWxg0wNJcra0vXQXTdwu2mrxrjiPZog=
X-Gm-Gg: AZFdTZdGxD4GwjoGFjq5AMat3s/3A1ZkrcClCztPndBNUAQEZE516XQwME5L83v39KI
	x0e/Kieu85BOZYXbD3dcWSlGEtwrcmheZp9ZtTpJMm/04osQAGr9rhshv7YXY1vCZyaZmOte4EQ
	o0ztm+/XXnGzRd+Bf9bKDKHH+Vv0aqdnx1mHuRGydadFSDAEVnlM0csDlSsJH/FnZ1gg8xQlt1h
	gMShn0IjcLlgoxb2FpQ9vv+aHIAWvHcAqm8Cn8NwwcwRt2gQAPNmIPhKp49AvSeRWDw78Oz2Nd8
	079wwnpnvxT9IbcMSYGcJFlb/NdRNt/3kwLQ6Nyx8Z1/qZsbElWYF8I4YzSjiKJfYVfj9SGBUKR
	Fglgv8vjzGlMPdEHtP/MjruZm6uZoD5RCCWi2IBPFWjRtNzgsGlEt1VwuQeI4gmRMhU0WUoOX0M
	MpokcUdPn+3siMF01LFPLV
X-Received: by 2002:a05:6402:1cc2:b0:6c3:7819:da0f with SMTP id
 4fb4d7f45d1cf-6c3c5ed24a0mr1807023a12.23.1797188297743; Sun, 13 Dec 2026
 10:58:17 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213161447.3225155-1-lee@kernel.org> <20261213161447.3225155-5-lee@kernel.org>
In-Reply-To: <20261213161447.3225155-5-lee@kernel.org>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Sun, 13 Dec 2026 23:58:06 +0500
X-Gm-Features: Aa3M54of3yJFI_GqSWjFzZdxdhZnSecVn9zWGM3miPe1aj2EjFjyPGBEVmp4DUA
Message-ID: <CADqcGBkFxApc2P82616un276zd4eAE4AF9u2+pG1fAKnzH4OFg@mail.gmail.com>
Subject: Re: [PATCH v2 04/10] platform/x86: hp-bioscfg: Avoid integer overflow
 in audit_log_entries_show()
To: Lee Jones <lee@kernel.org>
Cc: Jorge Lopez <jorge.lopez2@hp.com>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	=?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> -       if (count * LOG_ENTRY_SIZE > PAGE_SIZE)
> +       if (count > PAGE_SIZE / LOG_ENTRY_SIZE)
>                 return -EIO;

LOG_MAX_ENTRIES is 254, and the WMI entry numbers are documented as 1..254.
On a 4 KiB system this check still admits counts of 255 and 256; at
256, i + 1 wraps when stored in audit_log_buffer[0].
Suggestion: also bound the firmware count by LOG_MAX_ENTRIES.
The division check protects the sysfs buffer; this would enforce the
supported entry range.

Muhammad
