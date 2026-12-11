Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994376;
	b=0JCNUW/d8zKz782f1OryNp7TadqRyGeLrHtFe7MvO7zlYAdK9fT0wyn/ZFi/xduGRN3P
	 q6Z4T0TuKlm1PmmANrEiZfDX2wOS+9TeKVQfH3bSlCi2JdTv1ipclHBR1WFT5w7q0fOXt
	 vNX30CF3kHtng/UC/HFQHJO5QHwLGqaESu7D5HrzV2F8t5pOvMKwY4sYbHXiLQ2bXOBpr
	 /0cyEI7QfUgG1BCrnQc2xONtTvufSuESdcu7fOhUEK/25gHmY/b2I8qh/O/n5EUrAGwmF
	 jOPc2sZSOtYFQrU+/6tLf7IQo09KdcNaB5egjRELmrOBVVK96mwsjG+/zQysKeKiuRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=h9FDNrT6U9n/xX8eohIgB7XbAweDX/GD538qV5Azc6g=;
	b=smxzpgrSiGCM55V/JeNXC7ijALuL98S58F2qPEwPN485Dsev+ls8dQzMhxdwqa2o0ikW
	 NygwYu35E+Qbb57SIV/aMYckRyDU+BQ79f7/UKVRUKs0JIPmcIYtUCTgdWom5xYhbvIds
	 v5T6V+4B7E45Bv3v7tP+dScf3OuS0R3F4YbGhkWBp4Hq1gX1zQysiGhwqPsig3CjbyQun
	 wctjwU/fcL5rPUeps0AwIjAyGxShXXtXPTiMgN3xwqiLLdL36ykbjh8swDsMER6Oo/TNS
	 InuXder+QQhNLw4KSaI2702NsiA6q/C32D0qrhYjUF6tFcJ7zCRn7lPHp0f6fu9Wl0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFASb2h3;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33726606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33726606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFASb2h3
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so415427b3a.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994375; x=1797599175; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h9FDNrT6U9n/xX8eohIgB7XbAweDX/GD538qV5Azc6g=;
        b=IFASb2h3nr5ER2nkpVcVnFoE6aanAfjVYYupQjRXOsuRUiWDcpcUgDZ4ljkm4sANZ6
         Auo8rbJtndV5sZfwvV2ofOREl2bR+Vuy7/cWVyt1vITI+R3wdU0WAIvDFF09CU6mfytW
         dusC7JVKqRmi257vtuOZoRxUrLcWAQlMsw68FIdP+qk9LJt0WyG9tOhJ7/czK2frF+Dg
         3p6i0idx6D61BG2srWC0JjAFw44su6ZiXEemxT2kjmJPgEKdN2coCnZ7GtThLYDzfK+m
         E/Nw7Xf/oxgSyMPeHpba32w9q5N2ATiY6TR71AZaiZRW9C2fYRrtjTFX76WkCR9BtMXg
         Rjuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994375; x=1797599175;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h9FDNrT6U9n/xX8eohIgB7XbAweDX/GD538qV5Azc6g=;
        b=N9tezFZoWxzC3J88bJ9IbwoQL00YsyyPz7csVpiOMoi010ZUzBYbSiSaOrPAnyDzz/
         h7EJF5mQzr9YxXE5Xu6jrL2JHn6BiYWAoYdXEH/XYKEFlH3Fkd/XFXcmbLHU8yo0woZG
         CldIeQAgy+PSW25QxVJflopCfAxUtNubECVAmVchdMkQhgcjJaKwz6AFtOyNkb5qcbqh
         3cRR+iUKQhsOYD3ebRB+W+aojxoNyHEBmEuGzwzcQ1Y/HZAAlLbt/zvpz8AYALxH5vuy
         QAFNhrEFoVdKOhfZc93W1nGShQ2VVe4er0yvIjP5RPD3Rv7+7KwCFZ0k/+kKk0aCUb7v
         5RgQ==
X-Forwarded-Encrypted: i=1; AL+hErH7II4TYmv1dqxwcGISWXmoR+tLQpdNyBxfTkL/9AEZHjohDHh8CfRHJJUhI87QzahZGJE2WaI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHusEBFS2HNK3Fqg172XDD+o6CYNPRASUT/YOOYM+IF0V3XMAPZ
	KaA+a/OflxRN0d78EL8tWszXQLA1vY2ndqxwyZvEFM9Y4ZZOMMbKIBjG
X-Gm-Gg: AZFdTZcLKBq6yiYlV5Lmbc9I7+Um8mIi1jvPjaV7p+hjiieFtJflDAfcKa070PHjy+k
	/oYD5+nG5Jqgi1b6dcOnJOoCWhH3MtiJMM7yCfn/F1wySlRWJasWyUhVO9KcvPWYVcUf1QwxGki
	HCLdQdMZHo3FfnvO3nmTJqikPKybpwWX2/XIIH9r4rnldue9rLiGeRZy7MuvaqP6tBjqEwgAAkq
	A4rQNkBBjykxToFNIpN8u2SD0J2RXF9/2cCRm3t0EfMRavhkN4luCLb6MhNI0jZje0yTGTLVMf2
	i/GqdLC+p676ob7WvK8G8YhPl9LpENQ28NyfCCQ4wBcp6T61EQ9jk+tlc1vdUZbOSw2nklOWS79
	JV7dD5mGRYMjaFhyTZzPxNYXulBgIpbDDzMFh53rpywI2E93sSRg6tup+GaTmVJyDL3jgmc4jPH
	6BvHBn8oBFSBsPyCighjqtBM/sWnGQIlPGUyKg/EYdPi2s1GTlbrBL3g4IruRyfGTx3kpfePpnq
	zhbgOeoH/Pf6UInMnVgFEh2mW9BBn9pdqm+VHmheygEVzvkB5g1jOgjOIFY5jv/WaebWMb2/SxH
	I6GOki5TgcE6vW2Q2WevbSwHXAeD32BEDhb3kw8Wo2smYb7gZ5icUrZ9tnF3qLW4g+p4+6OygZD
	BEg5AgxRxIsgJHgGaTUeJ2ShcTQ==
X-Received: by 2002:a17:90b:5628:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3b8ba6e272dmr2376988a91.41.1796994375411;
        Fri, 11 Dec 2026 05:06:15 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf5542b7sm3712074a91.17.2026.12.11.05.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:06:14 -0800 (PST)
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
	Matt Gilbride <mattgilbride@google.com>,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust_binder: return EINVAL for failed ioctl argument copies
Date: Fri, 11 Dec 2026 21:06:03 +0800
Message-ID: <20261211-binder-review-16-v1-1-109e10664c99@gmail.com>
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
X-Change-ID: 20261211-binder-review-16-9eb67bc915d6
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

The C Binder ioctl handlers return EINVAL when the BINDER_VERSION copy
to userspace fails, or when the BINDER_SET_MAX_THREADS and
BINDER_SET_CONTEXT_MGR_EXT argument copies fail. Rust Binder propagates
EFAULT from the user access helpers for these cases.

Map copy errors to EINVAL at those three call sites to preserve the
existing ioctl behaviour. Validation errors from set_max_threads() and
set_as_manager() continue to propagate directly.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0016
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/process.rs | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de6..13bf93c8da57 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1185,7 +1185,9 @@ fn create_mapping(&self, vma: &mm::virt::VmaNew) -> Result {
     }
 
     fn version(&self, data: UserSlice) -> Result {
-        data.writer().write(&BinderVersion::current())
+        data.writer()
+            .write(&BinderVersion::current())
+            .map_err(|_| EINVAL)
     }
 
     pub(crate) fn register_thread(&self) -> bool {
@@ -1671,11 +1673,13 @@ fn ioctl_write_only(
 
         let thread = this.get_current_thread()?;
         match cmd {
-            uapi::BINDER_SET_MAX_THREADS => this.set_max_threads(reader.read()?),
+            uapi::BINDER_SET_MAX_THREADS => {
+                this.set_max_threads(reader.read().map_err(|_| EINVAL)?)
+            }
             uapi::BINDER_THREAD_EXIT => this.remove_thread(thread),
             uapi::BINDER_SET_CONTEXT_MGR => this.set_as_manager(None, &thread)?,
             uapi::BINDER_SET_CONTEXT_MGR_EXT => {
-                this.set_as_manager(Some(reader.read()?), &thread)?
+                this.set_as_manager(Some(reader.read().map_err(|_| EINVAL)?), &thread)?
             }
             uapi::BINDER_ENABLE_ONEWAY_SPAM_DETECTION => {
                 this.set_oneway_spam_detection_enabled(reader.read()?)

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-16-9eb67bc915d6

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

