Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373272;
	b=d/aFVNyxa8ux7NWqLiGrmozr2P5rfgkkTjCEMvMO21Sptsh46vkb/XTC0PKEFUO6nsgN
	 MjxRd8vDMdv3/GcA99+3Vk0tK4pFpXj0jEwcpbJptY2nEg072wLhvCKG05M5ukl/UoiG8
	 EuTnLnZemZakdgp7Iou1J0BPn2jNAxZlabgHRo3FSaK4WZyfgVgpBRNZxAJbYQ1G9XX4t
	 MDwMJY+p/iFzLW1HdDqA8g04B2FXZL89MfVzdxzyWClyCKeByYwn2csoVIlYhZ3WA+Cal
	 jcU7HIKhI4NlFWdWvbZ6Nfi2CXUIfJ8nohQBCLJpRO0Y8ZLNoHtEx86m7B1MXYbatOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EhE9HnkPmXgVynZPE7pWRNC5zyUOy8SrDl1C4CEHZzo=;
	b=PG0T2YVaYAx2mA/D66Sea9vhCTCDopx0IFgZtyad4bY/Epj8SzGHRSNW+G3ZA+IdQxIq
	 zmywT6Hjkyuuus16mFIIAFrodBfdh4vNuvtfpVC1F/TjPUMmZ4A0VvCMADVsXe/40rmoS
	 ZCVKirGBgm5eFKO9Awm/ayl7fLdt2eExGrTMlGGDNvbqLs+ORqr+Yw5mfm+ERqu+nN6/S
	 zbUaBxkZsIA0SRUdif0bramG5JQ8C21f4ZMBYkU8pXGMsusGghrqRkm9ywU8eMaZQ+1Bz
	 dMe1EakPzAPMQtR/PwIyWvdpCBP1wyRwBpQ+Un23G50Ubj4qprUCEnIGDiZGsvsiZdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTJ1hjHl;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CDE606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 08:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02CDE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTJ1hjHl
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so386727a91.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 00:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373271; x=1796978071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EhE9HnkPmXgVynZPE7pWRNC5zyUOy8SrDl1C4CEHZzo=;
        b=HTJ1hjHlHl89GoWGOLzvxqfoopbEGQWjjG0shsbzZ/gm/31yLK+jANXXLYUC50kgTt
         IbGhaozweyQUFu9PnXKwVLi907lIgvD1N2FVrNYJvWdf1iihemNUkU2i89iJ6MXBRI9M
         ruQbR486YhSFhfZHfGe/YGrIWXIRZW+3BB1vJVqNaMmqfjpN743ji4YK+AEf/iCTnBbf
         sJM9L2OmDgO96Zf30PYNr4/hnIggKr2yf0vS8ogp3ttBGZE7P5TJ/zj99ijVYHgG4lDG
         U2ryvFAT/UHkf3rAJxdWMViQatUICTeNt2fEUmAlXTQzRnm6xgw0x4FFe3W4GTi3uzen
         C4mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373271; x=1796978071;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EhE9HnkPmXgVynZPE7pWRNC5zyUOy8SrDl1C4CEHZzo=;
        b=Br1B0zUJT8NES3gWFEw5QxIpCvxWepjWv4vic63NBobbXm6k6LIafnIRgQDFtWfrm3
         rtubXLom04bJSyliDErcoFQrRcNkCVVz9tG1BvDMqol855mI7CksSd1droRbQOg+oalF
         XB+8WEYi9JXw45B7p1gV1LLplNpbpah0EuOf9z3/xpfMbq3XOxRzoqT7G+yPEeWERYkH
         djL3wQ0HmXpW7S1np1CVlpXxkQYur2Czqol83qkmM5fKqSXKhQtl+4AhFR4ZCFNjbfBP
         oh+1E0cGdCZYibGro3JoDyVPnqg966hzjFLsA8ygLZTrgmnpgih851lNKC0b0utBGBFP
         69Vg==
X-Forwarded-Encrypted: i=1; AL+hErHYuFhYafJrgAS+s6OPt2JT6tsdt5qgJGa3L2xcebx/2TAdNOLJ1QFLLHJC5Nhaeex8w2EpXdY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qnlK/TgugMrX4Zl3J8yaNYih4c8lT5BpqeCijKs81rJWZdI3K
	xnruAN7sA06zS6w9bReEMhcpE7OPktf+6v/z8FEqesDNknf49sd7/JYZ
X-Gm-Gg: AZFdTZchYkwMxzmNkGIiMTWqv3L8BR3eqCHzx3QZrKjJF4CUlpGiSheknpADc/0e86S
	ULudTSJkP68DoKGYdt/QZgbuGfcDPwZP2vwOdxojgnad0eTHajyPURXOSZ3vA6WGUPH3sESmpae
	fWv29E/Bou3Or0bFhM5qITdoJzTurj1RfmxzK4DQhzUitMsakCQ560pG8oTSxGGClcb6Tn5IVod
	bDCG50tNbTgJn70WZe/ht7LXk8wDivsbkAhJZ2gKKPaFCLzw1a/qqmn9Nlzm7QNaGOgWm+gKhyS
	67JtV/yNscW01bvCfPrxgGszeJKPtI/8JB81zvfKxInXmZpyMZZPgIU7gKGyM5Cbq5O025yQRwY
	o1h+ho+pv56DtLeAwC6kr9hWk+6HtLUAY3lbSDBG1snoaUjyhVEQXXdrGCe10QSAzQ4D0L9Y4lp
	CoQ32ZBzCBQKT/3BkCaZ3dK7xDOczUGgGQWn5rx+ZCJNrtQRcSsucKLMxagaoRN5D7jsIVzsd1Z
	z1Skr/syOM1lZx9E3gabfMz4G9bhKDFymec/2TXRqkOzjk83u5ft4pp1iQGAINXJ9C/QH93c8DH
	cM9JSJ/Aqi2nOSWYYShyqAmG7vluXe43oVz02w==
X-Received: by 2002:a17:90a:d646:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b5e0649444mr1151020a91.10.1796373270989;
        Fri, 04 Dec 2026 00:34:30 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de13b6c3sm1228586a91.0.2026.12.04.00.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:34:30 -0800 (PST)
From: Franklin-Qi <yusq77@gmail.com>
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
Subject: [PATCH v4 0/2] rust: time: keep Instant invariant when adding/subtracting Delta
Date: Fri,  4 Dec 2026 16:34:06 +0800
Message-ID: <20261204083408.229840-1-yusq77@gmail.com>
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
Content-Transfer-Encoding: 8bit

Hi Andreas, Miguel,

This is v4 of the Instant + Delta invariant series.

v3: https://lore.kernel.org/rust-for-linux/20261203092101.63850-1-yusq77@gmail.com/
v2: https://lore.kernel.org/rust-for-linux/20261202080227.898512-1-yusq77@gmail.com/

Changes in v4:
- Address Miguel's review of v3 2/2: restore Instant::from_ktime() with
  debug_assert!(ktime >= 0), and build the KUnit Instant fixtures through
  that constructor instead of writing the private fields directly.
- Add static_assert!(bindings::ktime_t::MAX == i64::MAX) in from_ktime().
  bindings::KTIME_MAX is not exported by bindgen today; ktime_t is s64 and
  KTIME_MAX is documented as i64::MAX, so this is the same upper-bound
  guarantee Miguel asked for.
- from_ktime() is only used by the time KUnit tests at the moment, so it
  carries expect(dead_code) when CONFIG_RUST_TIME_KUNIT_TEST is off (it was
  previously removed after HrTimer::expires() went away).

1/2 is unchanged from v3. 2/2 picks up the constructor change above.

Tested:
- CONFIG_RUST_OVERFLOW_CHECKS=n, CONFIG_RUST_TIME_KUNIT_TEST=y:
  rust_kernel_time: pass:12 fail:0 (includes the Instant clamp cases; one
  expected "clamping" warning on the above-KTIME_MAX path).

Franklin-Qi

Franklin-Qi (2):
  rust: time: keep Instant invariant when adding/subtracting Delta
  rust: time: add KUnit tests for Instant Delta clamping

 rust/kernel/time.rs | 176 +++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 156 insertions(+), 20 deletions(-)

-- 
2.55.0

