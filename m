Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335857;
	b=4ygKcOaTYc6eIioFyYdF6CqZKKAs+C+tiZv0n3tqTYzpYpmVcS1HU08HyW8nqETnjZzm
	 4+ZPDUuS4jAfywFW6IIJPNJbgzTnlE13TQ3RwUG4kaC0CEuDqZUS9+UIjSAj/f4nm8jja
	 Dbx0nw6BQ4IzBhTHR3DIILoARIbQ8d2f8afEWax9W4jYlQVdrG6zAucwIjtamJe1NF+Id
	 F0dJQaiH7gXJG1W6FkxCsZIeTC7guO61UTPy2uIdJ/Gl5Ypd5HTvGeJ9SRHh2SVv9XNLZ
	 lXOme3UuEwaSUD4XXm/ZccqP4N1ybOyKNbmogM9kQyaROMWyWZx3oxuCQZpjdicwR0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=6yMnbKoSDxJ3hhE1Gn1hp81i22QAYJlVn8K/oCBn7MI=;
	b=0d8tul2iKNnunKI/C1AR1/sZadesD+4n2XRGM2tjiHpj+l7PJYs++dRSQGeWOw10R8vO
	 cGnlJG/2Z9a89kLBmeYBuywVzVgL0T3O2z9OETLQtTlch0kjtTvv8yWdHhcagvN9Zdtyw
	 qseh9NvGtXwFnK54cqHUmRG0tPRjNMAaqFwYMtkbZaNjpRkypQkTSYl5tAxuTSnvCeUIa
	 o2sNbIb9wcSASFvWzdQMmZkscXI94a23PhTES1olwtoGdOTIqCKLNjUGdzjGdA9j2svrk
	 1GLMqi3xL2Zv/adyQN0kpUhWZAzQLC2jSHq+dQIwsnJxkjIJDXpEcq04jw+HzOMjO4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kRDJjuZG;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83E2606A33C
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 11:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D83E2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kRDJjuZG
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48c6a1d4034so585023f8f.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 03:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797335855; x=1797940655; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6yMnbKoSDxJ3hhE1Gn1hp81i22QAYJlVn8K/oCBn7MI=;
        b=kRDJjuZGehL6pkgyEECchQY9iH9nm//qb7WL7OT4mxke+0QSarAXQxPu2z7pBAXpFR
         iyc8I1dpJRFWsQhoXKo7BYqRV1zCkGRzdRv0VdSSgzjiJ/TF+01hZ/3EtVLg3bC3m2tm
         VtshIweCJd8hiaz5UP5jmnF4zvRr+6pkqTkrVr5XRrmWTxiKOZ/TbeJ19a52Caa0ll0K
         UUiVNEJ9PiIsk3MgcHUOBsKBP+asFoRFj2uEXpA/XApWH758JY8dxzuYGuh7Cc/+ZcpT
         2R5lkCtgfsvVf6IIT2IvBxHl3v7xoUIUvGJq60GsSC8lcCDeGH0IpyPi44v2umJ/s1xl
         MPTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335855; x=1797940655;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6yMnbKoSDxJ3hhE1Gn1hp81i22QAYJlVn8K/oCBn7MI=;
        b=ofH60fA1JRz/8XIEZcbvOCnwS6KgNB4gscKQHWfzUvj7MVodjwfzYsHyhAeswFZv2i
         56sX5rqE/thlyPIZDpXsSyIhjG2p3zIgmxuQTvPLlfItvK8HpkyGgX41tUxls8MLHj95
         hxBoNPGsY6Bl4zCYgiXqHOKyA8v0mAxuilsvcJVzjEDjDiDd6t0v+n21ti5gqlg+YCWA
         VcJappcxSTI6B7WpB3fzVYmI6p79xNH8auwx66uN1aczJT9obJ2zcf97ScnQtcqWFwVl
         Q4sTFob80b3zvVVIU9wm0QhX5+xq9cgtKZXPZdeV9NUtiQ7mOZe5s5LipB4OboZZwwdG
         kDgg==
X-Forwarded-Encrypted: i=1; AL+hErGqjSGpLNza1OOtf4usF+DEUwwbijty/2s4xberan4CegZ+4KN2GzYEii3+wGSHMjvNO34oFns=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG/ZcehdobNwCvItW2xp8LrFqbKI8I+yK13yqk60kPeanoKCAQ
	53ecPow8y8CbQUODOWkGal2EfJ/1EuAJJIZR8EqVe02/yYGeFv/bsEnUvgT7SvP8m5ZCa4pRvLK
	5eZjVRHyE/wEby7Mjwg==
X-Received: from wrol14.prod.google.com ([2002:adf:f48e:0:b0:4a6:aeba:be4a])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a5d:5d0d:0:b0:4cc:56b4:20db with SMTP id ffacd0b85a97d-4e559d46cd8mr14541861f8f.34.1797335855026;
 Tue, 15 Dec 2026 03:57:35 -0800 (PST)
Date: Tue, 15 Dec 2026 11:57:22 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIACMrIWsC/2XOy07DMBQE0F+pvMbRteMnq/4HYpE4N4mVNoabB
 6Aq/45TISrIcjQ6o7mxCSnixJ5PN0a4ximmMQfzdGKhr8YOeWxyZhKkESAkp2Wa+Uei4X3BBbn
 RLjTQ1mgtsIzeCNv4eR98ec25pXTlc09Y/c6AAyuMlloWpVPeWc0Fb6qBzgPSiJciUbdP9XGaE
 33dr63lPvjzQsL/F2vJgWNlg1VNro07dyl1FyxCurL9xqoeXgh/8Cp7CzYY573yCg5eP7wU4uB 19sG3UIYaRKPrP37btm+HykqbaAEAAA==
X-Change-Id: 20261012-rust-workqueue-658cd0fbe770
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=6479; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=xI1jSkZ80rQ48+jKxVXx+i/9QI3UVKRzivzlQjmVSoY=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrISsoUUxdjzL7GzlmS3bI/KA8vW9HCAJYSVrF/
 sbC7V00DomJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCayErKAAKCRAEWL7uWMY5
 RnZDD/0W9ZezpwUudEZjaJh3oCPwGYjUJPkkZxZ8y7z5qAUnu0a0NJvhzf2/B1V695RINoTdLoX
 lhIcJbGdTETaUfBjAEuEXa/mbBO6EXIzFaf56kjLZE81HccPiUlNfzfNSGyjlalOn4NjCVFh+SJ
 00LHQEJr16dRrm+fjDgnzTjeo26S8XuBR5ova/EUk6YNrxuKOigwyNF1wRuEYgb23i6GHJIJQd3
 Bq8xku41n66fA8+R+KsZ+G+6H+NX77O+KIy1nasXsgY6cgCE8Egt5r+P1NriIQ7QFCKyCXYIdSd
 Z99Iw8s6gfNidvMZ7mRvGBmfT2KXKaiFh7y2PQlkWUIIT8kO70RiSmtwZv+o1xvpx3SFIMy0obn
 4mwHDp5+aO+tsmXZTdTJAEF60AjjtdQ6Ci0yU+PzNGtHvx5zEPOXGxUiOlIv02tbRezMgDM2vTW
 4NdTnutCfhN9ud+zdQ2+w/BA64ExoelzODknwkMRyfiG9/nnhh2a3RpQhb8h8Ii/C7YN68mYHXq
 K6suqmDlIruj+scs1FYL087akOO8u159YDw2kDsPo45t4TYSUNIOOapiu87pYDvydmr3hitAFlx
 Z5b4vW9bJVXr2O2qCjUdYk+vsqJkTp15zYFe3J57tauPPPjk1ElRNh8YAfzR0Tk7Zp+pNHs6m02 yFmVQZSZZUL7l8A==
X-Mailer: b4 0.14.3
Message-ID: <20261215-rust-workqueue-v6-0-9143688862d7@google.com>
Subject: [PATCH v6 0/5] workqueue: OwnedQueue and ScopedWork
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

[1] https://lore.kernel.org/all/20260312-create-workqueue-v4-0-ea39c351c38f=
@google.com
[2] https://lore.kernel.org/all/20260617144645.253444-1-work@onurozkan.dev
[3] https://lore.kernel.org/all/20261014-rust-workqueue-system-fix-v2-1-c01=
8b8f870f9@google.com
[4] https://lore.kernel.org/all/20260807165252.3849875-1-dakr@kernel.org
[5] https://lore.kernel.org/r/20261118-ordered-wq-cancel-v1-0-916e01f9affe@=
google.com

Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
Changes in v6:
  - Patch 4: Split rust_helper_alloc_workqueue() into
    rust_helper_alloc_workqueue_str() and rust_helper_alloc_workqueue_fmt()
    with literal "%s" and "%pA" format strings to fix the Clang 24
    -Wmissing-format-attribute warning reported by kernel test robot
  - Patch 4: Add trailing newlines to pr_info!()/pr_warn!() doctest calls
    in builder.rs
  - Patch 4: Restrict Builder::cpu_intensive() to per-CPU workqueues
    (TypePercpu and TypePowerEfficient) and update its doctest
  - Patch 5: Clarify ScopedWork::new() safety contract that leaking is only
    forbidden for non-'static T
  - Patch 5: Reorder ScopedWork::new(queue, init, name, key) and make the
    name optional in new_scoped_work!() via optional_name!()
  - Patch 5: Reword ScopedWork::enqueue() SAFETY comment to clarify
    workqueue address uniqueness
  - Pick up Reviewed-by tag from Onur =C3=96zkan across all patches
  - Link to v5: https://lore.kernel.org/r/20261211-rust-workqueue-v5-0-c9f0=
3cb01d5b@google.com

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
  - Link to v4: https://lore.kernel.org/r/20261119-rust-workqueue-v4-0-707c=
68994940@google.com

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
  - Link to v3: https://lore.kernel.org/r/20261020-rust-workqueue-v3-0-ea7c=
74d02068@google.com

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
  - Link to v2: https://lore.kernel.org/all/20260807165252.3849875-1-dakr@k=
ernel.org

Changes in v2:
  - Merge scoped_work.rs and scoped_queue.rs into scoped.rs
  - Introduce ScopedWorkRef<T> and wrap it in Opaque inside ScopedWork to a=
void
    &mut aliasing in drop
  - Pass &ScopedWorkRef<Self> to ScopedWorkItem::run to enable self-re-enqu=
eue
  - Add Deref<Target =3D Queue> for ScopedQueue; remove duplicate enqueue_s=
coped()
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
 rust/helpers/workqueue.c                       |  19 +-
 rust/kernel/workqueue/builder.rs               | 371 +++++++++++++++++++++
 rust/kernel/{workqueue.rs =3D> workqueue/mod.rs} |  90 +++++-
 rust/kernel/workqueue/scoped.rs                | 429 +++++++++++++++++++++=
++++
 5 files changed, 901 insertions(+), 9 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261012-rust-workqueue-658cd0fbe770

Best regards,
--=20
Alice Ryhl <aliceryhl@google.com>

