Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016343;
	b=g7WnglzS85QeHnAzs87wisHYb0X3msUTjNNbjrT9HYBq2sgopc9jzSk7IyTrBR+N3P0X
	 1beGX/c9htu9Wtl2eT5hkY/rL9rc/3QYyyjS0N+6B5UDMjn95A65o2FpbLIUDV4eTftmX
	 lsW8TUa+qZA1fwdH7TiwuRyupwphwoU2c5g2sBiPLV5GVPkwBrDJbHSUm3mJv6ueFwRtk
	 ZKHNR3qsEa0vGXhpFkf3PyqfKp9JHXoc2Ua8jy3J9GggCBvJwTTaapPVlbxs8rIMGqqAa
	 nkqq22ae4LC8QGutVUajIHmno7sJuF2ssDB/7iMenL6PE1nw/hLipGZZ2ysoDuxk4UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016343;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=3NK+EdsHme0fKMbB0Soa0ZE5pInrZEANbXTS+Vr3isc=;
	b=EAsAGkzll2SnWdKgQ/G1US3zLz/DGxymz+pZ9d7YUGf5Y7PP2Qu+JzUwageV0z17Mhio
	 Xhj7ZA1U8s8Mx4IGoMKoFniLJ1NyVOL8x2eVLCHxmg11QUaV28WexBEfia1Iqb9KAGzC5
	 KBg0dG2JbnSjwHGExSTdHsSzRutkGhsIk4J3pJpfAu1yL934KJZX6VwwcnK+1AdwQ6mAV
	 L7qiXgnliYvyx6qdvST9gyojRLK0E7mm8mrUyVMnsOiuyeQUwwe2U39pYEdkb61bLnlpT
	 MSykpCMfAUOj7kp89EwqD9irgeCGp686N1wHAtsb+nTvbiyPWHBHJkyuL+CeiiFdXtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=onurozkan.dev;
	spf=pass smtp.mailfrom=onurozkan.dev;
	dkim=pass header.d=onurozkan.dev header.i=@onurozkan.dev header.a=rsa-sha256 header.s=protonmail2 header.b=qfHWa10U;
	arc=none smtp.remote-ip=109.224.244.106
Received: from mail-244106.protonmail.ch (mail-244106.protonmail.ch [109.224.244.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D781C606A325;
	Fri, 11 Dec 2026 19:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D781C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=onurozkan.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=onurozkan.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=onurozkan.dev header.i=@onurozkan.dev header.a=rsa-sha256 header.s=protonmail2 header.b=qfHWa10U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onurozkan.dev;
	s=protonmail2; t=1797016339; x=1797275539;
	bh=3NK+EdsHme0fKMbB0Soa0ZE5pInrZEANbXTS+Vr3isc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=qfHWa10U197gfkViABR6yclHz94NUuH/62gJ+KH73G8N4pWpN96c9HYw2JYjoFsTf
	 ezft8S4NSk3Kje5lxO1qgjpD8D11zT3ZclrVTKQO+CGiSDEZ4IetVtiJme/9Gu6sVj
	 8MHTzIw271+03EeHepfXRMwRVTbB7WzRpTmNwbLaypBTUwGyOt632Gqcja81rzWCKs
	 sZjXR/MUWk7JnEyRBDYPqkWyEUyhpSqmhiskFg8H4dO5HHqNOuxDpk2jnJ5SAl6OdA
	 L37tG17H6F90jllCYjXFR6L5bFn4gvFXhMMTvs2A+Q2M6fo9xLt/z2Jq8OokMsDOP2
	 fYrXpvRpzYsJw==
X-Pm-Submission-Id: 4jmK2Q5QK4z1DDrM
From: =?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Tejun Heo <tj@kernel.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	John Hubbard <jhubbard@nvidia.com>,
	Philipp Stanner <phasta@kernel.org>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev,
	stable@vger.kernel.org,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>
Subject: Re: [PATCH v5 0/5] workqueue: OwnedQueue and ScopedWork
Date: Fri, 11 Dec 2026 22:12:10 +0300
Message-ID: <20261211191212.27752-1-work@onurozkan.dev>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com>
References: <20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 11 Dec 2026 13:27:18 +0000=0D
Alice Ryhl <aliceryhl@google.com> wrote:=0D
=0D
> This series extends the Rust workqueue bindings with the ability to creat=
e=0D
> custom workqueues (OwnedQueue), and introduces ScopedWork, a work item=0D
> type that cancels synchronously on drop, allowing drivers to use=0D
> workqueues with lifetime-bound data.=0D
> =0D
> This is a continuation of Danilo's v2 [4], which picked up my earlier=0D
> series [1] and Onur's ScopedQueue work [2].=0D
> =0D
> Patch 1/6 of v2, "rust: workqueue: replace deprecated system_wq with=0D
> system_{percpu,dfl}_wq", is a fix that was sent separately [3] and=0D
> landed upstream in v7.4-rc1. The ordered workqueue cancellation fix=0D
> series [5] also landed upstream in v7.4-rc6.=0D
> =0D
> [1] https://lore.kernel.org/all/20260312-create-workqueue-v4-0-ea39c351c3=
8f@google.com=0D
> [2] https://lore.kernel.org/all/20260617144645.253444-1-work@onurozkan.de=
v=0D
> [3] https://lore.kernel.org/all/20261014-rust-workqueue-system-fix-v2-1-c=
018b8f870f9@google.com=0D
> [4] https://lore.kernel.org/all/20260807165252.3849875-1-dakr@kernel.org=
=0D
> [5] https://lore.kernel.org/r/20261118-ordered-wq-cancel-v1-0-916e01f9aff=
e@google.com=0D
> =0D
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>=0D
=0D
The whole series LGTM, thanks.=0D
=0D
Reviewed-by: Onur =C3=96zkan <work@onurozkan.dev>=0D
=0D
> ---=0D
> Changes in v5:=0D
>   - Rebase on v7.4-rc6 (which includes the ordered workqueue cancellation=
=0D
>     fix [5])=0D
>   - Patch 1: Guard __init_work(work, object_is_on_stack(work)) with=0D
>     IS_ENABLED(CONFIG_DEBUG_OBJECTS_WORK) and guard destroy_work_on_stack=
()=0D
>     calls with #[cfg(CONFIG_DEBUG_OBJECTS_WORK)], dropping=0D
>     rust_helper_destroy_work_on_stack()=0D
>   - Patch 4: Annotate rust_helper_alloc_workqueue() with __printf(1, 0) t=
o=0D
>     fix -Wmissing-format-attribute warning reported by kernel test robot=
=0D
>   - Patch 5: Replace the 'wq lifetime on ScopedWork<'wq, T> with a raw=0D
>     *const Queue pointer and take &Queue in ScopedWork::enqueue(), checki=
ng=0D
>     pointer equality with warn_on!() (removing ScopedWork::queue() and th=
e=0D
>     drop-order requirement between ScopedWork and OwnedQueue)=0D
>   - Pick up Reviewed-by tags from Gary Guo on patches 1, 3, and 4=0D
>   - Link to v4: https://lore.kernel.org/r/20261119-rust-workqueue-v4-0-70=
7c68994940@google.com=0D
> =0D
> Changes in v4:=0D
>   - Rebase on v7.4-rc3=0D
>   - ScopedWork: bind ScopedWork<'wq, T> to &'wq Queue at construction and=
=0D
>     replace Queue::enqueue_scoped() with ScopedWork::enqueue() so a work=
=0D
>     item cannot be migrated across workqueues=0D
>   - Add patch to pass object_is_on_stack() in init_work_with_key() and=0D
>     call destroy_work_on_stack() when Work is dropped=0D
>   - ScopedWork: call destroy_work_on_stack() on drop for=0D
>     CONFIG_DEBUG_OBJECTS_WORK support=0D
>   - ScopedWork: initialize data before work_struct in ScopedWork::new() s=
o=0D
>     init_work_with_key() is not called if the data initializer fails=0D
>   - ScopedWork: add INVARIANT comments in ScopedWork::new()=0D
>   - ScopedWork: require Sync on ScopedWorkItem=0D
>   - Add Queue::as_raw()=0D
>   - Pick up Reviewed-by tag from Philipp=0D
>   - Link to v3: https://lore.kernel.org/r/20261020-rust-workqueue-v3-0-ea=
7c74d02068@google.com=0D
> =0D
> Changes in v3:=0D
>   - Rebase on v7.3-rc7=0D
>   - Split out the system_wq patch and send it separately as a fix [3];=0D
>     this series no longer depends on it=0D
>   - Drop ScopedQueue: with the ScopedWork changes below it is no longer=0D
>     needed to enqueue non-'static work items, and it has no other user=0D
>   - ScopedWork: make ScopedWork::new() unsafe instead of=0D
>     Queue::enqueue_scoped(), which is now a safe method accepting=0D
>     &ScopedWork<T> on any queue=0D
>   - ScopedWork: drop the WorkItem/WorkItemPointer/HasWork impls and the=0D
>     public ScopedWorkRef type; embed the work_struct directly with a=0D
>     dedicated callback, and keep the Opaque-wrapped payload private=0D
>   - ScopedWork: drop T on drop (Opaque does not run destructors)=0D
>   - ScopedWork: propagate the initializer's error type from new()=0D
>   - Builder: new_power_efficient() uses WQ_PERCPU | WQ_POWER_EFFICIENT;=0D
>     remove the now pointless percpu() modifier=0D
>   - Pick up Reviewed-by tags from Daniel=0D
>   - Link to v2: https://lore.kernel.org/all/20260807165252.3849875-1-dakr=
@kernel.org=0D
> =0D
> Changes in v2:=0D
>   - Merge scoped_work.rs and scoped_queue.rs into scoped.rs=0D
>   - Introduce ScopedWorkRef<T> and wrap it in Opaque inside ScopedWork to=
 avoid=0D
>     &mut aliasing in drop=0D
>   - Pass &ScopedWorkRef<Self> to ScopedWorkItem::run to enable self-re-en=
queue=0D
>   - Add Deref<Target =3D Queue> for ScopedQueue; remove duplicate enqueue=
_scoped()=0D
>   - Add Send + Sync for OwnedQueue=0D
>   - Fix stale workqueue::system() references in docs=0D
>   - Drop Work::cancel_work_sync()=0D
>   - Make sysfs() available on ordered workqueues=0D
>   - Add #[inline] annotations throughout=0D
> =0D
> ---=0D
> Alice Ryhl (4):=0D
>       rust: workqueue: support stack-allocated work items=0D
>       rust: workqueue: restrict delayed work to global wqs=0D
>       rust: workqueue: create workqueue subdirectory=0D
>       rust: workqueue: add creation of workqueues=0D
> =0D
> Danilo Krummrich (1):=0D
>       rust: workqueue: add ScopedWork for non-'static work items=0D
> =0D
>  MAINTAINERS                                    |   1 +=0D
>  rust/helpers/workqueue.c                       |  12 +-=0D
>  rust/kernel/workqueue/builder.rs               | 370 +++++++++++++++++++=
++=0D
>  rust/kernel/{workqueue.rs =3D> workqueue/mod.rs} |  90 +++++-=0D
>  rust/kernel/workqueue/scoped.rs                | 429 +++++++++++++++++++=
++++++=0D
>  5 files changed, 893 insertions(+), 9 deletions(-)=0D
> ---=0D
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364=0D
> change-id: 20261012-rust-workqueue-658cd0fbe770=0D
> =0D
> Best regards,=0D
> -- =0D
> Alice Ryhl <aliceryhl@google.com>=0D
> =0D
