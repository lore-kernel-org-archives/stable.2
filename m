Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350325;
	b=hWpdo7+zPl1EpopIucwOc6dN9sXnPZzP8AJY1MKh/SZWGJjxvUWgh47MQbFmql3Ls7t3
	 rbrJJZvz8MVExK336uAf5lETojpZGHLIThaSjlt1hCf7EY8lDgQM8KYdqzxYS9GDAFNL8
	 TXYWbIb1v+NripD/KiFK4J5Gquvhiy/AgPeiLuz2bFjNjhtZMF9OJ0X8Zpf62UMOW7k4g
	 mm4OIyeAXrYKGacNux2T2ghL0LxUSfDq9DkNqSrT0uSBeZ/9lv332+9v30FQ2w0S5ojks
	 uvpqhR4rpa9GinTjAryQ9hir3+iFgkIPxpdKxN8ZTUIv+jTDdZ3VyZ8CvczwnGKH5sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350325;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eYQ4UY8XsmufNGLq6rBOyLPYAJ2OZUkz83+01HatIVs=;
	b=gN9zydl7r/EoprQ/777w0+ALrkkfPN2i7777S9DGi7A/F4QSzHEeCzeFIKp3FOox9WcB
	 wgkeiM64IKNKDh+5XIKYh2t65rvH1jqM2SJductcxEuPLMG3wWUGWKIG1I1BqW+3qciMm
	 LOwJvbRYhfWMDNvKEiZdN4IRabM5e4KFpgqDn8RNfRHSqJkB36oqS6ulfHkYPmW0JAOxy
	 oAGQR9bcpQ6ymJHcSFJHXBUyCvLF/giPaRg4M/V5MgCcr9JVKFubbtkZNhCxcd+pb6/Cy
	 Sa8vH6OsgGcHHHEmcc9NaNzrW1quVZXUH2SKaaDXEllDOMgnIc2uqdX2JAP4IvLvyMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqydCdNx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D34EB606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 02:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqydCdNx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C0501F000CE;
	Fri,  4 Dec 2026 02:12:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796350325;
	bh=eYQ4UY8XsmufNGLq6rBOyLPYAJ2OZUkz83+01HatIVs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NqydCdNxLLa/uEwXr/+1LqP53vvV2ElmUhKpCl5Veq0QCsJn/8eKCo9qJDzD/RyBj
	 MQ/VtAzoY87Ixb63zkEhR0kpwvQepSd8ZWyGfKpP4ErIw5R+6Cg+jS4cN3Gjm8lUGG
	 mj0uGlOSxn1zneMb8WSF7m1/zdButnaeWyVg+Be/vzLYkyGnpHkW/jEEEnk0e74+8z
	 aIAlRCXZtS4/T3v++u3ebsYxngLHfDwCdVxybMJHK6Z2UYIdz+WgeAu2msQRaSvG3u
	 d8Y+JIwmF1mhwUV+FjnDdQZ89FOZHiih8iFOvWQyHGAFHGerIm/N0QsNISPl5z6mW7
	 VmA20YC+54PAQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zack Rusin <zack.rusin@broadcom.com>,
	Maaz Mombasawala <maaz.mombasawala@broadcom.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] drm/vmwgfx: bound MKSSTAT lengths before rounding to pages
Date: Thu,  3 Dec 2026 21:12:02 -0500
Message-ID: <20261204021120.1903244-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204021120.1903244-1-sashal@kernel.org>
References: <2026120236-drool-cupbearer-6389@gregkh>
 <20261204021120.1903244-1-sashal@kernel.org>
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

From: Zack Rusin <zack.rusin@broadcom.com>

[ Upstream commit 9725b0454e65f15ae76788f2004a7ba8b493362a ]

vmw_mksstat_add_ioctl rounds the user-supplied 64bit lengths to page
counts before comparing them with the descriptors page arrays. PFN_UP
can wrap for lengths near U64_MAX. On 32bit kernels, storing a large page
count in size_t can also truncate it to a value that passes the checks.

A render-node client can therefore register a descriptor with lengths
that exceed its pinned page arrays, including nonzero lengths with no
backing pages.

Compare each byte length with its page array's capacity before rounding
or narrowing it. Compute those capacities in 64 bits and calculate the
page counts only after all three lengths have passed validation.

Sashiko reported this while reviewing the i386 hypercall changes.

Fixes: 7a7a933edd6c ("drm/vmwgfx: Introduce VMware mks-guest-stats")
Cc: stable@vger.kernel.org
Closes: https://sashiko.dev/#/patchset/4ab10678a8f50053934b62b56af81f881c1d3798.1788414669.git.zack.rusin%40broadcom.com
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
Reviewed-by: Maaz Mombasawala <maaz.mombasawala@broadcom.com>
Link: https://patch.msgid.link/20261029215738.3010276-2-zack.rusin@broadcom.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_msg.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_msg.c b/drivers/gpu/drm/vmwgfx/vmwgfx_msg.c
index c3c9a36dfddd2..1fe03705ad6b4 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_msg.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_msg.c
@@ -1014,9 +1014,12 @@ int vmw_mksstat_add_ioctl(struct drm_device *dev, void *data,
 
 	struct vmw_private *const dev_priv = vmw_priv(dev);
 
-	const size_t num_pages_stat = PFN_UP(arg->stat_len);
-	const size_t num_pages_info = PFN_UP(arg->info_len);
-	const size_t num_pages_strs = PFN_UP(arg->strs_len);
+	const u64 max_stat_len = (u64)MKS_GUEST_STAT_INSTANCE_MAX_STAT_PPNS * PAGE_SIZE;
+	const u64 max_info_len = (u64)MKS_GUEST_STAT_INSTANCE_MAX_INFO_PPNS * PAGE_SIZE;
+	const u64 max_strs_len = (u64)MKS_GUEST_STAT_INSTANCE_MAX_STRS_PPNS * PAGE_SIZE;
+	size_t num_pages_stat;
+	size_t num_pages_info;
+	size_t num_pages_strs;
 	long desc_len;
 	long nr_pinned_stat;
 	long nr_pinned_info;
@@ -1040,11 +1043,15 @@ int vmw_mksstat_add_ioctl(struct drm_device *dev, void *data,
 	if (!arg->description)
 		return -EINVAL;
 
-	if (num_pages_stat > ARRAY_SIZE(pdesc->statPPNs) ||
-		num_pages_info > ARRAY_SIZE(pdesc->infoPPNs) ||
-		num_pages_strs > ARRAY_SIZE(pdesc->strsPPNs))
+	if (arg->stat_len > max_stat_len ||
+	    arg->info_len > max_info_len ||
+	    arg->strs_len > max_strs_len)
 		return -EINVAL;
 
+	num_pages_stat = PFN_UP(arg->stat_len);
+	num_pages_info = PFN_UP(arg->info_len);
+	num_pages_strs = PFN_UP(arg->strs_len);
+
 	/* Find an available slot in the mksGuestStats user array and reserve it */
 	for (slot = 0; slot < ARRAY_SIZE(dev_priv->mksstat_user_pids); ++slot)
 		if (!atomic_cmpxchg(&dev_priv->mksstat_user_pids[slot], 0, MKSSTAT_PID_RESERVED))
-- 
2.53.0

