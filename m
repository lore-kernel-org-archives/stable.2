Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746623;
	b=LFcgepNH45SFqqYw/34FfCsyUwXLj9tFlHWWAqyk9Bk0wvpWiO5KYV/H2cwf2ZMITqeE
	 a/TZa8c8Xoql9YUcBC0VwArDRxlyfR4ctCq25eVIePdH04WS9wodQes5ph4b8Y+Wyz+7y
	 9Cx4rV/kivobLatWrETOW7LxyTchmGXwhBjU0qE4bpZ3CuEhq3JBDMRQHcwzq6Rezujae
	 FgjiAgUdeX+jpBW576smApyDyTtSCifCHULRtB24WcVXn/2P4xOh8RICKe6GAkbyVoLeD
	 7hFvGgJ8aotJuhtcVuY3+MbPPj+a2Y9WN+Q477tdgbdU80axfhm24mQACkqO7buhIQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746623;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pY9sBz5eu6W6WPovtqOYSm5pKq+SXL0Z2xCByzdCofk=;
	b=cn5xHapX9kKJ2kKm3IbbaSqqYhycJg1T8WsbgS7pscDOxM1ECxHQVY5NcQODttunEZ99
	 1gpfBYX7kYWzbnlLOaQdnF2bq0RFdJrBY41w46dW6eAJIODjBkUaj3SzJkcr4VnhrfQEz
	 PCc0H4MCS14PfN8DWxNlSivdcylGW5n8KbQYKuuxulQVev8b28H7EKIy7X8TZ3iOHdxgX
	 ny3tM19q0FybCZDvo/FFaTUeWE/O2JILknWM0+SIwjb8VrW9nVrcremfiLPN5NFRHwjxm
	 LG5lXt8bWKVHSfB1l7YbszuhYcWKkkWCK50cbk1K81LSIyIoJ2zSIS+GbXjmTwRkxnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=baRAg8tC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 351B2606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=baRAg8tC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CC231F00936;
	Tue,  8 Dec 2026 16:17:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746622;
	bh=pY9sBz5eu6W6WPovtqOYSm5pKq+SXL0Z2xCByzdCofk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=baRAg8tC9sJ1WtBaSAPDVrsMWShyLnXZJspZeM3mCyWYNShUAV3pu0rth4P5X3L/a
	 nFSR3CvRLZkin0ZfRTd1FzHiIxmNHb3SjsbQVxHsC94zEe8sA05S5fKCSem2GheOHQ
	 Ic6sZ1XcACeX4nw5akTN9DigLU2r2SUFe0zhzFLAqYZ1TTUuzkctIHelyWCWoYN7vO
	 AoGenYEKfwYasRncmECS/fXopZn8cTE+ZXo45iNgmwXmVIhslDlwoHMvm+lylqXsOD
	 8i9CAIbPIYosf9UjdYaH9piaSMZPSEHWeIpS0Bw01lMPP2OZ5wpO9r/VTgUKhMOHXV
	 EV3FzRKyWnUtA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lin Tzu Yang <rongh7426@gmail.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] nvmet: fix one-byte overflow in configfs string show callbacks
Date: Tue,  8 Dec 2026 11:17:00 -0500
Message-ID: <20261208161652.2801970-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120738-luckily-coauthor-84a3@gregkh>
References: <2026120738-luckily-coauthor-84a3@gregkh>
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

From: Lin Tzu Yang <rongh7426@gmail.com>

[ Upstream commit da4d3b7a809a62d230d05aea80272f7682e890e2 ]

The show callbacks for the namespace attribute device_path and the
host attributes dhchap_key and dhchap_ctrl_key print the stored string
with sprintf(page, "%s\n", ...). configfs accepts up to 4095 bytes in a
store, and the store side keeps them all, so with a 4095-byte value the
show writes the string, the newline and the terminating NUL, one byte
past the PAGE_SIZE buffer.

KASAN in a QEMU arm64 guest, after writing 4095 bytes to
namespaces/1/device_path and reading it back:

  BUG: KASAN: slab-out-of-bounds in vsnprintf+0xdd8/0xdfc
  Write of size 1 at addr ffff0000127cf000 by task cat/4329
   vsnprintf+0xdd8/0xdfc
   sprintf+0xb0/0xec
   nvmet_ns_device_path_show+0x44/0x68
   configfs_read_iter+0x284/0x46c
  The buggy address is located 0 bytes to the right of
   allocated 4096-byte region

dhchap_key and dhchap_ctrl_key with "DHHC-1:00:" followed by 4085
bytes give the same report.

Use scnprintf() with PAGE_SIZE, as the passthru device_path show
already does. A value that does not fit loses its trailing newline
instead of overflowing the buffer.

Fixes: a07b4970f464 ("nvmet: add a generic NVMe target")
Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: stable@vger.kernel.org
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/configfs.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index ebbdde4de8918..22d7192321a8f 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -415,7 +415,8 @@ CONFIGFS_ATTR(nvmet_, addr_tsas);
  */
 static ssize_t nvmet_ns_device_path_show(struct config_item *item, char *page)
 {
-	return sprintf(page, "%s\n", to_nvmet_ns(item)->device_path);
+	return scnprintf(page, PAGE_SIZE, "%s\n",
+			 to_nvmet_ns(item)->device_path);
 }
 
 static ssize_t nvmet_ns_device_path_store(struct config_item *item,
@@ -1845,7 +1846,7 @@ static ssize_t nvmet_host_dhchap_key_show(struct config_item *item,
 	if (!dhchap_secret)
 		ret = sprintf(page, "\n");
 	else
-		ret = sprintf(page, "%s\n", dhchap_secret);
+		ret = scnprintf(page, PAGE_SIZE, "%s\n", dhchap_secret);
 	up_read(&nvmet_config_sem);
 	return ret;
 }
@@ -1878,7 +1879,7 @@ static ssize_t nvmet_host_dhchap_ctrl_key_show(struct config_item *item,
 	if (!dhchap_secret)
 		ret = sprintf(page, "\n");
 	else
-		ret = sprintf(page, "%s\n", dhchap_secret);
+		ret = scnprintf(page, PAGE_SIZE, "%s\n", dhchap_secret);
 	up_read(&nvmet_config_sem);
 	return ret;
 }
-- 
2.53.0

