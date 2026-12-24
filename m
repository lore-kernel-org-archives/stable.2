Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798124193;
	b=5Eja3dzGA/zdtap000+10KnZFvo08CNSMFKOPCu4goPJyRJLNj7AUcd30mgjqWiBbTLl
	 xEu2LsTzNz6trSXpQiU/vO10TLMx/xmRzJakmIzk02SzpCn89tA5e8mhxrqdBwMno7tA8
	 1upZzuDaJPJOrEAYXzIK4uqZK+OiVY0+58H4culsrCzuw/FpmJuYJVPZfA2uoRvm3hgF+
	 dvTtvEK6nVPDWJku+G1719L/huOyj9iZzUKjp15fNRELtxIZkZlEOL24bmN3vU59S2T08
	 /H0I4AiJ8zGugr+8bEWsA5he1cUuMxEmWP4q7GfFy5ROd7VQPT0GjKWvU2/FIwRKsDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=NRYzr5gxrXTskK/sHeje9xb9fR10fNihNUknH6QlGZo=;
	b=yIe1OxzKJ7Rcl47js7U5oetvW0YysH5ib+4q53UMbzzsKB6gWjuFkZn18F/D2oi6R+vX
	 pwiZJwhl7XIoTbfpKu60VkRS0/PV1qpwsacYzGLSX9Rk542frFpiDii0X55L7cvHDSDlc
	 ePk1kut+tVw5nCmzpJucurfLcIw9uKeMy+pOVyLOjfMTCfxW0oFmR2DcD6R9JNJY/P845
	 a1FKdQe4nibU3MZH/3NPGU3f+irsGT4Z2rU/8OauSJO76bEc48ivRy7efR5B+eY6HPyt9
	 WC3xpKuLq+od1X02NqOEiLsSQaPrhWHNFoj+X+wZ+Mqi2sWSV9P6xmM73ELs/9SovTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQ8Zq6ZV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE20D606A320
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 14:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE20D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQ8Zq6ZV
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3c29300ebadso21773551fa.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 06:56:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798124191; cv=none;
        d=google.com; s=arc-20260327;
        b=Y/lnY4K7+kFOBPJoFhpQJyjB8kzJX5MVqfiVuGfLYYaI2K7kxmdBDOeZMnWlbNlz24
         fBhtoqnUUaeJg3cYgH06Qk+9vxwpbiU43ZorD9WSOycjUuZkuFuajAc/7Nk6N/T7Sm84
         qH5TKLvquo7O6QzZje5CUzNTV6ne0nBM+/fNSEpsPWYZZCp4yFeH000e39UTIlz+TvkQ
         hxDyVHLTeR00APcpLf/G1ec2GIWUfwGyUbY/o7pSdUFDEDBbrlP/9Ilbhwa9AfwY60CU
         cI9vWuKmelU6F/j5D8svpOT8XPJdZT4WCpntS13dP1J7JYTsbjQuZmSWSwPTmoa0IhiO
         ZbeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=NRYzr5gxrXTskK/sHeje9xb9fR10fNihNUknH6QlGZo=;
        fh=XZlsC/1bSIXry/nSwUDzfWTtFWywKFN911FzEkFsBjs=;
        b=cP9d3Y65pr2vw6Zesf3xwg5hKV5EdZcIVORjUq3gr3ubpE3mWkVAZsw7QMXovmpoVM
         EGKiGmwbCX5EDoK6iFR8n0kS1oQMXM32zSklQm98+LtIUlUABU+IFTvO3ADIvCz6hO2E
         GWUGPFhW5wHe/QPCfyKR8Hq8bdazhonv2DOW4cZ5W45Qg3UCLi5dW1qsbsSARGRRAzJ4
         rkqaui7JP3Ms1Unk6/+DA0CYT8axcz3wfOAAZCfSTPrhIF2kCAx9SwexqfWAMkyFoojL
         xSVNeIhgzXC5zmQNwB9cjECn+A5cOFOC/uEBN5ewV2x2D8Dc9kK4MuEPxz7UdY6GBDby
         bigQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124191; x=1798728991; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NRYzr5gxrXTskK/sHeje9xb9fR10fNihNUknH6QlGZo=;
        b=JQ8Zq6ZVq0SdII0TrGiFskG4bGz+wZpfecSxTow3pZe99PLMCX4cc5pDhLuV04pIEk
         rzjBCTdBUv/LhXPit12tsP/kbGsX0ORKPSq9x3Jbo7RlHWX15x9fWAv48wZ2IqZeI1tj
         UZTFPDXgihZpFnj2TOmKXufQxrc/9Lj94kNZmLzfvmHIJsmUQUH09+0bjzlveF+7wv2g
         /Vcms05PhrLnWPCTbApkwYCf7p8YW2FiSMaveYigi63pwj1biGpPjkIFF7jnVI0faN+s
         ELWTEYFuLw+J7PTjwA/AukfLvZAkpto1f4GfbyjOG9+Lp5olCglqxZBf2VGTt4L3AOpZ
         6iqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124191; x=1798728991;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NRYzr5gxrXTskK/sHeje9xb9fR10fNihNUknH6QlGZo=;
        b=x9OFeoNjIxHFZghLzZVavfveLm6tqcDx9r2zYhIeRMXbI/KMPyDhkK/vS6mbUF37xh
         +UWTdP25EJ4rbxt70HOKxZzmFOaDPrQbqLEvJHSs2+CwbfqoGG/AfwNlS1DLPN+JOfIY
         6ozrEvOU8GuYW+Apib6MOhZLNRaxsa8mNnuJSnoN4Pfj+oJvRtRoUT2Uk/4MN+pLwkch
         bJFYsAnunjqeiVSDkw7PV2xNtAziezWh8wAeEMTSH5lCMi2mv14YFjWMD711DKFD7Yp2
         xlOW8zDbJaaQ+vVpWdVHslt4Kte0MEB9WTeokq4A2q+BkAjMlpjIIGIRErRJnu+JzmTh
         NCJg==
X-Forwarded-Encrypted: i=1; AL+hErGtvpaw6egt7NEWDtAiBaYFDzZWqKPjOwRZwVoRq/Ux1/dJhADxPeW3u9z02s9DODaBIq2ALAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF29eGaV/Rs2HjhQisOO+uET8ERv9+jryX5A54hQAwuiJZXkIGs
	qhcU+RcQ6kEcsU5m75YcB44OUjiQp8FVY3C7+TGm++lx2wx0aIWPkzSpytTijEEYWcvt7zer0XT
	U5oY9FgD7geQWyykkPgdFxCAWN1W0RugcqvtX
X-Gm-Gg: AZFdTZdUukwNS34pxZKlR0Y8VbrZW9XmvRFFfoBSFXzge/ge7WfRhvRsWX1Dcn8WvO8
	nbILf1YWNGPoTcHZhSOmIe4BhsThy7afd5PmVNsgKkMVFByRGamsRjTXYTgX0vGCr02Sv3MpnyJ
	yryPeQk5A8NDNgc4GUsPfm0Kr811REq2SBr0ZSir2Nd3S65paB/+9atGhC/zjRekZasdnxE2zSf
	nJEqZg6p7jWQhzqAoarkftBXiYgru1wbbRpewkcybH6xVxnF4Wn6gyslt/B86vVK7uD+GhgbeSc
	yzQXmxFIIR3i0dU3hPbmS1aoy7UZV2dhjQlTQvUaAXloe2k18cHdg2M6/CW8f+apN2aRpiW4q3T
	s7pTg/ylTzHXHfTx5Hro5GAw6PrvpDHtqKeNDS5ZPj0H4f0ZBbMuAgECPiA==
X-Received: by 2002:a05:651c:2106:b0:3bc:cff7:2e8f with SMTP id
 38308e7fff4ca-3c25367e384mr23119851fa.9.1798124190811; Thu, 24 Dec 2026
 06:56:30 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 09:56:30 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 14:56:05 +0000
From: "#" <andrey.vd@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:56:30 -0500
X-Gm-Features: Aa3M54ojbqp_i1lMrpIzQ9d7j0oa9M7KZraUQjy1SOQvVxc0rNThgozbQgJQyps
Message-ID: <CAH5G9bCRmYMA0jY1VQhjWw=K5yW33NRJkvViuZyJ0feXJqO7SA@mail.gmail.com>
Subject: [PATCH] leds: trigger: netdev: restrict notifier to init_net
To: lee@kernel.org, pavel@kernel.org
Cc: griffin@kroah.com, linux-leds@vger.kernel.org, netdev@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Andrey Vdovicenko <andrey.vd@gmail.com>

set_device_name() resolves the monitored interface exclusively in
&init_net via dev_get_by_name(&init_net, device_name), but
netdev_trig_activate() registers a global netdevice notifier that
receives events from all network namespaces.

When a container runtime (e.g. Podman, Docker, LXC) or `ip netns`
creates a virtual interface inside a non-init namespace whose name
matches a monitored host interface (commonly "eth0"), the NETDEV_REGISTER
or NETDEV_CHANGENAME event matches trigger_data->device_name and
replaces trigger_data->net_dev with the container's interface.

This breaks hardware-offloaded LED validation (validate_net_dev()),
overwrites supported_link_modes so link speed sysfs attributes
disappear, and when the container stops, NETDEV_UNREGISTER clears
trigger_data->net_dev to NULL, leaving the host LED permanently off
until device_name is rewritten.

Use register_netdevice_notifier_net(&init_net, ...) and
unregister_netdevice_notifier_net(&init_net, ...) so the trigger only
receives events for devices in init_net, matching the existing
dev_get_by_name(&init_net, ...) lookup and avoiding unnecessary
notifier callbacks for container namespaces.

When a monitored device is moved out of init_net into another
namespace via dev_change_net_namespace(), the kernel emits
NETDEV_UNREGISTER in the old namespace (init_net) before moving it, so
trigger_data->net_dev is still released cleanly.

Cc: stable@vger.kernel.org
Fixes: 06f502f57d0d ("leds: trigger: Introduce a NETDEV trigger")
Signed-off-by: Andrey Vdovicenko <andrey.vd@gmail.com>
---
 drivers/leds/trigger/ledtrig-netdev.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/leds/trigger/ledtrig-netdev.c
b/drivers/leds/trigger/ledtrig-netdev.c
index 5b01324..e93acf7 100644
--- a/drivers/leds/trigger/ledtrig-netdev.c
+++ b/drivers/leds/trigger/ledtrig-netdev.c
@@ -775,7 +775,7 @@ static int netdev_trig_activate(struct
led_classdev *led_cdev)

 	led_set_trigger_data(led_cdev, trigger_data);

-	rc = register_netdevice_notifier(&trigger_data->notifier);
+	rc = register_netdevice_notifier_net(&init_net, &trigger_data->notifier);
 	if (rc)
 		kfree(trigger_data);

@@ -786,7 +786,7 @@ static void netdev_trig_deactivate(struct
led_classdev *led_cdev)
 {
 	struct led_netdev_data *trigger_data = led_get_trigger_data(led_cdev);

-	unregister_netdevice_notifier(&trigger_data->notifier);
+	unregister_netdevice_notifier_net(&init_net, &trigger_data->notifier);

 	cancel_delayed_work_sync(&trigger_data->work);

-- 
2.56.1.windows.2
