Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433324;
	b=4xSKTgiwzP7ZW2o1sHfbaxrXIiJR/Cvc/srAsb68dPZVfxB5L/P2PlIn3aLuCq1208DI
	 vo2gOrIEe6eilhi+ULAb5zaZCh3VpsF4T9NE6bAcfxFq0gQ4c9TJhL01sfg9DxcA62t/6
	 olHYxW13Wpgfds2ATi4Iw4QC++d1U1UArMby9fDOHSImdavMTdGwxtXUmtfJr0tH0ekOa
	 R0OSBI2kyZ9IVEokcTiuRW6nGTrd1TpcKkdUqQbqczq28xu7UqNjShj4m2oxmuwhJLjvC
	 aEBM08yiEVO0XH7xEPwn9lUUc/pGrHRXaEYwmvb8cFIUVjAmXxfuO7AkmmW2MzT+DRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433324;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EdSPRty9H3RsJfNd5F/GmOHi6tX2KIJbAQEjzlHuxIs=;
	b=sgkD/jAjiSer6rj0F4I0uvv47VEpIljYyN2lpx4Drk2q+TcmNeUj2xENqKR0ht5+JEEN
	 7fiyHGpy88TGg5JTvHk8y+uURGliPkC0pxmVVnv9TmUEQ7tL2YxdW2O42NZXak6uhqG8L
	 dHz4cii2em9NkMy6MT7owzemZf4CrGLNhBuLReZ+lBBWw2pGUN/GYfDdRgIl6WavB0cAy
	 PHztqQWvhr9/YnmFkrb+0qWtgrn8KdZaMEF/x3qnkX2EMbM0vSAkg3/1kCrJGy4tEOKYz
	 8wqq8Fu2U8gp8GBfIgrLN2oDeUvpxYavdr3VLqvUHUC607gtVjgZ9Sx4uPf7SRlvsww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=XlJeP5kT;
	arc=none smtp.remote-ip=79.135.106.31
Received: from mail-10631.protonmail.ch (mail-10631.protonmail.ch [79.135.106.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700BA606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 700BA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=XlJeP5kT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797433310; x=1797692510;
	bh=EdSPRty9H3RsJfNd5F/GmOHi6tX2KIJbAQEjzlHuxIs=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=XlJeP5kTAfAknYdMbaL7AyJP06//GAtvpl37qNGSigWQm6biZuRQnGf2yK7uloFCT
	 WlAFHxbXhZDV9RAeeicQYXi/K6996MI/j+ngUTHN0gOaR1cWqEfppNN2jZVQ3jv9cb
	 Yh+pJ3VZUkPc0TAqlrKN6gmlepXV6Ow5WkWNbT7j99aWbsfMRe0hu1f6Mv18v4AOfA
	 Y2PfBwz3luO3mX4gIdflTp64r4V+Na3EybflxXeIPzUG92S5FLks2+3uNIv2pF/BwY
	 o2Cmrfmgt3puFXq0rrUtMujSGExQFbQe5/mHnVIQH+gljB0YDCqIxfofQLA2xexjPU
	 Rx7C9mOkSR0/Q==
Date: Wed, 16 Dec 2026 15:01:38 +0000
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>, Alex Deucher <alexander.deucher@amd.com>, =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
From: Ali Burak Sert <lckt0@protonmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Ali Burak Sert <lckt0@protonmail.com>, stable@vger.kernel.org, Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>
Subject: [PATCH 0/2] drm/amd/display: Bound the waits that disable_timeout makes infinite
Message-ID: <20261216-dmub-bound-waits-v1-0-535d96192bb2@protonmail.com>
Feedback-ID: 43716506:user:proton
X-Pm-Message-ID: a10246f09a803ca5dc96c1672a1117c65920ab6a
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On DCN 3.5, 3.6, 4.2 and 4.2b, debug.disable_timeout is set by default.
With that flag set, seven waits in the display driver retry with no upper
limit: five DMUB waits in dc_dmub_srv.c and the SMU response waits in
dcn35_smu.c and dcn42_smu.c. If the firmware never answers, the driver
spins forever. The timeout and the error handling written for that case
are never reached.

I hit this on an ASUS ROG Zephyrus G14 (Ryzen AI 9 465 / Radeon 880M,
DCN 3.5). The machine froze completely four times in ten days. One trace
shows dc_dmub_srv_wait_for_idle() spinning for over 20 minutes while
holding the DC lock. Another shows the same wait, entered with
interrupts disabled from the vblank control worker, triggering the NMI
hard lockup detector and then a cascade of soft lockups on every CPU.
Details are in patch 1.

The series keeps the intent of 7c70e60fbf4b ("drm/amd/display: Disable
DMCUB timeout for DCN35"): the driver still waits out a slow DMCUB
instead of continuing while IPS may still be active. It only adds an
upper bound, so that firmware that has stopped responding is logged and
handled instead of taking the whole system down.

 - Patch 1 bounds the five DMUB waits with a 2 second time budget, which
   is 20 times the default per-call timeout.
 - Patch 2 stops the flag from cancelling the SMU retry counter. This
   restores the bound that every other DCN SMU wait already has.

The two patches are independent and can be applied separately.

Testing:
 - Built against amd-staging-drm-next (e7b61e848) with clang and W=3D1, no
   new warnings. checkpatch --strict is clean apart from "unknown commit
   id" notes, which come from a shallow clone. Both Fixes: ids were
   checked against mainline.
 - An equivalent change, backported to 7.2, has been in daily use on
   the affected laptop since September 2026, with no freezes since.
 - The DMUB hang itself has not recurred in that period, so the new
   error path has not yet been exercised on real hardware. With a
   responsive DMCUB, behaviour is unchanged: each loop exits on its first
   iteration.

I can provide the full hard lockup and hung task logs, or test further
patches on this machine, if that helps.

Signed-off-by: Ali Burak Sert <lckt0@protonmail.com>
---
Ali Burak Sert (2):
      drm/amd/display: Bound DMUB waits when disable_timeout is set
      drm/amd/display: Stop disable_timeout from cancelling the SMU retry c=
ount

 .../drm/amd/display/dc/clk_mgr/dcn35/dcn35_smu.c   |  3 --
 .../drm/amd/display/dc/clk_mgr/dcn42/dcn42_smu.c   |  3 --
 drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c       | 59 +++++++++++++++++-=
----
 3 files changed, 45 insertions(+), 20 deletions(-)
---
base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
change-id: 20261216-dmub-bound-waits-b0ca7be5270b

Best regards,
-- =20
Ali Burak Sert <lckt0@protonmail.com>



