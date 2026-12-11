Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994355;
	b=Q1cvnFY/8SELNRkVyrAGRBFT0ktfdlCbf5EQNpf2minSqjLtLVaSrKFLwPE/3jckuxb4
	 zV5/B8IouusCoEFN+hQQvK2EfHJ4orRazky94q9xDxdaPUsPeHHtwKeHXR07NS8novJpR
	 7G3+cdcujyclUpLIt9V0YyuDICPhSADL73Vq5I7F/l9lR2qgd/T9n8tarCs8gyc3cO7Xd
	 c4b9v2Owk0sw8oFiJcF+RSnLC/CPpCjk1+pXxWPGMGnihBD5n6ORaIwf0pCYv3U5VxOdF
	 mx72C+gqAIalQ0eVe8A5g1OGKsI4BUdGJHQzSaiGZ0kPc91ZvnnKp/4u83BB+TQlMhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=WekJRN7qx9XnUWcu4LPimJRQWsxMnBhDopjcPGwr89Q=;
	b=0jqd9Pt4JEcLftuxscHE6xPHsU1XdVDpo4t0WxqdiaKL5yySoP3LH/Gsk2DVBflhO8R4
	 +fjCpJNjISw35taN7MfvR5gQPfDPEGiIHbdKIZpEjDEGLealkXkuwe9rOxswJRC43imfL
	 DVBTg6dUneU6rvbOGZxULwa4y+FIHFoFCo/pAA27tZ6H/GPBXarPpcUAKtPppTD1q+P2i
	 fJ3KHoUDadPtAEs18z8iQ3AohYJ3/fpRbE15AN69y8mTdb0BvoD+CMbpcnBQildtGIN9B
	 eUWKsnevLf2YB9Mo87+2nKW5uZxboD+/+lO2FnXWSnQqgKFCzLl8QKp9HvEOUJYyPCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Rvmh/j/0";
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE048606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE048606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rvmh/j/0
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso452313a12.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994354; x=1797599154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WekJRN7qx9XnUWcu4LPimJRQWsxMnBhDopjcPGwr89Q=;
        b=Rvmh/j/0km2pZgQdlXDIfNpgsJ/fR5DUPbkO2x0PyXzo8NyeKeTEx0BwB42Txgx3rI
         pWLpI2d2MJn3IiXl1iYwZBhBO3CjFodrc6o95sIEIEZM18Red/fvnD6lNhsL1/dRMffg
         zDJoYfx+Np6Ibiya7LdVQVGWu39BWxjk+BTNinYIIheyr2DLsbjNdJhMkGG5Bov6sb/M
         QG0lnSAZilQCQYkPdX4Vn1plvEDVoRCB8TrFRXNuTlVgoiD8UoH3SwEqdjNTYd5b7ilh
         DaOaiyYFdocGv6eTRfxcG2xc9Jl2WyRkNFkZ8SAsrYQSfAABZBkcCZOsMaeNUEDRsWIE
         89PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994354; x=1797599154;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WekJRN7qx9XnUWcu4LPimJRQWsxMnBhDopjcPGwr89Q=;
        b=QFBVXAS0Mj3743cFL0f/Wjxg+x4FSwSda7xRPiL/UIih2DjNXe3n8uzx7oUOtqoWaR
         j3MX2UPyJN/sRw6iZOB4gCWRWLqAxM2JUMxlrCq9c1IpzfrHe7zsN0uN6R5gQYRIH1Bs
         yblKd4aHsluu2uKlHQhzksAvlckkpRqIKiouJvUDMFb3+ThArbiTuGDRcsiOdZp3ImqW
         0NjJzev1pb6rVwAugAoqDZV/t0o6AIfl4VMJ0bYRvceLkHA5t8p+ag/tR2BQfXj7RK+G
         dNvXYPJifN2PCIN7d9iIbp088HZb41h5idC015BlaSn0Q2mL9LBKyHkembxo3zzVQBBI
         t9Sw==
X-Forwarded-Encrypted: i=1; AL+hErGbUsqUUY+K2yDVdxz4p7T+RDZtsJ5N+fifvp+OGyclsY6y1DHllMLoRU7lu+e4/TE0MInlLUA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DFprpK6JGzLlcbaORKRjcLACna3I3U2JKdX9IU3c0NoALV2fw
	+KbpGQCpbHO9AeuGheup7ZL/esrB8nwkZPtjjYxi8LguNXb/cHo07NcO
X-Gm-Gg: AZFdTZfy1XNa3HAfUTCzAd2HmowuFu3pa8qBZvs4EDklMCUgewft73AE9f0JCn+cR8W
	U5i2r76pkMXnhkXD9bapGs466o7MiIp1TIgbdp9facZrPn/SGQsczD4SWplDBzbz9SMEdi7hlG5
	PCg4u1eBOm2RBWQ+Z594oAbPz9qDaCy0ubQnEYYPimFmliLyyUmFpia51czv0pqRwcLetJUncFx
	fsW4lxtrY9yDhEEZfvqXbjmnfQzFTu1EZIP4p8hRLcJluLvWCfAeBkDlAlNv4Jr4G3DxBNR6VA0
	JHASbFiEV4lH5PL1TCeuHokzw7qs9P3oAvfKogK6/rHQNoJsTFtfdZNV6qJuIq6secP95ocHxIQ
	PN8umoBMrxwCSCHxC/EbkFKzcYYtw7atdS+K5CYke7Tw8rZKqsRzrB1Bc8Y2cfNqPpLaxzNORZL
	SxAUa8GR9in172+CYXx09uY2w1Momad5d8soSJx0Xz5XEPpFnhOt+qAUFal3gyHK7N4Kt3wEOlT
	2gki8bS7l6Ldx9s37NAJ4kRaoZRoGxkG1KvV0O2sBjyeLIRgSrJt93+bntjRZvu0gqe7cuj5EyH
	LmlvvSI3bObvEx1yprFArubHoEVocrmBLjzvzKiusvK/14Qyt8/sd5KuefzI4+EYYzM5bDbi6L0
	E2qHE/qFzT2wIonDYzM8xtxrwBQ==
X-Received: by 2002:a05:6a20:e290:b0:3e2:2c81:bc6a with SMTP id adf61e73a8af0-41f31f8c958mr2823352637.47.1796994354033;
        Fri, 11 Dec 2026 05:05:54 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1603251a12.27.2026.12.11.05.05.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:05:53 -0800 (PST)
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
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	Paul Moore <paul@paul-moore.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Oleg Nesterov <oleg@redhat.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] rust_binder: use same_thread_group() in mmap authorization
Date: Fri, 11 Dec 2026 21:05:32 +0800
Message-ID: <20261211-binder-review-14-15-v1-1-668df0091827@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211-binder-review-14-15-v1-0-668df0091827@gmail.com>
References: <20261211-binder-review-14-15-v1-0-668df0091827@gmail.com>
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

A Binder process keeps a reference to the group leader that opened the
file. If another thread executes a new program, de_thread() replaces
the group leader, while the saved task remains alive. Comparing that
task with current->group_leader then rejects an mmap from the same
thread group with EINVAL.

Add Task::same_thread_group(), using the shared signal_struct pointer
as the C helper does, and use it for Binder mmap authorization. The
signal pointer is stable across exec and stays valid while a task
reference is held.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0014
 drivers/android/binder/process.rs | 2 +-
 rust/kernel/task.rs               | 8 ++++++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de6..36d328865954 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1779,7 +1779,7 @@ pub(crate) fn mmap(
         vma: &mm::virt::VmaNew,
     ) -> Result {
         // We don't allow mmap to be used in a different process.
-        if this.task != kernel::current!().group_leader() {
+        if !this.task.same_thread_group(kernel::current!()) {
             return Err(EINVAL);
         }
         if vma.start() == 0 {
diff --git a/rust/kernel/task.rs b/rust/kernel/task.rs
index 3336df493dec..81aa5cb33661 100644
--- a/rust/kernel/task.rs
+++ b/rust/kernel/task.rs
@@ -217,6 +217,14 @@ pub fn tgid(&self) -> Pid {
         unsafe { *ptr::addr_of!((*self.as_ptr()).tgid) }
     }
 
+    /// Returns whether `self` and `other` are in the same thread group.
+    #[inline]
+    pub fn same_thread_group(&self, other: &Task) -> bool {
+        // SAFETY: Both tasks are valid by the type invariant. Their `signal` pointers do not
+        // change after initialization, and each task holds a reference to its signal struct.
+        unsafe { (*self.as_ptr()).signal == (*other.as_ptr()).signal }
+    }
+
     /// Returns the objective real UID of the given task.
     #[inline]
     pub fn uid(&self) -> Kuid {

-- 
2.43.0

