Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267276;
	b=V0fYt9+sFcj1gZQOosojiF8bR1hhHFMcix10ahtg5lN6QTXEftsxb6guEjM+XQSERgoC
	 dfNl7KpiDPqW5tLK8n+z1NboyNlYNtoTKhx4Mt9eQuZwhQW0QVOcdyA9TdeKzGJXekL70
	 PwjcgzzHvLVtxGXZdllo/bw0ZQV3l3eGjeA2pU8teJ8yuy3u9jfHLkuZ5yW0aOKGGUviJ
	 jl9UqUxN0GO92sY6MZccUGeI+4HdU0BIF8Gyk8kVGTKv2F4uk0bqBj0fFrWfb07vGRx0P
	 cUY9upxytLQq/RIaJamJMDpcWywsznK9BcPDfh1SxdT6vnpimGgrGbR59J/GdV9E5lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267276;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=HDQZ2o3Bx2RAqf/KMixmS4zFzOHYOubMsy6aRO0skVI=;
	b=Zratqscadp3Z+seXfoRUWeAXeUew/1MG7xs6gt/pyrLuuQFKUpODfZ7tZNE2x/nVTg3k
	 aL6i3H3zO+447Hvug0LG4hUFeWME6WPlQlzvaUnFOPvRt9pn43MhvUjNkKLxtOfEvA2a2
	 EeDEG5vju0JemcyNYWArHl/8PkBzbU+i1eivLX4v9A5nvAst9dYqt96rwapC9cMZejiu3
	 /tmKlV5u9QJ6KDFVeRvMYpGWGHhuu+6BXMFzb9PTNoTcNEzHoxModyjd7flQGULByf4Yf
	 6LTtcVgvUpiSDD4RROROJkT+eASJNWVR9wTvjp+XlUGuM1DXzOJu9iety0feaOOOPbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=II+zJywm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2996A606A31D;
	Mon, 14 Dec 2026 16:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=II+zJywm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 828A01F01566;
	Mon, 14 Dec 2026 16:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267275;
	bh=HDQZ2o3Bx2RAqf/KMixmS4zFzOHYOubMsy6aRO0skVI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=II+zJywm+uHp3De903WlqcFSnzVSSXuKSTXqv8T+z27eBH/+wIVaKebtp7b9oJsl2
	 Zn02h1XgishT47zz2xHchDkNqmsdBCRo3SiQR5aMDU52erP9GjlVfwVzoqe4GZo+qy
	 fV0VseEP+skKWL9fgQDj6NQS/AICU+k6r04Fwc4mVHfdsUH+BfZ2ZAYSfa4rAQ36pY
	 HeUF2VT/Hni/CB09xYuP0QOgNr6VSSqabGkShi6RA31pP092c1Q1hUdvkEwKhRBVP7
	 LsGUUI8s1kfrUZkmasswhb02oYqwQF2ufbVjOHcCQ36EfaQ/xguIaDX0+tfWtbDucO
	 q9pYDUP4VEOpg==
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfauth.phl.internal (Postfix) with ESMTP id BEF70F40068;
	Mon, 14 Dec 2026 11:54:34 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 11:54:34 -0500
X-ME-Sender: <xms:Sh8gaytqPgTTF_JbKgnsAATfWnMEAoYbzZl124cBSiKE8A2Y9nkC0Q>
    <xme:Sh8ga_aMkA_We1nbZAFNWAz-wO66gWfJKQoRbUWHSdnauhOVYXeicfaieJIr1tE1B
    Yr3TU1UbCvziAIse6fb3UJoWuorDXVvfXX09GCkucmWQbxc-FoKr88>
X-ME-Received: <xmr:Sh8ga08Sn9ujy0id4xo664N_ajKGW-XG9v_PN4XIXcArxDZk3W1k-mVijR2n3jw37P65UoR9hJYYH3fAZFJSgHd0oqpOq6nt>
X-ME-Proxy-Cause: dmFkZTE+fqRUuftwQdT723OdBB5aLbsBzDjHxSqGk8sNqg1XrZdM4+nZnXAu+czlkobwEc
    hR+q4SxbxGFJQW2kAuiImg6Bj5X8w0OrDW5mHAA9Mqw0xwraUxAxHLVXCMwSK9KSOPBCaB
    VaZHNyU8MBfpVPc9ZxEpKk26dzzDLL2NSUXeeUcomIaB0GTY1/uAaO48PcWvNo0TnCQnZJ
    1Z8BKyM5ixjKAWlzb9p4uadYpZjFS1geM5ULXnyZKktOj9KIHn2zYHlo/eZaJR05HuszBu
    gf67rUP42Tapo5S+T8v1uhUmIAYO6qeKYBKQ3/P2NIVCQW6nGS9/ohjaWCCyRYrFXX2sXS
    bnMg57eynhJLVEVQpuUvxF72wj7PEJEY4c0up7b84WnF0Swwc9N0UFDKb9xTZs/mASRkoL
    X2wf572bYQ05TRjHt/K+OQqF78mY421UC6tVSMfy/dX1DjYV8W+TEdUyy2WT6504GbajED
    zdhSrEYpnBmSmzVRsLC+L4yG/AVU6Bks1Rez3g72ZYmUQZu3LWX+xc41ERFeWI7tzRS+Z7
    gHTXu9Ah0DRcaKOr+onKMspVABVcYj4H9m0EU+nCqv3OIY2ZciquIigrDZZUaH7en/E40X
    VmUke6PesPF5zQBDkQG44IHzdNC0TSOKo81iKhakAuHruniSoiZz8jVavVWw
X-ME-Proxy: <xmx:Sh8gazoj5eSIF5SZYJFhXZWr-K6p1DJYBTk5AwZbWIC6y4JaCSVluQ>
    <xmx:Sh8ga_FtncoNvpBVlptBErCID5TtC1i0och-x5yr28GA5XW-otGVfg>
    <xmx:Sh8ga7mNsDJGqSvWNgZSQF-fgGk6XJ3fLxXOlZ6tF_HIgGuA_18M1Q>
    <xmx:Sh8gaz-Ca2MzE-SR9sNiI8COxqcm7Auq8pIoTMLes9AqBSlvgq9uDg>
    <xmx:Sh8ga0nmsBzf-AaZTtE199kNdBEqgA9DpqTGT9BdOWrvXMtryzA8Ma49>
Feedback-ID: i8dbe485b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 11:54:34 -0500 (EST)
Date: Mon, 14 Dec 2026 08:54:33 -0800
From: Boqun Feng <boqun@kernel.org>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Gary Guo <gary@garyguo.net>, Lyude Paul <lyude@redhat.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Miguel Ojeda <ojeda@kernel.org>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Wedson Almeida Filho <walmeida@microsoft.com>,
	Martin Rodriguez Reboredo <yakoyoku@gmail.com>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] rust: sync: condvar: call finish_wait() before relocking
Message-ID: <ayAfScldC2BpU4qS@tardis.local>
References: <20261126-condvar-finish-wait-v1-1-296b5a05045b@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-condvar-finish-wait-v1-1-296b5a05045b@google.com>

On Thu, Nov 26, 2026 at 12:32:00PM +0000, Alice Ryhl wrote:
> When schedule_timeout() returns due to a signal or timeout, you must
> invoke finish_wait() right away, before invoking any potentially
> sleeping operations.
> 
> However, the CondVar will currently relock the lock before invoking
> finish_wait(), which may sleep in mutex_lock() while the wait queue
> entry is still queued. For exclusive waiters, a concurrent notify_one()
> or notify_sync() can then match the task in TASK_UNINTERRUPTIBLE and
> lose the wakeup for other waiters.
> 
> For non-exclusive waiters or notify_all(), keeping the wait entry queued
> across relock does not lose wakeups, but it can still cause a spurious
> wakeup inside mutex_lock() and nests wq_head->lock under the guard's
> lock.
> 
> Thus, have the callback invoke finish_wait() at an appropriate time
> instead of letting WaitQueue::wait_once*() do it. A token is used to
> enforce that this method is called.
> 
> Cc: stable@vger.kernel.org
> Fixes: 19096bce8157 ("rust: sync: introduce `CondVar`")
> Fixes: 4afe54ecfe50 ("rust: sync: convert CondVar and PollCondVar to use WaitQueue")

We certainly need to fix the issue, hence

Acked-by: Boqun Feng <boqun@kernel.org>

However, I have some comments around the WaitFinish design/doc, please
see below..

> Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> ---
>  rust/kernel/sync/condvar.rs | 19 ++++++++++++-------
>  rust/kernel/sync/wait.rs    | 44 +++++++++++++++++++++++++++++++++++++-------
>  2 files changed, 49 insertions(+), 14 deletions(-)
> 
> diff --git a/rust/kernel/sync/condvar.rs b/rust/kernel/sync/condvar.rs
> index 89f1a31afb89..d1f9b8d78680 100644
> --- a/rust/kernel/sync/condvar.rs
> +++ b/rust/kernel/sync/condvar.rs
> @@ -109,8 +109,11 @@ fn wait_internal<T: ?Sized, B: Backend>(
>          guard: &mut Guard<'_, T, B>,
>          timeout: Delta<Jiffy>,
>      ) -> Delta<Jiffy> {
> -        self.wq.wait_once_exclusive(wait_state, || {
> -            guard.do_unlocked(|| task::schedule_timeout(timeout))
> +        self.wq.wait_once_exclusive(wait_state, |finish| {
> +            guard.do_unlocked(|| {
> +                let ret = task::schedule_timeout(timeout);
> +                (ret, finish.finish_wait())
> +            })
>          })
>      }
>  
> @@ -180,11 +183,13 @@ pub fn wait_interruptible_freezable_nonexclusive<T: ?Sized, B: Backend>(
>          &self,
>          guard: &mut Guard<'_, T, B>,
>      ) -> bool {
> -        self.wq.wait_once(TASK_INTERRUPTIBLE | TASK_FREEZABLE, || {
> -            guard.do_unlocked(|| {
> -                task::schedule_timeout(Delta::from_jiffies(task::MAX_SCHEDULE_TIMEOUT))
> -            })
> -        });
> +        self.wq
> +            .wait_once(TASK_INTERRUPTIBLE | TASK_FREEZABLE, |finish| {
> +                guard.do_unlocked(|| {
> +                    task::schedule_timeout(Delta::from_jiffies(task::MAX_SCHEDULE_TIMEOUT));
> +                    ((), finish.finish_wait())
> +                })
> +            });
>          crate::current!().signal_pending()
>      }
>  
> diff --git a/rust/kernel/sync/wait.rs b/rust/kernel/sync/wait.rs
> index 399760e475cc..f378f0b0f110 100644
> --- a/rust/kernel/sync/wait.rs
> +++ b/rust/kernel/sync/wait.rs
> @@ -18,6 +18,7 @@
>  };
>  
>  use core::{
> +    marker::PhantomData,
>      pin::Pin,
>      ptr, //
>  };
> @@ -228,27 +229,33 @@ fn wait_event_timeout_internal<F: FnMut() -> bool>(
>  
>      /// Performs a single non-exclusive prepare-to-wait / finish-wait cycle, calling `schedule_fn`
>      /// in between. Non-exclusive waiters are all woken by [`wake_up()`](Self::wake_up).
> +    ///
> +    /// `schedule_fn` receives a [`WaitFinish`] token and must call [`WaitFinish::finish_wait`]
> +    /// before returning (e.g. before reacquiring a lock).

I think we should be more accurate about when finish_wait() because of
its subtlety, we want to make sure 1) it must be called before return,
and 2) it must be called before the `schedule_fn` doing any thing that
might be blocked (i.e. we need to restore to RUNNABLE before we go to
the block path).

I also tried myself a bit to see if I can come up with any type-checking
solution to capture this "must be called before blocking" requirement,
but no joy. So I think we can ship with the current design and improved
documentation, but we might have a choice to rework it a bit in the
future.

Thoughts?

Regards,
Boqun

>      #[inline]
>      pub(super) fn wait_once<F, R>(&self, wait_state: c_int, schedule_fn: F) -> R
>      where
> -        F: FnOnce() -> R,
> +        F: for<'a> FnOnce(WaitFinish<'a>) -> (R, WaitFinishCalled<'a>),
>      {
>          self.wait_once_internal(wait_state, false, schedule_fn)
>      }
>  
>      /// Performs a single exclusive prepare-to-wait / finish-wait cycle, calling `schedule_fn`
>      /// in between.
> +    ///
> +    /// `schedule_fn` receives a [`WaitFinish`] token and must call [`WaitFinish::finish_wait`]
> +    /// before returning (e.g. before reacquiring a lock).
>      #[inline]
>      pub(super) fn wait_once_exclusive<F, R>(&self, wait_state: c_int, schedule_fn: F) -> R
>      where
> -        F: FnOnce() -> R,
> +        F: for<'a> FnOnce(WaitFinish<'a>) -> (R, WaitFinishCalled<'a>),
>      {
>          self.wait_once_internal(wait_state, true, schedule_fn)
>      }
>  
>      fn wait_once_internal<F, R>(&self, wait_state: c_int, exclusive: bool, schedule_fn: F) -> R
>      where
> -        F: FnOnce() -> R,
> +        F: for<'a> FnOnce(WaitFinish<'a>) -> (R, WaitFinishCalled<'a>),
>      {
>          let wait = Opaque::<bindings::wait_queue_entry>::uninit();
>  
> @@ -268,10 +275,11 @@ fn wait_once_internal<F, R>(&self, wait_state: c_int, exclusive: bool, schedule_
>              }
>          };
>  
> -        let ret = schedule_fn();
> -
> -        // SAFETY: Both `wait` and `wait_queue_head` point to valid memory.
> -        unsafe { bindings::finish_wait(self.wait_queue_head.get(), wait.get()) };
> +        let (ret, _finished) = schedule_fn(WaitFinish {
> +            wq: self,
> +            wait: &wait,
> +            _invariant: PhantomData,
> +        });
>  
>          ret
>      }
> @@ -328,6 +336,28 @@ pub(super) fn wake_up_pollfree(&self) {
>      }
>  }
>  
> +#[must_use]
> +pub(super) struct WaitFinish<'a> {
> +    wq: &'a WaitQueue,
> +    wait: &'a Opaque<bindings::wait_queue_entry>,
> +    _invariant: PhantomData<fn(&'a ()) -> &'a ()>,
> +}
> +
> +impl<'a> WaitFinish<'a> {
> +    #[inline]
> +    pub(super) fn finish_wait(self) -> WaitFinishCalled<'a> {
> +        // SAFETY: Both `wait` and `wait_queue_head` point to valid memory.
> +        unsafe { bindings::finish_wait(self.wq.wait_queue_head.get(), self.wait.get()) };
> +        WaitFinishCalled {
> +            _invariant: PhantomData,
> +        }
> +    }
> +}
> +
> +pub(super) struct WaitFinishCalled<'a> {
> +    _invariant: PhantomData<fn(&'a ()) -> &'a ()>,
> +}
> +
>  /// A wait was interrupted by a signal.
>  #[derive(Clone, Copy, Debug, Eq, PartialEq)]
>  pub struct Interrupted;
> 
> ---
> base-commit: 7402dd230f4497954b465145a22cff7a5a488629
> change-id: 20261125-condvar-finish-wait-453cbda470da
> 
> Best regards,
> -- 
> Alice Ryhl <aliceryhl@google.com>
> 
