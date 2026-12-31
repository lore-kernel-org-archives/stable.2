Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682505;
	b=4Tpi37bnfRHLhElZHwK4TzoeVqlRgJ4jT6COoNLXSQnRcYTpwdYoBw0UD+x/yMeHVrCA
	 TwSTLRH930ZH+X4vvtZzpRfNaDPWs1P8L2jD7n7+/xuqqjaM7DFUDV6adRwMhqIhXt0ld
	 msj+cKmBJYuvnLaQ+2HEowo1dmpgxeYzPtWPjlrUZf2m8UhF0SpRFnkLhNj7ITMRroFT0
	 D9hJVBwvWfNsCXeOLmp82vXBEPt/DLS78NMcOt2luE/3YUrteh6kFV2NOQ45OCMMw95yw
	 Or+RTrcs/u/PHDnzD3CsHJhiZCL6oGgfVKS/De1jfGSj2QZxMkYPIq/8VevRukNIpqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682505;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6b6xHLp1Rl1GJPejFOyRiUyvbsMAKGp8pHqEYjRnLOM=;
	b=ZiAjQBOQFPj1zmHc03/48C1GBtlCGUFxzPa71+fsBQjCmtOIX54cZ1WUcWKtGhcNGglB
	 vGKq3RPFL9nkIsLcJ1mZzlbsOZsCXqBE5Zuzr1rG7uDlg/DZ5isZd9YB5o372lTfcf6Xi
	 DHkhOnmKDXdwlsNwKH/Zfdan21hWnH9ooZmJgja+nrgjFYzUUetyifvzzKJ7r/sszJrH8
	 SQXtwnkrS347Nssk8i+Wnt8AwQl585y2+skZnLz0B3cWDBBFxRYvNN4TB0gkPQWalVzST
	 28kxZK/n4ovQ21GcwQB/S9EWYnRgdsQFs5UlPyA5t6+vmqUppv1Wf6qSp0P5khjxHBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUzE6rBi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD37D606A31F;
	Thu, 31 Dec 2026 02:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUzE6rBi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE22E1F000DA;
	Thu, 31 Dec 2026 02:01:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798682505;
	bh=6b6xHLp1Rl1GJPejFOyRiUyvbsMAKGp8pHqEYjRnLOM=;
	h=From:To:Cc:Subject:Date;
	b=RUzE6rBifvQFSuL7j5nJo4/gzJKo5Xi/SQ8erIt9fyT8MUrWQUIYVt2dGIcIfcE02
	 YE+r05WreV1otnf7T8kwkrEYYVXRpG/drtK3EU7M8Um3cxwWHjDz8JarCKveguU/GU
	 0VipTuAApgPOvZe12KWCqviepg2y0QxFmycggBwHRfb5Z0/K1CeUeuk6ET3tcsrOcl
	 h/A0CrniFkk8VEiBPOrv6xvicZ8haqMZ6p+AAzSjWlDScZ9MkK3/Z41rhKnR+z3nZb
	 bSJve87y/46k8B3CHvxyaer7YOjgEU8Alepgr1fVlLkNPDBxM8tWhr57KHrUb1xihJ
	 Y723NNsCJw4Gg==
From: Sasha Levin <sashal@kernel.org>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Kent Gibson <warthog618@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] gpiolib: set desc->gdev before the device is added to gpio_devices
Date: Wed, 30 Dec 2026 21:01:43 -0500
Message-ID: <20261231020143.320491-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

Reading /sys/kernel/debug/gpio while a GPIO chip is being registered can
crash with a NULL pointer dereference:

  KASAN: null-ptr-deref in range [0x0000000000000558-0x000000000000055f]
  RIP: 0010:__srcu_check_read_flavor+0x61/0x2e0
  Call Trace:
   gpiolib_seq_show+0x56e/0x890
   seq_read_iter+0x45d/0xb10
   seq_read+0x1ff/0x2e0
   full_proxy_read+0x103/0x1a0
   vfs_read+0x18c/0x900

gpiochip_add_data_with_key() adds the new device to gpio_devices first
and sets desc->gdev later, in the loop that initializes the line
directions. The list is walked under SRCU only, so a reader can find the
device in between and gpiolib_dbg_show() dereferences the NULL
desc->gdev. The reader dies inside the SRCU read section, so the next
gpiochip_remove() hangs. A write to /sys/class/gpio/export can crash too.

The window came with commit e348544f7994 ("gpio: protect the list of GPIO
devices with SRCU"), which dropped the lock held across both steps. Commit
fa17f749ee5b ("gpiolib: unify two loops initializing GPIO descriptors")
made it longer.

Set desc->gdev right after the descriptors are allocated. This is not a
plain revert of fa17f749ee5b: the loop removed there ran after the device
was added to the list.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: e348544f7994 ("gpio: protect the list of GPIO devices with SRCU")
Fixes: fa17f749ee5b ("gpiolib: unify two loops initializing GPIO descriptors")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
v2: Commit message only: name the two commits that opened and widened the
    window, and say why this is not a plain revert (Andy Shevchenko). No
    code change.
v1: https://lore.kernel.org/r/20261228165332.448997-1-sashal@kernel.org

 drivers/gpio/gpiolib.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index cf21816121917..a32f39f2decff 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -1271,6 +1271,13 @@ int gpiochip_add_data_with_key(struct gpio_chip *gc, void *data,
 		goto err_put_device;
 	}
 
+	/*
+	 * Walkers of the gpio_devices list dereference desc->gdev, so it must
+	 * be set before the device is added to the list.
+	 */
+	for (desc_index = 0; desc_index < gc->ngpio; desc_index++)
+		gdev->descs[desc_index].gdev = gdev;
+
 	gdev->label = kstrdup_const(gc->label ?: "unknown", GFP_KERNEL);
 	if (!gdev->label) {
 		ret = -ENOMEM;
@@ -1344,8 +1351,6 @@ int gpiochip_add_data_with_key(struct gpio_chip *gc, void *data,
 	for (desc_index = 0; desc_index < gc->ngpio; desc_index++) {
 		struct gpio_desc *desc = &gdev->descs[desc_index];
 
-		desc->gdev = gdev;
-
 		/*
 		 * We would typically want to use gpiochip_get_direction() here
 		 * but we must not check the return value and bail-out as pin

base-commit: 27791b886049fc664dc2cb1cd517807f0895450b
-- 
2.53.0

