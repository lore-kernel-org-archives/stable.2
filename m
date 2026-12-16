Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433326;
	b=bjZl/LJKNntpHLntGRKrtfdf1JSyIo2LjarqeM4kG2X9g5TtSji5RD9obAKMg9+gIHGt
	 MmD+q052TpCVjPNwO9dNbYo89y3wj+1lz1tZ6wOVBPHiw8/DBK0R6zXQvGdX8fDsExHpY
	 2Ukc0+tURtzfDO7zT3mqOpK1ewetPN9OUNeuBtrcHhQ6oELt/32WsmiagQNIboxZYbVgG
	 cPGRdk0gfRDGWnyU9HOOrPR1OakfuDWfNwjt/i7sWJOd2qsLBWRegyJ6ximDQqFzYm41B
	 ZRSRHO9TvI+CXiVwTWjsk5tLE5kYDAHG94b0Ktlz2+shncMH6zQUKTDTebNT+LFCugg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433326;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=knNDhcsWR31Xe1uOWMs2iepx2NLjVn/tZ0rYKVM+IRs=;
	b=qKNEnpxuUziaBqWGfdIwYv9xgLrQBmJn3M+RfJDmXVWBM8Teo2Efj0QkFPwDY/lZd4kG
	 SjpG5AoHS7+woDfvZkGKZIjR6ghIa52UOrZTvc/mMlzaIpVVhVFj5rDsuke1T5CnAuqFZ
	 J8ZpM1qgrc5itwJUxZm1BagJU+1Lcetx2/01XPF4tSgFvopb92WeCDapTuC+VEA5o0NYV
	 vA9xP0IeBRlKsyKeqVgGU51lbEaj/qiqSddKPTzW4aW0oBN+obFO7zeBpzUP8stUmegpN
	 dk9OfZwwvKJ34uyNcvR3lwoh/HvD/9tTlgY1fN9t738Heo90kHfwsbG1jhyxakXDpTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cgX7qxD+;
	arc=none smtp.remote-ip=185.70.43.101
Received: from mail-43101.protonmail.ch (mail-43101.protonmail.ch [185.70.43.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C799E606A321;
	Wed, 16 Dec 2026 15:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C799E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cgX7qxD+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797433320; x=1797692520;
	bh=knNDhcsWR31Xe1uOWMs2iepx2NLjVn/tZ0rYKVM+IRs=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=cgX7qxD+tbK8Own8OST81VbhklIDS6EsQ6LZZXakuLxBOnTBzqUDO055N52MeCDwp
	 kwF9fgjgawrrOQiiD3rxqR3ucrPjnw+jm/hCknegb0mfOAo6V6rhKlsO+6MjfNxYa8
	 L7+sqYgugZkrH/upnuJcc+/Jl6zsCRH/OJRtCVU23uBrocgGQ1G0//sezF8CF9q2y8
	 OkIZrRfVUXzP8U4xbN7V1QxQJczDhY3vyzm/X+ZCAU6IXl0uLRkI9QzmFVQ0JkQ1Ql
	 7XEdedeG2JU3gvlmE1WWJ4F0yzfqWo80wZwu2cb2dvxgPigxvEuK03l6EW4VCc3OqA
	 ZnTk9hsvnUigw==
Date: Wed, 16 Dec 2026 15:01:57 +0000
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>, Alex Deucher <alexander.deucher@amd.com>, =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
From: Ali Burak Sert <lckt0@protonmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Ali Burak Sert <lckt0@protonmail.com>, stable@vger.kernel.org
Subject: [PATCH 2/2] drm/amd/display: Stop disable_timeout from cancelling the SMU retry count
Message-ID: <20261216-dmub-bound-waits-v1-2-535d96192bb2@protonmail.com>
In-Reply-To: <20261216-dmub-bound-waits-v1-0-535d96192bb2@protonmail.com>
References: <20261216-dmub-bound-waits-v1-0-535d96192bb2@protonmail.com>
Feedback-ID: 43716506:user:proton
X-Pm-Message-ID: eb5bc7a482b7e136d0371f7044dc9511ff4e1699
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

[Why]
dcn35_smu_wait_for_response() and dcn42_smu_wait_for_response() poll the
SMU response register up to max_retries times. When disable_timeout is
set, each iteration also does:

=09if (clk_mgr->base.ctx->dc->debug.disable_timeout)
=09=09max_retries++;
=09} while (max_retries--);

The increment cancels the decrement, so the loop only exits when the SMU
answers. If the SMU never answers, the calling thread spins forever
inside udelay(), and the IS_SMU_TIMEOUT() handling in the send_msg
functions can never run.

disable_timeout is set by default on DCN 3.5, 3.6, 4.2 and 4.2b, so this
is the behaviour on production systems, not only on debug builds.

[How]
Remove the increment. The loop is then bounded by the max_retries value
that the callers already pass (2000000 polls of 10 us). This is the same
bound that every other DCN SMU wait (dcn31, dcn314, dcn315, dcn316 and
others) already uses. A slow SMU is still waited for. An SMU that does
not respond is reported through the existing paths instead of hanging
the system.

Fixes: cc6201b773f1 ("drm/amd/display: Add disable timeout option")
Cc: stable@vger.kernel.org
Signed-off-by: Ali Burak Sert <lckt0@protonmail.com>
---
 drivers/gpu/drm/amd/display/dc/clk_mgr/dcn35/dcn35_smu.c | 3 ---
 drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42/dcn42_smu.c | 3 ---
 2 files changed, 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn35/dcn35_smu.c b/dri=
vers/gpu/drm/amd/display/dc/clk_mgr/dcn35/dcn35_smu.c
index 9d8f81c3d..4c9357e00 100644
--- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn35/dcn35_smu.c
+++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn35/dcn35_smu.c
@@ -125,9 +125,6 @@ static uint32_t dcn35_smu_wait_for_response(struct clk_=
mgr_internal *clk_mgr, un
 =09=09=09msleep(delay_us/1000);
 =09=09else if (delay_us > 0)
 =09=09=09udelay(delay_us);
-
-=09=09if (clk_mgr->base.ctx->dc->debug.disable_timeout)
-=09=09=09max_retries++;
 =09} while (max_retries--);
=20
 =09return res_val;
diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42/dcn42_smu.c b/dri=
vers/gpu/drm/amd/display/dc/clk_mgr/dcn42/dcn42_smu.c
index 5e8d979f2..8ba849de1 100644
--- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42/dcn42_smu.c
+++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42/dcn42_smu.c
@@ -117,9 +117,6 @@ static uint32_t dcn42_smu_wait_for_response(struct clk_=
mgr_internal *clk_mgr,
 =09=09=09msleep(delay_us/1000);
 =09=09else if (delay_us > 0)
 =09=09=09udelay(delay_us);
-
-=09=09if (clk_mgr->base.ctx->dc->debug.disable_timeout)
-=09=09=09max_retries++;
 =09} while (max_retries--);
=20
 =09return res_val;

--=20
2.56.1



