Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994426;
	b=VzO0I44+SOKWe4wg6egk/jEmQcYkV5A8kQmVedx31addu7w0Ove458hLEVjR1Kzx/Y8H
	 sxoe89XPYxA5RskNAwl74kLXW8l3mM8+ZnhFR635KcBAi5Othg9TxyLVt2M3yUcQiSZxD
	 iRrMbwZ2DLck+Ucf7XMf2FTTUXgRaW/hohSkfhj+/K6SnwQbBpcN1ZISjcjWO43+D1EHv
	 35Dfro2I7HQKdx5gbaogRRTW7LdcMWvs3hoJGl4lUk7XgZ6IkHXyX8MiElkjyjRP3Enj0
	 VEIPNvmmcaZGujU0qGCdV/f8Ltgy6Xkf3NcPWuXgDE+wNWE9Hycz6gpMA8J7HjH6BCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=PaaT5a95K81QRWQQkNX2C7RhGDglYKivNKJDj3P8QpI=;
	b=UE3JuL8gYU/ngq5Zc8rGUyhpe+S85HyFDX2sqMaq5R/Nc1eq+0dNQ70Lha0l+pbEz8yy
	 w7QWZLOx2xCplsryWdAjRauZbJAle0jcCFnkkRanxn3lmE1tnGgGln78qFxXJTaSks05G
	 oxrA6FEaGjAuvCy7gbXzqXcInwIgsRLJMpqnkrk7wlcV8yUNViHCrp9fDeJtOowxoJMDl
	 PjZO8Lh7yhcHNDz8C0H7JVkwpLjhv2yIggGrX0AgYVC4o2eRirfvQwb7uOJOIqnlLKobr
	 RUU5q1X17wvrZh8441B0jbwN0Ura9g+qZ1+Jh2JGHFreNf4lRiivtRnl1n7wSV2vvDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D8OkrBR/";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E791606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E791606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8OkrBR/
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso452978a12.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994425; x=1797599225; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PaaT5a95K81QRWQQkNX2C7RhGDglYKivNKJDj3P8QpI=;
        b=D8OkrBR/oLr75Z/Pehj28c9A9DScrM8EMnjKHCozSbj4knXQeod6sKrRjVFpUdJ1ba
         fWgpjwM6CRpt1z0wHS3So1QDFyoG3DG7GxaCJYGgjhvHyLo0jXVzQqokSb5opJV+5wMp
         WguU1sc7UUJ5bOzKzjlZO3KF9WG64/j4EG+vVXW3srH+CX5QFbv4O7QWamr4T+CegdMl
         0lqOKZKOPA+fw/ltDTkVP675QooGVCDuXicFwJ9Gx4pahR+BkfBwsUcpu8C4Oloz6JQv
         Buh4g+9a1ubg7mXrnVGVrQzgJK/yiSmU3ZF3A0g4Qw1Zvf/mnIg/U+02nGQDX7eNKGbE
         MJAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994425; x=1797599225;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PaaT5a95K81QRWQQkNX2C7RhGDglYKivNKJDj3P8QpI=;
        b=inBwiseTL+khaREuJD7DGhmsXlAnOMnpd9poqH6c+jkXtDDOrpkUBfoO+VDITz8Egu
         xUoC3Fywei8+NbAYXDV0E10kEFrjea45S0XZDAOr7atvoEwZWUKfS07kdNeviAmlfGhP
         2DXb0VuP6n9onxXD2GC82t8x75abjsHNPzC8NHCOIrr1nzmgnIfdB5ED+vTTraiT+svp
         F9uugHg/KtEFNow7XAPM7+htvJKI9uEVgzJUffyUSRsuENjEuDU/6EIXbJuKg3jWMBJ1
         imY8QqQjIW4XLP26qDEdMv123q8+DCcbbsW7mPaagM2z9lTEKox6FmJh7ykDMbtOcFNo
         jNDw==
X-Forwarded-Encrypted: i=1; AL+hErEo1a8rLgfeIodT9k2HrdNuz76UizecWFhN9V9wEGnvYTlGVeLyBqYDHR6u7UJCKmo1VvWMpEY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLL0EueS41kLcS5wUSdF/WfGUydS9jk232ktIqXLi8x8u6EvBS
	VPZ6LdYDYm7d2PtYdEkd/I3lH2C77IczlYa5ogDqirlwTFnZxuFqJfG/
X-Gm-Gg: AZFdTZfy/L0FW1fbGNwRHdvi9SHvuaXD70kgftkZNPlNxb8Oer3eCPq1kTngwocovg7
	8GfTv5cczwO2OVYvNThnjnnN/se50ZTT6Bok9xEWMYaDo/80HhbR+8Mgmikpf9+LP/CJgpbZXe2
	fyelKzUeHvo/atofCys3oGNxArKbrP5A6xaO8g7/E+sqV2Vndzc4WAZJ/A9EjKtSjyT98w9/K9S
	Id/3kFuFoPNBupSt0WTrwNtnw3sGlzVrzzux0/wllsfKY1LTY87keVfXosIKZmYU+d6kBEo8Jy3
	xu0ea+FcZrjiPsONw6IKdUVY3my6PlZkBJNtvFK7ysDQAkRxb3Rg/sYffc+AW6uChilqD0BFkyd
	XTmEPcibmOyhxv+KKWVNWfvAFxY96nllqmTs06DFoK/qcZyvZn2Xw2jnBZZ8KS8/MFXX9jy3ZZz
	gmw3h6x1pod6ja708hVWAedWaqgLBHf6fusxnei0lPIlj95L+OUJNrSOuM+4PN1z8FqCvZd6hnt
	l1skdHwF/5UaYkuAebMMmL7b3vcIcJmaP6ihdWRlSEuJr1pilDEczqH5C8PSQZEFUfRSPEsZQYd
	bvEDsJ9tS+ZJR4J2PkhzdCGhlt3k4tfvdR/xPHtAw+iczJSJ+JGSOwaqg8Jb6I0HE0Hmfg9FTgQ
	pYnWDhuijdLdDyDPl3LlePR+357g/zFMXHgqrG/5UgM8jhks=
X-Received: by 2002:a17:90b:4acc:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b8ba8b3b9dmr2207265a91.58.1796994425536;
        Fri, 11 Dec 2026 05:07:05 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f206dd2fsm1774546b3a.31.2026.12.11.05.06.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:05 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	stable@vger.kernel.org,
	Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust_binder: do not send a freeze-state notification for a dead node
Date: Fri, 11 Dec 2026 21:06:53 +0800
Message-ID: <20261211-binder-review-20-v1-1-d39397be938b@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261211-binder-review-20-6f6f77c25a76
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

A freeze listener can be registered after the node's owning process has
died. Rust Binder queues the initial FreezeMessage and reports the dead
process as unfrozen, while C Binder accepts the registration and skips
the initial state notification.

Check the target owner's is_dead flag when delivering a state
notification. Use the same owner lock as the freeze-state read so that
a message queued before the owner died also observes the current state.
Clear notifications and duplicate-listener accounting continue through
their existing paths.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Link: https://lore.kernel.org/r/20240926233632.821189-7-cmllamas@google.com/

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0020
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/freeze.rs | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/freeze.rs b/drivers/android/binder/freeze.rs
index 69e058e6d818..4a866eedf382 100644
--- a/drivers/android/binder/freeze.rs
+++ b/drivers/android/binder/freeze.rs
@@ -120,7 +120,12 @@ fn do_work(
             writer.write_payload(&self.cookie.0)?;
             Ok(true)
         } else {
-            let is_frozen = freeze.node.owner.inner.lock().is_frozen.is_fully_frozen();
+            let owner_inner = freeze.node.owner.inner.lock();
+            if owner_inner.is_dead {
+                return Ok(true);
+            }
+            let is_frozen = owner_inner.is_frozen.is_fully_frozen();
+            drop(owner_inner);
             if freeze.last_is_frozen == Some(is_frozen) {
                 return Ok(true);
             }

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-20-6f6f77c25a76

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

