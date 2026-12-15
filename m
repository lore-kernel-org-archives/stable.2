Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346099;
	b=L0bzhCr6UismEu/yScEbWet2ASygVmVKYCwhrJ2gHZwqtq5mNmbkyvy042uRuAi8Ka5+
	 2KOBJyQ8lTw0riPJlLzeK0ewFKwQtoJPL8e9la9VGchec4Ca/zYYXovuymoRf0AIeVXC1
	 ca1bhrjYQTUGXJVyk7YdBlL9Di2N9LAM9vzc0IfyRQQ02RBgQYjRAXWRbDMuxAJiN8EeQ
	 PrLBBdqDgmwVOVTkBj2a0qtRGN/gm511jmsMy8txMr+YrmROGP/eIA0oxOLXbCOxjc1bJ
	 MFjlu952E6nNd8fb0WlJMAwFznt/j4NKWEAsfFf25TuLivlwTeo/UvWh5yutaH4+kYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346099;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3Zf9ja+OBWPNtzhCHbR1xKzYEJKdGusgCVxqVKKd+DA=;
	b=RiawbY0NVVl88CXv1xpoSJMsPzyHlweZT4hR1LQ1Nq/FtxCe0LPVQI/Kjv6J1epVopDd
	 EjYymD4GnlIDY0OyCPV8574yF8hRLCodXPz4+84KIxFRcfuakuH8P6l6Law27U8z6unHx
	 siWEKylcL/U8bGt3AGYzrzGsuGDvy7/gnC1rA6Ez0OFRzBciCHbF1lKpe0yA1gc1Ju6qK
	 oWHE5vwxX8HSPzzZEcbPLnJG8ebq05mym4SljZSB4+e8lioBu8FrZp5Odo6NMJRRvKyRX
	 N5DgOcRiMeSXSfwSxBr0ijrO9z+rY/BcUW+yFVOEtvnXDP5eKaWL9PzsY6r3WC3xOTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xkYROUfZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF461606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xkYROUfZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 277761F01564;
	Tue, 15 Dec 2026 14:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797346099;
	bh=3Zf9ja+OBWPNtzhCHbR1xKzYEJKdGusgCVxqVKKd+DA=;
	h=Subject:To:Cc:From:Date;
	b=xkYROUfZJSiN9t0j7F+coTAkr1Ed2nvp/dr0w+mUs0XXf9fZu1miG1urVexnam8i9
	 WiXyU0ajvDJmKUAU3OQvRtwzviakFUgsQhHtZwxysd8/9E9th/Wcsqaj0HQzhZcWyL
	 HpsrDvvgx3tWIya5YtTgtPmHY3Cj5A38GVz+F3OA=
Subject: FAILED: patch "[PATCH] drm/amdgpu: allow dispatch tunneling on GFX12.1" failed to apply to 7.3-stable tree
To: alexander.deucher@amd.com,Prike.Liang@amd.com,jakub@okonski.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:46:39 +0100
Message-ID: <2026121539-chirping-singing-4f6c@gregkh>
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


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x ac1e6e46944777ee58037b3be1dfe993318eba31
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121539-chirping-singing-4f6c@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From ac1e6e46944777ee58037b3be1dfe993318eba31 Mon Sep 17 00:00:00 2001
From: Alex Deucher <alexander.deucher@amd.com>
Date: Fri, 16 Oct 2026 09:14:35 -0400
Subject: [PATCH] drm/amdgpu: allow dispatch tunneling on GFX12.1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was implemented for older gfx generations, but got missed
on gfx12.1.

Reviewed-by: Prike Liang <Prike.Liang@amd.com>
Suggested-by: Jakub Okoński <jakub@okonski.org>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 88c07946435c6277416e6cf9e6dfa6d2902eac38)
Cc: stable@vger.kernel.org

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index 16518b0abfe9..cc83958858e4 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -2302,7 +2302,8 @@ static int gfx_v12_1_compute_mqd_init(struct amdgpu_device *adev, void *m,
 			    (order_base_2(AMDGPU_GPU_PAGE_SIZE / 4) - 1));
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, UNORD_DISPATCH, 0);
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, SCOPE, 3);
-	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, TUNNEL_DISPATCH, 0);
+	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, TUNNEL_DISPATCH,
+			    prop->allow_tunneling);
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, PRIV_STATE, 1);
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, KMD_QUEUE, 1);
 	mqd->cp_hqd_pq_control = tmp;

