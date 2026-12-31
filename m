Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798759880;
	b=bgpbwr8TzT0Caqbu/7G9HZRZdv0JqqHKF5fGXCjGAPEuP1ZtnInW0fM1YBtSqhVN5JWD
	 Ndqo8FGc+7t9XINGZ0lo7STvRp+6TX/gNIwxSaOzScUMGq3lZmPizO2nTzkR8fY62KhM7
	 DhcuvQvHPgz2AkyeAo6PfeA1ZTvKKGhRjgkfkX/u67FoxBA4cfSEVpMIsU12JRPyGmuYn
	 fu2AbJ6uEKduJxiqW9DK4pmQQYxIrPppxtfsGtECnLGIyozJZppGL56Vqnzhhhv/9JChQ
	 xT7iuacsNqf8ly7xB8QFTUYZPl350h8FOem7rtpWKI+Crtez2NMX4IVNEyN42vvSAVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798759880;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6G+lXB7WGs6GipjXanDEoFKF3NBZi5C+RnWbCkpu5Oc=;
	b=Qarv7cHxvwNEOBtZxz7br2G8iKihir0J8XaHilVInjmC853bCpSD3QsWIGTYf+iE9DzZ
	 JPqbtUP/br3reHo9/vH9JdJU5jhcyuqdQl9BdrdYJjxwE2e1zkuxO4ruNpJ8LsmgjuBQB
	 mlLaUq5KHekXo3klz7mzVbIWlrzvCSz0veX1rqJIxgytrc+tsHwGLk4r4rqp7IaxmRfm3
	 aeF3D5NFunZXEo7FGO8ArFg6zwzmb6IaG5ZAMJmupa0SbltDgZDPEIQ+3og+oRjcwDjfG
	 RdT+9p6OsbpAOMtxt4lTCcR2ObEuvYOUc0gQmg2ZWT1CWSirUtkUMU+h+d5WXsaqPMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W2x/1HZa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A099606A689;
	Thu, 31 Dec 2026 23:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2x/1HZa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E0681F000D1;
	Thu, 31 Dec 2026 23:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798759880;
	bh=6G+lXB7WGs6GipjXanDEoFKF3NBZi5C+RnWbCkpu5Oc=;
	h=From:To:Cc:Subject:Date;
	b=W2x/1HZaX4IloJjCLnv91jXfwrsvB325hUDnjqxMa4Xh8BxZGoIBhTBhOq37BB0Zx
	 PjE3qrby1dOkDxlfieQA3MEsOi7J8CrZjDSQYRJjsrJ7aA9wxMqiOfaAWqOttJFPhT
	 4KX5nT+PNlqv3SycazJ0cWKuJ4KzUt8szCcqVqSMFiefcUumCjvm+Hc+smPc+sijj2
	 sln8DdacSUy/hs76IKKmpvndFnCo1sTM4fJJvxrgFTvbW7Ne70EopGB+1/KPvYjWIT
	 q08TU4HclpvfQum3b+dkivhpgXBmOWNjVbzLBS+B54CpMmgFjrQ0m+ReunpOUGq1f3
	 ZtyV1o/UD5Skw==
From: Sasha Levin <sashal@kernel.org>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Kent Gibson <warthog618@gmail.com>,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v2] gpiolib: set desc->gdev before the device is added to gpio_devices
Date: Thu, 31 Dec 2026 18:31:18 -0500
Message-ID: <20261231233118.996082-1-sashal@kernel.org>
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

Set desc->gdev right after the descriptors are allocated. This is not a
plain revert of commit fa17f749ee5b ("gpiolib: unify two loops
initializing GPIO descriptors"): the loop which that commit removed ran
right after the device was added to gpio_devices, so with it there would
still be a small window.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: e348544f7994 ("gpio: protect the list of GPIO devices with SRCU")
Fixes: fa17f749ee5b ("gpiolib: unify two loops initializing GPIO descriptors")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Changes in v2:
- Say in the commit message why this is not a revert (Andy). No code change.
- v1: https://lore.kernel.org/linux-gpio/20261228165332.448997-1-sashal@kernel.org/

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

