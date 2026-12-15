Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335859;
	b=1Z8O3V92tcdMdZ9Cd/46dTGhgixKpIvCUIotI3lr/b7SbPLxWm41iidgUUgUMI1duf+9
	 WMcS2BZ3Bf2ln5/l3io3raF7QXjpv2gHreoAT5N7t8VsI390/adaXka9qgRrUo7z2Hgh1
	 93ytTtgfj12OERRG7rQ5bQnS+WtqJ392WIxZ1gs5CDhT6yHt4wHVO2B9X6YB86vt097mi
	 Qp7o/2E7FeZ6rK8An0TRpTMnV6dmkzBiJYUcNtv34SZH7utPduIRiD0Sl+lbut5P7ddWF
	 x90cGpwk6wRFQEUzHWyCkW+aTIMcwnj9vwt9+fe5wRK/r/dVq2Oz5I3qSYmkwqj4GvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=UWu5ZcEdUmzM3K71m072ilAp82LdzM2ZQim6kOd3WI4=;
	b=lSEHOuqxX4nDCXVqVWzGwjoLcPnDTe4Okc1jPP1kNcbUubIhFT2CGoQCABVA9QtuXLmI
	 z6jCryxjNmmD9FIcKlU86wet3evU1rzFfq+FtIRkA/cGQ8Ke0eUcyUNufRLazXMh3cwb6
	 fdG8yKhnuJMfLX1+Li3sZQi3uf2OsV5GIfI50enMU4IQyaPvvKheTbAKzjVq6ByEaLgPp
	 GCEQXOscUsX/1y5qlAL+o6VEH7fkB5G/aiEOVcN6beUA6XMqyL3zBdSFRqT+gbDonLtoP
	 rtJUdshLbzMllJoNIri5d+0V6LC/i94JXqDDzzJs/kS1eE4bDEipuQ1o7SctzoPneIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VsjyUoSU;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57306606A68F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 11:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57306606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VsjyUoSU
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so5849945e9.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 03:57:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797335858; x=1797940658; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UWu5ZcEdUmzM3K71m072ilAp82LdzM2ZQim6kOd3WI4=;
        b=VsjyUoSUeIMW7m16VDDYhfxDg6ZTeZhMzh3V6V9lCqR+G+QaRB34I5V+eFlRkhSQG+
         FI+1pBtamgQxfjeTsu2eoMhCN/7OUk0XFVNaH36LyOQmCNINg2ELncu6LorYKE7+WR8A
         oqtMwbegdmaK5wy4Spevk6LzBtKPzaRNBVDOPVirU3JTU/GQ1gXMnMaKVu749Lerrb4+
         ICg6HvqcWULcY1zc0lpISfs2f5cN8GTpwZmgt4iylv4RTGTMdX83y/sp1sQGAIfWzKFj
         /GfsRw2YdcQOlQoUbUnH3Wlsy5mCX5KRPwML7STR9smQJwZ1LV9df88qcbraG2YwVtcx
         TLzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335858; x=1797940658;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWu5ZcEdUmzM3K71m072ilAp82LdzM2ZQim6kOd3WI4=;
        b=RP4hCxsoQCjvL2gj+XMuN6SsEQZzzJB9kGJA1SERozA4TW9+jTZK+Z2+6ocYeoVn9p
         Epk7nL5uTUeaRFyytDD6wCzRWGn0Q40okPNa3OEBBNeThUGc1eXekAfWiZZ7LZ2tv/mj
         JFCEbulJCyh849MritJgdUz3byaFUJWvUzeYeVT8cmZZukr2BV7AWO1cT3IQiYTzsTtt
         N9uPBbOfMOTqKTMGJPID6H2HJSKRYL+o/xKAB16FNGM42VWqgjWSBUZ4Kf1dVJCHk6Dc
         Yx8elGNm26rfEGoElXjMcPrKyLVqDp3NzQ9oyk+HQmqV2jHKjxBqFbTRnbPqhx1gY+kw
         0COQ==
X-Forwarded-Encrypted: i=1; AL+hErEuNChGGUKEPg6qWdnzbDRY4LBqt7u5npUc6lIO3jmj174EP9MESwTzeZ250zwQws+B6RrBjnE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTXvi0P3N2m4kB7wPBXjWUwU031aj/v/z10OIGRIiahF497mm3
	gTuKwUVCCJRg+LH8s7XsC7OkA7snhs4FZsXOWCaC6egwgmWSUCSarkw5SERgyH8dMhDAjSaJIjd
	qdoJHLv99QkvTwfU/Qg==
X-Received: from wmlz7.prod.google.com ([2002:a05:600c:2207:b0:4a2:11fa:1981])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3b04:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bc3689ec10mr164521685e9.20.1797335857648;
 Tue, 15 Dec 2026 03:57:37 -0800 (PST)
Date: Tue, 15 Dec 2026 11:57:24 +0000
In-Reply-To: <20261215-rust-workqueue-v6-0-9143688862d7@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215-rust-workqueue-v6-0-9143688862d7@google.com>
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=1921; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=F4Xek9DKgvr9Hq8Rqibc0xIQPreGm7UQEmVzW8WWQts=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrISstqv0gINxB1RbQdmDEfLtoL+k9EkgEETkQt
 2pooeOMKVWJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCayErLQAKCRAEWL7uWMY5
 Rp19D/0abVuqqMuklxalYWwHn302tn5pEOA+C0VGua7R3w+503GDAYEsl7cGHAwlBQ1tc+1Qr4K
 Kt9McWVJKlLQtcDHrXE6RxPyLUQpCAXI5w5yQlBVyDftn4c4yHAMtgLgmFDVz46USZPsXv0bQTW
 zKIL1U2UPgHgEVMrFm+j1Op5diPR+W+YWoCeJjAxGJm9QYKxrJ1FInVfn+RvpnJuPQRLA8HYFw0
 YKkfyBe0eogbiuftEvZ3KNvTIB4HTQ/DIUxmcJBg0QMlNmGWz6jGc9RBExywiQ+uOmR5on6cVR4
 hS0z8ySVaIAwPaXLlsr/sUyZNKxBSVOJMx5Bn+Lg1klUqDDtGfxUNJl9Y+3bCA61WOcDcik1Vvb
 6Wwy83I59MRd5/yolthO/VGSolJSAH9gB35q2+Vb79DyDGnOt/xg6CcEtG+e0YbX8/Y3h+vZHfN
 n4PJJdJlCTZs7t/F85sa9HXZIraG3I6+6ymLqD6zVtiKWt1kjkZMnFdOw9N9JroJHfDkSOQ3RW6
 ARp+58svoiluyDQ2BUq7MMLUGlDnOKSSUIrMN7DzWpQNdZnUd2+Z5b+C+oX7Smnj1dA+0ZVaQUn
 UIsORVrYnih3NTBNTp79UD7MggYWqinU9Aur8+Drl/MKVlvqTHL5A5UnwSRxw98jBTKYYvp2wL0 QOvp+qjhkPj4Ssw==
X-Mailer: b4 0.14.3
Message-ID: <20261215-rust-workqueue-v6-2-9143688862d7@google.com>
Subject: [PATCH v6 2/5] rust: workqueue: restrict delayed work to global wqs
From: Alice Ryhl <aliceryhl@google.com>
To: Tejun Heo <tj@kernel.org>, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Danilo Krummrich <dakr@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, 
	John Hubbard <jhubbard@nvidia.com>, Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
	Alice Ryhl <aliceryhl@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

When a workqueue is shut down, delayed work that is pending but not
scheduled does not get properly cleaned up, so it's not safe to use
`enqueue_delayed` on a workqueue that might be destroyed. To fix this,
restricted `enqueue_delayed` to static queues.

This may be fixed in the future by an approach along the lines of [1].

Cc: stable@vger.kernel.org
Fixes: 7c098cd5eaae ("workqueue: rust: add delayed work items")
Reviewed-by: John Hubbard <jhubbard@nvidia.com>
Reviewed-by: Danilo Krummrich <dakr@kernel.org>
Reviewed-by: Gary Guo <gary@garyguo.net>
Reviewed-by: Andreas Hindborg <a.hindborg@kernel.org>
Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
Link: https://lore.kernel.org/r/20250423-destroy-workqueue-flush-v1-1-3d748=
20780a5@google.com [1]
Reviewed-by: Onur =C3=96zkan <work@onurozkan.dev>
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 rust/kernel/workqueue.rs | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/workqueue.rs b/rust/kernel/workqueue.rs
index f7072dbbdf81..9baa28de87cd 100644
--- a/rust/kernel/workqueue.rs
+++ b/rust/kernel/workqueue.rs
@@ -302,8 +302,15 @@ pub fn enqueue<W, const ID: u64>(&self, w: W) -> W::En=
queueOutput
     ///
     /// This may fail if the work item is already enqueued in a workqueue.
     ///
+    /// This is only valid for global workqueues (with static lifetimes) b=
ecause those are the only
+    /// ones that outlive all possible delayed work items.
+    ///
     /// The work item will be submitted using `WORK_CPU_UNBOUND`.
-    pub fn enqueue_delayed<W, const ID: u64>(&self, w: W, delay: Jiffies) =
-> W::EnqueueOutput
+    pub fn enqueue_delayed<W, const ID: u64>(
+        &'static self,
+        w: W,
+        delay: Jiffies,
+    ) -> W::EnqueueOutput
     where
         W: RawDelayedWorkItem<ID> + Send + 'static,
     {

--=20
2.56.1.987.g2ec0ab4260-goog

