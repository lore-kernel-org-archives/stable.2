Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995653;
	b=log2WkmvuiMMpRiY5ruIAmkWlY+6EpcVPZcS6bw6AzFQoyScQfzMPSMfEdwFz1H4QH2n
	 FVilQVErm3txy+W750uQ5yU+/itFA2WOzmTdKKNygA/48uummhs24nZMo8oLsiqx/d4au
	 R46l+5HuRYDRvCoTvaJwst3UnsKvE+48Ez+nyKUexe+eruODMDUz6UUBWTWIUqdWJ0cx7
	 qbTpswDQMyZn6fd6AVyFLbCbtbeP82L9Tg1/ewWwzMaZNNO9CrTGy91VHSC+kpwFRMxkz
	 EJHzCGY7qA6eyHNcsfXe/yjOyZNtKgQNd1Sls2PjfXivDSkNYN+0gzMaDN8wLDvAhGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=f8YZS1jMAjy2K1i/jkDTrYTOhtFG+d7d7p5DfyuV3rQ=;
	b=4U7IgXZzUwcK06jmYvdVHKSle7fvHBl5gbbevwBbFVq693+twS7ZL0hE/stpBDRy9s9S
	 n1IJG2N6S/kBVVtKlO+zTnfr0OB+oW7VXANKb/g85PNW4peuBhxo4HfMND0x8uk0BDuSx
	 X1j4wjHiXJjc36/lIvythG4GganVz9NgBVdZD6lrQ8lBH4SMzJyxbGTim4agGsh2qaTnt
	 lvf47G4rtVUqCuAp1qKzhA+c21e+GzbAH3SCx4fynhQxYg4uN6MGfCjWRHBu6jVXUW3wI
	 FnzFoosWP2FAJNWgYnmYCMrW40sWuHEy/TWmDAsRt6OrsOc6V4dOaGFizM2040m53QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Az02rFAp;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8244606A682
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8244606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Az02rFAp
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48df02b91f9so441358f8f.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796995650; x=1797600450; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f8YZS1jMAjy2K1i/jkDTrYTOhtFG+d7d7p5DfyuV3rQ=;
        b=Az02rFApFhUwJZ4NZEpbjj1AIlkij5qkDAOB78kM2I4ST+AS4eyiYgopiJoWZjyuRN
         J/b7Rg8F0f4pc+5VFVJD4adXYRp25VopTWGZxIBhfBxGWxwreqfGWtPTBI/S9PszQONg
         sq8GTllyWGFZjM4chDS1tzW4r6LXiouqd84x5CLE9viy0/PkQEQ1dHzB92ZxcgGda5sr
         u7e+M4iiyuD5g4M2LtCmLV/AgEF/5zC7j/MqwLck8abFJW9XYensgR25RtJNXNyz6OpH
         TrOFKustTI0/w8vCVpxkPRkaDpZpa3Z/7XFOWZekmI+qDs9Y5VlAUi9Zsnve/cXB4TAl
         W/Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995650; x=1797600450;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f8YZS1jMAjy2K1i/jkDTrYTOhtFG+d7d7p5DfyuV3rQ=;
        b=QRwop1iw/dzBNzWGcg/3n09HZTIoj30XwJctTVLX8Bjw3d0+3ZLSVbu4xf0oLVMlt6
         +3i96yyMkAOxJlRebQJPvUdX70XQTLvR53cp1w5v1nGlPzLq3wdJZL2N6L6QJDUZFDS+
         EepTF0pZYKDQ9LSXTxbnqe1imYigO1byRqypkXs/y2tlxIDsLzwKbkEGpe5MB9IGcxcS
         dQZn61FPqa8CC+uHzjVyJtNI3IwPySayNO1yC75MT0z5FQ1KTSS0uqv1iENXvQSe2onr
         UacFqlytfKP4Yh26S43pDgQ2QHBUI6IvLApOkoY1wQyZdVSPfNivOMiy4Xw+SxPK0dnu
         Clmw==
X-Forwarded-Encrypted: i=1; AL+hErHQfGLtQgAzdZ/K/U58Kuecz4dMzaoOqJQWbdjkKoM3NjLvWlDhmaFCggM5lP+ojMj5ukLKnY0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MeIbqlSAAq+Nd65NrWUzyQUjoYtGbqB9EWkGQ6i6f5ysQXOuO
	6esVgmxb8BoxDkNG4ZYUXC2A1HdndtoGye9ij506de9LvH8eUINESoY8Lvlyi8r48sm61ISMCxm
	E+FjATvj2jTYzJaVbQw==
X-Received: from wmpo38.prod.google.com ([2002:a05:600c:33a6:b0:4a3:9bdc:d7e4])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3b08:b0:4bc:1aec:987d with SMTP id 5b1f17b1804b1-4bc2c946dacmr30133385e9.14.1796995649935;
 Fri, 11 Dec 2026 05:27:29 -0800 (PST)
Date: Fri, 11 Dec 2026 13:27:18 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIADf6G2sC/2WOy07DMBBFf6XyGkdjx8+u+h+IRXAmiZU2hnGSF
 lX5d5wKgYDl1dU5OneWkSJmdjzcGeEac0xTGfrpwMLQTD3y2JbNJEgjQEhOS575NdH4vuCC3Gg
 XWuhe0VpgBXoj7OLtIXx+KbujdOHzQNh8a8CBFUZLLavaKe+s5oK3zUinEWnCc5Wo31VDzHOij
 0faWu/CrwoJfyvWmgPHxgar2nIbd+pT6s9YhXRhe8aqfngh/D9eFd6CDcZ5r7yCX/y2bZ960bk rKAEAAA==
X-Change-Id: 20261012-rust-workqueue-658cd0fbe770
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=5452; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=WKYUGdLjLhZ+Tc3cpjp0pZYpKJHJYvozfOiYr2NMlBA=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrG/o7MnxqoGpCQnGE3Y+vecHB1Ze3iCd5khm6Z
 Me3TH014peJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaxv6OwAKCRAEWL7uWMY5
 RksWD/422kyzOM6/TWubIfuG6YwREQ2WL1JB+64Zt2t5HkXmNe0BIfIr6EAa/6H6yqCvj0UvOxn
 VAu3k9wRu/2YxJrhRGSJm22meMpUWyGcUWSNiOuyPX8nNAsm9G03U0WeIpxCWqS3wQ3KUoAvs0o
 Q3WzitGK9kysQ7x28azPuVsQhdYQ1If5tHZhmvNINz6gQM81WIMaXvDSuqKp5LduGSnqjWRnzI3
 w8egbOY8rCc+B3xpbBqEm+kj7G4KFi8zU6ooA/aYwfGloQw07hDD/HE2ATENEAcAW3poRJENiSt
 /gc/V/QS6na5m4erP/QywzmFx/rNvRKBV2J3VPz9Yutf0lf3BsSF7NdoZd0en6SM1ETYF9rZtQ1
 MyO6YgEKhdVkdrFMey5sJgXFvkMf3I7mXWdCV/VyfD4Qwze5XjULuVLKoOsMhLVChE5iehfIbi1
 BXLKMtaewA+4MKIKfkff803zU4Zg+U5jsYMe/7dJkKMJS568sqcgEI6g8Zj3Qi2RhSwKf9Ezae9
 4jkZsr17cewyEB2uVIPlbsBWm9i2D1ZzWmcZA8BrONIAteA8GPoKGtTKoTbkM3tkwhK/qtXQjTU
 +UQvvfw7bhfZNf+p/Bhw+pdVcbbfbsP26jZw+fxgAHs33lLQ0c08igtTnXgRuyXx2v3b8p/m8BD mT/Em/v6fSRAtZQ==
X-Mailer: b4 0.14.3
Message-ID: <20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com>
Subject: [PATCH v5 0/5] workqueue: OwnedQueue and ScopedWork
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

This series extends the Rust workqueue bindings with the ability to create
custom workqueues (OwnedQueue), and introduces ScopedWork, a work item
type that cancels synchronously on drop, allowing drivers to use
workqueues with lifetime-bound data.

This is a continuation of Danilo's v2 [4], which picked up my earlier
series [1] and Onur's ScopedQueue work [2].

Patch 1/6 of v2, "rust: workqueue: replace deprecated system_wq with
system_{percpu,dfl}_wq", is a fix that was sent separately [3] and
landed upstream in v7.4-rc1. The ordered workqueue cancellation fix
series [5] also landed upstream in v7.4-rc6.

[1] https://lore.kernel.org/all/20260312-create-workqueue-v4-0-ea39c351c38f@google.com
[2] https://lore.kernel.org/all/20260617144645.253444-1-work@onurozkan.dev
[3] https://lore.kernel.org/all/20261014-rust-workqueue-system-fix-v2-1-c018b8f870f9@google.com
[4] https://lore.kernel.org/all/20260807165252.3849875-1-dakr@kernel.org
[5] https://lore.kernel.org/r/20261118-ordered-wq-cancel-v1-0-916e01f9affe@google.com

Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
Changes in v5:
  - Rebase on v7.4-rc6 (which includes the ordered workqueue cancellation
    fix [5])
  - Patch 1: Guard __init_work(work, object_is_on_stack(work)) with
    IS_ENABLED(CONFIG_DEBUG_OBJECTS_WORK) and guard destroy_work_on_stack()
    calls with #[cfg(CONFIG_DEBUG_OBJECTS_WORK)], dropping
    rust_helper_destroy_work_on_stack()
  - Patch 4: Annotate rust_helper_alloc_workqueue() with __printf(1, 0) to
    fix -Wmissing-format-attribute warning reported by kernel test robot
  - Patch 5: Replace the 'wq lifetime on ScopedWork<'wq, T> with a raw
    *const Queue pointer and take &Queue in ScopedWork::enqueue(), checking
    pointer equality with warn_on!() (removing ScopedWork::queue() and the
    drop-order requirement between ScopedWork and OwnedQueue)
  - Pick up Reviewed-by tags from Gary Guo on patches 1, 3, and 4
  - Link to v4: https://lore.kernel.org/r/20261119-rust-workqueue-v4-0-707c68994940@google.com

Changes in v4:
  - Rebase on v7.4-rc3
  - ScopedWork: bind ScopedWork<'wq, T> to &'wq Queue at construction and
    replace Queue::enqueue_scoped() with ScopedWork::enqueue() so a work
    item cannot be migrated across workqueues
  - Add patch to pass object_is_on_stack() in init_work_with_key() and
    call destroy_work_on_stack() when Work is dropped
  - ScopedWork: call destroy_work_on_stack() on drop for
    CONFIG_DEBUG_OBJECTS_WORK support
  - ScopedWork: initialize data before work_struct in ScopedWork::new() so
    init_work_with_key() is not called if the data initializer fails
  - ScopedWork: add INVARIANT comments in ScopedWork::new()
  - ScopedWork: require Sync on ScopedWorkItem
  - Add Queue::as_raw()
  - Pick up Reviewed-by tag from Philipp
  - Link to v3: https://lore.kernel.org/r/20261020-rust-workqueue-v3-0-ea7c74d02068@google.com

Changes in v3:
  - Rebase on v7.3-rc7
  - Split out the system_wq patch and send it separately as a fix [3];
    this series no longer depends on it
  - Drop ScopedQueue: with the ScopedWork changes below it is no longer
    needed to enqueue non-'static work items, and it has no other user
  - ScopedWork: make ScopedWork::new() unsafe instead of
    Queue::enqueue_scoped(), which is now a safe method accepting
    &ScopedWork<T> on any queue
  - ScopedWork: drop the WorkItem/WorkItemPointer/HasWork impls and the
    public ScopedWorkRef type; embed the work_struct directly with a
    dedicated callback, and keep the Opaque-wrapped payload private
  - ScopedWork: drop T on drop (Opaque does not run destructors)
  - ScopedWork: propagate the initializer's error type from new()
  - Builder: new_power_efficient() uses WQ_PERCPU | WQ_POWER_EFFICIENT;
    remove the now pointless percpu() modifier
  - Pick up Reviewed-by tags from Daniel
  - Link to v2: https://lore.kernel.org/all/20260807165252.3849875-1-dakr@kernel.org

Changes in v2:
  - Merge scoped_work.rs and scoped_queue.rs into scoped.rs
  - Introduce ScopedWorkRef<T> and wrap it in Opaque inside ScopedWork to avoid
    &mut aliasing in drop
  - Pass &ScopedWorkRef<Self> to ScopedWorkItem::run to enable self-re-enqueue
  - Add Deref<Target = Queue> for ScopedQueue; remove duplicate enqueue_scoped()
  - Add Send + Sync for OwnedQueue
  - Fix stale workqueue::system() references in docs
  - Drop Work::cancel_work_sync()
  - Make sysfs() available on ordered workqueues
  - Add #[inline] annotations throughout

---
Alice Ryhl (4):
      rust: workqueue: support stack-allocated work items
      rust: workqueue: restrict delayed work to global wqs
      rust: workqueue: create workqueue subdirectory
      rust: workqueue: add creation of workqueues

Danilo Krummrich (1):
      rust: workqueue: add ScopedWork for non-'static work items

 MAINTAINERS                                    |   1 +
 rust/helpers/workqueue.c                       |  12 +-
 rust/kernel/workqueue/builder.rs               | 370 +++++++++++++++++++++
 rust/kernel/{workqueue.rs => workqueue/mod.rs} |  90 +++++-
 rust/kernel/workqueue/scoped.rs                | 429 +++++++++++++++++++++++++
 5 files changed, 893 insertions(+), 9 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261012-rust-workqueue-658cd0fbe770

Best regards,
-- 
Alice Ryhl <aliceryhl@google.com>

