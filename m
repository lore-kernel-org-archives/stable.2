Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582736;
	b=PlqHyGo/h71fjtLX7rqDHjSL6cG7Q9r8CJpKXq5bhO/7p9lIJsTzkrTn1B2NyKQrQt+G
	 kBR52TYJmu+L9FDWaQIPzdQfIbX/vEj7G3S1FuCHOqxABvuKSVX2jZJGaPOLE+fDG6vIv
	 2k8JphD85wd0bPhh+RqM/zZOC0l5CNsJF8DorR6+V2s96ve/gKwb26CJ143nQ2SbwHNfj
	 sOPW1yLxsqoOcZzFmYeUya8NWQvlC865kg4A/wehozBEZZQBlM+I6KXjdWUTR7rzb5bew
	 wS+jZg8TaxxdlOcUrIx6jMaxDaOAgXIduETQw8JlSSDzTYdflSkG3YiRfPTZtuovvMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=tn3FVqKe/yKIhv5/FqLZTILdsmjosLVe5Z0M3qQD2pc=;
	b=DiNVWklvonLv9N0wkIbrJXK2jA7qZJoKoX8YR4rPBQZmH6+WRBt2ceHVEt5LLuaODvIb
	 Bwh+VH28mXg9m7dgISYbsIYG8JUpc3Q69n3RVFRZdux5NrpXQGJeDMdpmDZpv5b2rnd2y
	 /Iwl0BulJ07u6u8ECRFiDHKcupomyx76VRvLcPgdFnei4heZaP0g3iUqLQcaTGaihNhgQ
	 FO0ZbwzNMHLbOcmprLL9WxAYk2tmvF/P43lASFA/BFvZDoGra/fkUIxwdcPBoOmyxRxr9
	 0M2e1PIltwpLgaACe+UcH19qhKgvXHzpAiuyjcrnrzKl5qt0Xs31C/unKihEhIDgoiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaoPSyw3;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57A5606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B57A5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaoPSyw3
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1056070a91.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 00:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582735; x=1798187535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tn3FVqKe/yKIhv5/FqLZTILdsmjosLVe5Z0M3qQD2pc=;
        b=XaoPSyw3fioIwsF9rMTQqJ6+a8dwCQsnngjuFtibRi/mFCkzxT3eRh0FHZk/tIncq8
         2SuM72Tl+zWnHo5MsRy9XzDkvF4M37n+fLLYcL98AJTZebftawc0FEN2uVLoXJNgFo/q
         2VnNr1L+wcAnQWY2NLByfF6idyuKe9RWa6eSvOdtlzPvubKUM42guZobBZifwA3kl9RV
         o+GFVvoza5oOQiXpC2vjKKQ4kTH7ibwFpaAo9p9MUoQ7C65b8rCd5D3AqtcQuaw8CFKI
         ZBzwoz+TFhBWAvPsf+yqMdNgc7p+d/tI0k6s/L9YNT5IulrDsZDAppRPKpO9kfD3o7Gl
         ecKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582735; x=1798187535;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tn3FVqKe/yKIhv5/FqLZTILdsmjosLVe5Z0M3qQD2pc=;
        b=yNIm2ewKxleK0Zmw2d+kG+BWb17jUhS0bEZU1fZYheOLbYlI9y//LqtYjH9Uc4rsJR
         2zhopaodpMhJObKXW56XT1A5QveGJMdXR6zrGdNMkTpPnURHE7UbgiAp3WjB1zr3ZOyJ
         Z2dWTAWKgFSnRrFdPZxhPrLcKJdXSZJuqB+fXMMgulU45UKLbI2hYlYI34gy4ZVyaoDX
         ETmHqQC/nxbEWIBUlhwn0ivtnHDWF6PF8o5v/ta2cqPokXot7ae6IavgRViQLnqhtDKG
         GrbFcfJ9ODXpUjZR8UFZIiYWl7OwAKxnila8KdIO4fDpVGDm8tRzA/P+GHrpA6Y/GF0D
         vqpg==
X-Forwarded-Encrypted: i=1; AL+hErGvyqdbnmwbhH/sEKozzR/gN4ackul75jf7lUg9EJmDyepBfRaX7sBlUtmrav0xyuGoMQaaDxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzZa6B/AOSPgC6Vk0geF5Jb7gjkuBl8ouzejf5koA7BncLFf+6
	/UPg5VPg2EypSPwwnE5Tpa+evLC27mt86XE4TB2ywLP5i55JrAOVuLI1
X-Gm-Gg: AZFdTZeZczX/6+EG/BzoJdAf0WqwRqjUZ+5OZgrx7zZc9Q4kdo7NVx+7cjppSkQHjHA
	gNygbnRIwlD3I1nasjjmkmyeQdqfayExOWgbDQuCbfoP7lWG6sU276xS9JLbJfZCyN44YBAkf1E
	fhdpdkpRMi6EaqxEMDoW0dqNbKDzvHpiST9qulgGMwalrFWyqK5lcYDWiedIuWfQUb+sMIJgR5y
	UaDFp5j4UTv0KW1GkrCe+ftJXw9Px3UPPlviwhzpjlkdUOTCNt1mMSd2dMTAJQrgzdoso3DQHsx
	V7DZbYQKwGqIWdHyG6NvWUqPnvg7Xhjp//8rRxsXn2k1X+/o+oPam40TqChnMlQoNHs16dpGVaM
	lD0k4mb04MDeAPWjI3s7jl8fR6g156Jvnwc+4Bn4W3SgSAUOR/svEdlo785mqjnsACazWYfGvVD
	lAD69MJ6FJsxibuiFN4J/8kR/JxqGDdwCpFb6WU1E2btp69XUYwB8YT21TPLLSlupWwD0FWjlTR
	oyLmKYhnp6WJ5ovODJg6pLlPZEf7mi5LZFRDKxOGJDh6on/lVse1z2smYCRtOOXafx11+6u+6BC
	CrplOI64fjJGVzTORQe4MhvynCDJ32fcdy+UOWPK4xJjJ9hxYHf2CsvuQLOI/BqS2snWRDSsWZU
	fV9GGFcXQ3wgS4lRUq8vEuqYzPcEJLEJ01+jq6XkOiQowp6A=
X-Received: by 2002:a17:90a:f16:b0:3b9:85c5:9ad9 with SMTP id 98e67ed59e1d1-3b985c59b2bmr1736510a91.25.1797582734710;
        Fri, 18 Dec 2026 00:32:14 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm20085767a91.3.2026.12.18.00.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:14 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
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
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>
Cc: Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 3/3] rust_binder: report EPROTO for transaction-stack protocol errors
Date: Fri, 18 Dec 2026 16:29:36 +0800
Message-ID: <20261218-binder-batch3-2-functional-v1-20261212-v3-3-512a2b726c6b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218-binder-batch3-2-functional-v1-20261212-v3-0-512a2b726c6b@gmail.com>
References: <20261218-binder-batch3-2-functional-v1-20261212-v3-0-512a2b726c6b@gmail.com>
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

Rust Binder reports EINVAL when a reply has no matching transaction or
when a synchronous transaction encounters an inconsistent transaction
stack. C Binder reports EPROTO for these protocol violations, which is
visible through BINDER_GET_EXTENDED_ERROR.

Use EPROTO for the corresponding stack checks in
pop_transaction_to_reply(), top_of_transaction_stack(),
transaction_inner() and reply_inner().

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable@vger.kernel.org
Acked-by: Carlos Llamas <cmllamas@google.com>
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/android/binder/thread.rs | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 71cad241acb4..141a65a11856 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -367,10 +367,10 @@ fn push_work_deferred(&mut self, work: DLArc<dyn DeliverToRead>) {
     ///
     /// The `thread` parameter should be the thread containing this `ThreadInner`.
     fn pop_transaction_to_reply(&mut self, thread: &Thread) -> Result<DArc<Transaction>> {
-        let transaction = self.current_transaction.take().ok_or(EINVAL)?;
+        let transaction = self.current_transaction.take().ok_or(EPROTO)?;
         if core::ptr::eq(thread, transaction.from.as_ref()) {
             self.current_transaction = Some(transaction);
-            return Err(EINVAL);
+            return Err(EPROTO);
         }
         // Find a new current transaction for this thread.
         self.current_transaction = transaction.find_from(thread).cloned();
@@ -1271,7 +1271,7 @@ fn top_of_transaction_stack(&self) -> Result<Option<DArc<Transaction>>> {
         if let Some(cur) = &inner.current_transaction {
             if core::ptr::eq(self, cur.from.as_ref()) {
                 pr_warn_ratelimited!("got new transaction with bad transaction stack\n");
-                return Err(EINVAL);
+                return Err(EPROTO);
             }
             Ok(Some(cur.clone()))
         } else {
@@ -1405,7 +1405,7 @@ fn transaction_inner(self: &Arc<Self>, info: &mut TransactionInfo) -> BinderResu
             let mut inner = self.inner.lock();
             if !transaction.is_stacked_on(&inner.current_transaction) {
                 binder_debug!(UserError, "got new transaction with bad transaction stack");
-                return Err(EINVAL.into());
+                return Err(EPROTO.into());
             }
             inner.current_transaction = Some(transaction.clone_arc());
             // We push the completion as a deferred work so that we wait for the reply before
@@ -1439,7 +1439,7 @@ fn reply_inner(self: &Arc<Self>, info: &mut TransactionInfo) -> BinderResult {
                 UserError,
                 "got reply transaction with bad transaction stack"
             );
-            return Err(EINVAL.into());
+            return Err(EPROTO.into());
         }
 
         info.to_tid = orig.from.id;

-- 
2.43.0

