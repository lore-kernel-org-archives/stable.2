Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343747;
	b=UsTvrInT7owMSyP4KiJTIh+2vKkP5keli2xsFgKBw6X4VaDd5fXMj5Z8lRrjCn67FoJp
	 rp5bZ1FhQU/h9faBmtcIPvv3FfaOqm9YVSuD3GgFAF9YIaL/9BYVZQdxdfE/phQ/rvaKz
	 SM6nCxLA26VhlBRPPv3rNI6n65P+U97kXC7aOBKZuyfW2NPXRGp/nj2ONeCnoroX0jpES
	 6onV37sSYpLgvTXuJxgGIDWERK1aM60yqeMqAWXgWQRLKAQHAHAePecB0O1nAx/lMKaVF
	 aIzTcrLkcbsQN2Iz6EgP3w9pdY2d9eFRaly9/hnKeq92FG8zanq7bGIKdc8CHr/pdGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343747;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nnn3iQZP3hAyXzJiZ3yG/WxsSFMihFKvirrRRRcFfdk=;
	b=3fqbwZll8YernBxsRZEc8EYv9nl6rgR5Y/R9188RQNIMvSrjlJbDtNE9Dgdp1Zi9Z/kT
	 wl3AReuEmDhX2Xf8JmW01l9aPfnfSH7nf7OAW7Dig8L6mOecz4O0/BIFrJqovlNQE2bof
	 ZJlPFmbS0uL4KB1gZ6nx8Far6YDfl9rS7smD/2AMMotauwin7PjIU1Dy2fSlmMkgqbkcv
	 W9l22KZmAKXjN48wnGHOnmYPT+N3QeHs41K+UUmjLr3+EJwIynSMMJOo10BE8f4zBY3SC
	 6HuRZPZWp5+hwxebQz5z6EeZb+kyYTReqG/VSlmamWkSAiNlDJgmsxhTlMtz4Pv+zCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U9eZiA7b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A678C606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U9eZiA7b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF8F11F00936;
	Tue, 15 Dec 2026 14:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797343747;
	bh=nnn3iQZP3hAyXzJiZ3yG/WxsSFMihFKvirrRRRcFfdk=;
	h=Subject:To:Cc:From:Date;
	b=U9eZiA7ba40+j5RWgBK2xfx1MbftFQVEvCcT8buThx1Rn0deIgph2/JuVEuJTzkCK
	 CppsDuCHAkCYn5O/CIGSSz437NvPttMKeLqFfHaFPDVRL9xXPc6vkdEc3WqRpzTGmn
	 bLps5GfM4Hoz6zZsvPMqo5CR/Fp//S/FeyjmNcwo=
Subject: FAILED: patch "[PATCH] gpio: aspeed: Fix potential coprocessor bank map leak" failed to apply to 6.6-stable tree
To: liguangshuo@mail.sdu.edu.cn,bartosz.golaszewski@oss.qualcomm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:00:27 +0100
Message-ID: <2026121527-purchase-yiddish-9ec1@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x f18a4698b0124f77549c23600fa5105bac2951f2
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121527-purchase-yiddish-9ec1@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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
 

