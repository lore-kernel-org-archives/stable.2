Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994334;
	b=RYohf4hRQ8S0Sy3jTE/uJXXXmE2ouJgceXRTQzdWm0yfRj+TI/iFDIaNi51h47nCXroW
	 hJg73ZBFY4qEr5Pz1BeOWj8t/PLhGG48TKHKuPUYcKi33kEmlD3MeQsCW+a7FVtyLA8EW
	 3+sruu30cFV3x6CjClysVR9wMOv/mM6GIprRbD6J3xhXtZjbJ6xL7YPplEvjkXz2AVQRZ
	 E3KfIkhLiyEvE166mB15WtwmFPMvhC0gZHZfpUTLOL/lw+6I8/psV8RXhh8rzVPCB8+f8
	 1g+yRGBIK8hgEebEOWuDr9X/PG/W09XX4YXz0zBJmRYyRRcOjxP6q8/1XjWYQzjGH0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=5BBhgmZjcNvCCfbPWjudCYKcMK18FfmyGWxC+B+NLnk=;
	b=sA3SkTP8VtAHvZPdzGn98t8Oyv0o6x/JmACP4uaF4UHz3FokEbT8UDboxkXDsJQTm0Vc
	 QEC78pelEKrgWKNOrzRk1GZfelnMEASVtt6Ti9r61TlH12+Kz/5xUcW8TOZX0nPjyP6Rz
	 DLPlW4krK0s0sg/WNA3uxjur+Lq4RYOb7VaC7N7Ofvkm/7baliZkPCC2SAP6tUMeQKJbX
	 5YiUnxvyRziY7G2LujzAxiyofpTiNYzesXYwTJrM3JhmL/ORtYaNUO7qDyb3pXkRgSbRd
	 RZFVqyKk+WNj0LypdO9LCWFMMqtnK9JjH8sIEgDnBh5fEGLrRQ5ZUHiX+xfbMy7C7iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxEDS1M4;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27955606A33B
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27955606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxEDS1M4
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so344744a91.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994333; x=1797599133; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5BBhgmZjcNvCCfbPWjudCYKcMK18FfmyGWxC+B+NLnk=;
        b=AxEDS1M4dcaSKmMENlQauooIx9YDqF6zrPo5cUcykrS2Py3YL4fe2Mer9mMCzrHROy
         OxwdSKKV4Eskfzw9iQOItKBwTIDilGbEEOWgpQRZ+zFMnqdglDiLBLf0ZDVhhLNPdL+Q
         oUyLZlH3RdiLmy3U/Fti3djlvrLqbIbHkEo8YluW9lxxU1EURo+zsGItjuJzwgUYIrj4
         E/lwvy8peSkPRIzhepgd8mqGxg5cEpq27GKnR+TAf8n6kwqV9O7dfhmULjJiq8PSSSD3
         WnIZuYsw77vZ8HwqyJR8QE3Xc7iMjrPBuEp0t4Cx9vEY5iFZqNMvtYFN/Jb5gMZhyhpB
         UNmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994333; x=1797599133;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5BBhgmZjcNvCCfbPWjudCYKcMK18FfmyGWxC+B+NLnk=;
        b=G0wsMvdYeDWZes06jrCDiug2pJZA/CF357bbY4sUSWtHrEsI00NJLoad3WCtvehoEM
         s6J9TsSVL0HpqNwbTKOJgSj9mkveswjDxXO8dstOGWdBITBL0FhovjUGvmQC8jspPsY1
         t/IMY9pFIcLTe8fUoXK3fQgROYoZo5Qhbj6VMmIsdKM/kbn3bYhBoaF5KqU6BzP8tpkp
         wQVhRjYs3Bm7UIySqz8AMaO6L1I3XNCQDrqIuY60JZtCxycjLZ8sIt/Wf6n+J0NdJiQF
         UW/EdoUZ2mvEBg/3d6dcLwv2FyvY4bPYASlFBtn/vfms8VO6O57Bu1ZpubthL1v3UIQF
         1Rhw==
X-Forwarded-Encrypted: i=1; AL+hErGDpcyJbdvM+2PnHgZpc/Z+BdOLj9mNn9ZQ44m595Hh7E2fXawfZ+hU+rlVWE2jjAm0yULibUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcdDOigtN1BZMSxhT25vI2KkPMxm75jzZrv6XH+J/gB7sagRxh
	kQtH5Vpg9vR6q+22MX8aG8gPyvnvVE1w5qFeCjBEtO2vJfYYIFqGm2jI
X-Gm-Gg: AZFdTZcTnuQyRoxqi/MDg151uqooV96gZGnl2X+2OxeFfG9F/lJGvN/o2JmJTkP4/CI
	c2aS/4Ukr9NaKuhE03bo0GA70Q1oDVbBRy49fFdVwGZ1PZorS+aQ3ca4WJy5gGOb1BKgw4y8c06
	ICJc232Id6UBXlf/5KUdfBvHj/Tq+ucre5oJ108GrvxhBHV+A6JN9tfgjQ+BerP8BXZxYceXbuw
	zl0wYSTfyeVgaTy740YuxgIQDcaLLbkdOxHwGmI/x3yG7g0Pz35NQk4iCNGJun234HTYm1Cc0il
	oPJgSDi2GD8fs5rnD0QSM/wM7akNEkObyJ9m1gCcYY70aZNv3uj6DCRnYDNsvUPe77FcpMnxDtq
	ahRXHfKZ2IBng+ABlElfTvxs9TNpX5Hl9xhcbtYwiDupS3szfQZpo7esS36+Mhl9mH5fxmgIY23
	V/6IcETgEqMY970W1toytoxu+xbTQW3pEESmaflu6k1k5Wg2osQ4y3gZIwOkzIkyabbhhzpbQrq
	Z3jjUztDWZtIeFC1tvLuv10YhxbQT8KYLU/QpCEyAzxUjl9HoZTfqO5Dhkap9tfNCxK4nhGZwgT
	8UN3SGjtc+zL4deAz3qPVPa1CIl9Qq4ClVcXTnLOCknaiUXpScTk9pjKHeZF5HGg6EqBG8baFpR
	CMUgVfVUAl9xbI8hQ4nw6iUL0Eg==
X-Received: by 2002:a17:90b:5810:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b8c300fd14mr957533a91.39.1796994333145;
        Fri, 11 Dec 2026 05:05:33 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf53dba0sm3635980a91.16.2026.12.11.05.05.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:05:32 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>
Cc: Miguel Ojeda <ojeda@kernel.org>,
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
	Matt Gilbride <mattgilbride@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
Date: Fri, 11 Dec 2026 21:05:20 +0800
Message-ID: <20261211-binder-review-13-v1-1-46874d536171@gmail.com>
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
X-Change-ID: 20261211-binder-review-13-85ff6e64d293
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Rust Binder registers its filesystem as "binder", but sets s_magic to
RUST_BINDERFS_SUPER_MAGIC (0x6c6f6f71). The UAPI magic for binderfs is
BINDERFS_SUPER_MAGIC (0x6c6f6f70), which the C implementation used.
Consequently, statfs() and fstatfs() return an unexpected f_type for a
Rust binderfs mount, so userspace checking BINDERFS_SUPER_MAGIC cannot
recognize it.

Use BINDERFS_SUPER_MAGIC for s_magic and remove the private definition.
The source already includes linux/magic.h.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0013
Checked binderfs registration, its superblock initialization and the
UAPI constant against the former C implementation. Built on Linux
7.4-rc5, x86_64, with LLVM and CLIPPY=1, including rust/kernel.o and
drivers/android/binder/. The existing static magic-value check fails
on the baseline and passes with this change. A mounted filesystem's
statfs()/fstatfs() results have not been tested on a running kernel.
---
 drivers/android/binder/rust_binder_internal.h | 2 --
 drivers/android/binder/rust_binderfs.c        | 2 +-
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/android/binder/rust_binder_internal.h b/drivers/android/binder/rust_binder_internal.h
index 50a50df14c77..6128cc61035d 100644
--- a/drivers/android/binder/rust_binder_internal.h
+++ b/drivers/android/binder/rust_binder_internal.h
@@ -14,8 +14,6 @@
 #ifndef _LINUX_RUST_BINDER_INTERNAL_H
 #define _LINUX_RUST_BINDER_INTERNAL_H
 
-#define RUST_BINDERFS_SUPER_MAGIC	0x6c6f6f71
-
 #include <linux/seq_file.h>
 #include <uapi/linux/android/binder.h>
 #include <uapi/linux/android/binderfs.h>
diff --git a/drivers/android/binder/rust_binderfs.c b/drivers/android/binder/rust_binderfs.c
index 5f020226720d..0e5db7bb7a28 100644
--- a/drivers/android/binder/rust_binderfs.c
+++ b/drivers/android/binder/rust_binderfs.c
@@ -668,7 +668,7 @@ static int binderfs_fill_super(struct super_block *sb, struct fs_context *fc)
 	 */
 	sb->s_iflags &= ~SB_I_NODEV;
 	sb->s_iflags |= SB_I_NOEXEC;
-	sb->s_magic = RUST_BINDERFS_SUPER_MAGIC;
+	sb->s_magic = BINDERFS_SUPER_MAGIC;
 	sb->s_op = &binderfs_super_ops;
 	sb->s_time_gran = 1;
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-13-85ff6e64d293

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

