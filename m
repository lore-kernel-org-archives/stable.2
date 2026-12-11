Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983029;
	b=wwSTDfM+roD0NCFSp1YqNP/tF5dGLOzO0X+grlWhzZzltk1wuwZ/6QZku06JT5Wyc2pM
	 Y31+j0dTIUFfV0Lb8CY/X+lwpzULMvO9q66/MQzft5x3rpV/nIjkpRRRPFMcqtbFWvEay
	 EbQmzJwy4NKoMBzdOiJvZo4swS/4CHejYx6GC4PR954oqcAOfKhK0T3EaHiPb7Of4NuON
	 0yY1ToAcOrFk89H6ZHxADarprfsdsdt+VpV16t+OOCYjIYi8eFdn9cNe4mbXoYNOk1zxJ
	 tVzxlpO5fcqzRQE2NLyBJ0EJSDLpc9IWEgikzCuEIYP+hQhExHpCDSLOMtlRekHdShA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983029;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Yd0Q2A12/F19UEKWHMQbANxPTcq1UncekxQY5e+a8Ws=;
	b=azh2M0/IeSBEVg6wvWgv1TsByJ/Z5iivxU67Q9BO59xs5PagQ/2NJ5CMme48la7PmiSu
	 yyfxaPa2xkudw17dgAxJrLNE0MeoiwKZ1GBQAO7FOpyyQeVLW+WoyXR0yWzoxXLGgscfy
	 +X6eZ959e3MamUfv/z/f/vElnCh1EINw5ViDgxI/Wawilp5P0rcx5uMciLpIkA89t7KUK
	 tGsDBUQcwAMXqCR/ftIzRW16haz5Sxbm8Ny80mXKfiLv2okxKtIuUkSqcNGx8alms6MKd
	 k2DDb9Ye6nuSePvFNBJTYHuCgihu8HsodYF0YpMQhfKOYodLFHn9kVanDCDmkd1pe6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ix7F3kM6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2344606A33C;
	Fri, 11 Dec 2026 09:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ix7F3kM6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 997791F0092B;
	Fri, 11 Dec 2026 09:57:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983028;
	bh=Yd0Q2A12/F19UEKWHMQbANxPTcq1UncekxQY5e+a8Ws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ix7F3kM6TYhMo/BBg/kt899rw5gvJjMrkF0KMJeQpTfaRpBVKEm8KpSRxioM7YPb3
	 kUiQzhPsEz5zo2eawwiyrbFGoeF9cSDos9UQTBOlsqtkCu80+olb2TuQwXQbYL8bzm
	 WyLOYYG8eKict3czTOwoq+p+akNv5ai3OXZBA76VqvgjxYuB24hwgzvbAiOww3XXGs
	 xLg4cozxYlZewAl9SFtanE7z3NDCJiZyuaWsKXtE7e1Yr9CwlzMlZ3OE4crvLRQB/Q
	 bJZ1tAJlucd+qtgPdVDIeyK58gfSbAUX1zcbEOEKyAKV27fr1mAaL03LaK01tKpo/0
	 6fLHpBDGEXDNQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kristian Hoegsberg <krh@bitplanet.net>,
	"Jay Fenlason, Stefan Richter" <stefanr@s5r6.in-berlin.de>,
	linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 02/10] firewire: core-cdev: Hold client->mutex when publishing iso resource
Date: Fri, 11 Dec 2026 09:55:35 +0000
Message-ID: <20261211095650.3293141-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211095650.3293141-1-lee@kernel.org>
References: <20261211095650.3293141-1-lee@kernel.org>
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

ioctl_allocate_iso_resource() publishes the iso resource into
client->resource_xa and drops client->mutex before reading
r->resource.handle, calling client_get(), and scheduling
iso_resource_auto_work().  A concurrent deallocation ioctl can trigger
iso_resource_auto_work() to free r and drop the client reference before
those lines execute, causing a use-after-free and reference count
underflow.

Hold client->mutex across add_client_resource_locked(), handle capture,
client_get(), and schedule_iso_resource_auto().

Fixes: b1bda4cdc203 ("firewire: cdev: add ioctls for isochronous resource management")
Closes: https://sashiko.dev/#/bug/linux-715350a5-a61f-4a3d-b3b1-2b79ba43d00d
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/firewire/core-cdev.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/firewire/core-cdev.c b/drivers/firewire/core-cdev.c
index 0ca174428961..4dfa6a1863db 100644
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -1490,15 +1490,19 @@ static int ioctl_allocate_iso_resource(struct client *client, union ioctl_arg *a
 	e2->iso_resource.closure = request->closure;
 	e2->iso_resource.type = FW_CDEV_EVENT_ISO_RESOURCE_DEALLOCATED;
 
-	err = add_client_resource(client, &r->resource, release_iso_resource_auto, NULL);
-	if (err < 0)
-		return err;
-	request->handle = r->resource.handle;
-	client_get(client);
+	scoped_guard(mutex, &client->mutex) {
+		err = add_client_resource_locked(client, &r->resource,
+						 release_iso_resource_auto);
+		if (err < 0)
+			return err;
 
-	retain_and_null_ptr(e1);
-	retain_and_null_ptr(e2);
-	schedule_iso_resource_auto(no_free_ptr(r), 0);
+		request->handle = r->resource.handle;
+		client_get(client);
+
+		retain_and_null_ptr(e1);
+		retain_and_null_ptr(e2);
+		schedule_iso_resource_auto(no_free_ptr(r), 0);
+	}
 
 	return 0;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

