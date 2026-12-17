Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493214;
	b=isB+TSDB/h9PlhVzz6y7/PqmRf3kC8FJEopvMH8rj0PZ4ozQpSeLccXJDkSoX6padP05
	 xx5UCT3jryf2HsCY8cdOe/vAnqE+L9+kdPjLQjsVB8ZczwGUTZhHO46EfowcQ1oNyBCAK
	 4aYdOGXW6mxXI3/RLGhxmIG0K6Emsggj7Z/Km1dpCIP8yFS5Ca/EjDrcjJSRIwwjnyRNy
	 x1HXYLTjp3QcGOMQdoSpXCHMwQimCKsMKG+DXknpPUxATrzQOOs7gXSuzMXXZUptosOQE
	 Du9H6d1fM3VwzNZT4g2us9n6tehw5Sq8qwYcCMCEsOwsFAJnKE3qD9zwKuEA4+6IhPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=hF0AdGochiX0fuAkr/3SYfF8GOL6BHupCu7qrrNlA88=;
	b=eY5EG9TLRX0+XkF+rJtALEwqFhb3yDHt1xLP5oU4wstCA327ozGpilX3s+YlI0jo/BCC
	 RVx63nV7XfHoGQD+bUwhU97aybfHy+KGg7/1QwLgPYu7oMOWt1tNsR8lu1xoynAQ/I+H1
	 pmrNOOIBnd3M7t+fkBOCekOYZNUGeMsBu+jabUONv+X7rFX9gADhO02yesJ21tEcmYClq
	 f/uyNLgfKNmEB8as7o/wrheZV897akvVt3AqRkcnalxtWpSUDOLVeiVQN+NTYKCQ04dGl
	 b/SMYlCQhuNjktVTG3s3xqPkJ0mvyfDTbHzkkvUFLTsAv+Gi+wiv0HCssx+CCF7K97w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x09+dD44;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A50606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39A50606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x09+dD44
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f47a86637fso2768725ad.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493214; x=1798098014; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hF0AdGochiX0fuAkr/3SYfF8GOL6BHupCu7qrrNlA88=;
        b=x09+dD44Z7qAKRAHY0zMt1F3vusAeiq+I9oma4QQpQGoNHxHpQryalg/DsUkizqAmC
         N4LVWyjNKU5LltS9BA2Dp16S4/wIPxLhlHf5+5gBDo8EjahOtwjzbGYVxx1e1Yh57UDm
         VbMVswMUUO2tyPJAo60n2/UCl9UPi3DPig21Qf7SNUjbpis6ZocrqmnAMcCY26vdidBc
         FMyAtsBFbOFQ71F0+HNtYdrbh9UoAkwzbBCzHWQYTGTZKCSPs6cyugHX1Ig003/Km6Ec
         /058s9vCSMqDab8fOF4Tse4wKwJWw5uStMpRrvwqCmw5GjBQCaWaYxgJwRQKZ1q32VNo
         u/hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493214; x=1798098014;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hF0AdGochiX0fuAkr/3SYfF8GOL6BHupCu7qrrNlA88=;
        b=jkJ09h93jjzhEsDBOCCWDN/Od5JJR7u+ZzzPFUwa6pwrsVUYh3Zu8xVb7xnQM/TD7t
         ubazfeaUN3CpHfiTYWDa2wccie1OjXG4XOfxPKS10xh/iAzu2jgtZ5CXrYHIwQJWCWCR
         dQMLeds+ed03AQ+oyY+Zsm9athrzE4wLiGOb8mqeZCeZyLiHoNbZJtBVj6K9To4X9Srl
         6QEfyiUBssPEqgJ3fmAA+x2emyhUjHPaCx2B6gOYHVt++Qxom963yhC0egwNzMTLMlqR
         WDUmSI1E4rlwd7tNOSHdYk0BHz8u17hDl30Gp/E+OHITxsHZh8DGLuPGT3C74CxpYWn9
         B+og==
X-Forwarded-Encrypted: i=1; AL+hErH/WcE0YJUY8R7LM2GQQFaYfZdVeFhjFwr2+a0FWtCr3We3lWsi0EvidwwutgfkeUs3/hy2XZ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH32iflbOz45rFBP54KG2Fs1i1VFp5JZgK+zyG2NC4UhbGxr0PW
	hYscANdwKfKVvIPS3BdM5YeXsFvn9FQjxCtUoj1vhPMPYwJ4FWkcLgxS
X-Gm-Gg: AZFdTZezQolR0jwl7ICzzDkiacjvyFC8JK1OT75qxR90UrFqGPyFB2Ca6OhW/asfcRB
	Pa5Q+zVrB0AdpfjZmLUFdwD8+XRz4CHl5CLEAb9tGjKz9Kq9gqbjgsY3C/p3y/zWW4rURllm7HV
	5oD1rba/yxy7ICdKgrXRMXqgkB9zoVmbc46Oy0GBoez9QAOkLFAAMObDollqBxD5kMoztZC3eEj
	36o3SuC0LL04L697kUUsAxJsp8IpnTasPOpifZetonuAmIWLYcBmFADAAYaVEP2iluZuh3gMVts
	2CKHraihuJLWWG68TgpcqcNgFeQNMIecF4IwywPDBfwbtjmcJVV+TSvHAJwP8Sx5hmawbqr6Zgg
	C27x+Bfj7OTcs4GnE4gDndXO+3CTgCmTUtVNQIXeM0DFFmVqNCbuJK8naAC75U8UXZolNrO/oCy
	Dp3JJGrDCqVtaFOZwJ//oBy990SSuAFAUD3mfGidbcbiSxRFIw/vP5+LrvKiDxfMXI6zWFMCTV2
	j6VKAI798ndeRJLTWEqlkij9e1TbcDUhMCo+/FzqIvYM1xiu/8G3E1mJ8IhFPc3i38mFW0MxD32
	Ky9XCX/fE2QM8AACSD+vWNkgYwIkVYHe//aHVcWHOw8PSxbRHKX8m3m14aEjWk9scQ4fuFhdOz5
	w2W/sjvAc2aXy1GgBkJiY9wtqsy5gfzN2PHmGlBlD5oTt3An9+Be4Pr8FSRx1aO89KyEQ
X-Received: by 2002:a17:902:d984:b0:2e8:1929:c8e4 with SMTP id d9443c01a7336-2f548cb8890mr9605735ad.60.1797493213465;
        Wed, 16 Dec 2026 23:40:13 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm73163855ad.31.2026.12.16.23.40.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:40:11 -0800 (PST)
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
Subject: [PATCH 1/2] pwm: th1520: preserve polarity after a channel has started
Date: Thu, 17 Dec 2026 15:39:44 +0800
Message-ID: <20261217-batch4-work-v1-1-aace55174d80@gmail.com>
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

The TH1520 only allows selecting output polarity before a channel is
started for the first time. write_waveform() currently rewrites FPOUT on
every update, and disabling writes a zero control value, which can also
change the selected polarity.

Track channels that have started and reject later polarity changes with
EINVAL. Keep the existing control bits when disabling through a zero duty
cycle. Seed the mask from the start and duty registers so a bootloader's
running channel, including one with zero duty, retains its polarity.

The existing PWM core serialization covers register access. The mutex
provides interior mutability for the per-channel mask.

Fixes: e03724aac758 ("pwm: Add Rust driver for T-HEAD TH1520 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/pwm/pwm_th1520.rs | 50 +++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 44 insertions(+), 6 deletions(-)

diff --git a/drivers/pwm/pwm_th1520.rs b/drivers/pwm/pwm_th1520.rs
index 728993998446..1c05df338e43 100644
--- a/drivers/pwm/pwm_th1520.rs
+++ b/drivers/pwm/pwm_th1520.rs
@@ -14,6 +14,7 @@
 //!   latched and take effect at the start of the next period.
 //! - Polarity is handled via a simple hardware inversion bit; arbitrary
 //!   duty cycle offsets are not supported.
+//! - Polarity can only be changed before a channel has been started for the first time.
 //! - Disabling a channel is achieved by configuring its duty cycle to zero to
 //!   produce a static low output. Clearing the `start` does not reliably
 //!   force the static inactive level defined by the `INACTOUT` bit. Hence
@@ -31,10 +32,12 @@
         mem::DevresIoMem,
         Io, //
     },
+    new_mutex,
     of,
     platform,
     prelude::*,
     pwm,
+    sync::Mutex,
     time, //
 };
 
@@ -92,6 +95,8 @@ struct Th1520PwmDriverData {
     #[pin]
     iomem: DevresIoMem<TH1520_PWM_REG_SIZE>,
     clk: Clk,
+    #[pin]
+    ever_started: Mutex<u8>,
 }
 
 impl pwm::PwmOps for Th1520PwmDriverData {
@@ -252,18 +257,36 @@ fn write_waveform(
         let data = chip.drvdata();
         let hwpwm = pwm.hwpwm();
         let iomap = data.iomem.access(parent_dev)?;
+        let ctrl = iomap.try_read32(th1520_pwm_ctrl(hwpwm))?;
         let duty_cycles = iomap.try_read32(th1520_pwm_fp(hwpwm))?;
         let was_enabled = duty_cycles != 0;
 
+        let mut ever_started = data.ever_started.lock();
+
+        // The hardware only allows changing the output polarity before the channel is started
+        // for the first time.
+        if wfhw.enabled {
+            let was_inverted = (ctrl & TH1520_PWM_FPOUT) == 0;
+            let is_inverted = (wfhw.ctrl_val & TH1520_PWM_FPOUT) == 0;
+
+            if (*ever_started & (1 << hwpwm)) != 0 && was_inverted != is_inverted {
+                dev_dbg!(
+                    chip.device(),
+                    "PWM-{}: Cannot change polarity after start\n",
+                    hwpwm
+                );
+                return Err(EINVAL);
+            }
+        }
+
         if !wfhw.enabled {
             dev_dbg!(chip.device(), "PWM-{}: Disabling channel.\n", hwpwm);
             if was_enabled {
-                iomap.try_write32(wfhw.ctrl_val, th1520_pwm_ctrl(hwpwm))?;
+                // Preserve the control bits (including polarity) used by the running channel.
+                let ctrl = ctrl & !TH1520_PWM_CFG_UPDATE;
+                iomap.try_write32(ctrl, th1520_pwm_ctrl(hwpwm))?;
                 iomap.try_write32(0, th1520_pwm_fp(hwpwm))?;
-                iomap.try_write32(
-                    wfhw.ctrl_val | TH1520_PWM_CFG_UPDATE,
-                    th1520_pwm_ctrl(hwpwm),
-                )?;
+                iomap.try_write32(ctrl | TH1520_PWM_CFG_UPDATE, th1520_pwm_ctrl(hwpwm))?;
             }
             return Ok(());
         }
@@ -282,6 +305,8 @@ fn write_waveform(
             iomap.try_write32(wfhw.ctrl_val | TH1520_PWM_START, th1520_pwm_ctrl(hwpwm))?;
         }
 
+        *ever_started |= 1 << hwpwm;
+
         dev_dbg!(
             chip.device(),
             "PWM-{}: Wrote {}/{} cycles",
@@ -343,12 +368,25 @@ fn probe<'bound>(
             return Err(EINVAL);
         }
 
+        let iomap = request.iomap_sized::<TH1520_PWM_REG_SIZE>()?;
+
+        // Account for channels left running by the bootloader, including those
+        // producing a constant level with a zero duty register.
+        let mut ever_started = 0;
+        for channel in 0..TH1520_MAX_PWM_NUM {
+            let ctrl = iomap.try_read32(th1520_pwm_ctrl(channel))?;
+            if ctrl & TH1520_PWM_START != 0 || iomap.try_read32(th1520_pwm_fp(channel))? != 0 {
+                ever_started |= 1u8 << channel;
+            }
+        }
+
         let chip = pwm::Chip::new(
             dev,
             TH1520_MAX_PWM_NUM,
             try_pin_init!(Th1520PwmDriverData {
-                iomem <- request.iomap_sized::<TH1520_PWM_REG_SIZE>()?.into_devres(),
+                iomem <- iomap.into_devres(),
                 clk <- clk,
+                ever_started <- new_mutex!(ever_started),
             }),
         )?;
 

-- 
2.43.0

