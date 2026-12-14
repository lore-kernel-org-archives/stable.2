Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259428;
	b=sLgQT+6dSxUYDU8qrYFXQGyuBnln3gzNifRoadv1wN+gC1sV+cFz4RDduM/cfHhjXn4L
	 q/lNaqfWrhuPox2x9Tat8dQYi3wv012IxgMxXS2Y5Pw9txMjrDfPkBwEbIBIjfHNOg5KY
	 RZcYuh315jFJ6CA0C/rC2tcIrWjz4QNQ+BsLpKw0G7MkfoGx8BhnG+WQYjGkw3Qf29GrP
	 4xj46ljfLmxt0AFUrx/xF9N4x5vEhVabbLyG8WcN/26JDnn5MCewxk8HZgLZE7tuKltK5
	 Vhtdq0MDV54PZW9wJCZTR1zKSRUy1vdME46yBXnGJ5SObdnwZNflmbb29B4zplcPp/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=uooghs8jJErgWQINRi84ym5Z/hpSXOaw6C3nJVOfJwk=;
	b=YCinpCPBwBagTUyuXNjxz/6a4ogy9P12BdIXoCVEkL5IOb6alnCUU48OfbMaCH2XnEMx
	 lHTZS8Dl+WErowQZy8MZHHL5THSsuxj/jQX2Gz7TgXpRvML8upgwtCveVgT+k/f/+Y/St
	 NEE6Ptb9eieQbQJ9IPaB1xbMmbzyp/e8RhtxsEr9hILEyp4onVOAmRk6UpND+IYzForJm
	 qXvI0ElJ3ZltA+mVkwF27vn0WScRq3nkTV3PAoxlOMdVcrsm8R2rNWcGMP7V5Cw6P0xgG
	 ljt7kcuPXC85I0VK9eZwQRu43FHq/EBfUpm8WsEVrlduTuzvw8ZUX1tEvoL9fFuzWXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UDk50i8/";
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365D6606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 365D6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDk50i8/
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b402824d07so2199753a91.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 06:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259428; x=1797864228; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uooghs8jJErgWQINRi84ym5Z/hpSXOaw6C3nJVOfJwk=;
        b=UDk50i8/sIuKEMrBF5l2avZF/RbNLAnJKFIXaZrQ2Uwm07oTJlnXOVsVSaLmU2hGN2
         e43LMxmEwOaQIYSHIMkhKUK7rCvSJNiNmJWTdMjbnk7Ol/E2nDVyb/ww2Qw08MGGJFbS
         kuc/TTQ3osY94odljPcKBs1lusDKVBnt23tkbEViYHyC8OPcBxobv/7N0X8I6YV9s8g4
         SbjNtCLZZa4cYLrICONAjCf5cxK79o7slsGvQ0cRg5CHU7CXzlMEmJpmTE/zXKK+i0zP
         93rMVbQwBSYeuBRQToDvLihzyYHKpPy6HEGGjlDcYbhnL/7I8XFKQYD2/97seMDdRaZV
         rOgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259428; x=1797864228;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uooghs8jJErgWQINRi84ym5Z/hpSXOaw6C3nJVOfJwk=;
        b=BFfoIFtLTQo50NgArtx/6akM4eFB5Fkb8WJKtGT47MImNu2U8H9tqRetYsWnRxC1wL
         jf3LzkqBsBZ9aF4KwrqFZwcm8ZLEW7hFhxpVMTaRMLte/oXQ25gaqhR/vr4Ri2GBrdIU
         QKIoiqE0WrBZwdJ0pk7XuevmJXey335bHSju8tz/OZNLmokesEQlTPXCJxuu7qCMYXy5
         PsyBZWt020T4SfMotBl8/fP5MKeu1tSyVIlQTT0Qp8FO6gDeJ5d+Urfwcy4usDwFXOWO
         XQh6Wxa0Ou5hbdaloyt7mrHW1VUhKeDvMb2mv9b5beYf2+gAMal4BIgKxpUB8nuq5W/5
         mm8w==
X-Forwarded-Encrypted: i=1; AL+hErHKAjpZrlJ5f/+ECGK9NPzkVVg75GiRjt4uW1tlXUoRqMyw/+Oc77djpVCnek5vBdcKwEahkHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzA7JaxJmPDpM+NDwV2elwXJ95Grg4CrVfbkzsFve93a3JypzO
	GqyWFqGolwfHwP/jtRTnY/gRU8XdR8uTHVCUfmzJrkrsjzvSwCb74RhK
X-Gm-Gg: AZFdTZeojMVoEzC2buOheDKr31ho2PMjtcln0r+KxPsEMKiCXBj+xwT3TwrOJJuvNh4
	K9/5/dXswGw2/Vc1bx8ycharM2vBf/ZjV/drhMi4oK7EBARff75XNuzZX/H+Uw86XgalkEyeKcn
	NkAOczHDddW+ghRREntOUGRWo4y7nb+mNwCE7luBKdJCFJctSAAc4gXz5L/V/6rZiOfA+IlEW7t
	2H+gyfz34cqxYOrtb9//R/YkYBAfWBX+2i/udlW9CbRgJfpsv3JGNpEdqw58LeGhEKYTn65eygX
	ajeN7aMiN5U0oRhVm1dBCUrE7luo7csNN1Ubc9SYWv3vnb7pHx1Zyyw863maxWGx/hEbkdeabsT
	rV8ze6Dd9wV50Dk44VBOgSGOaQNgARS8b+hmWvbDd2WtACIr2UjRw4bwOamh7UnC0s5l2dvDBpZ
	Rnd/m7CNTbXF/lxrU8YrHhKYgKv8zKjXfgOvdn9PscvDakobA9cdGz46XLbigqUUSlUigBfaf6D
	c9lX8QSKQIRK86CH6bCyDFnGK4OboVEVzBiim7AjHTh6jjx7rM3Pji7OV7TvtHzErJ8b6Rzcgqk
	syzDT0eofQQBABcKC6t0QaZSFDP1wIOnPRhXdU8QaxJalpNMf56rnkYn+bTME+F7dc0Uf+M1Qqd
	fI9k+TyF8xJmk7qUuWsdEH9/GxA==
X-Received: by 2002:a17:90a:f945:b0:3ab:be66:ddbe with SMTP id 98e67ed59e1d1-3b8e0628a75mr5478509a91.28.1797259427498;
        Mon, 14 Dec 2026 06:43:47 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5af653sm232799a91.17.2026.12.14.06.43.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:43:47 -0800 (PST)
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
Subject: [PATCH 4/4] rust_binder: report EPROTO for transaction-stack protocol errors
Date: Mon, 14 Dec 2026 22:42:31 +0800
Message-ID: <20261212-binder-batch3-2-functional-v1-20261212-v1-4-e9727a54c222@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com>
References: <20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com>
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

