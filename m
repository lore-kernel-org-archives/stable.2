Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345162;
	b=bXiKm16ZMifn1UKYgHY5ESUUfJ8hAaSOGoAoZDsbDHAFF5gUQziivPRfTzc+F/lspNy3
	 zg9Ov6ECsLN7W1RWyM1ydZznES8JxSew/IVW5bzJRP2rXrEn6yqvzx4F0hZoAm9qffuzl
	 SBXUFjeCwt5ItDN+Dw0sfA8uQFPjzsngdgtVDGOIqTW+iELQleHMA3NskjDLY0fZtF0bu
	 yg57YAXDj90W9TziWU+N9ZWd/XGQjcWimvK2KZQyevRN6G8hP+a1ZqvNhQQaf0Y/mOM00
	 AW1Rhl1mlfWuLFrlC40BARORNXu3p+K2msovcNkGB+7UoSaoRXo4UUvGHEaRwoKAbUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=gJwbUX3cx9yjQnC2PFRchnwznbXLMehVkX4Rwpn0KyY=;
	b=UKLc7NGHpS4buSFgccnnMJCoDAjJaVjhdfX2XB8ll67ze1NGv5L52KL7PRK+uFNd+xBT
	 vDWIwkU96281pdDMS7PcbL9lRLfKTVDeCgu6jVoiVrrSU8ykae+5aCZpfs3Cb1JUOoLLq
	 CzA5n7ZXoajN0+U0vHkV39IwM6Olk24Hs+/tTM1Vb4pj42wB1GAo2Dlar+6QimwwEnOMK
	 ydIAoZ+lFe8R6MT3bkz4lUCNFWg8GhysG1p1FrAnChu3qcAizuVbPlQkFk2PzFSjJl+t5
	 CBkZmo9CNfcOndie1TQMKFUnIq+ojAl30XpBBjZMxoSo9mtCz7bTQS1N2UGKQC4TQPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qH5wxsM9;
	arc=none smtp.remote-ip=209.85.167.71
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com [209.85.167.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0EB9606A6A2
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0EB9606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qH5wxsM9
Received: by mail-lf1-f71.google.com with SMTP id 2adb3069b0e04-5c3a0b8a7a3so401769e87.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 06:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797345160; x=1797949960; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gJwbUX3cx9yjQnC2PFRchnwznbXLMehVkX4Rwpn0KyY=;
        b=qH5wxsM9NLZqX24nls1eNRDRcp7k1za50hZLPOsocuy22z5Dabx7yMSkYsAkSQqdTQ
         fGGZ1hm9Z8wps7aTS8mI1vjcE06AEP2ybsI3x27fa4hxmrogx44hRpMIBniu17zVXuuH
         5/yabB7J8tsBg0C3ogDYs3rPhx3Z0VgpkL2LwaufMZ52SI3osyjEQR/yrgMNvH3cmfok
         bopNxXgneJLlVTZ7QBFwn6loHHAQ03T6GuQ1jzmGiMAuOTe7ZoXExr2sXFpJfZFYV4Mz
         gS7VTb7uPXkgRG9dkx6WALEsIGqnniHlEbmQ9CqF8tGeHFWINESXfTFmacv6H79ErY2S
         tu+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345160; x=1797949960;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gJwbUX3cx9yjQnC2PFRchnwznbXLMehVkX4Rwpn0KyY=;
        b=ufeYvQDmDw2vMi1PKH81RKuwNzDMnALsfYZyXa7iIVdy09zt+faFLX9WHeUybYWU0M
         42onFq2s1lpr6FaL1/TvCynzoW1THWhEVXhbONlPYZ6o8jHcPSLcON/c/zv2ZABgaoTu
         Nwirpwe+xk2W5uB3ytXufjdZZFxhgAoZAIIPNDKIivK4+dz/uYcLFWProO0amsrjvtBH
         qdcjwQSVJIMw1d8hOvPtZwIpsN6FYl9C0oywy3g3U6twtCOEm5VedU0VnXzK7KDoUKBf
         9KH4InM1PQ/wbVsyftj1faHDf1cSm8raa/W/fF2+5nA30TeaVpqk5v/ArTMH8iQeORnA
         bG5g==
X-Forwarded-Encrypted: i=1; AL+hErHBgBa048Vf9BIw1yo9HieIj1ByaNI0vOw//Ydq197IRn14wvJxQJgJK4E53FLsG+huiXogf7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdOgpWX9MTticRsz/HY10cAWy40zKD8Z2gdQLDZ/oVeDb6xef/
	q4TrIJWYUh1omcVM0ilSbj64flZBTII/gHY2DlCWO2rcUDkr9R+m1jhF0AyiZSOh7ZNQqirm214
	xa3vIKuJ3tueSAEquvw==
X-Received: from wrwt12.prod.google.com ([2002:a5d:6a4c:0:b0:4c4:b8e5:88fa])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6512:3f10:b0:5c3:35f6:bc44 with SMTP id 2adb3069b0e04-5c53f1f4d96mr921568e87.42.1797345159720;
 Tue, 15 Dec 2026 06:32:39 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:26 +0000
In-Reply-To: <20261215-binder-kvvec-v1-0-ff0fc90293bc@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215-binder-kvvec-v1-0-ff0fc90293bc@google.com>
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=1753; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=S7i68V2splzsIL+vqiO8nXq7Zs68LLybax6vO1SQD+g=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrIU9/IH7afVE8IQ1RsnVlhc6hFCiD8dYpu4geS
 IMWGhSxMMqJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCayFPfwAKCRAEWL7uWMY5
 RluOD/9Oc+YHPwRhmgp8afiEGngjsB8VDjDqMCRLpX/jpcskKVK2W3bFmthbp7e0OWSZsPVSLZI
 +jzz/C+GXLSxAYSCJG6eRwCEdGm5x0+c5R+3R2MUPsAX8AjosvqA82Wsd8iIfo2JhCvoKryO1Io
 QR6mxmxclc2Ld8IVCSlLCisQmaCgtlJlm7tSRp9n1QVB/omZeqV8lG07daJEdR6Mq1KbqmduBf2
 nefiE21mzboArhg6jZfaYWxPOak2Oy7dGLrx9t6rKkO7BbMiwHVf+EvueJxmJj+KvLFBM5lVWbJ
 Fvk5S0GhjPcCFvgor2kI5UMpq5d6ZSvdNH2thDGj9Q7DDvQ31xgzMxsh6FwR1wPfJurhJn9P+Lc
 3hKzQP8MzvlTTufnhgQQRqYcFY7pMrpqRqTwkCsBlM2HxDh9aQ7OMHqoTHADKLs/lkLPCXZtnLD
 JuM2wswePPsH4AgOdZsyF2yidz39grJPa8tgkWDPTS3O9rtE9h7g10GzPC6wyj9YCsE6ZSg4hfQ
 xMso0NC4iFCfjLXP/oqxmcABtl5bFqY1X7GBx7cVjo1qTv9yp54M5Vzs6j3HQBlMBF+3jXQYeHM
 iIiRoVw5foGk874t4cNsPrmFSIKwFbhtLm353z6dASfHCpTeugj4SteuGX+cCBQd/HSAZQHoXRX 0R/PUfML/uZEHPQ==
X-Mailer: b4 0.14.3
Message-ID: <20261215-binder-kvvec-v1-3-ff0fc90293bc@google.com>
Subject: [PATCH 3/3] rust_binder: use KVVec for procs in ioctl_freeze()
From: Alice Ryhl <aliceryhl@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Carlos Llamas <cmllamas@google.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

`ioctl_freeze()` currently collects all matching `Process` objects for
the target PID into a `KVec`, but a process can open binder arbitrarily
many times (up to `RLIMIT_NOFILE` / `fs.file-max`), allowing `procs` to
exceed `KMALLOC_MAX_SIZE` (4 MiB) and trigger `WARN_ON_ONCE` in
`___kmalloc_large_node()`. Thus, switch to kvmalloc().

Even with `KVVec`, a machine with sufficient RAM and fd limits could
technically allow a process to hold over 268M open binder fds and grow
`procs` past `kvmalloc()`'s `INT_MAX` (2 GiB) limit. Thus, switch
`procs` to `KVVec` with `__GFP_NOWARN` so both warnings are avoided and
the allocation fails cleanly with `ENOMEM`.

Cc: stable@vger.kernel.org
Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 drivers/android/binder/process.rs | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1089d71478ac..6a4acc9f4aa7 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1663,12 +1663,12 @@ fn ioctl_freeze(reader: &mut UserSliceReader) -> Result {
 
     // Very unlikely for there to be more than 3, since a process normally uses at most binder and
     // hwbinder.
-    let mut procs = KVec::with_capacity(3, GFP_KERNEL)?;
+    let mut procs = KVVec::with_capacity(3, GFP_KERNEL)?;
 
     let ctxs = crate::context::get_all_contexts()?;
     for ctx in ctxs {
         for proc in ctx.get_procs_with_pid(info.pid as i32)? {
-            procs.push(proc, GFP_KERNEL)?;
+            procs.push(proc, GFP_KERNEL | __GFP_NOWARN)?;
         }
     }
 

-- 
2.56.1.987.g2ec0ab4260-goog

