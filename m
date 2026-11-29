Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795932013;
	b=lG4dUxHHLqT/hHTVPaxGlJ3VAgYXjdnnoy0ylxSo804Ytdcy2Jqs+/HSoIOsft+sEBcA
	 3cDbUYB2S9O60+qh13gD8yT6rygV+lsbOSMpuU7u0HW98j1tiZHHO8x0+vlNLmrJmX7FB
	 P5xcwvOF//oVV1O4VoIuCyLd1X6usV2txbqyL+oK5fBhhJB1Y7zxaCV7kCBLvNko9xLs9
	 h6Xgn7Ge2RQgE74Sw+ij+E9DeTWxcIkQk/26paKbk5oZxv4MMIotFbcHZjLkeTnubeOFC
	 U4cEcZaE+x2HXQ8GFvLPMOtP4rSyEJO1vVZ0BuvHBvjFt1lTIP+zAckXpVf8G5WGp/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795932013;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OqsMwB7kwl4t8QFBXr4COeNN59UdqrSzlWgOciIisWg=;
	b=5P2KaqgWbYEDxcOr6WkEZ/asoW7iwyqX+uFV1ECcZdJZ56uIDoANscv1RfAGm7AS4FWN
	 bHziohv/6h/pxoQAt1y/HayaXVie7WwGVZ5n9FDeXEwQ8HuKzVARIs4QViLnekdRVSKFs
	 bvboQayQIERQlW2VFGepsSLd5Yh3LgEd86w3srncEbXgPtbLtQ9tsS4KhluiRV6mdhtzk
	 ojeTCbiZ0KVkrfIdpJ0qrcxgQRPjW6SzH+IphiISey9Vv2eXzVmpJ7c8nn3HEfuJ9ndWb
	 BLpTpOCqbQugbB7WQgxcVW91ZEhuXIGBz4XGV4AXPYPSxeLh6lew0ySOncb/iMLG+CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=MUmijpFj;
	arc=none smtp.remote-ip=109.224.244.117
Received: from mail-244117.protonmail.ch (mail-244117.protonmail.ch [109.224.244.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EED4606A31C
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 06:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EED4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=MUmijpFj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1795932010; x=1796191210;
	bh=OqsMwB7kwl4t8QFBXr4COeNN59UdqrSzlWgOciIisWg=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=MUmijpFj/iKJ4Kdx+U6YpC5/Dl2qM/6l7PVggZ7qcTithpGafMMCeT3Enypjvf/iK
	 M25nEv8znC7TWAB+QEsGpmqNDYfY7AJUtnuYzLQ9SFJvU/EwQ5F843SL26W+9bDqBm
	 HDc44WoBoW0UAK0fndi+j3Tge0gIsIGcQL3aOJRFSPWDe/tuLeFfG25/RebAzzQsyp
	 Wii8khxmcq5d4bj2CSPB3LCCh5ug1B6peINyS4+iBEJhWpytlXDJkLfXI2jkEwFyiP
	 wAdJVwUvTg72ELPxcodqjLuUCgzi3SfwJTt4n/PIbVmZXfGQaQpRNWurb5UCi9X1K2
	 zQycOYTj2mDvA==
Date: Sun, 29 Nov 2026 06:00:04 +0000
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, Jaeyeong Lee <lee@jaeyeong.cc>, stable@vger.kernel.org
Subject: [PATCH] drm/nouveau: fix PCI device reference leaks in dispnv04
Message-ID: <20261129060000.274231-1-lee@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: e205ae9f7b0ca0fa01aaf0632a7ba3bb03537934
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

pci_get_domain_bus_and_slot() returns a referenced PCI device. The
nForce arbitration and clock paths pass that device directly to
pci_read_config_dword(), losing the pointer and leaking one reference
on every invocation.

Keep the bridge pointer and drop the temporary reference after each
configuration-space read.

Fixes: 2fa6d6cdaf283c05 ("drm/nouveau: deprecate pci_get_bus_and_slot()")
Cc: stable@vger.kernel.org
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
 drivers/gpu/drm/nouveau/dispnv04/arb.c |  6 ++++--
 drivers/gpu/drm/nouveau/dispnv04/hw.c  | 13 +++++++++----
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv04/arb.c b/drivers/gpu/drm/nouve=
au/dispnv04/arb.c
index 1d3542d60..15859ec5a 100644
--- a/drivers/gpu/drm/nouveau/dispnv04/arb.c
+++ b/drivers/gpu/drm/nouveau/dispnv04/arb.c
@@ -209,11 +209,13 @@ nv04_update_arb(struct drm_device *dev, int VClk, int=
 bpp,
 =09sim_data.two_heads =3D nv_two_heads(dev);
 =09if ((pdev->device & 0xffff) =3D=3D 0x01a0 /*CHIPSET_NFORCE*/ ||
 =09    (pdev->device & 0xffff) =3D=3D 0x01f0 /*CHIPSET_NFORCE2*/) {
+=09=09struct pci_dev *bridge;
 =09=09uint32_t type;
 =09=09int domain =3D pci_domain_nr(pdev->bus);
=20
-=09=09pci_read_config_dword(pci_get_domain_bus_and_slot(domain, 0, 1),
-=09=09=09=09      0x7c, &type);
+=09=09bridge =3D pci_get_domain_bus_and_slot(domain, 0, 1);
+=09=09pci_read_config_dword(bridge, 0x7c, &type);
+=09=09pci_dev_put(bridge);
=20
 =09=09sim_data.memory_type =3D (type >> 12) & 1;
 =09=09sim_data.memory_width =3D 64;
diff --git a/drivers/gpu/drm/nouveau/dispnv04/hw.c b/drivers/gpu/drm/nouvea=
u/dispnv04/hw.c
index 8b376f9c8..4b29b77ba 100644
--- a/drivers/gpu/drm/nouveau/dispnv04/hw.c
+++ b/drivers/gpu/drm/nouveau/dispnv04/hw.c
@@ -223,9 +223,12 @@ nouveau_hw_get_clock(struct drm_device *dev, enum nvbi=
os_pll_type plltype)
=20
 =09if (plltype =3D=3D PLL_MEMORY &&
 =09    (pdev->device & 0x0ff0) =3D=3D CHIPSET_NFORCE) {
+=09=09struct pci_dev *bridge;
 =09=09uint32_t mpllP;
-=09=09pci_read_config_dword(pci_get_domain_bus_and_slot(domain, 0, 3),
-=09=09=09=09      0x6c, &mpllP);
+
+=09=09bridge =3D pci_get_domain_bus_and_slot(domain, 0, 3);
+=09=09pci_read_config_dword(bridge, 0x6c, &mpllP);
+=09=09pci_dev_put(bridge);
 =09=09mpllP =3D (mpllP >> 8) & 0xf;
 =09=09if (!mpllP)
 =09=09=09mpllP =3D 4;
@@ -234,10 +237,12 @@ nouveau_hw_get_clock(struct drm_device *dev, enum nvb=
ios_pll_type plltype)
 =09} else
 =09if (plltype =3D=3D PLL_MEMORY &&
 =09    (pdev->device & 0xff0) =3D=3D CHIPSET_NFORCE2) {
+=09=09struct pci_dev *bridge;
 =09=09uint32_t clock;
=20
-=09=09pci_read_config_dword(pci_get_domain_bus_and_slot(domain, 0, 5),
-=09=09=09=09      0x4c, &clock);
+=09=09bridge =3D pci_get_domain_bus_and_slot(domain, 0, 5);
+=09=09pci_read_config_dword(bridge, 0x4c, &clock);
+=09=09pci_dev_put(bridge);
 =09=09return clock / 1000;
 =09}
=20
--=20
2.43.0


