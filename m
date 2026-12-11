Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994463;
	b=uk8MfFan9Z6dsJKXHxQv80vmGefpIU67ubZghgPTFWyeVPb0HjOuyvZxbb7GzLYxi86C
	 LhR5u/sCKaCjwAkhxYTys/4we0S7qzPxlJ5gpgAS+ZobX4/MJNoQsos39z4pEVOEhqKT9
	 Epv4ev7l8HNdwh63xnLhuGZhADHlDhtEqKfyPKRN3yWm5fpetIl3s+BLQOOnNHjeVYvks
	 Nyg71OlqAYotsjaT8kn1pFGSqfckothmhIWz72ZkrlCQvx8gynAykrso+aWu5Jls8lU19
	 TamzpiZTtZXae3xDuI+TYQ9MrdcWQDJMP3uNK2a63D2S/VuBjXN3CjDnLm+FtaMvJnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=SQ043zKlx42tX4rMRSXMIZpj7CHaq6IzIDBksue5LEw=;
	b=mu8dBU2Hr/aDlWa6MAx+FGn8dYKY5Sk0GJJlBih6iULGN1nuBTontDXEGV+xiXiAxSkv
	 zxtIaPKxh6U3qJdZc6QhKskLYvc1m/OwBwgLF90LTnVbb3fAd3L/iw+OQrV5b4/eGx3Wv
	 5G+22hehk6tdNGrK0GZ9VTNJo/zA1Dc5BNXJ9nMQaGFYe9nfOwh12PHKaPf27yS6HOijL
	 uESUNUWWu0k5cqheYJOo8bR1D6RIAyHL4Yd5w3fqV9vxe84EAYT3m0tejLA7sp3wxt/2E
	 lHOABmDSgPrSzbLWQTgmLX8tGg2r9SiF574utTOickJCxX5UtM/mxHOzlj6lRv0OZoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrrmR4o+;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC95606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFC95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrrmR4o+
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f066274caeso5581705ad.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994462; x=1797599262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQ043zKlx42tX4rMRSXMIZpj7CHaq6IzIDBksue5LEw=;
        b=jrrmR4o+VGvSsViEVdUXT7lemlfrsYSwmnNmWo5RL3TSGXmy9WQJy3aUaZNNyCFv82
         vtZdk5HY4fK8+KaoMn5reRptIxgNUfz6AmJKt1rvxHiy62kSnO4OlLlR5U2Vs7LLJlHO
         dkPvzoZ+S47eP+s1c6uhWwuevOhtTuTYmkcD6OWEP7ig0b28JK5r9SkyNo761c+/9fDh
         iCINB3J+tbLlXudpeRj7TdunJhAwCU2vxDjXtxk7pYc1i1f8IMJeUlmsQiMKZAqgsP03
         srIkkUPTacQOCHjvJ/SmlQ2ZlnQuVN3OZWRaHmRzd4a30bVaSA9FSL+NuaDadFcPi0vP
         2rkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994462; x=1797599262;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SQ043zKlx42tX4rMRSXMIZpj7CHaq6IzIDBksue5LEw=;
        b=l5fxTq+s3wdkK5NVNZk+d22dUpo0QpWJwd+7L4Bzoo6ZCOjknATywpDy6YTQOFqmHJ
         KECDCCOBzbRn6LhQEtOnC/c1h9Wrfp55uqRiegehoypceg4nqzLgVaO+mGaLJbXbkbXJ
         86GBD6hEw2ZdXEFgroCU66Nq5QucYIb851RJGNk99NhmoC/HukBCM0uvIp2qbUBfjlvL
         qC1Ki4oT/9OvAAgJwt5W7T0yvD1I394t58v98oMIVWkRrRvr84a9e0xCJ8BAYX+D4jFA
         4EV+Mn+HjWblnI1N5OaMNfqkfGer/DGh81RnrIr5b5SV73gh1pnhFZavHFbDLooDUWgb
         sk6w==
X-Forwarded-Encrypted: i=1; AL+hErGptXOpEUclDjjKhVhn+ZVHB7py2PKayYHdOOVkMNPuUxI0bTGl/qvR1i7xk3Q/sJRWk+RCWus=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkKCEESGNd+NQfq/+Z0E7aCsoJLXpvEjalkFXka2OFUlk55FO1
	lfk5CVxHqByTzKoQ5WEPjhNFIYwGCsIXwKmZ5lJ0xAsxgjn5yc5hNXUS
X-Gm-Gg: AZFdTZdwR9cUsh9BTXK5CAjyHGdVDUte+lJ5JhHmwhddU3/8LAvb7MzKG8KjDBlp1aG
	T8lOjASbqEwWJIz2k09ZoKiRccaEM1idpOB95SFyArqvgNU//o1OZp7F/CzGeUQkR6lAnugx96l
	8AxRnZqQDB7iKMTI2wxUKLZSGtPzAnaHj405RGRS6SiZjLBAgV7cEft8EDzES0j2odIEfj1DXrn
	ydZi+t69eaQ51poG5tfFETlDDKk5qLGDNeOVxAH2kRDRbP/6TFaBEwkxOFsx3qKz7RRoLW0sQmj
	bFF0tvr/RwTj7Rsr2UJ+NMvU/lgqjumC7GfO+0TUbMnTk+yjdM9ONRMoH52+So1BMWDBJLSX2Pg
	AWoi5FUpZgOYxUXwc+rJom8ZljD4a83aERGUtIvFo8Xgqsy4TxZCglZSGupBfpLjZqs9EY1zr3u
	IARoB67yI3jg4LMmZajL+AvWMGPB5kMdIPTlp6ibXtxFKvzsiuagTDatYPEdFa85QgeKl4UADJw
	g2HH5hpd0ch9KsJCMC1p+9c628zaGY4RcqhzBNY+OMJ6jAbuEtc7NMtdqN4IsaA1ftBt52papnt
	5dieTRw3ZDg5RTsSHW5+VoqW37358t95l2tD1D+nQ2qjQB71KPknhFOLLVnV9zgHAvNVDGgo4LU
	WYFHK0FRyI+qaUsiqZ7tnfYxDkg==
X-Received: by 2002:a17:902:e843:b0:2ea:8265:7320 with SMTP id d9443c01a7336-2f47bb0a78emr31740855ad.56.1796994462278;
        Fri, 11 Dec 2026 05:07:42 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ad693sm17922815ad.65.2026.12.11.05.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:41 -0800 (PST)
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
Subject: [PATCH] rust_binder: report EPROTO for transaction-stack protocol errors
Date: Fri, 11 Dec 2026 21:07:31 +0800
Message-ID: <20261211-binder-review-23-v1-1-49dbac49cc3c@gmail.com>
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
X-Change-ID: 20261211-binder-review-23-973632c84ea0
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

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0023
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/thread.rs | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 4ce6fc533203..e8f93022437b 100644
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

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-23-973632c84ea0

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

