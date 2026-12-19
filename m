Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712579;
	b=Byj5h3LG3JhTToZwH5E66BY39enkjlkmEAz+lFtQzL1MdJv8a9XdLYdfM/1FakDSrs6e
	 a0xXlSliVenVGqWFwcWvGGKK5AOfwphUn3J03Cky+p9vCpp2+DlWcfFEGwt+wuf5g5Pg1
	 HeRKfHYFOrWrrcsRuJmyDyBAFLeIoQ7Zm+fElzbVy8QPjO83jSIMhfTyBdJfJrdHgwK/J
	 N/oNM+vxK86QQ6iNgbAh10tcGlikb1qHWDMG16e3jYHy5aGcdfUFWM0K0E5bL5v2yIPhS
	 tpqFxHWQjYEjzQJU9D1cAZMeAe32+oS+tZBf/W1PPgYgs5sje4B1QhlCte3cIbDeP4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712579;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=05E8VzwzlydiJmouiGsOoM5OUV37aSKt4NgZZbDOb3g=;
	b=xXFhCYE/bZER0f4pxcDRAeC3aeFnl5bOi/hjL8HRq57JfP8aMmiFliDPfWQADPMZxx+i
	 O1cKWpz0trqPzhGBUYijVEviqXpgjZw943+axkcL7TePqoJE9Cq4jX4pOXORDX9+MluIi
	 UVpzC7i9sxKZZhPcuku0v+unGMPSqt6hCPQ4vS3lG6P2Wyk/Y4BjmBB2ByF5wBzDkyjTW
	 ic0YIlofvRR2Wlqhkri/XnH2C124vjXJf52Mu3k94i20j68gKOSMNqRPTDV1cS07gXV3L
	 k4CH7r4mdkh4UyPvASmPOKCumB2zvqD0M3FgA6ZqeImR2C3AXjJLykZSwiI2sZJYppg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRZjaBc7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4503F606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 20:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRZjaBc7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CAF71F000D9;
	Sat, 19 Dec 2026 20:36:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712579;
	bh=05E8VzwzlydiJmouiGsOoM5OUV37aSKt4NgZZbDOb3g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DRZjaBc7p1yOrTum7oU/0Xj3bXk9GNDIuFJI+aYMU6XbYK+N+G0cG5NXAm/hOz21F
	 vao/W/FBhw3qHyYi839VAKAxe+MS4DJU/HxK086GrPUk5NLN4Qd/EBkWR1Hm5CGUTq
	 GuUFrltdZ3hXIuBm+bRlPXm5jOmf77od7BbNgiJJSL2ioS+PrdQh0Q0xV+8Hpae0e5
	 ftqOYAPYypD8Qq0bNs+vr2lIW4b3/PlZfTSRdBHPEIOaXUYm6+JepeVNmILvnITgq2
	 PEVPtVlxlItVUq90E2adu+fQLGbZ6FF+nyIY+/5vq/3IgLzvUeqxUlZhiOv974LeIL
	 GXPAPyMAzSgtw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/8] sysfs: attribute_group: allow registration of const attribute
Date: Sat, 19 Dec 2026 15:36:10 -0500
Message-ID: <20261219203609.1965468-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121944-freedom-enjoyably-0210@gregkh>
References: <2026121944-freedom-enjoyably-0210@gregkh>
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

From: Thomas Weißschuh <linux@weissschuh.net>

[ Upstream commit f85d90dd8d0efbc75e79698e147c6e682df22e1a ]

To be able to constify instances of struct attribute it has to be
possible to add them to struct attribute_group. The current type of the
attrs member however is not compatible with that. Introduce a union that
allows registration of both const and non-const attributes to enable a
piecewise transition. As both union member types are compatible no
logic needs to be adapted.

Technically it is now possible register a const struct attribute and
receive it as mutable pointer in the callbacks. This is a soundness
issue.  But this same soundness issue already exists today in
sysfs_create_file(). Also the struct definition and callback
implementation are always closely linked and are meant to be moved to
const in lockstep.

Similar to commit 906c508afdca ("sysfs: attribute_group: allow
registration of const bin_attribute")

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
Link: https://patch.msgid.link/20251029-sysfs-const-attr-prep-v5-1-ea7d745acff4@weissschuh.net
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: b52d535e548a ("hwmon: (core) Only set show/store callbacks when permissions allow")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/sysfs.h | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/include/linux/sysfs.h b/include/linux/sysfs.h
index b94cea80479dc..aa7b23358f34d 100644
--- a/include/linux/sysfs.h
+++ b/include/linux/sysfs.h
@@ -105,7 +105,10 @@ struct attribute_group {
 	size_t			(*bin_size)(struct kobject *,
 					    const struct bin_attribute *,
 					    int);
-	struct attribute	**attrs;
+	union {
+		struct attribute	**attrs;
+		const struct attribute	*const *attrs_const;
+	};
 	const struct bin_attribute	*const *bin_attrs;
 };
 
-- 
2.53.0

