Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474141;
	b=G2/XCtBaz71tG8qdh8gqc46m/y0Oy/AIDYMauEKzGqGHehP0GkV/QZPcs40WVvJZb3nR
	 Fm+mAgWepeEYmZA8Ndw51FYFI97xAOIuVkZLBMx6ki2MMuHL9Y3wi0cJtaCxgjQeuO4pF
	 HU6RLfEpBuyv7pBp7vwKRHweRdsmMz4cVn5E9W0iLviierdnkQlJF73ElnZgsNFeKiwgB
	 kp1ZmdadMfWkaZ/vqfr0KHz4HdF4z6KGIcOnpMi0XHRGSfrujrwzWT2pmnuq9lf1jcRhk
	 6k3TpzSjtYCTzX/nAP0Hpd3dzlov2PAb+OMtitOfXAkNws+Q9MvX3k7Z6G69i6lCRcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=w7d2b/Wsw4K3uX7S5E1M+ywLkLw+sS4jEQiittJn+eA=;
	b=UKzWmLiWRy6QJoII4AwGIUFY7hARch2mzug+z9+To8h1tO01hWUr7arqryPd5yPQraV1
	 bIEepdDMiM0eGsCG15unKiirVtFocxrkdH9EMpNqgts0cne23L+CV5U/e/mIdZlLUZwWk
	 I4XruLC40ew+v1ipb3jAP60jgPhwNmLoT+p3fO93HIenyOHiw4pfCvvZsZTR/CdX+Ohr5
	 kB5ZeHz6vd4M8o31Ad3MaC9niwJjMZNOk26BXjvK4+8SZp2j2qnabuNVVdrF8aFkyOrTq
	 oAQTrfQWKVGB+YbOacARox0Gmp0wIMsUASECwwXcgVDu54kOj3VFcY0wMmnO+MyTJfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h63rolaS;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71382606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 02:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71382606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h63rolaS
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso119446a12.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:22:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474140; x=1798078940; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w7d2b/Wsw4K3uX7S5E1M+ywLkLw+sS4jEQiittJn+eA=;
        b=h63rolaSijLaLFR4kvPzlMFbqBk3RVX5qbgRRO04xbOddNJpejwbIW9WrFn7hcWFpW
         uv8eOcy3GEOubnhx9Z46nfdWrAl86dS+FUHEgvVx46A2E2spdJ1Nk7gFDE+Yd7eGVkBR
         RubuSrvvSiFe1cU+YzBGxNJo4rSfUmKSZ9/pYi0uKo824HAJCROrNECtCBbtJ1WJDtO0
         FM5yi59XV08AdywZi4ADYPIokX40hojLqqrl1qp2/c3pEYF+H+SdyUlLCkBdLx9e0RWZ
         lejMGprJ7Z/GbJFitQBGNZ51Y9fa5gLCG/tbM2339HCLR9eDFKsdqOmcuBKLD0YzK2fc
         QHbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474140; x=1798078940;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w7d2b/Wsw4K3uX7S5E1M+ywLkLw+sS4jEQiittJn+eA=;
        b=z6BB7NwNLYx9nmykYY7oD8cr09Lb+FbnJtSlXPi0QD80NsOFIz2fXnqhVPMJhloQCs
         kUBNbr7DTlnO2ysvTp2dTSwsBnaSgw6/UuAi+MPl5aEkoZubTjYpx2e5Du250vUqZGaL
         R6mLPqTDBNL5KKpyctgZZFghuxCMNTrQ81X34kgx0cg4xm+ENQj4vwUtTInoKEpWlat0
         ovfbjXBpA6Ked4wLxPG9bUhoG0MA9lrYi4iql3XqGoimLt5C2S+EETE0rvd7dcSWCfG3
         s9yoPfeF4QJN+WGx7T0J9MXJMKX2dJWEU+lGrlwTQoOJbEtJfqtJuos0kiJ9gpLaDcyh
         PMgQ==
X-Forwarded-Encrypted: i=1; AL+hErGkg5z+hYYQn/3n++UT+cnTc1PMLi477MfNjlvXHen87Y2Q0vopCWuq1zvb3tov9sAnuUnoUu0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1njFeuYWhh+K5TWSbwnLYqFdp3VSttQWgSXrSJVsCssOEF0gc
	OuwJq2QOswyuwS0+zu7eh7GkFm6WN9RcAKq5kE80/ppv5S5vHUa75Pz2
X-Gm-Gg: AZFdTZfaN+eWotCcFFS4PeZ8B1bD1a5B9jg4w5YBcgVFOAbM1YJBWvdwUPYUMeHryB3
	NwTwKXPISMBvZD2t1NMMvdlYae2pqaatglPkr30vF1Tk20e3fxqiSurx4Z6H8TXxPd7gMUEmQoW
	R/FE4m+RsPWuqvAQ7afpGfur+CT2CDCLOQV2wrx1v3otEo2YKSwIkQZsH6Lb2FvyFWyaOkE/EDy
	Z7Wf8bahS9BlJiZ7exwAvWZ8njQ0yBGQed7yoGpPNBL2BjSvRw2FoiI0XkI5S3qvi21S6JTXk/3
	nN6ol2oOYU4dPUp9/Po/Ry1FXkA0/dAYwpGuJFRpjEtI+VyrKgBRPXof+RjLp7Isj6RjDrgLQiH
	xIb78Af5VZk6HSODbTe6BnsTudejoK4KZoqMchluEtuhog6nxI4jLe6R+KxQyVNAzWrwJVVdFtn
	SvvdhrL4tOAGU7Xx2PiEicuKluQObx3It+l/mxwVtCSx5GSKgtwgZciFisr1E2JZ8sx3hhhec2a
	p9u842/hMLAJ0xQ4/rDp19A/pcno9p5+2Nfhmp/6Tk9WGhO8q1wdNrCwiQTgMrCzetFhefs0Qyl
	zKpd+vxJfotfOl9Y3sr0MvmXjs/QLzcXbrX3kpxflWvcoppXi/Ncpq1LwLgoeqf8rRDh9Uu/UR/
	indeEuW9pT3YySJ2cUDsG8+WjYr9NICldcgoD8YE/XfWi5Cg=
X-Received: by 2002:a05:6a21:ed0d:b0:3f9:b55e:10bb with SMTP id adf61e73a8af0-429eb5984ecmr452354637.87.1797474139725;
        Wed, 16 Dec 2026 18:22:19 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d66eabsm2665181a12.15.2026.12.16.18.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:22:19 -0800 (PST)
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
Subject: [PATCH v2 4/4] rust_binder: report EPROTO for transaction-stack protocol errors
Date: Thu, 17 Dec 2026 10:20:16 +0800
Message-ID: <20261217-binder-batch3-2-functional-v1-20261212-v2-4-3508f53cb975@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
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

