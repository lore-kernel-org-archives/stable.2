Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348042;
	b=N95weU42K9gp7wdGRLbe3YZ0SXiPYLlLUBGDY2UZIhk3sM74FyuULtpyKKKTaYABTncR
	 xZzyoBVBI3DfMxmSHjYQslaPywckG/6yoU927x/kkv/3oPGEPxXEaMmLtL0+UYWofQ6EP
	 IU7rrXLSPfZOIGrKq47XK20e9JBD+t1gVi1shu5nnUPnwLk0TCl4wKJMsw9vwpw8niIDt
	 O/GHz++o1e+dRc1nI+Iv8wIZmnvqhSWQWPrBC1CBsLdATOcbZr7MXjkS6AJz17XTho7wb
	 mhdsiWWYlhIeNWbQGzIhObs/W282Eh6TXo8HPD+cBShOeZZ/sa+2/DXUR2l49ciogKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348042;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Bj4avwI/Srdzj3TGOE+dU/KKNUj7VMNIx/0i3DCABVg=;
	b=ZRJ1ZLRbLcyahBxuVo0K1GDm39L+btZ07HfNfMyOHTtRT5FT17kVeXallRoTKgQ5Uckr
	 yAflh55g/uyUjqMPTKGxnxUyh006a1qkPhMkFzHLy6sGrwKsRyudcKlYcS4A4TmWPztNF
	 N7vmFW9dxA75L2x0zPwswsHnJ8CH8BZPNsDMWvF2/DMiLAZgIySm51TYEz/nz0iJXZKCT
	 J0Lj4PLQfrb8+Y5nZibF6X44c8xTL3VciN53eevprkabcA58ZHxnrzHKe0b4QSwL/E+O9
	 U3ANUrINGQwx0JXO6bZ2W15HPYZJo1W5WXIIZ1DZVAmgQl7d8QEDorz9ilzVDohduPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nQECgcou;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C743606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nQECgcou
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0D531F01564;
	Tue, 15 Dec 2026 15:20:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797348042;
	bh=Bj4avwI/Srdzj3TGOE+dU/KKNUj7VMNIx/0i3DCABVg=;
	h=Subject:To:Cc:From:Date;
	b=nQECgcou4jipaMZOZsQ0n6xKETzt2msnE0BfMfEPJeXC2lMwVI3thtO7cNiY30R6I
	 6Mkh9fk/6bbDv45cKda9VL3ZXj58QLfrQATRIpHZG5Dvd0/7uwIsGZUpMuV1UxlfC+
	 7cVf0WsOZRw3xukxIsGPqqHCeyY0kt69/oy/i9dU=
Subject: FAILED: patch "[PATCH] gpio: aspeed: Fix potential coprocessor bank map leak" failed to apply to 7.3-stable tree
To: liguangshuo@mail.sdu.edu.cn,bartosz.golaszewski@oss.qualcomm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:04:01 +0100
Message-ID: <2026121501-debtless-prevent-01ae@gregkh>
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
git cherry-pick -x f18a4698b0124f77549c23600fa5105bac2951f2
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121501-debtless-prevent-01ae@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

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
 

