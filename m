Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284623;
	b=JCt4NhAzDwQQlFQz30R/4kbiX9GKFtpYLFTWvPHeh1M64/zj5/4tALsxGQyBSC8ky/xp
	 YTUAGRTUMGdg6UTLt0G/ckOtiEqquBsCWH+Pqf+1SPcfW4xYmBmp00ynS8TDLnKf5j2dP
	 7zTVnA5ThDG+WwCxGAS8QzGq00HbMLEgUeFCMX404hSYTU93fItwWwhHav0HHYqtvIfe8
	 Esg532bBAPf+VNEJ1murjggSnUAX/Nqh9a4IOdxjVVWCgo39KiG0gaS6+jWckQfTdwk9h
	 Sz0XpDtYYE3k3yceCjK/KMnKHflu/m6BjFEdwXkJF22kdkgr861poyvXllN6rDKeh+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=VvlyMY0bDTeFeDIh4B5HE36xja4Vw8dlpA0azcQNy+I=;
	b=JxxdMOKO+BN/dGLFV+yTp+zK4BVLlmd5iKrFUcNkcMvaGuAku03/yhM0guhMYIeKkUfX
	 aBYnS81n7Z2chCKhtD2nNZHREiExmWq+EOjeSsNM03okmM7MJKNUyVWqJe7SXHgJxFmth
	 0f54Q/6cz9lZtA+CQGzM9EQ0h4yTT3eTwYBnM0VLOP2SumhJkl2/ug//PuYoesLsSJiQR
	 DOlU/eYAFpjscJoHqJkjjTII2+r0FPq+Ak4DKlIEYGvJS6ueQImFAOe4GaIF5s/A8jVdT
	 hUTHpkJ9W+mqKRpvcn2LBN/4mppUcaj/wG7d9IlPoW0ianOUgnoJEvPu1krf7+tz1gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=luLWBQaX;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F89606A33D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 21:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52F89606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=luLWBQaX
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4994d67d0e3so621585e9.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797284622; x=1797889422; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VvlyMY0bDTeFeDIh4B5HE36xja4Vw8dlpA0azcQNy+I=;
        b=luLWBQaXB3QtPNfftRamuqRfgk3o0A5qiIr+kohZbwL21g6p5vij2GDGwD5LH76J5x
         JOhVwrxYPi9E9xiBi74ELyni8UMZC/j4tRBSVNfDXmQeVMtdecL4wCtbAevcj37+rN6J
         A8wo/BX9NtTn3OdNvA6X95VHUX3JyWLN691gB9HbcB4pOTSfYglzyaTYAKR1Tj6Ukwei
         O5XR9U3tpHBa6PLmhltxpiw7E3L3klS1JIox0GZbiIE2D9ZyLdqTv/OtJfO5YijfzjfH
         ofLJqyQmsonoyeXiKxi1oMPH6MWvfqw07ouRJCfh7wQCrbA9pBDq8i+XUoiTEMb6cEBz
         r0sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284622; x=1797889422;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VvlyMY0bDTeFeDIh4B5HE36xja4Vw8dlpA0azcQNy+I=;
        b=HucMY2EQ00G4vXsGT9Nm34KKPeqfF17bGs4pzvS7L1JAflLdfU14EjSujpdnaoztsv
         xGmbKqlQhJO6UrlcyTQDIwRZiOjt/f3ephRW8LVAdH1otNa6kLkXGCnyoj7eqwKhVtcX
         01/um7nRt7P+ylo/k7HCHNQM0cqnmgFm5wLeokL9c2moGTuIw9xTTIR7CzhRYg3nqNYV
         dBfOZz2h9j5TjBNji3lZZ7zLDczW+ztMYPsNtySG1jWlX2k1sfUjNd4utFMD87KvcNjI
         CBKZjAxbCYGdq+t6+qJPrSFiWSDM+5V/eIA17WpX6jwVtMH2f/jPIFgMidsUZ+a9PAJM
         OieA==
X-Forwarded-Encrypted: i=1; AL+hErF9BAQfxh77BDhDbmQTGNMleDpZIUOYui4SvKaom66e8YFigVWEp74Qxsgs96Lr3heNAGTsKQw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dB7C80thp6Q8QGhFt29ZJCl7jf8m2uAsrZVFsyFmCQxgwwQG4
	ABKtEawcCn2mphb6tn2x4TR/XQXpHYT0Mfpchgoi5U0lcXmZkPcSThpqtpIk9XmosowbhC84/mi
	oBhG/RZp6aibXr8gKjw==
X-Received: from wmdp16.prod.google.com ([2002:a05:600c:5d0:b0:4bb:5bb3:d15b])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:1d29:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bc3686d34emr148001055e9.6.1797284621532;
 Mon, 14 Dec 2026 13:43:41 -0800 (PST)
Date: Mon, 14 Dec 2026 21:43:40 +0000
In-Reply-To: <ayAfScldC2BpU4qS@tardis.local>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261126-condvar-finish-wait-v1-1-296b5a05045b@google.com> <ayAfScldC2BpU4qS@tardis.local>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214214340.1448666-1-aliceryhl@google.com>
Subject: Re: [PATCH] rust: sync: condvar: call finish_wait() before relocking
From: Alice Ryhl <aliceryhl@google.com>
To: Boqun Feng <boqun@kernel.org>
Cc: Alice Ryhl <aliceryhl@google.com>, Gary Guo <gary@garyguo.net>, 
	Lyude Paul <lyude@redhat.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	"=?UTF-8?q?Onur=20=C3=96zkan?=" <work@onurozkan.dev>, Miguel Ojeda <ojeda@kernel.org>, 
	"=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, Wedson Almeida Filho <walmeida@microsoft.com>, 
	Martin Rodriguez Reboredo <yakoyoku@gmail.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 14, 2026 at 08:54:33AM -0800, Boqun Feng wrote:
> On Thu, Nov 26, 2026 at 12:32:00PM +0000, Alice Ryhl wrote:
> >      /// Performs a single non-exclusive prepare-to-wait / finish-wait cycle, calling `schedule_fn`
> >      /// in between. Non-exclusive waiters are all woken by [`wake_up()`](Self::wake_up).
> > +    ///
> > +    /// `schedule_fn` receives a [`WaitFinish`] token and must call [`WaitFinish::finish_wait`]
> > +    /// before returning (e.g. before reacquiring a lock).
> 
> I think we should be more accurate about when finish_wait() because of
> its subtlety, we want to make sure 1) it must be called before return,
> and 2) it must be called before the `schedule_fn` doing any thing that
> might be blocked (i.e. we need to restore to RUNNABLE before we go to
> the block path).
> 
> I also tried myself a bit to see if I can come up with any type-checking
> solution to capture this "must be called before blocking" requirement,
> but no joy. So I think we can ship with the current design and improved
> documentation, but we might have a choice to rework it a bit in the
> future.
> 
> Thoughts?

Sounds good to me - thanks for the Acked-by!

How about this wording?

    /// `schedule_fn` receives a [`WaitFinish`] token and must call [`WaitFinish::finish_wait`]
    /// before returning, and before doing any potentially blocking operations. This ensures that
    /// the RUNNABLE bit is restored before the thread goes back to sleep.
    ///
    /// As an example, if the closure acquires a mutex, it must call `finish_wait` before locking
    /// the mutex.

Alice
