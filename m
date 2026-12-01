Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167640;
	b=Z17B87jpjVkTeFtP0KnG51wSace62xcSUonwwK7h81CAwikn1cH6a65PJGiO6ghsGJOg
	 zrqlCSORjunZzvMaGgOnjPQiD5IZr9/p4C8CNLgKug/dRuK+mnbNdjChpG3seYrDiC6qW
	 xbWMPAgDj2YKD+xmuN536OcNRau2FAKCcFz2/U0If/rzXQ+iBiqHbVcQs3+0jTdj+QF7j
	 2lXW4FRkaTw3KasuM1SFallB0qs1amDTjyfC6PE17vA5L6x9vQC225foilZAz1N9xNHeP
	 5DYylcQS+C421c3GEvYOQ5ioDwcDUWX0wxxVgoESpaYfMPcInZ1vk2nDOAi/lm9eZ2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167640;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UYu81qL55t59GBsIUR67IiyRyE74aBFkTJys/fh1ZuM=;
	b=nJtBe8UgTOWcxx70Q4i6IAVNDc7KCLtVgMAl7fGGfFC8Nsoi3Sflaa6UuCAGz5SIxIFK
	 O+Bih0s7f9SY8DJuNEw7z6aZFSwlPqYifTELFsLmmKLQroQjcxov+4WA0NS8tEMFWKN+p
	 MbFeRyrdA9GcfpT0lEEGOrV0jeNWCP9t/TeQzlCxoPNRUHmTw3zooFZ992fg3yNt3Y3Si
	 3oHm0c9Cvw8CqVSkaOAhmgrdCobgrGcHuIgWzd/W04a5V9Uaqq2KenVF/hCGLb6NQUNg+
	 jo+/gJodq1lnCDY0M8MaE3Im0wGC5XX5QT6hUsDygN1zhqRA+cfZ0F1OHApgwYXb4jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkpspPfd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA0E606A684;
	Tue,  1 Dec 2026 23:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkpspPfd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBDD51F0089B;
	Tue,  1 Dec 2026 23:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167640;
	bh=UYu81qL55t59GBsIUR67IiyRyE74aBFkTJys/fh1ZuM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mkpspPfdU/d/9Rf5fDUIAQp/ibUsz5NDrIO9gxnUpr2oaZWmhDjOj2evzeuDnDoZn
	 VTj/I+F64ShEGNHXYPfC3X//SOYhuMqPohpX3axyc//WVczp15k4LC9hPxr8AMsZyu
	 Zqwuarv0lASi2Hd8NWpew6aSuhASDlUX4OLbVu5msjVVPw0iTTmDpid8VBf9Ez2nil
	 IJGgedBVaTbu2IGOo6iEMwhtyExkbJry29lj3cAJ6fmbPfYhxukqcVrv93Q/51jek0
	 eJ5rm7kJvyHOZ7ED3xuX/zcvPJ7mLtC7uS8PWW9+kx5Logwvv9DP15SVAVZ0QCDAtG
	 GTjpDkzVydvPw==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	James Hilliard <james.hilliard1@gmail.com>,
	stable@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 06/10] nvmem: release write protection when the provider disconnects
Date: Tue,  1 Dec 2026 23:26:53 +0000
Message-ID: <20261201232657.537736-7-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201232657.537736-1-srini@kernel.org>
References: <20261201232657.537736-1-srini@kernel.org>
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

From: James Hilliard <james.hilliard1@gmail.com>

Retained NVMEM consumers keep the device allocation alive after unregister.
Keeping the write-protect GPIO until final device release prevents a
replacement provider from requesting the same GPIO.

Release it after draining provider callbacks, when no write can still
use it. Do this for registration failures as well as unregister.

Fixes: 6a7b4134fb7a ("nvmem: protect nvmem_device::ops with SRCU")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
---
 drivers/nvmem/core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 0bfe26ed86f9..b334a64b85fc 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -563,7 +563,6 @@ static void nvmem_release(struct device *dev)
 {
 	struct nvmem_device *nvmem = to_nvmem_device(dev);
 
-	gpiod_put(nvmem->wp_gpio);
 	nvmem_device_remove_all_cells(nvmem);
 	ida_free(&nvmem_ida, nvmem->id);
 	of_node_put(nvmem->dev.of_node);
@@ -913,6 +912,8 @@ static void nvmem_disconnect(struct nvmem_device *nvmem)
 		ops = rcu_replace_pointer(nvmem->ops, NULL,
 					 lockdep_is_held(&nvmem_mutex));
 	synchronize_srcu(&nvmem->srcu);
+	gpiod_put(nvmem->wp_gpio);
+	nvmem->wp_gpio = NULL;
 	kfree(ops);
 }
 
-- 
2.53.0

