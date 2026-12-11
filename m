Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995658;
	b=XkOAZmHk7Ca8BbsQzaQsHiwEbxFVnplclmXneCCgLiK4yKEgEbRmpVbLOGPM6DDHr54p
	 T+LXKpAQrdjcEPWiEper0vL/GWmGfUGOSf2sDQl1GNUk6qR3uG+xEzodGk82qoUbnyzAN
	 Wh9WnDmBsQ4huMydhktVqHePwFA902KSThch56HdNr/DXJ6p+sOf+1TqHozrR2bmwRwBY
	 MumycAQBqnIbPCh45VqGHQiK6sW+S+tLErmHOnVA3TWzb2QeZXhQliJqnXSKjObFuvJz1
	 efykwFARlKLutPIzT0tj8Ho0CE5yIxTbC2jtoQ8l1Y6e08qlWHe51Lt2ZynKq1MxE9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=n88tul9/EHPXva6h2PGQ/Ac/mAsAamvr7V5bNZijczg=;
	b=DvrEXdV/t9SuKpjT3vFDKvZN+EWw6sxfAnIKI0h7JVIff5owA9C6n7ww36uiCztv7knQ
	 ADSa5jU7cqwosKPBjrx48HhUgNMo9HFYzMTDsosS6ftZc6A1jGCIZk7Yc62VujlWX5k2I
	 UtUCZ7StQxP0NrZWoFMTPnPlyqXlgW/G66mxt1KVS9snQ9KgK53CpMj/6KoByRxSSL43l
	 uhTqHTg6BB2/xgfzC2UAUaDS3n0/1WJwe9JbQYJzybhjpVxn9sBG/OtnwxRPQhahSAA4K
	 eyq3OFQyFQaC1r9wRu2YkDBaJZLw6Up/u86Q7KhjU1yfTyo7LJdkoTR7qp56MSVuJPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BBijz6Qy;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D749606A6A8
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D749606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BBijz6Qy
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4915ba023d4so497042f8f.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796995654; x=1797600454; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n88tul9/EHPXva6h2PGQ/Ac/mAsAamvr7V5bNZijczg=;
        b=BBijz6QyQTa8EVTrCro+5z5CMEo3MWNiqrVwgmPPTDwYlfRVLV5SN7tpnnW3a4nGSj
         326bmDjzDmml9qyPKY8zJPBCKpbh7J9+GuNnOU5TuaLnqNm49vpkrdbDSqPEHM8HA0Su
         fFcmFXku6ilQ3iGqKwlr8QTIbdYgsk4wpif7lm/fKolWgN7gWUO+sInUyjRNt6WlrPPe
         m1XaEse7C9VY2Yb1YbXNqEyqhKxzGIMAykOHP4cM5J+de0x5zYaXr6aOeJ1xTdI5op8w
         dG+PScxTQmkNY6cDx9tr13tgiK8wELj+1qfYunnTydqWqX7JufaKggczfVb99C1VLja1
         Nz8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995654; x=1797600454;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n88tul9/EHPXva6h2PGQ/Ac/mAsAamvr7V5bNZijczg=;
        b=Drn0cHxRWlRgY82MBWXofoVQCZz2mPAqfadQc5YnIHckbn9S6XsKeIlk+Kn6KScSZ4
         nhPbGFOR44+DwyjjSgoUis0FOZ6dUfKuoFQuKLt/MePH3gpGQLqlpTiZjgyJs+JlAwpG
         FmZUSY68ED9vLGKo/gUZDnaxojhFbJrQMxQ4zzaysClKUdK6tHAnBH92UdgkUvuCdrJ9
         Hi3pJ7QYF+CJVtUiU1r5UGcecddEKmXuT+gaE4/9LMOzZVZguzUhJMSyGRsBlDRy0vti
         HSrnN20Oks8Jo0gX4TDDwdWggHMgqjI7Enw5pFTSFwg4k8Y25Qq1eKqO+bqR6QU2Baur
         rNPw==
X-Forwarded-Encrypted: i=1; AL+hErE9moD6Rs8XSuFzU0jUTcR+syKbTUFougc7RqNMw2g5BMb5Jd7UP4tsKNc4cphTjAbwNDjounc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8Nag5c3/pyZ3CU5L2wEL6l1BaDx19WUH5TcqjRt4dvaiRC2L7
	aw94g22kN8sz1Nwzw58HwoTa0gWTkJkaLvpsJnQwSD0rYwhzkMBcTrBa0wQUe1mK3ujIVtHjORj
	fRxd92VVoB28ISLtiEA==
X-Received: from wrxp17.prod.google.com ([2002:a05:6000:191:b0:48f:bf6b:c658])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:45d3:b0:4a6:d298:832c with SMTP id ffacd0b85a97d-4e33fcb9ea8mr2977098f8f.31.1796995653307;
 Fri, 11 Dec 2026 05:27:33 -0800 (PST)
Date: Fri, 11 Dec 2026 13:27:20 +0000
In-Reply-To: <20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com>
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=1874; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=W6DCCgyJv10U2MSr8Lezm8L1RaoLDcj9ER5gqvIJX0M=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrG/pA2+HwpHKGx3BCrJSR5HcOXMs1GXIek8S/B
 a9jQeZjoUeJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaxv6QAAKCRAEWL7uWMY5
 RqABD/0SJn2dkApFEHiYhhheive2CUqhVMAa8BSiupkBGuzTVg+q000LrTaVjm/FNF/b7j76qfr
 dPabCqPi5G/LmeGwJTN3ZdrkjPLkWzIiInTO1Q5AvIlJ4kNO+lHN261pcOfrb542JLNygqWVwfq
 03D69NH4P1N/5sDJvpvSQswGENScezx43ifTmgEnpRMXdjz//Sg2mrghotJrMVM3MhvZo41yK0H
 iDaC2vLt9v23cdr9q7zbDHdCkUjVsODDFwQHiVJZOvRW9Mv9bf3q2JlByMgACPLG7sIYEzAhy2L
 sJTZIobCqw/mkuPVFypDGpa5c4e/2r0zN1k/Uo/Y7oJv7IoEFka4z/V6vI+qTwtgf6EUQ2KxgnJ
 99K03KPT7n/1AtTrs2RORaNThQndinvM+RQwh0/cMGOmXqyXhIbupibCeZuXHBYxeENUSCfFrju
 ZDZAUFvYnoZPvYuoFewJ+arXmEQgF6admT9VIzRW8TGZileKY8b70eUxd7DXZ2m5Zos1UAjxwfB
 BsigcBwk7MKrCKUcuAgrwb4pKfvsTEwVtePiiYf3y+LrkuyuhOW+wG/DrxyTTlbeIk1NthISWsC
 9arUhvW7qCnZ+KorMe6lObIpZc62k1w19QHDn7IE6IPzDwHXg239Ju8x6wxFaRk8/Sy1KCf3Ge9 k6WbpD4NOrCNXAw==
X-Mailer: b4 0.14.3
Message-ID: <20261211-rust-workqueue-v5-2-c9f03cb01d5b@google.com>
Subject: [PATCH v5 2/5] rust: workqueue: restrict delayed work to global wqs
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
Link: https://lore.kernel.org/r/20250423-destroy-workqueue-flush-v1-1-3d74820780a5@google.com [1]
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 rust/kernel/workqueue.rs | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/workqueue.rs b/rust/kernel/workqueue.rs
index f7072dbbdf81..9baa28de87cd 100644
--- a/rust/kernel/workqueue.rs
+++ b/rust/kernel/workqueue.rs
@@ -302,8 +302,15 @@ pub fn enqueue<W, const ID: u64>(&self, w: W) -> W::EnqueueOutput
     ///
     /// This may fail if the work item is already enqueued in a workqueue.
     ///
+    /// This is only valid for global workqueues (with static lifetimes) because those are the only
+    /// ones that outlive all possible delayed work items.
+    ///
     /// The work item will be submitted using `WORK_CPU_UNBOUND`.
-    pub fn enqueue_delayed<W, const ID: u64>(&self, w: W, delay: Jiffies) -> W::EnqueueOutput
+    pub fn enqueue_delayed<W, const ID: u64>(
+        &'static self,
+        w: W,
+        delay: Jiffies,
+    ) -> W::EnqueueOutput
     where
         W: RawDelayedWorkItem<ID> + Send + 'static,
     {

-- 
2.56.1.987.g2ec0ab4260-goog

