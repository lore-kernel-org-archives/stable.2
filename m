Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115289;
	b=ih4BO/AVUNKRotUTDF7M1R+aEmvAaTW9EIo9tcSR978iv0YJWBCO96ytbp6H4DU0TtxL
	 5N/qdi2HuuWBrvc9X8+r8T2YFJm/lMalnx4XY2IiRvsUbWlfJl7idS6O9siMRg52fHm72
	 lIB4m76G6sZVQ6Eqzd7sLJo+ZmAoIAFb0g7lA05MXNqbRbFG9cHvGQngq2EotxcmU46RY
	 ds2zZ/cepiMg/c4EMJuvYPq6gnVHsOFfAPAqWy0ppDBPhrDJ3hhOZUpWqy6/nr22FVahT
	 h1cRj/BRnc49u+EzIEbO8L/C+WaGg/dWiQ+Ndnu0+iFUyfhFmQVAovwTbUpN7+osbjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115289;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XTXUvYk8BDXMjBvnG07ir0f2RuS+/9nAEuAZQAqCBSw=;
	b=aIZ+NMYZvcz1lmnCCBfFHvf77CmP4VogFMyDDkMWpPHX4evam2xoZ7HitjNbzOxdeL6y
	 lM8uVa4NZTv+EVBiJdJdUAmTax9TLVUOrn3zU6GheZVxMUafRjRJXl3oo3DXSXDjMEsM+
	 HztnIDeevR/hKu3cEpWfS/ZufADGvYSf3AcibHDS//YmfM+xXUa/cHeMNe7ZK5gVqfcl7
	 5zRKz1hG0tViKOl0X5xuzFg1VTEl2wgNl6vsZopEC97TCX64iuYypi/2Lz8svVWzfxR9/
	 7Tc4i9XnNhJ4en3H7BqJ03pTrpzdRqxWzZpZBrXMBWHdpp/j/qyBtSuDFaZyB0UEzDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKEJU2Os;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B54606A31A;
	Tue,  1 Dec 2026 08:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKEJU2Os
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76A411F000C1;
	Tue,  1 Dec 2026 08:54:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796115289;
	bh=XTXUvYk8BDXMjBvnG07ir0f2RuS+/9nAEuAZQAqCBSw=;
	h=From:To:Cc:Subject:Date;
	b=TKEJU2Ose2Bo6TyDQZSft0SaQKh+PylA0jPIq+kbTJ2IkEYdwrbTF8/8RMLe4ef3i
	 7o/MUsY68p8KLK6KVG5jJsK8/gyXhnjRmr0d+yF3LlPSdphRZCcy4ita90+3KGEC0Q
	 LEUqQwlihnoJINkXbA5za83TNq2fGNKkKrv32K4fsOzFXeEdNh1z0cqr7ZckO+Wuof
	 +tgJfiy4+2fhVva0133ELgXDP+VEJ3kwHGUOpncN0pCq0qBWMG3mBf4Z/Plz+bZr1Y
	 dLAA4L6f0VIenMxP2mb2BVP5l+GSpORtbUYw1SKyxdSHn913pLRBMGSh2Zu1QwUjff
	 s4i2qUoGOuYmA==
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Jani Nikula <jani.nikula@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	tzungbi@kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/i915/hdcp: Call drm_connector_list_iter_end() on early return
Date: Tue,  1 Dec 2026 08:53:40 +0000
Message-ID: <20261201085340.1471343-1-tzungbi@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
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

Commit 9284ab3b6e77 ("drm/i915/hdcp: check streams[] bounds before
overflow") moved the data->k bounds check in
intel_hdcp_required_content_stream() into the loop, returning -EINVAL
directly without calling drm_connector_list_iter_end() to release held
resources.

Call drm_connector_list_iter_end() before returning -EINVAL.

Fixes: 9284ab3b6e77 ("drm/i915/hdcp: check streams[] bounds before overflow")
Cc: stable@vger.kernel.org
Signed-off-by: Tzung-Bi Shih <tzungbi@kernel.org>
---
 drivers/gpu/drm/i915/display/intel_hdcp.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_hdcp.c b/drivers/gpu/drm/i915/display/intel_hdcp.c
index dad0c854e4fa..2c1ce65e7f9a 100644
--- a/drivers/gpu/drm/i915/display/intel_hdcp.c
+++ b/drivers/gpu/drm/i915/display/intel_hdcp.c
@@ -145,8 +145,10 @@ intel_hdcp_required_content_stream(struct intel_atomic_state *state,
 		if (!new_conn_state || !new_conn_state->crtc)
 			continue;
 
-		if (drm_WARN_ON(display->drm, data->k >= INTEL_NUM_PIPES(display)))
+		if (drm_WARN_ON(display->drm, data->k >= INTEL_NUM_PIPES(display))) {
+			drm_connector_list_iter_end(&conn_iter);
 			return -EINVAL;
+		}
 
 		data->streams[data->k].stream_id =
 			intel_conn_to_vcpi(state, connector);
-- 
2.56.1.839.g22a8290db9-goog

