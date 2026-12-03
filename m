Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294586;
	b=zh+1D4zYJ4jwC7NuqqVkYf0fZvowEWiimfaLPiI/ANCLw9QQUKg74gnUEWRn81ovo9/L
	 XkCclOP/8NEQ1AcO6TaLxwrlNWzUYQxxpSQRDzToi9QI9PyBCAWxhjrus0UZeQlAPnwZt
	 ao/aLM/6zT4SIGB9G+aa1TTtFlhPj35rSZ+y/MVhU2C4u6IK/H2lTHw0XD0LYUqDXx1uX
	 FJv8Embild1lgR1VI4GKN3ER6laiQoN3Yq3nmauJvWv5gAejTGvob8gKHFsHBIML1/XTO
	 ClbJAGWZS1HNSNQpAvEZf20rACc/htuHYq1PkNFM6C+0UAfzUc6dReLZuJjmQf8XMVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hvT/YtVg50iPB9ZwOUsFQB/alyiNqpAg3iplSrbKjuE=;
	b=D8Z6H7RfmOOPIcy1Ha6pnIA/MO6r7V7TloyfjEnEuMWTZO87ZtxcYVzONgDKrRsW9PGk
	 Q9Gjwvv1jncPUzwsCXynP6N25N1ZM5jnKEbBzc12tT2+FMuchMdWdbQjxSPqZhX1QtuqC
	 2DZK+x6RwXhfwwe/N3s2bJAkgOBccLQdZYQkmkfLYWmZYTgRySvrp0sB01fwXj21trWk1
	 UCb71S4TWcpYJkipKwV10R/FMs3erKdstMijpgNXSsx7tPFCie4cTzFFyl7bMij5h1mLD
	 MrVP4F9MVN7WPjXcmG+wlK2SdCLjfvA7ckpul4T0nSVc456dh39+PmyowjZpMkE0cwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P8TJl3J+;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F08606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 10:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62F08606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P8TJl3J+
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ccca948203aso9740965a12.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 02:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796294585; x=1796899385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hvT/YtVg50iPB9ZwOUsFQB/alyiNqpAg3iplSrbKjuE=;
        b=P8TJl3J+fBc+u02G/ZVthbNv0P8UPlQrsujQ8HOwgwxC8Kt6aTQ5mZA3ruDCQlh6Wk
         SD5S3X2fRgTZGaH0PDQqC6bt1Ry+/9eJX7uygJSUqi+kLbMy8Rgl3siO+uIRG/DfTgU6
         h/iT/PYTXvHTW0MsgmBxsbSe178mHKhQTTIm7MADxSxlDvA8xiczuVE/C6zGNJnUaHu3
         yzoKR+9fkhuGtkP1lyq2zpNpfydMs3JxSxQEbog7Aqm0QgvcuawmFC5XrU8nQ5JXbTDM
         NmFpv74tQar5UOyCp10ByMOmEHkTymDIMjqfOS0w88iQf4psEuPUw4TaBYtfFKBynwqR
         7B9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294585; x=1796899385;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hvT/YtVg50iPB9ZwOUsFQB/alyiNqpAg3iplSrbKjuE=;
        b=XqlchE2uZYhR/jF1lJPVx/m3v+jaD4wRYOIb1VgV7y22pjRnJOxe5Gp0v/IGgq4o8G
         DonHzgmCj/Roi2hVW3yR+6PK3PLpdzm9YjYHPlaOYz6A7HnQmlavy9UDgtP81d99bpEq
         Gb6Q8e/Nox5B9BHUJg1cEsM8CokjKgFTHXOaEKD5dveuKOh1MpjKrthsFT3XBZ3aLioX
         RdByTXUbMlgONqFZhg7vr/xxy54Nlx6AylkCg/sJ+hGPpa9b9mfMra4tILzR40tK/2hd
         yxqP4JfCVuc5y/Rw3Z4NYdRSrsan/L1qh389XzTmSXEiMEBP2zvnumRDzoohA0MGvRxr
         W+bA==
X-Forwarded-Encrypted: i=1; AL+hErE5huH/FBEQcRaI1JHASemmiwX8jkAaPi0RV83wpNxiOzfGEBUTGbd67ptkOvbCd9zgaMUCtXM=@vger.kernel.org
X-Gm-Message-State: APuU4Z964gwxNwfSHUzFn2GoVcvIhK/dGFUwD9vUEBk2GFGLGFSxDOu7
	XQDvQfEIgEdCKBSWHFdamxyRnO/HdjvUaqzTKa97rtOl4TzftmUGXCLV
X-Gm-Gg: AZFdTZfVkaxuF7Co2Q3Hw2Kc2HuhGcP2/grSyx+KyBXrlNJC70l8F+K8ZrxUTbWgObH
	V1HKzig/bk6lqYDlk1KBxZ4zYHf+SnkS5SxVWm0FkMMtxScEbUWxzCFIsSWvOr0gKCNmqpvg8gH
	lc03S0OGVf/EFrB95bi7RHl13ZOsAByFDcqvLO/MQxkthZlivK2j8nW/QpYjV5x7ormHnPqnqq9
	O0XHOwO887m8CJVgQWMwawoKDHX7JlWzPZADptfXRTG2lGxSEfpTdTQsYAxoyvJwc9eYFwtiGwa
	wivKazlvriQSFRi6hs0p43dMVGzMwBJ4oXP+zfHix2J6tAFk61LUBb8r1HZRO/rq460vFkzZCE/
	fDIA54HTQuNpiDxkVP0wUBhnHjO551Sz/X/ov59zxohM1KFW2uLOHqJ7kVEI7cU4JHXf7tIbVYS
	Fu+oGGv5KUdRwwUASRaMFaz7AUKxw6nuxDQ4pGRIQoQ6RyEjZq6UQ5am539oyYPOoDlVdhVbE4q
	0d0HOtI6mIhPOFKD6dQ3pqkUIJncFfRidubMVxXOuBT1GZ/TFuEQHxNXmhW2/8NzLlQ1rjbCQwO
	0+e7WlKD+vnjOlSRvAyzsEuK4e0aEGEGbm6GTLxQWdWRwObXRKw3X1M6bTw=
X-Received: by 2002:a17:90b:2f8f:b0:3b0:ad59:7199 with SMTP id 98e67ed59e1d1-3b41c942629mr39418768a91.32.1796294585322;
        Thu, 03 Dec 2026 02:43:05 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7649b90sm3723709a91.4.2026.12.03.02.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:43:04 -0800 (PST)
From: Franklin-Qi <yusq77@gmail.com>
To: Michal Wilczynski <m.wilczynski@samsung.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	linux-pwm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org,
	Franklin-Qi <yusq77@gmail.com>
Subject: [PATCH] rust: pwm: remove unsound Device::chip helper
Date: Thu,  3 Dec 2026 18:42:41 +0800
Message-ID: <20261203104241.101453-1-yusq77@gmail.com>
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

Device::chip::<T>() is a safe API that forges &Chip<T> for an
arbitrary PwmOps type, after which Chip::drvdata() reinterprets the
chip private allocation as &T. Callers can therefore type-confuse
drvdata from safe Rust; with a larger forged T this is a slab
out-of-bounds read under KASAN.

PwmOps callbacks already receive a correctly typed &Chip<Self>, and
there are no in-tree callers of Device::chip. Remove the helper.

Fixes: d8046cd50879 ("rust: pwm: Add complete abstraction layer")
Cc: stable@vger.kernel.org
Closes: https://github.com/Rust-for-Linux/linux/issues/1274

Signed-off-by: Franklin-Qi <yusq77@gmail.com>
---
 rust/kernel/pwm.rs | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/rust/kernel/pwm.rs b/rust/kernel/pwm.rs
index 8aa47304bec3..4cb5a15d0d8e 100644
--- a/rust/kernel/pwm.rs
+++ b/rust/kernel/pwm.rs
@@ -101,14 +101,6 @@ pub fn hwpwm(&self) -> u32 {
         unsafe { (*self.as_raw()).hwpwm }
     }
 
-    /// Gets a reference to the parent `Chip` that this device belongs to.
-    pub fn chip<T: PwmOps>(&self) -> &Chip<T> {
-        // SAFETY: `self.as_raw()` provides a valid pointer. (*self.as_raw()).chip
-        // is assumed to be a valid pointer to `pwm_chip` managed by the kernel.
-        // Chip::from_raw's safety conditions must be met.
-        unsafe { Chip::<T>::from_raw((*self.as_raw()).chip) }
-    }
-
     /// Gets the label for this PWM device, if any.
     pub fn label(&self) -> Option<&CStr> {
         // SAFETY: self.as_raw() provides a valid pointer.
-- 
2.55.0

