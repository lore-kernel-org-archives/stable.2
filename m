Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343750;
	b=3jGMAx7tUkjbSvO4uQnC+00xaan0PwZ01Yp1+GUajYLykdbC5+V3L9fSo+FjMnA3eHp5
	 eIps5n8MHCYubLlAlHIeGV0A+fTQf3DiorVgF1eWygp6E2sWmdI2XVhaRzACNW/xV2Y7j
	 myJhCLhdrB254wg/8/LytgmggKGmpXu+N/1CuY400eZt4G2mhVfkgvnteGsTpB4KjUye5
	 AzLu/QG8QMwBXoFDHdxFH+nYS4N7m2mh3ghhhrmXTaXA/nNtrUm+r5op4m9Z1AYwBySFn
	 gvkkr6l+h4OHE0XMVXK3hPedZ+q/jx/tPqqwzsFnkeCOOYOQyg5GyUMxbMdTMjkenFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343750;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=etcE38L1FItC9j+pGsCJq5MkcoXMYWgYHRfKXG5XAJ4=;
	b=4ErzwyGRs5SxJF+XOmJLC1ZcRTwbMkCtaingPPMNnMi1tPWRw5xkgxHT/nHVWB7W7UlT
	 c5RnS50lp+o1qAu0TSrjiy9WNolhyrG5MrNyKj7RKWHL7ncadb2jiDp6RJ7eQq+TCiNyR
	 w6cNCzaYJO7qZRgWyVAJdjCg3quxPCHHhVqO4PAAzpwixkDJt6zLUmVm1ZBjLT8USgiqD
	 hv8/yJ10Ad2gDE9/es0EuNKbzZr/x8ZNFpDBdjMGlrLenvGMjf16Q0IhPrCB5iYMm8ICE
	 08lEWYuickTNN66AyX7Nk24mSQW21ymI+I7BQJ0PNMRA6Ieq5R7S0aFEHqAam9xeBFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A81+yD1O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F99C606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A81+yD1O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C382A1F01564;
	Tue, 15 Dec 2026 14:09:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797343750;
	bh=etcE38L1FItC9j+pGsCJq5MkcoXMYWgYHRfKXG5XAJ4=;
	h=Subject:To:Cc:From:Date;
	b=A81+yD1OzkR1qSDpgJWG/AaCNB3wh96y+UcFTQOyrmjqf0cKqZZUh2yd3G/emp/SD
	 VZ7h9MLLkZObxGeMGmz/E7fofvo3plLqjF0USFSNI3beFuCnyp8dmrISpN/8D2VUkN
	 LJh+Cq5iUz9iSQ1QLPZVe0OsH7Gf5S+lC4NzSpHQ=
Subject: FAILED: patch "[PATCH] gpio: aspeed: Fix potential coprocessor bank map leak" failed to apply to 6.1-stable tree
To: liguangshuo@mail.sdu.edu.cn,bartosz.golaszewski@oss.qualcomm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:00:28 +0100
Message-ID: <2026121528-animate-trickily-68f0@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x f18a4698b0124f77549c23600fa5105bac2951f2
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121528-animate-trickily-68f0@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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
 

