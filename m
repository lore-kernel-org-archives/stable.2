Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347645;
	b=Us3946e+JxNUiLegya0d9qOI5jRvLyki0/CG1ioRjHOLPvGix37HNIL5x/TdFWgC303D
	 MScEWCAq+4W2wzOuq6GojrFRSjsi94yt03gvOtZ4n+riJ2NayHQekZoe2YpH7Nzo8wao/
	 /cUG89QEDYQliQT/XB9+wWtvIuYovWGAzT1s3fi9F+0C2Ytuc5Ge4LPKP2TfOKEMJbJLy
	 iorMMklV2VCWwZotX9UJXO2iB9iEHP8TCRgBWhwS4S7MNopZjSyAR4Vw4zxQ1L7enXE9u
	 xIvjiTtB5/cM1UY++o5djcRNEt0pUkyG52pJtg6JftIWCWSIzoRjvprB6ALIn63FCoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347645;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ud0ra1TjCkFgc6YDhhBCl13PMd4eWtnXablHXfwr+WQ=;
	b=NOgya+NeS2SoCDutPAmgKt7Mh5WYd/MwQ4p6DkWsu00g0UQYNXZmPNMyBv7Kl3h2W6Ld
	 GoIFiWQ35UHZyrwfkN2NBfnYNUqdswciUHilYd1wvkrX/dhYFV6pnLtTzrWWyl7x5jVEH
	 eWkw1agOcnKTODqD+jQOeanGFGmGTHFawX+SnnBz78hMW92LB/T/Z7S3/wZbUxnv4/y34
	 GsXp9C+gH7ARvxh2eA/Zv+iARS19Uonr86mNRfbS5ANvAnVmBZ7VqCyFQTVv1kccSPlXl
	 iZWq85nUX6e+H6AsblKnWQAc1GBK0vvDlE/dDGPj7i64KxbluudJMsVZbaxZJcsK0gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgRTzY9c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9214606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 01:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgRTzY9c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B09551F000C2;
	Fri,  4 Dec 2026 01:27:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796347645;
	bh=Ud0ra1TjCkFgc6YDhhBCl13PMd4eWtnXablHXfwr+WQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XgRTzY9cSp+25qmCbuOvUvmHkKMEtyN1hxYEv4AObpNWXKe1xo28Cs6G0n2axcNld
	 PIil+J1YNYTADNxt5TB4iRUshBOkVQPQ0BOJIWk0mnR+wxgWpxkqqNLTvu3qR3MOKd
	 LfpC37PvndfowFTJxSw/SkhHPHMF8ixiT0SsM+RRPdqcsLNP3f7WhsaKq0rHplJFQF
	 ESe5UQxmGIt8/86diCl+M+jUZDWspt2kHjFmLqr6+xEbD2Ki922Vq7gvkOOEAz+ZR2
	 eKjXY1ljvXHJWfOAwusWC3+0vt0rKn+U/lINvkQIvGQspmWTGDHQnRnr8RrV4wJs1R
	 QDLWGCHn1HhFw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Iago Toral Quiroga <itoral@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] drm/vc4: Hold a runtime PM reference while allocating the binner BO
Date: Thu,  3 Dec 2026 20:27:23 -0500
Message-ID: <20261204012711.1630686-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120248-italicize-junkman-84ca@gregkh>
References: <2026120248-italicize-junkman-84ca@gregkh>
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
Content-Transfer-Encoding: 8bit

From: Maíra Canal <mcanal@igalia.com>

[ Upstream commit a7d7a25b566635ac1ee6af1c3ef06484cf752c3f ]

bin_bo_alloc() arms the out-of-memory interrupt once it has allocated the
binner BO, and accessing a V3D register requires the block to be powered.
vc4_submit_cl_ioctl() already holds a runtime PM reference by the time it
reaches vc4_get_bcl(), but vc4_create_bo_ioctl() reaches vc4_grab_bin_bo()
without one, so the write can land on a suspended device.

Take the reference in vc4_v3d_bin_bo_get(), which covers both callers, and
take it before bin_bo_lock so that runtime PM is never waited for with the
mutex held.

Cc: stable@vger.kernel.org
Fixes: 35c8b4b2c0fe ("drm/vc4: Allocate binner bo when starting to use the V3D")
Reviewed-by: Iago Toral Quiroga <itoral@igalia.com>
Link: https://patch.msgid.link/20261111-vc4-irq-cleanup-v2-1-aa757bb742f2@igalia.com
Signed-off-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vc4/vc4_v3d.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vc4/vc4_v3d.c b/drivers/gpu/drm/vc4/vc4_v3d.c
index 1dd41e2855d11..052389c8f895b 100644
--- a/drivers/gpu/drm/vc4/vc4_v3d.c
+++ b/drivers/gpu/drm/vc4/vc4_v3d.c
@@ -324,11 +324,15 @@ static int bin_bo_alloc(struct vc4_dev *vc4)
 
 int vc4_v3d_bin_bo_get(struct vc4_dev *vc4, bool *used)
 {
-	int ret = 0;
+	int ret;
 
 	if (WARN_ON_ONCE(vc4->is_vc5))
 		return -ENODEV;
 
+	ret = vc4_v3d_pm_get(vc4);
+	if (ret)
+		return ret;
+
 	mutex_lock(&vc4->bin_bo_lock);
 
 	if (used && *used)
@@ -344,6 +348,7 @@ int vc4_v3d_bin_bo_get(struct vc4_dev *vc4, bool *used)
 
 complete:
 	mutex_unlock(&vc4->bin_bo_lock);
+	vc4_v3d_pm_put(vc4);
 
 	return ret;
 }
-- 
2.53.0

