Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372152;
	b=HOD+5j+XTRfhBAlcuT0NHyjbvMZVQKQYTXpv3nNl9Zaq8iq38GZUbsKk+ns2TJI5hnte
	 q5KS5ERFyePESj4CqjYJD/8A3vyrfeY8enXw+fw9PgacTo0dChkAliIXFzzIz5PhhUlg0
	 c8DJhFNQu9uQ9wtJ1vkxmIX7ol4/MlxCXJQvogUHx9GyCygMAzLg6cZ87ISrBGXT1JlCc
	 JThpyerhq0Uex31z/Iz4jSrk5Iz2OpxUWwdOzV2uNHWmVCmXq+hiRWyp0VpJELwyfXn8Z
	 1Kkek7V/y4gfBqJaOFnmRmPelfekxVCPWLKmtIkCsZA1Lx8U1XW0HrWoHBXWaGmDkmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=eZKoQYJCAvg7IdFpiNqn1E2rUthia+D1F2SLitDllH0=;
	b=udH9iAFpLvt9MczR5XuOLIj20VFxkR1ISONC0O+A8abaXlxKzNsN0ZAU1SVA64XO/RgC
	 Yztce04jh4tqGtGwyEKBnxLXP9TmuvMdNYkEM/MAmY2Rbn0b2sYuptdeqBxFBAte5swLW
	 /VaiQKh7GR2Y4yCTo/oVbVB+u42rcpn2eIaby5v3bC5/XuWjGCoUKpCp9CV57hbBnaoUI
	 4RMHm1lcHzXdGGib0wCgy2qZbYXcoAT+sP4nAHuyB75Haw0q3fmMmCI9+tvfJCR5u++vg
	 sZZoyxxzQ7962Z69iopNq3OpRQ2choYMzlGFf9/S8uP2jLbAL23LL8G834XOD/RrZ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TqBYsa+o;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3A6606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB3A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TqBYsa+o
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4f4095a7aso15745857b3.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797372151; x=1797976951; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eZKoQYJCAvg7IdFpiNqn1E2rUthia+D1F2SLitDllH0=;
        b=TqBYsa+o92EQZquShOQw7URzx5uPCRGATOaW5MX0o+63rJ/2/RsWqBvFwwEgDtch3B
         70tjldI/FskeMrmel0a9jTBqXW0aSOB+XyIpsfnfbr+14B+XWXjtVW+en9MIMeToLqZR
         9SFN20p14cLfkzAievzl/2sc5TMlRN5VCNXAgRF4fEwlPuxg8kXH6tsHDs9wGyDkY5Hu
         MJm2pp14/bqUYdD7yI/6RDK6d8883Ztc0etgLIhaLzy8rwzNMCJkFhuQ5JeUIrGSUKN9
         eHKL67NcL6ssVHn2s6vMlV+7uAJS2DUjXYNoYEKjVIdIzi0heQq5Yfs2ogD3jpr4meBJ
         bVaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372151; x=1797976951;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eZKoQYJCAvg7IdFpiNqn1E2rUthia+D1F2SLitDllH0=;
        b=14rC57hngz8+EtOppJysVlVEJ0qFVwnI4tcTRn63OFDJj5qUOTqPK71FrRHcBo1fbd
         lUy/CBIzd1/KMlJo1MzZW72cxar4pDD1VxsSIls3Bh/h6NkATroNcw8mxn22Okjr9Txh
         JGdU7qZopEuCV6dt/eLXkkyOVs8dIHPlK1FngnSmFagiIoVwHpyM9Otp04UFGXtmDGfA
         SEVRI9GfsIMHkTnGshZg3yMXH0OaCws8wkwoGcdEs4O9HCJKZZIcrfx8v48kOin84JXk
         eL6olUdHaH2cPJGJVh6H6Zh4PRGJhXCMeH/KJlqkG/bjwwNFzfKVRJOhCBoWoWhTRfI3
         ViFQ==
X-Forwarded-Encrypted: i=1; AL+hErFUxVTeg60ayFcsPDJexk3wh3Jaux1bCD47d9Mf64hAAXHQTQe7yXNi+FDw9vJ13tfhOJO7S1M=@vger.kernel.org
X-Gm-Message-State: AB4q+uErIlYZaYk6N4Ww4C7CbTGB0K9JqIHvdN4sYNAfkDK9RJi2WwU/
	nuCnLw52qnFkfDt/GE8eNn/aPyE6lVgYzqFwv/klrF9hoSn1OnCkyVgX
X-Gm-Gg: AZFdTZdNeZST9W5XbpBdCIfC5EgTHx93t+TXfFjnwe7JXviva799LVuavijtAwL25ri
	peq9bYbdJBNd8udBmvpTciTAPXbBjnpLA5ACXsLvDVa+9F4QDkAakVmZvhoeL3czxH3u+PX69Sf
	xa5Dnxd685fyslzqTqeQKx+Qdw1NTJciMcas1gMHBf5q+qXKbg697kAgDaCCuuarR5Q4CkGSXBr
	5j+FdMAW3Yh1mdmbvjXAwAsRfnIZwmHIUTy1fqPAZwK0WDoiuAMhvdPfGQFof0nmPGmRAuTZ7Ba
	3I2M4g1EC/I/AUYksuduIZX6ypxdYMJOtoQH2fdrNg4HKFVnGKuiK4bKcnnOOshAhxH+4ePChR2
	v/fwsYZu1S0ksR3J4gJdOwjM/R8xQB6jblkWZDdylgQ5Y5u4iayKngc58WHm1e8vF9xt02TXOvN
	yQvPMbnkvoNQi+RAJQs5eWxMp9bLfTe1bMPcD+jtqZNb3hDzeFXKyeZavGG37+nIv+Oo9cZNOAX
	YKGmQcJPDjX7Ll7NDiy7mturkoFJwsaEVIi1UXe3aqVRpxsrAdWU5aigHF0dyaDT1ztPNjdM2/M
	wfoSkAYrEUCNZBXZ0a1uEVGuOPN9oYaScLPE298b6DwxrEhXr1OAdQjhwHvV4Ki/RT/4p1YSkE/
	/uVgGwpABglVg52Wf7msbl/SgRW75tUVWEDg4wt8BCHPC1N1JSe11Vj+mbLuvRdU=
X-Received: by 2002:a05:690c:a206:20b0:8b5:341:a107 with SMTP id 00721157ae682-8b7bb060931mr1868187b3.13.1797372150741;
        Tue, 15 Dec 2026 14:02:30 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a846332fsm14998527b3.29.2026.12.15.14.02.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:02:29 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 17:02:29 -0500
Subject: [PATCH] drm/nouveau: return the bo's offset from GEM_INFO again on
 pre-NV50
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-nouveau-pre-nv50-gem-info-v1-1-39850d21d55f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBCF4auUWTuQDKatXkVc1HTajuBEkiYIp
 Xdv1OUH7/0bJI7CCa7NBpGLJAlaYU8N+GXQmVHGaiBDrSXrUEMuPGR8R0YtzuDMLxSdAjrX0Zk
 uZL3pof7rYpLPr327/53y48l+/QZh3w8TSwdOfQAAAA==
X-Change-ID: 20261215-nouveau-pre-nv50-gem-info-557242921c08
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 stable@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2653; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=mXU/onf4OC/PZOcrhgpYJ/ek/GfeCb+5Dk4MBHd/0p4=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVd3wVTG3cE7pppunR/6KRG3dq1vB0xAh7TWPyW5wu3
 zFvkoNqx0cWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFwzMZThv5+0qPPuA0
 8kr+3Yn+QWuJ25YUr2mn27Fhyonbftk5xWqSUjw2yFcs1md40FeZwbxeYflk0RqPk/c8JWA8OM3
 Z9071w8wwoA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Before NV50 there is no GPU virtual memory. Methods address a bo by
its offset into the VRAM or GART DMA object, nvbo->offset. GEM_NEW
and GEM_INFO return that offset, and libdrm and Mesa pass it back as
the bo's presumed offset in GEM_PUSHBUF, so the kernel can skip
relocations that are already correct.

Commit b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI") added
an else branch to nouveau_gem_info() that returns 0 to VM_BIND
clients, but it also catches every client on a pre-NV50 GPU. Since
then, every new bo on these GPUs has a presumed offset of 0: its first
GEM_PUSHBUF always has to apply relocations, and any address userspace
writes without a relocation is 0.

Check for VM_BIND first, so that pre-NV50 clients get nvbo->offset
again.

Tested on NV34 (GeForce FX Go5200, ppc32): GEM_NEW returns the bo's
placement again instead of 0, and piglit's quick_gl and quick_shader
profiles show no regressions.

Fixes: b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
I found this while debugging stale buffer addresses in Mesa's nv30
driver. The Mesa side of that work is in this merge request:

https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46883
---
 drivers/gpu/drm/nouveau/nouveau_gem.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_gem.c b/drivers/gpu/drm/nouveau/nouveau_gem.c
index 51188be57221..2142f0d0767e 100644
--- a/drivers/gpu/drm/nouveau/nouveau_gem.c
+++ b/drivers/gpu/drm/nouveau/nouveau_gem.c
@@ -310,9 +310,9 @@ nouveau_gem_info(struct drm_file *file_priv, struct drm_gem_object *gem,
 		rep->domain = NOUVEAU_GEM_DOMAIN_GART;
 	else
 		rep->domain = NOUVEAU_GEM_DOMAIN_VRAM;
-	rep->offset = nvbo->offset;
-	if (vmm->vmm.object.oclass >= NVIF_CLASS_VMM_NV50 &&
-	    !nouveau_cli_uvmm(cli)) {
+	if (nouveau_cli_uvmm(cli)) {
+		rep->offset = 0;
+	} else if (vmm->vmm.object.oclass >= NVIF_CLASS_VMM_NV50) {
 		int ret;
 
 		ret = ttm_bo_reserve(&nvbo->bo, false, false, NULL);
@@ -327,8 +327,9 @@ nouveau_gem_info(struct drm_file *file_priv, struct drm_gem_object *gem,
 
 		rep->offset = vma->addr;
 		ttm_bo_unreserve(&nvbo->bo);
-	} else
-		rep->offset = 0;
+	} else {
+		rep->offset = nvbo->offset;
+	}
 
 	rep->size = nvbo->bo.base.size;
 	rep->map_handle = drm_vma_node_offset_addr(&nvbo->bo.base.vma_node);

---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261215-nouveau-pre-nv50-gem-info-557242921c08

Best regards,
--  
Matt Turner <mattst88@gmail.com>

