Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.23.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798464399;
	b=W+ywpKSpKeoa5Esm6zr0eTy7CDP9B/pIsbCR5rrtNT8c7MJY7ViMrqG6l9enqhuhCx3K
	 DdrurSeIZmp1mciPpz0oJjhWHPQhN8b2X8JSKRVLV5HkDuU5tUbN5tM+468z3463GgOls
	 /Ut2H/u7KdPeQK8NM2R+k/VjewOF2yu7gEFJcUZxwAzMf4wNF8V3cCxCEPLhrZ+02uAnr
	 T/D75ZFRy5yMr3m7E5mdiIM9wMj7jkggwlCeIsSsTI9WO87FUracZ7ps2xL3w7h0a4iJj
	 6zqxtv+HdCw0Yx21IoBgvioDXXVlJ7iR18lRlkCnGUJ9KKktOU/ZIXPkrlCcaoKOCxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464399;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status;
	bh=P5XZbbJpp6sgv71yJ8PJIS8TBCCLL5rcSsb5sfIdDuk=;
	b=LgPvs0o1lz3vHoLsGjK8wx7v5FFXWa0rSEz91V/H5YYqaeKCRhXFjznigYcP5LK65vRP
	 NbJJPB/CGlxfY/n/Q1oh9PD/W1tXgR8z9bHSch75yXs1C9FZ7DDRd50Ly97YVgrThEFcQ
	 kgyvZlpkvWyW2JJ23/lpjVYCwR7iC2gvKMe4Dd+RLId14iaFozvKQUkAuzrXzyLKoNEG5
	 rWi94N6coKwrvoPGUE2qwIV7OYRgHoMBnT0zfe6SXE/POqkqtfUgW4M2nOokwhy/b0b5+
	 TqXndDSwBqa4jOVmQCMSPQeBbz6mUHyTdtXru9+6CLp2kqOjoeq3Wdu15LcHclAguKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=benjamin.gaillard.name;
	spf=pass smtp.mailfrom=benjamin.gaillard.name;
	arc=none smtp.remote-ip=51.159.23.171
Received: from avoton.xop.fr (avoton.xop.fr [51.159.23.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A77606A693
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21A77606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=benjamin.gaillard.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=benjamin.gaillard.name
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=benjamin.gaillard.name; s=2017-08-15; t=1798464389;
	bh=lGizUCYtiSLI3sLWWgHg21wgAckIlohLV3yTmxKIoxA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=bBwPRp/IFZD4q3W1nOwuoceOtXVyJ7a6TiXCGMMuHol3NgvZyjjfdUaQ7QElrKBiY
	 +M++5lGciZRBbZOEW2pnE4n/uyj523hIUu4HeSSYCmgd6NV+V095rVfuaz9d4IghDA
	 998HOlZqxxSrGuBEuQ9i0bge8LV4A4ccTss4iBFNbBmxc0NH90JfcaQ3FYdiJpegCl
	 trv7d0qmEiEpIhtQuTmZAIGbPKaHhAFD9bcjWmxPT+4zfh2c1klY4Ez2wzBvpNfvI/
	 qvRqXGugO8qfQsWqgP8HcTP/q7N9Gp1al/A0Thy6dwflbpfVqPwOZfdf8XqADjTAQ+
	 k0B+Hn9fw5V6g==
Received: by avoton.xop.fr (Postfix) id B97178D84A;
	Mon, 28 Dec 2026 14:26:29 +0100 (CET)
From: Benjamin Gaillard <git@benjamin.gaillard.name>
To: lyude.paul@maintainer.cc,
	dakr@kernel.org
Cc: dparravicini@gmail.com,
	nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org,
	Benjamin Gaillard <git@benjamin.gaillard.name>
Subject: [PATCH v2 1/2] drm/nouveau/nvkm: pick an AUX-capable output for DP IRQ events
Date: Mon, 28 Dec 2026 14:25:41 +0100
Message-ID: <20261228132542.13871-2-git@benjamin.gaillard.name>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261228132542.13871-1-git@benjamin.gaillard.name>
References: <20261228132542.13871-1-git@benjamin.gaillard.name>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 1.4.6 at avoton
X-Virus-Status: Clean

From: Daniele Parravicini <dparravicini@gmail.com>

nvkm_uconn_uevent() decides how to service an event request from the first
output whose connector index matches.

Dual-mode DisplayPort connectors have both a TMDS and a DP output with the
same connector index. The VBIOS can list the TMDS one first, eg. on the
Apple MacBook5,1 (GeForce 9400M, NVAC):

  disp: outp 01:0002:0242: type 02 loc 0 or 2 link 1 con 1 ...
  disp: outp 02:0006:0242: type 06 loc 0 or 2 link 1 con 1 ...

The TMDS output has no AUX channel, so a request for NVIF_CONN_EVENT_V0_IRQ
ends up in the GPIO path, where it is refused with -EINVAL.
nouveau_connector_create() treats that as fatal and destroys the connector,
so the external output silently disappears, and only LVDS-1 is left in
/sys/class/drm.

Before commit 2b5d1c29f6c4 ("drm/nouveau/disp: PIOR DP uses GPIO for HPD,
not PMGR AUX interrupts"), outputs without an AUX channel were skipped by
the lookup. Do that again when IRQ events are requested, and fall back to
the first matching output when there is no AUX channel at all. Other events
keep using the first matching output.

DP-capable DMS-59 connectors also get their IRQ events from AUX with this,
if they have a DP output with an AUX channel. That is untested.

Fixes: 2b5d1c29f6c4 ("drm/nouveau/disp: PIOR DP uses GPIO for HPD, not PMGR AUX interrupts")
Cc: stable@vger.kernel.org
Link: https://lore.freedesktop.org/CA+eWHqcvKvBoW=piGbbRLOMQi99Hsd_Qo3Ge+BGAMQ1ucOg03w@mail.gmail.com/
Signed-off-by: Daniele Parravicini <dparravicini@gmail.com>
[Benjamin Gaillard: rework the lookup, reword comment and commit message]
Signed-off-by: Benjamin Gaillard <git@benjamin.gaillard.name>
---
 .../gpu/drm/nouveau/nvkm/engine/disp/uconn.c  | 23 +++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c
index 23d1e5c..84a6c75 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c
@@ -97,7 +97,7 @@ nvkm_uconn_uevent(struct nvkm_object *object, void *argv, u32 argc, struct nvkm_
 	struct nvkm_conn *conn = nvkm_uconn(object);
 	struct nvkm_disp *disp = conn->disp;
 	struct nvkm_device *device = disp->engine.subdev.device;
-	struct nvkm_outp *outp;
+	struct nvkm_outp *outp = NULL, *outt;
 	union nvif_conn_event_args *args = argv;
 	u64 bits = 0;
 
@@ -110,12 +110,27 @@ nvkm_uconn_uevent(struct nvkm_object *object, void *argv, u32 argc, struct nvkm_
 	if (argc != sizeof(args->v0) || args->v0.version != 0)
 		return -ENOSYS;
 
-	list_for_each_entry(outp, &conn->disp->outps, head) {
-		if (outp->info.connector == conn->index)
+	/* Dual-mode DP connectors have both a TMDS and a DP output path, in
+	 * whichever order the VBIOS lists them.  DP IRQs need the one with an
+	 * AUX channel, anything else can use the first match.
+	 */
+	list_for_each_entry(outt, &conn->disp->outps, head) {
+		if (outt->info.connector != conn->index)
+			continue;
+
+		if (!outp)
+			outp = outt;
+
+		if (!(args->v0.types & NVIF_CONN_EVENT_V0_IRQ))
 			break;
+
+		if (outt->info.type == DCB_OUTPUT_DP && outt->dp.aux) {
+			outp = outt;
+			break;
+		}
 	}
 
-	if (&outp->head == &conn->disp->outps)
+	if (!outp)
 		return -EINVAL;
 
 	if (disp->rm.client.gsp) {
-- 
2.47.3

