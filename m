Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343800;
	b=NPCkts+Tp4WvAwzSp1w/BfL9agTFuE2cagICch56It6OitM8PBnuT+7pjyyXNsXIgNp0
	 1bdm2IFFqe/ZOPmvlxBGHyk44rzxaSt+jEdtUw9Nx+YblV0p9V92nHTrZ/D3hAEyyF2K0
	 kGKICnLNPKscwlEVGzN7uWepS/9mYw0VMOhUFj/SA7YLeRQhCbs4XXTvAx90R+EFNQOjC
	 KebuRTmXKsQoH3CBIJjInlBs7qzLqTn435gkfPTMO8FoFKqP09maT5MolNQUWJt9lWCSj
	 20czchOjV8hM0caXWtxEaxv0actAX4JWVQqai8t9Na3PuXNtb5y2lV9YK9rDXxHaeaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343800;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yKyeJoMSzMoGctUV5wo8VHFoe5FqrIQbU9SJigVkaAM=;
	b=Lh61pRNMdX1cY0lEONGc2q9O3FxOlsLiDwXPBFDjuZoEEFan0xQ3nJ2oMiJlTx9/JbTE
	 PwlS7Pc7k64nZZxhrpd2FLPfsBIvMKl/v4W+Kq5s0gV/bY+2pTon6yLo5LKQ33fEVu4Qv
	 1oK39zPupAV4IGW8LQbhKuePAGm6wP3FnigKbZp3T51oCsFVGqqvV3V/X9lD87AjtnfNW
	 C33cXTKhPwI9Jqh7/SfsvXDN+6xzNoScNhW2nvidInr5uvnnQNrgaRuJzCzeS6UTxXNJc
	 +QW9Tj5XuNr9wDnT3SQpaLiAxtvo/D5WOkq5wZvsDm+0OerJb4EeBegkhCqsgt/rbQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KzgiXH+A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E11606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KzgiXH+A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C42381F00936;
	Tue, 15 Dec 2026 14:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797343800;
	bh=yKyeJoMSzMoGctUV5wo8VHFoe5FqrIQbU9SJigVkaAM=;
	h=Subject:To:Cc:From:Date;
	b=KzgiXH+Ae2EV5yF/lWExkJVfEz48h9xOmI4zL7QYXvk7umF16Y/qk48so4wQWMYNZ
	 YiT/vT4XofGPdJlYi6vRWNH5DO6kCX+sCjfqNps7iLqNqj4/m83kITNHaFt4nqgJww
	 Adab61r6DgpH25LPDPsXHTpCtDuIwfFlx25Movdk=
Subject: FAILED: patch "[PATCH] gpio: arizona: Fix firmware node reference count underflow" failed to apply to 7.3-stable tree
To: dmitry.torokhov@gmail.com,andriy.shevchenko@linux.intel.com,bartosz.golaszewski@oss.qualcomm.com,ckeepax@opensource.cirrus.com,tzungbi@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:05:02 +0100
Message-ID: <2026121502-trombone-unluckily-f5fc@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x 8edce2e7f1d290d35a51655346ac688586626085
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121502-trombone-unluckily-f5fc@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 8edce2e7f1d290d35a51655346ac688586626085 Mon Sep 17 00:00:00 2001
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 2 Dec 2026 22:45:46 -0800
Subject: [PATCH] gpio: arizona: Fix firmware node reference count underflow

arizona_gpio_probe() attaches the parent MFD device's firmware node to
the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() drops a firmware node
reference and removes any attached software node, underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Pass the parent device's firmware node directly via gpio_chip.fwnode
while keeping the platform device as the GPIO chip parent for runtime
PM. This avoids mutating the registered platform device during probe,
preventing re-probe reference leaks and platform_device_set_fwnode()
warnings on software or secondary nodes while remaining backportable to
older stable kernels.

Fixes: 6dbe6c07f94f ("gpio: Propagate firmware node from a parent device")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Link: https://patch.msgid.link/20261202-gpio-arizona-fwnode-fix-v1-1-3899179bf9d1@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

diff --git a/drivers/gpio/gpio-arizona.c b/drivers/gpio/gpio-arizona.c
index 5a6182ad804b..a84360014a16 100644
--- a/drivers/gpio/gpio-arizona.c
+++ b/drivers/gpio/gpio-arizona.c
@@ -153,8 +153,6 @@ static int arizona_gpio_probe(struct platform_device *pdev)
 	struct arizona_gpio *arizona_gpio;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	arizona_gpio = devm_kzalloc_obj(&pdev->dev, *arizona_gpio);
 	if (!arizona_gpio)
 		return -ENOMEM;
@@ -162,6 +160,7 @@ static int arizona_gpio_probe(struct platform_device *pdev)
 	arizona_gpio->arizona = arizona;
 	arizona_gpio->gpio_chip = template_chip;
 	arizona_gpio->gpio_chip.parent = &pdev->dev;
+	arizona_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 
 	switch (arizona->type) {
 	case WM5102:

