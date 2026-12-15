Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346424;
	b=LdVnuAXiGzkkKAcibF4A5wGInzPfUekIHDT3wYB37pqvq96+N67dLuFfLt94PRBhltKO
	 GYIVbfLRVCjMgq4Mq/ai4G6ZwNSEQKFd/ZZgXFYLo4wd58nJgmSOoJFm7oO4oLgkgB3c7
	 NlIywOcak63u5/gUdN++sAkFKXiAO3/c4fErSCIpyJ0uGhrJoeFM6DfV/8q+PQ+NswybO
	 ZIjOjOj8wnpYnphYBJK+dQHJJlQ63gdCnKx9Q4vLqX0bDjH1Ns9wOJ1JqscuhSfnKD7Ky
	 masOe60bDsNmEC26NcFPgRwZ/erxbCzgCYR/1xEFG2d2VnDxSQAX284lYcayxaeAtdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346424;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=394JdPUokbg1et9/9QbJthiOPn0JdEagxQCzwCfw7uY=;
	b=MK10HoREmSeiaJfy8CNaG6gDVjzX1XbCfw0xjuHo7viaLgbEQ15GVk4VqhP3nRdH1j8J
	 TseNYBfkz3hst2x3EULxpzCnIyRuH459IYGKpTG2Le0f7sIX+9opg8IFHJPLNK9TQluiu
	 q2oA0H427+t5QXgy5BDnKU0OUzSWJpHXyrFhCPkJmLvYT9u5U2xML+MjsFOB1mWt6c3T5
	 TdSyj0r2Ie2ZmXvdG2MXKn4kTbFGPdaSUOEb9TULk5c77eQUBpRTvTs8a205IKol6pEhX
	 fwXsLRi8+jBkk1uOw+3Xj8JX7ptxppe0O5Y5rGoaYHm8vxXCFdsFRgWB2enc7S0V/cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fU89OBPJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA04606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fU89OBPJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BC361F01566;
	Tue, 15 Dec 2026 14:53:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797346424;
	bh=394JdPUokbg1et9/9QbJthiOPn0JdEagxQCzwCfw7uY=;
	h=Subject:To:Cc:From:Date;
	b=fU89OBPJOqzB8uU0WcG5yHTMS0WGgDy80P0T5pi974wJc1OatRJjxt6BwU9QZOOjh
	 dmYmrvcqPfSJnzEYjcbqFMx0B4J9U+jaEOewk3JrNxsuzETnQWyyIemq9UQ/N6BqJY
	 ab94DyGVlisJlDDya40v9nf0/klrIDuomos2at/A=
Subject: FAILED: patch "[PATCH] gpio: aspeed: Fix potential coprocessor bank map leak" failed to apply to 6.18-stable tree
To: liguangshuo@mail.sdu.edu.cn,bartosz.golaszewski@oss.qualcomm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:51:59 +0100
Message-ID: <2026121559-overture-overnight-8308@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x f18a4698b0124f77549c23600fa5105bac2951f2
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121559-overture-overnight-8308@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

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
 

