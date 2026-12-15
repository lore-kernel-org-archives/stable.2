Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324539;
	b=hmwkMkcROcYBzLjRBmRoDRZE8/Cxz0kwqbQGX2hzUpr0qgeNNWI2P/Ko5pcFyyFbUMHh
	 9/tsWn635+4twBjvwKlmonyYpEZHsJI3t+IZtk+qpnvY4x07pSyMd+Mfy/7iDtf5FFGCY
	 lwe8w6nTqhpPWN0Zf1wZRha5bso9368RBp6Qteonja1WReGIE+T9dD1trwfC5LuulXFwa
	 PGC0mK8sU+kGD/UJDlWWTli25ukwJqwiIY5VbM4quQC2BOozZRHRiMBdXL5g+O+zzaFJD
	 E0lzeDLoK4iitDMMm9ZJbXbz1RISSgfYZMNtRSYHccvHFhtdyx4z3LkXK5QG1m2+/wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=c1j2tVBhM9C3W+AJHx6ZVm8QjFpzYJZ2I2qz4vgqxjk=;
	b=ESYjmTQalIPt9J+DmH4jsunlfIzWLCDJOga7HVHWZJsUhJ9xhj9PvK9QzhE53x/dD9WK
	 BU92ksrBcj8Vk6HAF+3s9j1aRd+sfBdItZ5lMUkJRrJ+EOVLNIM1A3sbbWRDdjOeU1bKH
	 S1t45v1wFjLvcBoy+te55mGpo87PLSU7fiXB2MroGHxRavu/jVF3spUAN1+ulU/BCBfgd
	 R/3mBuv+t5cYKRPPLaW1B6ZwEXM74vpqZWzV85hclcUJAcFWPuYsyAImGAVcNwwsg7c0Y
	 0xZqBwidt68yVLfocazco1v0biibaPAqwCN0eYnJnT1gq4nSqpeaKTEZIdy1v7kFrSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDVKxkZw;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF469606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF469606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDVKxkZw
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so203054a91.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 00:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324538; x=1797929338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c1j2tVBhM9C3W+AJHx6ZVm8QjFpzYJZ2I2qz4vgqxjk=;
        b=xDVKxkZwJ+aVjmaffdIDc+v5sE1iSQ5uyVDkulYVvfkYFHQujyhJMINXf5YYip/Fns
         HQA4CYkPfYADOiYzlvOO3YVhARG52GcR5W+P3PzUv1fR7D9mLYtACYKX7ihyTniolvHP
         wRukD6w6Kcapw8Fb7LtYg7keimNaMpNf1jCGt1pZnGFBQaEQc40UWqLDm82K4vf0b6q+
         HpQjMCBy307SSVwwbjS9bPaXhzK+KldzjeyXVI+YtQl2zqRlDMKn/y8khzXCMlYf3Z7b
         MJAnwBkoAejcze5iR4vXH0bNKbQkXAT8IQRLEL3ramhQbjG1IRd/edcQvMVqCUKFCBP0
         f2cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324538; x=1797929338;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c1j2tVBhM9C3W+AJHx6ZVm8QjFpzYJZ2I2qz4vgqxjk=;
        b=1Sd9aEbRr/1o5TMKkjtCxDrRRSn996iYuYkyDRcokgfTYW3IYojGSQvdpCgG1KnNN1
         2MSRIcsiE5zhQxbXuWUo6KcjF7/vgttI3l5Y9NsuKXaL752TRNAhgV0M7PJy7McQ/1gv
         J+ZnD8g7DrAqUl2bswtCjOV65s7zwokhKr4yebNJ0XzeK9tpz9rPnmcJT+atFlzJAhD0
         AoTsNHy4ejvm5Psy+XysTnilpkv3dTAIn2GJzknwesiFeW1LeylJHHZasNcv7vPJKolQ
         xZWXQHy5NrDRcFWCtEGQn23gqKjBtAaItbibND0wY2ANse7J8AgMdQLtddtRNKRERJW7
         OF0Q==
X-Forwarded-Encrypted: i=1; AL+hErGVRHaKVTIRPGhw0oDEW+IfQcGV2YS69AZY5b17/jrvQxFShx/LUFWdHbIM6T61jIfl1eFBj9s=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9mTHRPF+e5Bp/GwD1zUObaKU5TQHN3YcKNd8QF61sc+R93ogD
	cvqx2ej3HLbFx9CHB727P7PYe37yMiRsKn3UIlFODXZH1k4J4UVA5nDr
X-Gm-Gg: AZFdTZfNaR3t2gqv/wBx4eGgIwtbUH0uSJXOwwdoW+X8VrYFlGkBOeHbExgv6neVTlp
	2ZjZpgYtJ9+K3pCgafXdtkAwm5C/g7ArVGt+kiV+f6WCffQUUG+DOATHPsEfnUpxks8ZBZYN1q9
	PvwkPoc2EipnNlYi/AUnrsyUJtBsnOH37cDLL6Thc9KlKtNuuuXbzbm2glfIy0+EQYgx+jjga7/
	qrczjgOi4y5wOj+DnoSVFeQ1QzPp9x/qg8EnhkQ3A6MTxMwdfqxEpJoD3bhNIrYc1H57Uj9Ph5U
	bfB0JipJRX5bCPxDFeGNLNMsipGyEDSsACirjPiqpjc/PpUNYYGhAp98lpPvr5eULspJ3w4sy1L
	54/RxHt9tXXfumRnAfsh7kY2uDz2KCcVTfVxLd7645XsnV4XeIVmxGET/Zo4z5dGfw88wpgtFqu
	i7EZV7D+J+YsUSICFsFqZwr3KPNtcfDP/39xBbUomdHIu0K+XahoEpxb5rukvkxsXz2vHno+rVt
	r90S/J33tWKl3sgQZMppA3e/FZlLjsGElitlnk5tafYopyK5VW/C/XJVgvH4TOCKy5/2Cz2bhgh
	NLRu/ENpbYmGWbNHruKvnYybLXWDMAkGEZ0u0GeZ3zDG/nYfG8iz2cUgTZA=
X-Received: by 2002:a17:90b:57c8:b0:3b4:fcba:8c57 with SMTP id 98e67ed59e1d1-3b8e9fd894bmr6709005a91.20.1797324538145;
        Tue, 15 Dec 2026 00:48:58 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d79cdsm2497460a91.4.2026.12.15.00.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:48:57 -0800 (PST)
From: Shuoqi Yu <yusq77@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Lyude Paul <lyude@redhat.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>
Cc: FUJITA Tomonori <fujita.tomonori@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	rust-for-linux@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	John Stultz <jstultz@google.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>,
	stable@vger.kernel.org,
	Franklin-Qi <yusq77@gmail.com>
Subject: [PATCH v6 0/2] rust: time: keep Instant invariant when adding/subtracting Delta
Date: Tue, 15 Dec 2026 16:48:38 +0800
Message-ID: <cover.1797301594.git.yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

From: Franklin-Qi <yusq77@gmail.com>

Hi Andreas, Miguel, Tomonori,

This is v6 of the Instant + Delta invariant series.

v5: https://lore.kernel.org/rust-for-linux/20261208075225.10280-1-yusq77@gmail.com/
v4: https://lore.kernel.org/rust-for-linux/20261204083408.229840-1-yusq77@gmail.com/
v3: https://lore.kernel.org/rust-for-linux/20261203092101.63850-1-yusq77@gmail.com/

Changes in v6:
- Add #[track_caller] on Instant±Delta add()/sub() so overflow panics
  report the call site, not only from_checked() (Tomonori on v5 1/2).
- Format/send the series with --thread=shallow so 1/2 and 2/2 stay
  In-Reply-To the cover letter (Andreas on v5 0/2).

Tested:
- LLVM=1 rust/kernel.o with CONFIG_RUST_OVERFLOW_CHECKS=n and =y.

Shuoqi Yu

Shuoqi Yu (2):
  rust: time: keep Instant invariant when adding/subtracting Delta
  rust: time: add KUnit tests for Instant Delta clamping

 rust/kernel/time.rs | 132 ++++++++++++++++++++++++++++++++++++--------
 1 file changed, 108 insertions(+), 24 deletions(-)

-- 
2.55.0

