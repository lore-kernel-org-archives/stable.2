Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435599;
	b=Qn8S3KhHE+3uBQT0vOgBlqIe+rcfmsg9bszibCVTD5B446Z+z/vk4iUCLBGae8SbI9hO
	 VdFWYEyM9Zvc2I4zWo/nxNvIevQUlh81v5wEm0n/ScjWTNnOD4DuUjCKBIUQ0evRKeBXR
	 RixBITOTtuwFK5XA1RoKZ0trhB69L/Vg+rNQ8DVQaTA7UP88MhZecgAETbzSl/htFFaBJ
	 g+UdAIX0mIxDqLp6YygpldkC75tR37cas55fWUm0n0O8BoSlyy76tsOGn378hUsT9Ni2R
	 QHGxRuot2yNP5b0+PEB93ubjie2mdBmqCQ5+Kek+UM8bmh3lzyq1gI2EimKQ0CUjmBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435599;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=w42wsqaoPXJK56bcaPhvcoStL3tJ8ZZ/zGFyvAs8D+8=;
	b=woCmD7hD9hBITeB2KIdnhrIr/GawSjsMW2TZGPao1fxF/s8urWBRNWkeDJLDKXH1WS84
	 1b/hZyYSjbpqOl43M0BjDXnOPrHf3AgIRXOe1BESQj8/tQgdq4dXm5AuZJIVzrbhGAk7w
	 ugunJH5zyBMhEFKpVsuw9Y6DgdpmsxvPBk5GBoXRaGh9A9LASkK2B0Fgkc6Qqcqi0EI8f
	 6wQKPTBL5SwK1dgsQYThzdhJnw5IHC7lwKGxzPKzQRZXaxyl2NCACiJn8urFjUHCV5OMz
	 KxgMlRlninbdRNfuu+2mLkBcqny2vW+OJvmWWXZTN4Mo5nXYcWBTRryp/dqtdstCAVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=rBNocsM7;
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C979606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C979606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=rBNocsM7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797435586; x=1797694786;
	bh=w42wsqaoPXJK56bcaPhvcoStL3tJ8ZZ/zGFyvAs8D+8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=rBNocsM7njFaQ6kkrxMXNhrH+ZJfh3jytWU8uRjOGStG/UAXZ4tCzdT51z3TiTvTc
	 GrKjT44WqFq41Ay0BrEjzeRFaIejaaJpsXmkgkybqjUJ6QNQXpkmT3QU3TC1qmmqsi
	 Tvr6/iVLeZfdQLPcTZf10L1veryv3x9tjlZRviomo7ExQqO6KGMuDG07bmh5tr8T13
	 BW2bekIonN4yJVIC5Zy7EkKLyh4cC9fKNdE7//0hBmMtV9+wdpIf4WSNMWPy4bPlwW
	 TGELL+wuKEVan6EPh2dNHVkQnNU4oMWGUvD2+3B+7Owq9dlGVsBCdbWgJ+h2GssR4n
	 QadbyUYnkJSdA==
Date: Wed, 16 Dec 2026 15:39:43 +0000
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>, Alex Deucher <alexander.deucher@amd.com>, =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Zaeem Mohamed <zaeem.mohamed@amd.com>, Ovidiu Bunea <ovidiu.bunea@amd.com>, Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>, Duncan Ma <duncan.ma@amd.com>, Alex Hung <alex.hung@amd.com>, Charlene Liu <charlene.liu@amd.com>, Roman Li <Roman.Li@amd.com>
From: Ali Burak Sert <lckt0@protonmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Ali Burak Sert <lckt0@protonmail.com>, stable@vger.kernel.org
Subject: [PATCH v2 3/3] drm/amd/display: Bound the DCN 3.5 and 4.2 SMU response waits
Message-ID: <20261216-dmub-bound-waits-v2-3-2dbea3e09f00@protonmail.com>
In-Reply-To: <20261216-dmub-bound-waits-v2-0-2dbea3e09f00@protonmail.com>
References: <20261216-dmub-bound-waits-v2-0-2dbea3e09f00@protonmail.com>
Feedback-ID: 43716506:user:proton
X-Pm-Message-ID: 6e17d3d964f1aef10977741f7367886cba54a0a9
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
answers. If it never answers, the caller busy-waits in udelay(10)
forever. disable_timeout is set by default on DCN 3.5, 3.6, 4.2 and 4.2b,
so this affects production systems, not only debug builds.

Removing the increment alone is not enough. The callers pass 2000000
retries of 10 us, which is about 20 seconds per wait, and
dcn35_smu_send_msg_with_param() waits a second time on timeout. This
value has been in dcn35_smu.c since DCN 3.5 support was added, but it
never had an effect because the flag cancelled it. It is above the
10 second hard lockup threshold, and these messages can be sent with
interrupts disabled. The other DCN SMU helpers (dcn31, dcn314, dcn315
and dcn316) pass 200000, about 2 seconds.

[How]
Remove the increment and use the same 200000-retry bound as the other
DCN SMU helpers. A slow SMU is still waited for. An SMU that does not
respond now ends the wait, and the send_msg functions take their
existing timeout paths.

The worst case for one dcn35_smu_send_msg_with_param() call becomes
about 6 seconds: the wait before sending, the wait after sending, and
the second wait on timeout.

Fixes: cc6201b773f1 ("drm/amd/display: Add disable timeout option")
Fixes: bd096a56da7c ("drm/amd/display: Add dcn42 DC resources")
Cc: stable@vger.kernel.org
Signed-off-by: Ali Burak Sert <lckt0@protonmail.com>
---
 drivers/gpu/drm/amd/display/dc/clk_mgr/dcn35/dcn35_smu.c | 9 +++------
 drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42/dcn42_smu.c | 9 +++------
 2 files changed, 6 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn35/dcn35_smu.c b/dri=
vers/gpu/drm/amd/display/dc/clk_mgr/dcn35/dcn35_smu.c
index 9d8f81c3d..66bb48c12 100644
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
@@ -139,7 +136,7 @@ static int dcn35_smu_send_msg_with_param(struct clk_mgr=
_internal *clk_mgr,
 {
 =09uint32_t result;
=20
-=09result =3D dcn35_smu_wait_for_response(clk_mgr, 10, 2000000);
+=09result =3D dcn35_smu_wait_for_response(clk_mgr, 10, 200000);
 =09ASSERT(result =3D=3D VBIOSSMC_Result_OK);
=20
 =09if (result !=3D VBIOSSMC_Result_OK) {
@@ -158,7 +155,7 @@ static int dcn35_smu_send_msg_with_param(struct clk_mgr=
_internal *clk_mgr,
 =09/* Trigger the message transaction by writing the message ID */
 =09REG_WRITE(MP1_SMN_C2PMSG_67, msg_id);
=20
-=09result =3D dcn35_smu_wait_for_response(clk_mgr, 10, 2000000);
+=09result =3D dcn35_smu_wait_for_response(clk_mgr, 10, 200000);
=20
 =09if (result =3D=3D VBIOSSMC_Result_Failed) {
 =09=09if (msg_id =3D=3D VBIOSSMC_MSG_TransferTableDram2Smu &&
@@ -173,7 +170,7 @@ static int dcn35_smu_send_msg_with_param(struct clk_mgr=
_internal *clk_mgr,
=20
 =09if (IS_SMU_TIMEOUT(result)) {
 =09=09ASSERT(0);
-=09=09result =3D dcn35_smu_wait_for_response(clk_mgr, 10, 2000000);
+=09=09result =3D dcn35_smu_wait_for_response(clk_mgr, 10, 200000);
 =09=09//dm_helpers_smu_timeout(CTX, msg_id, param, 10 * 200000);
 =09=09DC_LOG_WARNING("SMU response after wait: %d, msg id =3D %d\n", resul=
t, msg_id);
 =09}
diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42/dcn42_smu.c b/dri=
vers/gpu/drm/amd/display/dc/clk_mgr/dcn42/dcn42_smu.c
index 5e8d979f2..7f994a3f5 100644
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
@@ -131,7 +128,7 @@ static int dcn42_smu_send_msg_with_param(struct clk_mgr=
_internal *clk_mgr,
 {
 =09uint32_t result;
=20
-=09result =3D dcn42_smu_wait_for_response(clk_mgr, 10, 2000000);
+=09result =3D dcn42_smu_wait_for_response(clk_mgr, 10, 200000);
=20
 =09if (result !=3D DALSMC_Result_OK) {
 =09=09DC_LOG_WARNING("SMU response after wait: %d, msg id =3D %d\n", resul=
t, msg_id);
@@ -149,7 +146,7 @@ static int dcn42_smu_send_msg_with_param(struct clk_mgr=
_internal *clk_mgr,
 =09/* Trigger the message transaction by writing the message ID */
 =09REG_WRITE(DAL_MSG_REG, msg_id);
=20
-=09result =3D dcn42_smu_wait_for_response(clk_mgr, 10, 2000000);
+=09result =3D dcn42_smu_wait_for_response(clk_mgr, 10, 200000);
=20
 =09if (result =3D=3D DALSMC_Result_Failed) {
 =09=09if (msg_id =3D=3D DALSMC_MSG_TransferTableDram2Smu &&
@@ -162,7 +159,7 @@ static int dcn42_smu_send_msg_with_param(struct clk_mgr=
_internal *clk_mgr,
=20
 =09if (IS_SMU_TIMEOUT(result)) {
 =09=09ASSERT(0);
-=09=09result =3D dcn42_smu_wait_for_response(clk_mgr, 10, 2000000);
+=09=09result =3D dcn42_smu_wait_for_response(clk_mgr, 10, 200000);
 =09=09//dm_helpers_smu_timeout(CTX, msg_id, param, 10 * 200000);
 =09=09DC_LOG_WARNING("SMU response after wait: %d, msg id =3D %d\n", resul=
t, msg_id);
 =09}

--=20
2.56.1



