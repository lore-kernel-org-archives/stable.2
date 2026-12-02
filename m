Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220835;
	b=fTIRkjEPK7YAUQsRd749NCI8R6v7EirqXpkh1y8EXf1pi8p+CCJdDLZWtIbD0fxS4KcS
	 ZTOplMBqTreuf+kLzbXdH6yi6H3Yqm8Wd4YTuRB9w4GEaT4GOj1ba5RLU4qYcsZhQVdBC
	 gHyb6xodXsh+Za/Gj9YBH/o3RQZ1vGPH8pNGalqB1u7bkrluSOaBVKJlQ5xkxVM3rm0xR
	 tq/F5gh/BCyrXxraAuPDVJWyuc1+VNwoC/L2nwCh7Tlg29hXqmerixvKA6BpS5Qfa0icW
	 8Wxgiu7whCnUx9pSMU9N33jqWAvhNM+2xsptyOfo1EGG2ZMcMBDt/DKi/DCfJm4bNzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220835;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=a7uyBJ9z+1McyNAWUqABf4+TVoHZZFYEqip564IixG8=;
	b=KStJWHPREn00qsq/p5+t6rDkbtTCz01bFtUqf03HTwxwzvJwYBcMKPye6zsGbNO5reje
	 pfzwW06wNJ/B5X7PBPm1dovNbRPxtnricSPXZO+znZ+agsRmGJrgUVd/lr9d7RgZXGGx3
	 l86wMZduhWE3A1AgS2BM2EKobSBVrGPVeTheIIOcmidNz+eShtB2J6jQMY/d2lWkQKdNd
	 7k+VBKcqYK1hYdShBFm4wYn8zBbzQ7z82VBqwxj5ZzBcNv5J4FhbC5SJj2eDhdHFc1HEY
	 53KLKD3dg9Ka1+5KfOVLG12MvPrnhixBNYCAOydFZntDCjlErH14NnbtyHCiFBc7piw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tI+PAYXB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B566606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tI+PAYXB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A6BF1F00896;
	Wed,  2 Dec 2026 14:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796220834;
	bh=a7uyBJ9z+1McyNAWUqABf4+TVoHZZFYEqip564IixG8=;
	h=Subject:To:Cc:From:Date;
	b=tI+PAYXBSSlNKltITtBPDg1qIJnvwteD5D83PYYDCS1CDnis64IOTn2AnxKl3+Wwg
	 bScjKo2UalV3EfKkuKods3RqYU17sY1uw2OZuAV34T6eob3oX+lRq9jg4cE8CftOSC
	 n+yOPlk/AXZ7brZ/m6n0+jiZuDChrAU+6hg/KSvs=
Subject: FAILED: patch "[PATCH] drm/vc4: Hold a runtime PM reference while allocating the" failed to apply to 6.1-stable tree
To: mcanal@igalia.com,itoral@igalia.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 13:42:48 +0100
Message-ID: <2026120248-italicize-junkman-84ca@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x a7d7a25b566635ac1ee6af1c3ef06484cf752c3f
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120248-italicize-junkman-84ca@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From a7d7a25b566635ac1ee6af1c3ef06484cf752c3f Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Date: Wed, 11 Nov 2026 12:05:19 -0300
Subject: [PATCH] drm/vc4: Hold a runtime PM reference while allocating the
 binner BO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

diff --git a/drivers/gpu/drm/vc4/vc4_v3d.c b/drivers/gpu/drm/vc4/vc4_v3d.c
index ed3bab119979..2bfb8766d1b6 100644
--- a/drivers/gpu/drm/vc4/vc4_v3d.c
+++ b/drivers/gpu/drm/vc4/vc4_v3d.c
@@ -302,11 +302,15 @@ static int bin_bo_alloc(struct vc4_dev *vc4)
 
 int vc4_v3d_bin_bo_get(struct vc4_dev *vc4, bool *used)
 {
-	int ret = 0;
+	int ret;
 
 	if (WARN_ON_ONCE(vc4->gen > VC4_GEN_4))
 		return -ENODEV;
 
+	ret = vc4_v3d_pm_get(vc4);
+	if (ret)
+		return ret;
+
 	mutex_lock(&vc4->bin_bo_lock);
 
 	if (used && *used)
@@ -322,6 +326,7 @@ int vc4_v3d_bin_bo_get(struct vc4_dev *vc4, bool *used)
 
 complete:
 	mutex_unlock(&vc4->bin_bo_lock);
+	vc4_v3d_pm_put(vc4);
 
 	return ret;
 }

