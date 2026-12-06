Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.199.235.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583684;
	b=aEN+3CMjsigdoAbHuUVedVEENaG+D4UMF/eIOBHUELANS/UnJesQdQe9y227o1xlcWni
	 PiYPXNqnmWnbmnqj1dUZGTccAFRtxyn6hnubVKjijELdguHN0B9MK9FrNNmFFC78tzUuH
	 yHoKNvhjnLE4q6Z7ynRh/gAGR/S8cdv5v7y9I9Z9NVOJnHYLYfOwds96T+deG1Nf90CLm
	 1vWPibxqW8BLmCgSf1IxOSOq+9w+NkfmD6S5e2AWHDcj5YGlS9mbT5gC5QESn+uZDe4Kj
	 i4au5DT1DG4rUUvRgIoig89AFLuRgvUYqdSphFdBw05pRIkS/+Go2A8XPBpFUirH3XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583684;
	h=DMARC-Filter:Received:Received:DKIM-Filter:DKIM-Signature:
	 X-Virus-Scanned:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+YytPoIBgGM2++UTEAD51ZloKEMDkoOQt3AwAqBAcQY=;
	b=Sx9hCDaaiJrAOgUsG8IzlNrxKh1kPnGNHNen3OTs7xM7T+6kYJ3vvBEjVhk5vocEl8c3
	 eKbI0+fJiAomseVJanSL/xGZg5NpKGOaUmGvl/juuI0uG5KMHZ37MpGOxnk0ZUmSPM8Mw
	 aUk0f4+1nO9dU0H1qzhOGAFIpg0I7l9hXB16W3hCXTEbh1XZR7mTTPr41wv+68+P+YFNA
	 cgNEA1W9vzBCB7l2jes3pnl4VrG2tLA9sCh1ZmqNwGZb93p5yHJwM/PzDNJ6f8TrToPlH
	 JzOs1vCeFYLupcuWCw0iXCFRF+vZoH9HZY2bElEtZSnGZ1e2PRbQYaAjLrkV+CW0XdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cirad.fr;
	spf=pass smtp.mailfrom=cirad.fr;
	dkim=pass header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=B0xWHTZA;
	arc=none smtp.remote-ip=194.199.235.221
Received: from retz.cirad.fr (retz.cirad.fr [194.199.235.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E268D606A337
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 19:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E268D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cirad.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cirad.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=B0xWHTZA
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id F02E920DD90E;
	Sun,  6 Dec 2026 20:01:21 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id CE57F20DD91E;
	Sun,  6 Dec 2026 20:01:21 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr CE57F20DD91E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1796583681;
	bh=+YytPoIBgGM2++UTEAD51ZloKEMDkoOQt3AwAqBAcQY=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=B0xWHTZAKGHYdogtePiSn0xwCu0NhIeM5n9PQpQuiDvpjuVQsxpUpNGmDKhcRr+hc
	 5fOeYeYJrtHIIEAUjzb3BUM6yvbpnuyEEeFrE6RfdZnp7dAAlVAMfS03ahQO59inOR
	 DiBY635Y0sPoTCPs/N96k/5AdzgheYMs9GzHGS6A7IrcCOHsgRdUvJq/9FX5DpwoKQ
	 UBOBSjqRB9UhLV5IkcAZaEBAqiTJ4sNQT25CJLUEcb6q5soqIH/Gf133aDSp9zVtYx
	 0AEetdyXWPi4rz5khi6Jgkjk5D//nSwGeA/j9fbID9WqAqAatHBUs+NrvGlzX8D2r0
	 6NLaIgCqnez+g==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id RrI_guEMNDz2; Sun,  6 Dec 2026 20:01:21 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id 9102E20DD90E;
	Sun,  6 Dec 2026 20:01:21 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: 
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	stable@vger.kernel.org
Subject: [PATCH v3] drm/nouveau/fifo/gf100-: reset the faulting engine even if it switched channels
Date: Sun,  6 Dec 2026 20:00:51 +0100
Message-ID: <20261206190052.335989-1-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <DND62B27W9NO.1M2Q9ZJY393GP@kernel.org>
References: <DND62B27W9NO.1M2Q9ZJY393GP@kernel.org>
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

When an engine reports an MMU fault, recovery flags the faulting
channel group and nvkm_runl_rc() resets only the engines whose current
context (cxid) belongs to a flagged group.  On Fermi the fault can be
reported after GR has started switching to another channel: the engine
status then reads e.g. 0x01140003 (not busy, chid 3) while channel 4
faulted, so GR is not reset, stays stalled on the fault, and the
runlist update never completes:

  fifo: fault 01 [WRITE] at 0 engine 00 [PGRAPH] client 0f [GPC0/PROP] re=
ason 02 [PAGE_NOT_PRESENT] on channel 4
  object-namespac[1768]: channel 4 killed!
  fifo:000000:00[      gr]: 01140003: busy 0 save 1 unk0 0 unk1 0 chid 3
  fifo:000000:00[      gr]: cxid not valid
  WARNING: drivers/gpu/drm/nouveau/nvkm/engine/fifo/nv50.c:228 at nv50_ru=
nl_wait+0xe8/0x100 [nouveau]
  fifo: SCHED_ERROR 0d []
  WARNING: drivers/gpu/drm/nouveau/nvkm/engine/fifo/runl.c:251 at nvkm_ru=
nl_preempt_wait+0xf7/0x110 [nouveau]

After that no channel makes progress: the whole GPU is dead until a
reboot, and processes using it hang in D state.

Record in the channel group which engines reported a fault for it.  The
recovery pass that takes the group from pending to running collects
that mask, and resets those engines regardless of what their status
says.  Resetting GR may discard the context being switched in, but that
is far better than losing the GPU.

Faults reported for a group whose recovery is already running are
recorded but never acted on: as before, such a group is not recovered
again, and keeping the mask with the group means a later recovery of
another group cannot reset an engine on its behalf.

Tested on a Quadro 600 (GF108): a program that faults (piglit
"object-namespace-pollution glClearTexSubImage texture") while three
other processes keep GR busy hangs the GPU within one to three faults
without this patch.  With it, 20 of 20 faults recovered (17 of them hit
the state above), with no runlist timeouts, and the GPU kept working.
On an NVS 315 (GF119) the same test hangs the GPU at the first fault
without this patch; with it, 20 of 20 rounds completed, every fault was
recovered, and the GPU kept working.

Fixes: 4d60100a23ec ("drm/nouveau/fifo: add common channel recovery")
Cc: stable@vger.kernel.org
Signed-off-by: Fr=C3=A9d=C3=A9ric Mah=C3=A9 <frederic.mahe@cirad.fr>
---
Written with help from Claude (Anthropic); reviewed and tested on hardwar=
e.

v3: AI-assistance note moved out of the commit message (Danilo);
no code change.
v2: https://lore.kernel.org/nouveau/20261127113005.981725-1-frederic.mahe=
@cirad.fr/

v2: keep the faulting engines in the channel group (cgrp->rc_engm)
instead of a per-engine flag, and consume them only in the recovery
pass that takes that group into recovery.  v1 could leave the flag set
when a second fault arrived for a group already in recovery, so that a
later recovery of another group would reset the engine; it could also
let a pass already in progress reset an engine for a group whose
channels it had not removed yet.  Both reported by the Sashiko review of
v1.  rc_engm is initialised explicitly, as nvkm_cgrp_new() uses kmalloc.
v2 was tested again on the Quadro 600 (GF108): the piglit test above
recovered 20 of 20 faults (17 in the state above); "nv-mmu-fault -e
noctx" (below) recovered 60 of 60 runs, plus 20 of 20 with fifo debug
output, where GR was reset every time through the new mask (its status
held no valid context); "-e gr" under load recovered 2 x 40 of 40.  No
runlist timeouts.  The NVS 315 numbers are from v1.
v1: https://lore.kernel.org/nouveau/20261126175531.916097-1-frederic.mahe=
@cirad.fr/

Tested on GF108 and GF119 only. gf100_fifo_mmu_fault_recover() is also us=
ed by
gk104, gm107, gv100 and tu102 (non-GSP), so the change applies to those
too; feedback from such hardware is welcome.

A small libdrm program reproduces this without Mesa or piglit
(nv-mmu-fault.c, available on request):

  nv-mmu-fault -e noctx

sends one graphics method on a channel that has no graphics object.
PGRAPH's context-switch unit then faults (READ at 0, HUB/CTXCTL)
while the engine status no longer names the channel. On an NVS 315
(GF119), without this patch the GPU is dead after the first run;
with it, 60 of 60 runs recovered. "nv-mmu-fault -e gr" in a loop
with three processes keeping PGRAPH busy gives the WRITE fault of
the log above: dead at the 4th fault without the patch, 40 of 40
recovered with it.

 drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.c  |  1 +
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.h  |  1 +
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/gf100.c | 11 +++++++++--
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/runl.c  | 15 ++++++++++++---
 4 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.c b/drivers/gp=
u/drm/nouveau/nvkm/engine/fifo/cgrp.c
index 7e2d5711a..93b79bcaf 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.c
@@ -241,6 +241,7 @@ nvkm_cgrp_new(struct nvkm_runl *runl, const char *nam=
e, struct nvkm_vmm *vmm, bo
 	INIT_LIST_HEAD(&cgrp->vctxs);
 	mutex_init(&cgrp->mutex);
 	atomic_set(&cgrp->rc, NVKM_CGRP_RC_NONE);
+	atomic_set(&cgrp->rc_engm, 0);
=20
 	if (runl->cgid) {
 		cgrp->id =3D nvkm_chid_get(runl->cgid, cgrp);
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.h b/drivers/gp=
u/drm/nouveau/nvkm/engine/fifo/cgrp.h
index 5f6abd59a..e7e6abe9e 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.h
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.h
@@ -50,6 +50,7 @@ struct nvkm_cgrp {
 #define NVKM_CGRP_RC_PENDING 1
 #define NVKM_CGRP_RC_RUNNING 2
 	atomic_t rc;
+	atomic_t rc_engm; /* engines that faulted on the group, reset during it=
s RC */
=20
 	struct list_head head;
 };
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gf100.c b/drivers/g=
pu/drm/nouveau/nvkm/engine/fifo/gf100.c
index e4a4fad2e..b12f7d396 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gf100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gf100.c
@@ -597,9 +597,16 @@ gf100_fifo_mmu_fault_recover(struct nvkm_fifo *fifo,=
 struct nvkm_fault_data *inf
 		   info->reason, er ? er->name : "",
 		   chan ? chan->id : -1, info->inst, chan ? chan->name : "unknown");
=20
-	/* Handle host/engine faults. */
-	if (chan)
+	/* Handle host/engine faults.  The engine that reported the fault must
+	 * be reset even if it has already switched to another channel (its
+	 * status then no longer points at the faulting channel), otherwise it
+	 * stays stalled and the runlist update never completes.
+	 */
+	if (chan) {
+		if (engine && engn->runl =3D=3D chan->cgrp->runl && !WARN_ON(engn->id =
>=3D 32))
+			atomic_or(BIT(engn->id), &chan->cgrp->rc_engm);
 		nvkm_runl_rc_cgrp(chan->cgrp);
+	}
=20
 	nvkm_chan_put(&chan, flags);
 }
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/runl.c b/drivers/gp=
u/drm/nouveau/nvkm/engine/fifo/runl.c
index 209252105..daddc2080 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/runl.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/runl.c
@@ -63,6 +63,7 @@ nvkm_runl_rc(struct nvkm_runl *runl)
 	struct nvkm_engn *engn;
 	unsigned long flags;
 	int rc, state, i;
+	u32 engm =3D 0;
 	bool reset;
=20
 	/* Runlist is blocked before scheduling recovery - fetch count. */
@@ -75,6 +76,9 @@ nvkm_runl_rc(struct nvkm_runl *runl)
 	nvkm_runl_foreach_cgrp_safe(cgrp, gtmp, runl) {
 		state =3D atomic_cmpxchg(&cgrp->rc, NVKM_CGRP_RC_PENDING, NVKM_CGRP_RC=
_RUNNING);
 		if (state =3D=3D NVKM_CGRP_RC_PENDING) {
+			/* Collect the engines that reported a fault for the group. */
+			engm |=3D atomic_xchg(&cgrp->rc_engm, 0);
+
 			/* Disable all channels in them, and remove from runlist. */
 			nvkm_cgrp_foreach_chan_safe(chan, ctmp, cgrp) {
 				nvkm_chan_error(chan, false);
@@ -99,14 +103,19 @@ nvkm_runl_rc(struct nvkm_runl *runl)
=20
 	/* Look for engines that are still on flagged channel groups - reset th=
em. */
 	nvkm_runl_foreach_engn_cond(engn, runl, engn->func->cxid) {
+		bool faulted =3D engn->id < 32 && (engm & BIT(engn->id));
+
 		cgrp =3D nvkm_engn_cgrp_get(engn, &flags);
-		if (!cgrp) {
+		if (!cgrp && !faulted) {
 			ENGN_DEBUG(engn, "cxid not valid");
 			continue;
 		}
=20
-		reset =3D atomic_read(&cgrp->rc) =3D=3D NVKM_CGRP_RC_RUNNING;
-		nvkm_cgrp_put(&cgrp, flags);
+		reset =3D faulted;
+		if (cgrp) {
+			reset |=3D atomic_read(&cgrp->rc) =3D=3D NVKM_CGRP_RC_RUNNING;
+			nvkm_cgrp_put(&cgrp, flags);
+		}
 		if (!reset) {
 			ENGN_DEBUG(engn, "cxid not in recovery");
 			continue;
--=20
2.53.0

