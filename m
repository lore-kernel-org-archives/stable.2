Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499947;
	b=edu2pOQOY5RNVhKT3rThtDCrFdmx/BiPG9LlLspXBrTi9PIOIo2cSbZRrCmUVGXXKhgE
	 0+SaCrPEaSV2QUhFBnKbDAQjNVv5QowwJ1qdrLxgH+xqHdXmOzMpN64YJ0Gt9BZB8T1n+
	 wmd114Q9cmOZJTrhK4KHpLrXFzPoYpMOMk8dF/E5EfkMGeKPgFxKH/hbdzqGGmS8Agh73
	 XvZiqBuneONURYBhRz2MntmS3PTvFS1/xUZi5W2L+GN5Hmy32z3icjLkQIJTRBSFNJ7LG
	 UJkYGl1/v2VUiQ5nAAUnWY6SsOCDoe6lWUvEUSm/JGp0oiN2dPaZPUN2LTVaIEfHNwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=xsX8ir+H+ngd45VO+JZb5rWY4NrciaD+V6J5WWRimzo=;
	b=esubDufPhmeyG/nld3afrj6OGnKcCgz5R6vMdUBa38jeIVxzaiC/3kCpQCgXHSsl9cZU
	 1mATxoSXNtY7g7VNGKDWwzlYedO1k5aCakxj8czqKgW+SD/4qieaTQJlPblbliBklIIwE
	 RZptaAo35EPuVso25fdpwf5qHKDU+qSLjKXcPk/JUlnDHgu86NFlaZyfK5GWSQWyqzriS
	 piMmg6Zbic4JCpuipW+H5dCK0PhkQONkp2Zn/zornnNWdarhOQHI2oIjreVHzRY5iYkiE
	 Il0PDpqmY7jOrRejA8sDI1qeHZewPuBX7bYBUDKlQC6Dufovprydahli5+m/ZeokKkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsR+3nNM;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 689F1606A332
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 689F1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsR+3nNM
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f052ae3c86so3222255ad.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499947; x=1798104747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xsX8ir+H+ngd45VO+JZb5rWY4NrciaD+V6J5WWRimzo=;
        b=OsR+3nNMbEoaCyU/L3fqvwFBIGths0O3mOivtZRH/L014+MgF3TttYkswHh+HDRfhp
         LhJ7uKBPhccShdNpDubiYoXDoYCkpN1xrbmCMANfTQqGXQXW/eKuAIGWrBPjhEBD/Ons
         TcRdzuc0L2lOChkQFX2RFyvfs5BD6yMSoCGVd4NN0TeuPwd9suB/WZc5fAk9TK9S8n9A
         wlQESlbnuYcOWR41JPYTfB24IfGAcgfaC4gJxhkwJwHs5Olw+KgdB5NhTmWrp23risQE
         zjmF0xiHJdbHWTfBO6tVnX8lbZeBYLEpreV25mrtMD7bk/XwjbStXoSD56xpJ7O2gvzJ
         kltA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499947; x=1798104747;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xsX8ir+H+ngd45VO+JZb5rWY4NrciaD+V6J5WWRimzo=;
        b=L2Brj3435bLo7cQQDN8QZF3+8Npnz2FppkF67/4KnQfcncwoINbr1qJIvDLqdb1Jp5
         TrJ470U00dy7n7jHGpAwqxwlAEvKkk/XbflWlOK3ORaeUXS4C9fsOtPR5MZ79UCk/wLJ
         /+n2rd+osvOuZj0aypA26USpz84DS+IfXsgrsEfOlgVmKpuscka/Pg32jhzwSdn/gSlJ
         bIx5dYMxk4500jQbWoi3kivR5eS/YuPo9ZHm44fT4j2BPlfYlzWWpz1jsMdyxiR5Ozdu
         v1IaQZ8kEL780L7nNEc6E0msklFX+ZboDApkJirey5IrRIdCnMbJsS0uf7ebF4Xswg0T
         LU/w==
X-Forwarded-Encrypted: i=1; AL+hErHeul6/n+AWsvaiu4auUvP5LPwthwcPajRT8+in5TMab7jjJRfGUBMH+1kIMqtbVflEEFqk+TE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFzfyBLMirUbpxBh3Kxq3buvHDQwKbUCoKwl+eiT/3Cx6V0TRr
	LU7MtAKCbesoOiZhkmW7jz6EtqTB2wtOwmhEqVHYvXY/KcEijNAxfnqE
X-Gm-Gg: AZFdTZcf5g34RRNuLvvmq1fI0ydBCcbpPStRP26eRHDVOqNCgP5jJ/FvIvWz5CTHeOT
	oGr016o8YbilqgN+u0lC4VXaUrKmHWutlMJb98AEE7EMaVSrPXMrI/8iLCGhYzLDRn+HMd6Q2SR
	f3q+J17XiQv9AsYRRpuZEq2WxHGJYKlgxYHYuE7ytwtisvjEepfGGMU5t+dbkB3VUfTjDvg0QyJ
	rrisjbUWMWx5A042pKLUQGiiqL9VFByGEl6JCcwJUGsGqcwatnuNppBI/alt5i00vPqB7bjcIB/
	t+rxJU/vMpsx5OFd75nblOpA/wpgukuGiL+Nd9+y/+LLcRdxGm4Bd1FAIBzz37adjrMXQdpO2vN
	r8hKDOICQN5fHMDiPrZ9Gv/8x9uhVtn4x0Deu+IV1+qUSYMTfIjglMOzOAme4t0RA/pWWZJA9XU
	epfrzU80TttLWj7BY2QyNmKwsf+kq1TXGqWx/LAOGvwXLZ/BCgHzM/AZRqXuk2J3ngPJzRJobwv
	UKjDnh2E+TAyalBzIFSSm7rSXpOMeUIwZf6l0vz3eM+1EprcApQd0f6iqjjbPBvP8CKn6+nzRQw
	Tfj0WVqyGiWAYf10uaHxxK96AVDhjUV1Auh2OClRGJRCugbaaokRxfDu+WNFrGb1M3cUgDAuOxe
	2XKE8Kk8cauNWR3t7DH1NM+3/QBrDgAqBKRTJ00PXJbkRsn0=
X-Received: by 2002:a17:903:2350:b0:2f5:3d6:8756 with SMTP id d9443c01a7336-2f548ed8e96mr13018655ad.51.1797499946676;
        Thu, 17 Dec 2026 01:32:26 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5332fc90bsm31823015ad.21.2026.12.17.01.32.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:32:26 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Michal Wilczynski <m.wilczynski@samsung.com>,
	=?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>,
	Benno Lossin <lossin@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	Elle Rhumsaa <elle@weathered-steel.dev>,
	linux-riscv@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] pwm: th1520: choose polarity from rounded cycle counts
Date: Thu, 17 Dec 2026 17:31:38 +0800
Message-ID: <20261217-batch4-work-v2-2-41a94471a302@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v2-0-41a94471a302@gmail.com>
References: <20261217-batch4-work-v2-0-41a94471a302@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

For a 3000 ns period, 1500 ns duty and 1500 ns offset at 1 MHz, selecting
inverted polarity from requested nanoseconds produces a 2000 ns offset
after rounding. The callback reports success even though the offset grew.

Select the initial polarity from rounded cycle counts and require the
rounded high time to be strictly below the period before selecting an
inverted nonconstant waveform. Saturated counts must not turn a full-duty
request into an inverted zero first-phase value. Already started channels
retain the polarity used by the rounding and write paths.

Fixes: e03724aac758 ("pwm: Add Rust driver for T-HEAD TH1520 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/pwm/pwm_th1520.rs | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/pwm/pwm_th1520.rs b/drivers/pwm/pwm_th1520.rs
index 020b4eb1a674..64af5b093bd0 100644
--- a/drivers/pwm/pwm_th1520.rs
+++ b/drivers/pwm/pwm_th1520.rs
@@ -148,6 +148,7 @@ fn round_waveform_tohw(
         }
 
         let mut duty_cycles = ns_to_cycles(wf.duty_length_ns, rate_hz).min(u64::from(u32::MAX));
+        let offset_cycles = ns_to_cycles(wf.duty_offset_ns, rate_hz).min(u64::from(u32::MAX));
 
         let mut ctrl_val = TH1520_PWM_CONTINUOUS_MODE;
 
@@ -157,9 +158,10 @@ fn round_waveform_tohw(
         let is_inversed = if channel.started {
             channel.inverted
         } else {
-            wf.duty_length_ns > 0
-                && wf.duty_offset_ns > 0
-                && wf.duty_offset_ns >= wf.period_length_ns.saturating_sub(wf.duty_length_ns)
+            duty_cycles > 0
+                && duty_cycles < period_cycles
+                && offset_cycles > 0
+                && duty_cycles + offset_cycles >= period_cycles
         };
         if is_inversed {
             duty_cycles = period_cycles - duty_cycles;

-- 
2.43.0

