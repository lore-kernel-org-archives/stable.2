Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493225;
	b=1he5fRP0QbzVZ6RLwU8Nj+SEhhaZ+280hVQaUJn8Op0s++JF1d4aXaTWQa5DxxYeU4Qz
	 Hg8rai5k/acE9Kemesgi6scJ4jLcnp28BYyHO5viSo2rZYNj/BMe7WyxAVDedW1qBlU8F
	 4OY9awU+4M6QhF8oEV9v91TLibPT7EoJ5LNtcgxPpJSEAgSp1v7JP7CjBCGH7M06fJbnp
	 ShscK5JJh//puTaBT+KuQmn3QYPRHAbgopFWB02lTriisJT+k3JYusaftg9M7q2MGCRF7
	 9VxSPjmKF5adqeFnoZjJwp9gjXX91N8wMHCY4+FBONO6sKksv9hbCTOR8xYOp+8FjUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=bBec9mQJoTaVX0LpAg9ki9ztXYk+aPhJkvMnLcinZ+U=;
	b=DoZ7wuxvFqc9UrgKmG+W9aX2gSotKeFXDFCTd9q242ELRGJ6k3/cnw30BQXmRSzPrW9J
	 INzuAsZsgJQb/vtUJjcexUg8nJe9rtOH9iwYnrGIzKJ+iJZkUM6Jq2gGEAgmPjgfB67/V
	 de+GDMtpe64vFW93bgIfWfgfMAJwYqL+aYNxvvP1Y+2dMy+Nx+Crqt5EhyvtcGGJ7X2cB
	 DSYPndylRpzKQrGu8CITRvPewlV4Pi9/mQlw3JDXLpufxWycirH7mt6Fg5sRqKm5Caz8j
	 V2OVFucHbnhbE/uBfstV0x8C2kEgYttnVzJetH7oeQh6vFoMZKh/8SbeCLwoohsEUKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3Pto2Fq;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FA9606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7FA9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3Pto2Fq
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f52b18e736so3442565ad.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493224; x=1798098024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bBec9mQJoTaVX0LpAg9ki9ztXYk+aPhJkvMnLcinZ+U=;
        b=g3Pto2Fq00BmJjMTeNOM1nN6o8kY3FtNixvCP2fuafX9p3AnRrs3HdBJKoT1+L7qqS
         CZ7ILt37DqAwM/AbFk7O6pbBNSLxgEBnrFC18adSu1l+pD1ZbGI4auFvF2X2CYLQWOFm
         FtT/4YHkc+OdSPREmiyMGpDGBRV11irgsM2ZiM1MW26+1qpwX5sAJiSs0c/o7MPj1/aV
         PXlXfjCjUypIv4z8yQ/4f2rG/WapCcIsxI0TCBIqdLB4k5WynRI7HMeRdjbTZPZLN9Z7
         7O2u3rNOfkSiwMM6CtJgzcVVWelGl/j9pwLfufWOjY6InSROWtuUJVnwIbvPsKtHVFAX
         TR8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493224; x=1798098024;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bBec9mQJoTaVX0LpAg9ki9ztXYk+aPhJkvMnLcinZ+U=;
        b=Ph8xf0xwXsJntakioo/fINQElrkHBw7QcqKofoB8uuIiYePxsV7OqTt5uuunvJ50O+
         ajfRLxh9zbcWgoJdFhzBLbrLhM9rVOCMzPV4wtju6aC8kHEs3hUIhp/WWZh7uduyTn+k
         UzlWvtKr9/fTLIF8WYIHf8gPWu9zua75NPWrybN+DlJUMkWoHDKsM0CYu2V/7kUT2Qcf
         Iyv/idrG9qNjeup1hNJFVF3Mk33Q5XFfVEG/Hq5y4IQFf9I5ccaHXFj7nPFvVxQUhRno
         JVqiSHub76cqk/rfLhMqqWCFEcXTALbqsuHZL+mVHXic9xRl68rlx6flQOAekLozXQfU
         R7xQ==
X-Forwarded-Encrypted: i=1; AL+hErE7gOGtoXgtkirQRwvFLSWZsvg5RTWEwRt7Bv0A0VgqvlEtMN00o2+N5kojKDwHgQtwtS9V7MU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvRK8+YtYVQrNmNKNQRLUTRiRPuVvfQUqQVwnO8ZdVRKIK6cUi
	rjkYmIoH3aSnPhyIJA2wGVv2GUEt2rtVZU29GxJmC4WaaG/nxYLqKIxw
X-Gm-Gg: AZFdTZegILqbon1KjUGPyi3HWUo8C0EItNWd9C0pvOvvAt/hjSkO7No+JKc6PxzsxQE
	fC25cppSJR8FOHcHadNAX++AfWs7OZRuNg78inmHWUh7+cwtlR79kGBsg9OydJqHspZ/CtZYM52
	RN8W9G2sGQrzyOtut2t3BwqJkKhTXvKQhu/GJMlZFxDPX3+zGNf8nkZOh+biC4H4KrIPCnBrBUz
	BCClL9K6/cq0LCzy4/mUyWGF46aBFV9wKD7tlBC/54F1ozM54WMmo4xbIS/QAgR2p+EiMbROR7I
	uoHR/SbribvZrQKz8SOULtl2dlegDyvblibGdDNIv5bauozB8zlCSWqenq5cWiIJW9VmkXm6tX8
	m6HP/eGxO6SPEEC7NQGdN4wavH3HHGCKDOwRiI8d0/PELmAGWqvvz48xVDbsRR4k/Pvh1IITXMM
	sk4mQUVG5VqbFDLLBsZxyCGqjm7E/hiIfZFE12Sc8CAgGlJRGSnhJt+6rbW5ViYoNQva96AZ+bb
	CjaG+NjnZMGS/RmSR8TKnl25SBCbxbhA+F8HZU/Ew/fFkFRDNkjSXhqQKBvSFFMnfXhCLEphtST
	XgoVetZzRAkPbOG3yL4ugIaEeQZoKKvoFyvtPpLx3TYihFoTErISKqv5auToeAOPaFgaCzJy6Jc
	49ADaub4oq3xtu2mVmovpS5R+J53sF/UI1UPgqQJL2a8SKmY=
X-Received: by 2002:a17:903:3248:b0:2f5:1b84:b241 with SMTP id d9443c01a7336-2f548ff24a2mr10167485ad.56.1797493223961;
        Wed, 16 Dec 2026 23:40:23 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm73163855ad.31.2026.12.16.23.40.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:40:23 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Drew Fustini <fustini@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>,
	Michal Wilczynski <m.wilczynski@samsung.com>,
	=?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	Elle Rhumsaa <elle@weathered-steel.dev>
Cc: linux-riscv@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] pwm: th1520: choose polarity from rounded cycle counts
Date: Thu, 17 Dec 2026 15:39:45 +0800
Message-ID: <20261217-batch4-work-v1-2-aace55174d80@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v1-0-aace55174d80@gmail.com>
References: <20261217-batch4-work-v1-0-aace55174d80@gmail.com>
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
inverted polarity from the requested nanoseconds produces a 2000 ns
offset after rounding. The callback returns status zero even though the
offset grew. A duty shorter than one clock cycle can also produce an
offset equal to the period, which is an invalid waveform.

Select inverted polarity only when the rounded duty and offset cycles
reach the rounded period. Otherwise use an offset of zero so that the
reported offset remains within the requested value.

Fixes: e03724aac758 ("pwm: Add Rust driver for T-HEAD TH1520 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/pwm/pwm_th1520.rs | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/pwm/pwm_th1520.rs b/drivers/pwm/pwm_th1520.rs
index 1c05df338e43..3ea0c2e6e578 100644
--- a/drivers/pwm/pwm_th1520.rs
+++ b/drivers/pwm/pwm_th1520.rs
@@ -139,12 +139,18 @@ fn round_waveform_tohw(
         }
 
         let mut duty_cycles = ns_to_cycles(wf.duty_length_ns, rate_hz).min(u64::from(u32::MAX));
+        let offset_cycles = ns_to_cycles(wf.duty_offset_ns, rate_hz).min(u64::from(u32::MAX));
 
         let mut ctrl_val = TH1520_PWM_CONTINUOUS_MODE;
 
-        let is_inversed = wf.duty_length_ns > 0
-            && wf.duty_offset_ns > 0
-            && wf.duty_offset_ns >= wf.period_length_ns.saturating_sub(wf.duty_length_ns);
+        // Select the hardware polarity from the rounded cycle counts, not from
+        // the requested nanoseconds: truncation during the conversion can make
+        // `duty_cycles + offset_cycles < period_cycles` even when
+        // `duty_length_ns + duty_offset_ns >= period_length_ns`. Choosing
+        // inverted polarity in that case would round the reported offset up
+        // above the requested value, violating the PWM rounding contract.
+        let is_inversed =
+            duty_cycles > 0 && offset_cycles > 0 && duty_cycles + offset_cycles >= period_cycles;
         if is_inversed {
             duty_cycles = period_cycles - duty_cycles;
         } else {

-- 
2.43.0

