Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343744;
	b=2MAo79bBa47O7OuHG9Qtm3EO2jEza96B/kyQEPK3X4aYEdF8FRvcw8GSot/NezvXhPjE
	 ePQnzGzSRsU1jAdjDiRyoNe7SER/Lhxe9CnJGITvgfOlhPGW6wSBSiyuVYHqVMYd9RO4k
	 IdsBMYngKMMSPgVF/qwcsHfyt80+hepFYUz7nqfpNgvbJdH5g+mp5nGoVYcV+H9Bm5rSj
	 LbOr5uZzQgvcpUvSBwh63n9QubF/a8KShP946hEBU7//jqH672NBBfpJ1GwfSO4Em2sEM
	 UTE8YfGShB3EJo4zbu5wZ4C/h1HN7a+GctwjuRm25g73qLtuSvod+ri0sO7OJTxshNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343744;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=csjcTFXH+kaTdjhaJYdojW6Hgsnw9N3+LKE15d9/220=;
	b=Djp9641VVmR9GOCHOK3S7CMqJ3BmO+BDC1hxXTaK30BmdZHni7CpLW3PX/Pyjo8Gg0aq
	 aucUzxNOmWF8MZpoZKw0x3nWUnWtknsB4uuukE6i7cqz6VMY9fCOjLSf1ioVAnMsJcNBs
	 CfNUwjlDjJisbeZ4EhbYqXq2inaFiv+aY5y3t9vCHe7VJMYZuuZt44e8331+no7hlUVzj
	 9FOynPd8W/PutypGW49ckGqxSxFNJdElye0TgwmXVBF0TiHCpAhkaivf1J2VyimYhGJfM
	 zDzha3cNoDMGOCoZsLvA4CURixu0kYVZBCYaixKgAJd4JSUsATm0lXksdC5GPfkOSig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NjnBRUc1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B56E5606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NjnBRUc1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD2581F01569;
	Tue, 15 Dec 2026 14:09:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797343744;
	bh=csjcTFXH+kaTdjhaJYdojW6Hgsnw9N3+LKE15d9/220=;
	h=Subject:To:Cc:From:Date;
	b=NjnBRUc10OKPFpVNYOrrJz0gPnntwGe+YjAri2Roz8GM3MioihQDkcd85lAXPMffY
	 qebn8VvQ9hypR89blSbYgy9ajNjGPAfZUndp7eN9U/j/FnwSG/RC4m0BQ8+MdEXCvk
	 f/tBMPmwMa87WW42n8kJ+x8p3haA8L6RNwGoAEAU=
Subject: FAILED: patch "[PATCH] gpio: aspeed: Fix potential coprocessor bank map leak" failed to apply to 6.12-stable tree
To: liguangshuo@mail.sdu.edu.cn,bartosz.golaszewski@oss.qualcomm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:00:26 +0100
Message-ID: <2026121526-singular-overvalue-c2cb@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x f18a4698b0124f77549c23600fa5105bac2951f2
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121526-singular-overvalue-c2cb@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From f18a4698b0124f77549c23600fa5105bac2951f2 Mon Sep 17 00:00:00 2001
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Date: Tue, 24 Nov 2026 21:58:32 +0800
Subject: [PATCH] gpio: aspeed: Fix potential coprocessor bank map leak

The coprocessor bank map is allocated lazily but is never freed when
the GPIO controller is removed. Its only owner is the device-managed
GPIO private data.

Allocate the map with the controller's managed resources before
registering the GPIO chip, so chip removal finishes before the map
is freed. Round up the bank count to cover a partial last bank.

This issue was found by our static analysis tool under development.

Fixes: a7ca13826e47 ("gpio: aspeed: Add interfaces for co-processor to grab GPIOs")
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Link: https://patch.msgid.link/20261124135833.2275409-1-liguangshuo@mail.sdu.edu.cn
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

diff --git a/drivers/gpio/gpio-aspeed.c b/drivers/gpio/gpio-aspeed.c
index 45e90ebaf078..8f66be7ff9b5 100644
--- a/drivers/gpio/gpio-aspeed.c
+++ b/drivers/gpio/gpio-aspeed.c
@@ -944,10 +944,6 @@ int aspeed_gpio_copro_grab_gpio(struct gpio_desc *desc,
 	if (!aspeed_gpio_support_copro(gpio))
 		return -EOPNOTSUPP;
 
-	if (!gpio->cf_copro_bankmap)
-		gpio->cf_copro_bankmap = kzalloc(gpio->chip.ngpio >> 3, GFP_KERNEL);
-	if (!gpio->cf_copro_bankmap)
-		return -ENOMEM;
 	if (offset < 0 || offset > gpio->chip.ngpio)
 		return -EINVAL;
 	bindex = offset >> 3;
@@ -1381,6 +1377,14 @@ static int aspeed_gpio_probe(struct platform_device *pdev)
 				gpio->config->llops->reg_bank_get(gpio, (i << 5), reg_rdata);
 	}
 
+	if (aspeed_gpio_support_copro(gpio)) {
+		gpio->cf_copro_bankmap = devm_kzalloc_objs(gpio->dev,
+							   *gpio->cf_copro_bankmap,
+							   DIV_ROUND_UP(gpio->chip.ngpio, 8));
+		if (!gpio->cf_copro_bankmap)
+			return -ENOMEM;
+	}
+
 	if (gpio->config->llops->privilege_init)
 		gpio->config->llops->privilege_init(gpio);
 

