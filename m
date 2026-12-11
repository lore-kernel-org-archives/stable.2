Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984765;
	b=XpIWx98vOyxjXZ5yai+o5WKwe4lAcC4j6qxEiayiz1tGYjYZMK1aC4vo0kPN1f7GnO0l
	 3gvJnsfncsEDSE+mUU62HzjNfYiT61iQjFj153SCOnqDwYhy5CivpK//NYI6OAWaOUezY
	 2H014+LPDFgiSpMqwdBtmYvLqdXfy9lo+hrBXsvDlxhlqHx1OceHzyArTTfunxa++IV5P
	 q3RQIEKXoZJUs2gFrxwsKN4J37s4l1DsP2mYjzgs06rCxp4xaEDkOQDMtK4sEph53N0OQ
	 RrZAFijcR7JdYQk6SfjVtDAOhE9EH1cgYmupgAE1Ua3ERCy1c2u2uQ+hciyHb8RcRMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984765;
	h=DMARC-Filter:DKIM-Signature:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:Date:To:Cc:Subject:From:Message-Id:
	 Mime-Version:References:X-Lms-Return-Path;
	bh=ivcFtPdtzpwkmrcDRPY/TX/YB9Ewm2uLiWC6UEEvqgQ=;
	b=v8BhDcvBe7p0uVJN7liE7HXZXflIVpUidz5MjPpbbvnJkdHhEznVjXdJBEEhI514kLvM
	 7MPFcCfe+l6Zf+M5FwUTOPVGbXVNaiijg6S9SP0xKP8CKP6AoVtcjqjKuQXoJFxz56dse
	 N5XQLyNLWC6vEs9nYYawRuz/XnrI34D72X/uqAQiBsGzqdsUu7iGDYztL3vvpZny0Nb09
	 cfwwX+qjNuZB+3cO1st4KVVVnKnb31vnBId0uUdRWCHjRrVPAbN6K47ACGGj1mFpjO8Wb
	 zm64ND43PzoTWjEuqc3QUuXpDW6voOL0HTRpCeujgVz5OQ93G1HdkRP0N9+mtxAr/5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=V2pnNQyb;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487A1606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 487A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=V2pnNQyb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796984758; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=ivcFtPdtzpwkmrcDRPY/TX/YB9Ewm2uLiWC6UEEvqgQ=;
 b=V2pnNQybPey1qytMuhL6mqhuk2JXaIRjhTY2MTDabM/GrH8AO6ksJFdbLIx9bprV12MvrT
 sCSwNp8Z454Prt19AGMeRGg42TRJwqi/6ZI91OX4Sk1jT31++Tr9P1XPGWP9wsrVASQzL/
 AF/hrKTL6nFSNgp4MgL40MXy1LdAhhVLCzHmI4P8dZncmfOyv4D8LcnpR2ueSeBiS8qyrO
 glgM+V4O99d4pL5NzZ4rzfSsY3JZ4x0BJ33vqVsJYxtWA3mrPv9WSSvKY4RoAGSw3nx7QE
 OGFu4LQtoWxMbbepr9X7i1Gc1XzawnCCUztfmm+MicV9GuZmQEGho5HH5GDhSg==
In-Reply-To: <axq8iCmAGcx8wKDc@gpd4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 11 Dec 2026 18:25:55 +0800
To: "Andrea Righi" <arighi@nvidia.com>
Cc: <sched-ext@lists.linux.dev>, <stable@vger.kernel.org>, 
	"Tejun Heo" <tj@kernel.org>, "David Vernet" <void@manifault.com>, 
	"Changwoo Min" <changwoo@igalia.com>
Subject: Re: [PATCH] sched_ext: Don't kill scheduler on cpuset/affinity race
From: =?utf-8?q?=E5=86=AF=E5=BF=97=E6=95=8F?= <fengzhimin@bytedance.com>
Message-Id: <8d8f9a8b39ed27a67a8467c38a871adcce9b2873.f0f4af04.3f27.4f09.ad6e.02ff635cdfab@bytedance.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210125529.3102359-1-fengzhimin@bytedance.com>
	<axq8iCmAGcx8wKDc@gpd4>
X-Lms-Return-Path: <lba+16b1bcfb4+28cf31+vger.kernel.org+fengzhimin@bytedance.com>


> From: "Andrea Righi"<arighi@nvidia.com>
> Date:=C2=A0 Thu, Dec 10, 2026, 22:52
> Subject:=C2=A0 Re: [PATCH] sched_ext: Don't kill scheduler on cpuset/affi=
nity race
> To: "Feng Zhimin"<fengzhimin@bytedance.com>
> Cc: <sched-ext@lists.linux.dev>, <stable@vger.kernel.org>, "Tejun Heo"<tj=
@kernel.org>, "David Vernet"<void@manifault.com>, "Changwoo Min"<changwoo@i=
galia.com>
> On Thu, Dec 10, 2026 at 08:55:29PM +0800, Feng Zhimin wrote:
> > BPF schedulers pick a target CPU for SCX_DSQ_LOCAL[_ON] in ops.enqueue(=
)
> > while holding p->pi_lock, so no cpuset or affinity change can interpose=
 at
> > that point. =C2=A0When the chosen CPU lives on a remote rq, however,
> > direct_dispatch() defers the enqueue via ddsp_deferred_locals and relea=
ses
> > both src_rq lock and p->pi_lock before schedule_deferred_locked().
> >=C2=A0
> > deferred_irq_workfn later dispatches the task through
> > dispatch_to_local_dsq(), which calls release_dispatching_and_lock_task_=
rq().
> > Between that helper clearing DISPATCHING and switching src_rq lock,
> > __set_cpus_allowed_ptr() can race in, update p->cpus_ptr, and remove th=
e
> > CPU that the BPF scheduler committed to earlier.
> >=C2=A0
> > task_can_run_on_remote_rq() then consults the fresh p->cpus_ptr and, wh=
en
> > enforce is true, calls scx_error() and kills the scheduler with
> > exit_kind=3D1024. =C2=A0This is overly aggressive: the callers (dispatc=
h_to_
> > local_dsq() and move_task_between_dsqs()) already carry
> > SCX_ENQ_GDSQ_FALLBACK paths for exactly this class of races, and the sa=
me
> > helper already degrades to a plain false return for the offline-rq bran=
ch
> > and the migration-disabled race branch (see f3f08c3acfb8). =C2=A0Treat =
the
> > cpuset/affinity change race the same way - let the caller fall back to =
the
> > global DSQ instead of aborting.
>=C2=A0
> Do you actually have a reproducer for this? As also reported by Sashiko,
> the deferred dispatch holds the source rq lock through the affinity
> check. If the affinity change gets there first, dequeue_task_scx()
> cancels the pending dispatch before the mask changes.
>=C2=A0
> So, I don't see how the race described here can happen. If you're seeing
> this error, could you share the reproducer or a trace showing which path
> hits it?
>=C2=A0
> Thanks,
> -Andrea
>=C2=A0

Thanks, Andrea and Sashiko =E2=80=94 you're right.

The `scx_error` I saw came from a downstream 6.6.151 backport that's missin=
g clear_direct_dispatch(). Its `dequeue_task_scx()` only cancels the deferr=
ed-local list entry but leaves `ddsp_dsq_id` set, so after an affinity shri=
nk the re-enqueue re-dispatches to the stale CPU and trips `task_can_run_on=
_remote_rq()`. Mainline already fixes this via `clear_direct_dispatch()` af=
ter `scx_dispatch_dequeue()`, so the race can't happen upstream.

Removing the `scx_error` was the wrong fix =E2=80=94 the check is doing its=
 job. The proper fix is to port `clear_direct_dispatch()` into that backpor=
t instead. Sorry for the noise.

Thanks,
Zhimin
