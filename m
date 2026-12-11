Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994388;
	b=VEB5PuIni4zgDvRGENhNne2eQy/eoIajya20Zqnsmf27Bh0JrmnrJRIzBGUtfS/OWdgh
	 lLm2EV7vf6Mnh/OE7TdgiPjGjqqUGq/h1vfcvEFAU52nK49ys9Qh1z5pHTTnVqfyBih/7
	 X93IV0XdcL4cwdIjXgRkpsfys+48GWHuPLCEXx9blDYDQ6KgqjvtnREc1KycU+wxEOH6C
	 fWEmblthgEZdd2gkjr9oajFbnL89UoW/7lvuBSX3mdLlE0xasLkxfJN7vkCNxcZILchC1
	 K59KmWP4Xb0dL67hgXF+iw3c2KEssXbn7CL2NmsQRUx80OewYLCvIw7pLqOn+2uqlWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=cMx/x/lJfi458UpUDK/U9eawCXg4tFOI1hw4cYaaxNA=;
	b=2Zwe8MebcUQ+mDGYLHRok7E8vV9XE9FZT0jDV97Jbd31mAT883iES0PaaAegjbJz/B6R
	 osRyeVfuGYmMHkFqQCpOHWlDU7w/CWS8wHStC4CNBgUL0E0u3VoQ+4jxHqCCfJ171Xatq
	 Pk2Kr7nwl6q2D2pod3jQ8HGKGe72MEsS8WuptztF7XY129dylU1wr60nH7yd4jEbp2pv8
	 f8LpK1fXmKmQp3FjyKpFX2K8E42/96RXadah91iGdoX89kn1VBYUJbWO9NhRvwK62QeYD
	 Zop+Fx84vFeUSKzLY103tZWUotxtekHnh2tXimQqm4L6SdrkyHCJWm+mXom2CPhYYdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iLn8SEb/";
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759AD606A335
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 759AD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iLn8SEb/
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so375163b3a.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994388; x=1797599188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cMx/x/lJfi458UpUDK/U9eawCXg4tFOI1hw4cYaaxNA=;
        b=iLn8SEb/M5C9mA2rAzXZK8IU7CI/80v8cWY8GDTK3+x5rhtlPsCz0meTPZiMQJ/D5c
         nAYU4OA0zcdX4sz3HY8+e4q3NK49Q2ORnBfKbhQ+yfhEZEM7b7jre+mGputVByl02kJ3
         4QIBX8l7f9aFgBGysslQBcjXD5tVm3nDY1CDeEJWiEa6jN4m4snbGgQ0jmxwHP9kGxYX
         WXwT9dv38yw41ln2eOwfwysoyjqFPDlPEfnswuR10Y0Si2o2CUpiP9mgIUrN1FGIqDfL
         nOTmfizCUv3blk84L1EyvTGLXVqmOd71HJ3VjlsEN+qcxH0il73a0vaI1kWSaCv4w2Ft
         fCkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994388; x=1797599188;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cMx/x/lJfi458UpUDK/U9eawCXg4tFOI1hw4cYaaxNA=;
        b=b4OFdgxiJcyvqd96zCZzfY4oyoigUH9IXGbOQbhb+vl7clYKHkj52oXWJEqxhYBDU+
         8KgPIcPhmaali5FAgXJ1hMyti89WFzhr9vL+8en+/JpJdkY+hS2g+a09H+0JstgBto4d
         WAiMtMFbt7mMLfkoDxNumu6ukQaWTNyVZlQiFFPG3LVQu2qnL0gzNNr4OdwJhV86VQJN
         TJRBt2a5HiBGkCmt1TXHSRc8OqtL5u0lIHFEIH6pjUTFH9Cqoxz6fDbFV7/Qwc1nWTeb
         gvmiaOIEzbJ6+DuE8X+1YRfcDfD6ZSWSsBR0gXaxLEZMGH+CLAvKnjM2TWDTzdAuZArZ
         26Sg==
X-Forwarded-Encrypted: i=1; AL+hErHgu78BKEK7RK41FlOzCmiFzWNDbVex17D9TswkXX5u++DnTmUP8vNjhgVojhvRkhdTzXIPk+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6mM1u6FZHusv5p7nuf+oC+BMxYoDsOO3TRz+8BTGZLgbE7IKw
	BHHX8lMf82Tltjlepe0l14bIJ+SdbJbsuo7jcnWgJRrgQJwnh1A+Z4Cd
X-Gm-Gg: AZFdTZd90MnN6TX3qqEiSDZC7otZSwebIVnr36iMMogEhx55RQk0DgQof017WQ4XCuH
	EJuOhpBWMnwn1SojfLsbBaQ48LvBs1/FsUJnkwbhtcgXWxmFAUSiGP/H9s9J6eZ77uBM62VNJn6
	Yv4i0u8mOLOep2qwap3lxpIb0CzjjCvah60tXjb/XVmDmMJlTe5Xz9OxtNIN6jfzweV2Hk+gOVp
	MPcsL5A2fnDr3dFY54FVnnS8luhDxUmycAy5eiTN2hTWK243q9bus4/uMVdyCU/xKnmZvPQnT3c
	XhWv9SNyOoMiXIwvwwA0IgJLvgp1Drnx2VzXQwDFHW+v0NjIE0ixBU4xHGy/9pjxBfVvgB2TqcT
	r5f0kcSaoFMRV6YFi1JQ60IA8BeNzfL7cAGmgsAAl455ouKy5lnd0SrUMODpKu1ZHZ68sUVaajI
	StuDrMGlWHquuJmbg2wz3Mja8RA/i6jsh3akx4ozbss+yVsuf6ZCLqFlI7v3BhQJWSuHDwYYM6Q
	wI0/7vBE4ug8503MVZRi9SG9UHBGtWt0VCQkhLOv5SZwFARrEsR6jvAtlrBx3l+ePCSRQK8VUWB
	X0unJSCE4pfJqjkieWgoXepwqCtzQCRCuDLJXjZNhyqO7GuJ10VmEX9k1O9+CJmExgpyaKPUq0F
	rzohz/hrdfyjc7dIFqB4twDeI7g==
X-Received: by 2002:a17:90b:3c0d:b0:3b7:e55d:1fc7 with SMTP id 98e67ed59e1d1-3b8ba7fcdf3mr2175098a91.32.1796994387649;
        Fri, 11 Dec 2026 05:06:27 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf003da1sm3815610a91.6.2026.12.11.05.06.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:06:27 -0800 (PST)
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
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	Matt Gilbride <mattgilbride@google.com>,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust_binder: report death notification allocation failure via BR_ERROR
Date: Fri, 11 Dec 2026 21:06:15 +0800
Message-ID: <20261211-binder-review-17-v1-1-37f9d1db3ae7@gmail.com>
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
X-Change-ID: 20261211-binder-review-17-c30d8ca0ced4
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

request_death() queues BR_ERROR if allocating the death notification
fails, then propagates the allocation error to BINDER_WRITE_READ. This
reports the same failure through both the Binder protocol and the
ioctl return value, and prevents the read phase from delivering the
queued error in that call.

Return success after queuing BR_ERROR so the error is delivered through
the Binder protocol, matching the C driver's command handling. Failures
to read the command arguments still return their user access error.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0017
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/process.rs | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de6..15f829d4ddb6 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1278,13 +1278,15 @@ pub(crate) fn request_death(
         let cookie: u64 = reader.read()?;
 
         // Queue BR_ERROR if we can't allocate memory for the death notification.
-        let death = UniqueArc::new_uninit(GFP_KERNEL).inspect_err(|_| {
+        let Ok(death) = UniqueArc::new_uninit(GFP_KERNEL).inspect_err(|_| {
             thread.push_return_work(BR_ERROR);
             binder_debug!(
                 DeathNotification,
                 "BC_REQUEST_DEATH_NOTIFICATION failed due to memory allocation failure"
             );
-        })?;
+        }) else {
+            return Ok(());
+        };
         let mut refs = self.node_refs.lock();
         let Some(info) = refs.by_handle.get_mut(&handle) else {
             binder_debug!(

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-17-c30d8ca0ced4

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

