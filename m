Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345654;
	b=LCx7khS/VNKAhSWQe69H1rpWTq01+2v3aiJwOrtb0ybAyYY+h1ezVSfhZjQpLL0OYbeM
	 fMcYQeSj4RmJVlEkiKKoGHNMFN/UltFDzFj//l2EQZZTyaR5i8Pc/nDyZ5ek8ouFSavq0
	 OECkRZyFuToLzmeKbFGMqa4QAnxsjkLFdRmUJg614Qc/EGuaYKVCDdYSbOidA2OS76eHK
	 7T3Q0oFw4+8tqVd7+BzfR9VQzGbntSWEXfnKqDn21uyYXPAg5We+Av8X1wOA6ddkW4aDK
	 K8JegURZsEFpTR1LXv6JcPwucDcmh2k6MMpA0qR4BdTSo8KfxhlLd7hDukK58uw2V6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345654;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8amie8RjeEijK+s6JmWjevvYPxa3UXpoRMRNTwRuFE0=;
	b=Jp3IFc/l3aHXLboLJ3W5z/B2+2AiIg/6rsMNhcxxCTkURCx8sf2+0BpAKEf67t/KbRh5
	 uJSFAr6GR7YVE+L1bPVHr0dYrhO8h8Uy+urFIEboAr2Ob52vDYc/jf3Uw9Q3WJQxFdRJl
	 rVWNTbr+Qv2/qqW9+VXJcUS+kE+uINTlnMvSYyHa9NwZ4TwyF4gmA5vMV5A2cVRkiI6l8
	 UpHojaFg2CcSpk72S6QXoA2T9msYW2L4wQQMeFUStLyfIkZywfzl1TO3bz+OwBi0XTkOg
	 QWnkIqBgm+1dl8ue58+Wzy8lb4Z8q5Wd6aCrFTNsdePvvtZ00X+qoGTEeSiEpz5HtjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nAxfeDkm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBCC606A332
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nAxfeDkm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDA411F000CE;
	Fri,  4 Dec 2026 00:54:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796345653;
	bh=8amie8RjeEijK+s6JmWjevvYPxa3UXpoRMRNTwRuFE0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nAxfeDkmi1JdQTOh4QlvQmaYpNTFfrIHRs0HPP0p6sKQk0DpdSTGWS3D14pi8+D84
	 b/iAXf8u/wL+g4gavex8CyPPXtEb7dlqXr8PCHUn1v92jfnA4X797f5Py/yQE3YyFX
	 hs0+YzBmLOmfkCnY1RcTUauypPiUejrXXHQ9D/YpPw2L/DDabDco8+OTcfED99zhz0
	 CGBnUjwbuCKPUntvkUollCDnXA2k529REBp+Mqp4hLTmTiJ8V/nls6AJ62WSlCvaSs
	 mkBpRe+7hvxyqgxWqWunCBPZEjPmVeqfSfEDJpeFMnpSMe6Wdi3Xddn923klVxwj3o
	 LOzQH5AVa3Mtg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	intel-xe@lists.freedesktop.org,
	Dave Airlie <airlied@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 3/3] drm/xe: Don't abort the shrinker walk on -EBUSY
Date: Thu,  3 Dec 2026 19:54:09 -0500
Message-ID: <20261204005309.1533197-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204005309.1533197-1-sashal@kernel.org>
References: <2026120224-clinking-mayday-f935@gregkh>
 <20261204005309.1533197-1-sashal@kernel.org>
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

From: Thomas Hellström <thomas.hellstrom@linux.intel.com>

[ Upstream commit 9de430b6fbbdfeee1a5eec33edf53f52c13c869b ]

xe_bo_shrink() returns -EBUSY for bos that can't currently be shrunk,
for example imported dma-bufs, bos whose vm is currently validating,
bos that are still busy after the wait timeout, or bos whose backup
fails. The shrinker LRU walk treats any negative return value as
fatal and aborts, which also skips the remaining shrinker passes.

As a result, a single such bo, like an imported dma-buf on the
XE_PL_TT LRU, prevents reclaim of all bos behind it on the LRU.

Skip bos for which xe_bo_shrink() returns -EBUSY and continue the
walk, like the TTM LRU walk does.

v4:
- Patch introduced.

Fixes: 00c8efc3180f ("drm/xe: Add a shrinker for xe bos")
Cc: Christian König <christian.koenig@amd.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Cc: <stable@vger.kernel.org> # v6.15+
Assisted-by: LLM
Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Link: https://patch.msgid.link/20261019095655.3501-2-thomas.hellstrom@linux.intel.com
(cherry picked from commit 846f333b3e0b48065f96bee74ffa0b9d390ed05f)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Dave Airlie <airlied@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_shrinker.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_shrinker.c b/drivers/gpu/drm/xe/xe_shrinker.c
index 7a3e6adb3220c..7c9a3bc46d1b3 100644
--- a/drivers/gpu/drm/xe/xe_shrinker.c
+++ b/drivers/gpu/drm/xe/xe_shrinker.c
@@ -113,6 +113,9 @@ static int __xe_shrinker_walk(struct xe_shrinker *shrinker,
 				continue;
 
 			lret = xe_bo_shrink(ctx, ttm_bo, flags, scanned);
+			/* Like the TTM LRU walk, skip bos we can't shrink now. */
+			if (lret == -EBUSY)
+				continue;
 			if (lret < 0) {
 				ret = lret;
 				goto out;
-- 
2.53.0

