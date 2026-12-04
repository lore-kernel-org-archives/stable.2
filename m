Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347488;
	b=3o4/iLsfznnhjhAuVhPRcnEhhRQjjtqbkvZ2numIMm9iCKsLwiKzLsNgFPRaXj253DPj
	 5oa47fcJplUjXMM3hgbjlWOJIOXtv1xZMME2VAtCkTotsZYR1KyK6dTy/fEqGerI0N4aH
	 p5JKJpg4JLO73sWcnhJpEGqP9j95ioytLJ3LiSbGQxKuu1ieYSbj7nujQwrC/Lyr8O8Lp
	 Q81XNMleJj7lFdKohPilSyy8AdSBzgoOKNkCaF1IRYzBVAKoSvZ4YvV1bAOUEaqe807g3
	 gThotMWs9CpWU2xQGmSuW3K7TIFkTZDVXJ8gf4RAj2NNmos9UqM/yuG7GLGs5VlbFXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347488;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=n+PYO1jldeDJMs3v/CNgb9QvVohfyrG3xfhE5ES7Tvk=;
	b=JvHUxFlw5DALBdWaJTYLzRSK7HYyeQyLWy5WVCnY2j+/NwAwDf+Gu/jiCngw5aiH1PsP
	 6yXqaApoKA1RDDKQjHbGeEjQFhh86wVbG/syYtbgWX3RcJPkBoSh5Mm/WqbhlQIZgSUqh
	 Y8k91AyA4ScLxVcs/pRHjPfFg7HVrjp2FBFUFK0h6xYCVCBXnjutXA37TeTox6TtK0gxS
	 eG8XJB05pDlPoCqzsuq9QHdqWi0GVy/tKSe3D7mVP5fM5FxF4qflcfOPagrQPQwzRUHSo
	 Q8tyWQHvctp+tzDeVjZ/Kz1JipvUdGFiwuFdyc5M2Awyyp5h08KFzEPQU1qK3C7kvrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYlq2lGA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D454606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 01:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYlq2lGA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 690431F000C2;
	Fri,  4 Dec 2026 01:24:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796347488;
	bh=n+PYO1jldeDJMs3v/CNgb9QvVohfyrG3xfhE5ES7Tvk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PYlq2lGA6EgamLrbxCK9bmOaBXiYsbNgJkIgtFMeazH3596gyop0AFE67Lpp5LyP+
	 vQbysMjjJgmjBFKRuLP+pwNq2fo8uZ55gWK5O5tRcbsyAvn8vlxkNsrXW0TEm3GeLF
	 IJgWHsve4Jdai6F4sPuv2jFrCF4ZPQII8Dgc9r6ofNSxB/xnHQp4zJV0iKIn476vni
	 6bAua6GRiBUjfTxS7KclL6oXzeLenxraRZOoZgbqHP4SqE0wYMp6FwS1hzbl26cdUp
	 uxq5zmyHoz383SN97s7bWpNuNJ0UQaV0Tn2k6bPZxwU47Cs9XS9PajCU+yvXh1tIE9
	 grvTM8ONJUNiQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Iago Toral Quiroga <itoral@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] drm/vc4: Hold a runtime PM reference while allocating the binner BO
Date: Thu,  3 Dec 2026 20:24:46 -0500
Message-ID: <20261204012436.1623629-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120232-yapping-carded-0f91@gregkh>
References: <2026120232-yapping-carded-0f91@gregkh>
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
index 39f37b921ae5f..b2548a3c01141 100644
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

