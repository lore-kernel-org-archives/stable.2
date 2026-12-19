Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688406;
	b=Uo7x7YhkMN3s1AfETJRvaAq/5XsrVPE3Ff5/sDDQC6LCo0q1hBuwRCWOM58BdgJ2jvKZ
	 l9Ct05keVrqb30FrmPDfG44k56AdDqPirgD6JwW8VbRXriIWRbr8TPZkoYJQHdTXBogWK
	 ZrR2D9Pz46Krv1q0xt0gSRDg0Xypdq2dbDujiNHhhhIcrxTGx7fZmaaqvNT8RQmsHu3LH
	 4m0kUc/hWRvDiBIWRS6bW95i1BtyOjb0k3S0G9ENtJQVWJ533VHfX8svxciG6D9ww8KKV
	 BP3pUH+qpLviCo3jJUKSL+irJN/YHzPG7TfJB8VfVmDzawBs58qOEpjFTEteVqrYoNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688406;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KFknjI0Tg81ZWp+YmdPJVxFFCrNsLU8fpF43B5CY5vs=;
	b=Lpf+bBNnA6GCWmX3oJQji5bYiBA9rErt3z+tXqiTWCk/QQE+wlKLbizzU1WjtAoMGiyF
	 1Ag+ATcx9tQ+0OKFPZ3XemjxmIgA0Vu8v+JeTLrdZ67+RMeH17sLM/rAH6EFfLyyWqXyl
	 imlwKM8wQObwFfjWmpLDIMgUyMiNW909RAtUg9ed4JrPa5tkYLyjuh66EHGRCcMSakcfu
	 +8OGDhMHLdp2p0Dv5QvOxb3s//lW69rmZqGU64u2S4VSZyQshSfSCieuQlqxznmuVBeP6
	 AyE6Vo9AmOMZCW7YBmhaGmTJjzGTYeRy6IHDUoFAU3l83GT/8MQjMN8E1yP8cX7/33Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v4dITtBv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73021606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v4dITtBv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1300D1F000D9;
	Sat, 19 Dec 2026 13:53:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797688406;
	bh=KFknjI0Tg81ZWp+YmdPJVxFFCrNsLU8fpF43B5CY5vs=;
	h=Subject:To:Cc:From:Date;
	b=v4dITtBvoCJbnhJwad5zOXADorVafXjewjYj13mbHNx7HMkviO2ipt+4+7vOSjAY9
	 5HWMwe0kyIRSOSqN0mW/X9sKdaFfG3rkw88WCehuGgaA4HxNNg0NkP7hoQeqG/Sgrs
	 KH3PfN6JCiRKDrt4O3A3IeyCdL5A0a+B9buulFEE=
Subject: FAILED: patch "[PATCH] hwmon: (max6639) Fix NULL pointer dereference in" failed to apply to 6.1-stable tree
To: nemu1.2500.o.o@gmail.com,linux@roeck-us.net
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:40:58 +0100
Message-ID: <2026121958-payphone-nappy-08e1@gregkh>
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
git cherry-pick -x 4ed2256743af12f2f2912ab38e633c01078889ac
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121958-payphone-nappy-08e1@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 4ed2256743af12f2f2912ab38e633c01078889ac Mon Sep 17 00:00:00 2001
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Date: Tue, 15 Dec 2026 21:48:06 +0900
Subject: [PATCH] hwmon: (max6639) Fix NULL pointer dereference in
 suspend/resume

The suspend and resume callbacks get their data from the driver data of
the I2C client, but the driver never sets it. Registering the hwmon
device only sets the driver data of the hwmon class device. Both
callbacks therefore dereference a NULL pointer.

Set the client data in probe.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message.
The Sashiko AI review had reported the same problem before.

Fixes: 4e2271ea2751 ("hwmon: (max6639) Add regulator support")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20260905134840.424E51F00A3D@smtp.kernel.org
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
Link: https://patch.msgid.link/20261215-hwmon-max6639-suspend-v1-1-a5c282e3a844@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>

diff --git a/drivers/hwmon/max6639.c b/drivers/hwmon/max6639.c
index 9858ac2d2a1d..a32e0722b27b 100644
--- a/drivers/hwmon/max6639.c
+++ b/drivers/hwmon/max6639.c
@@ -710,6 +710,8 @@ static int max6639_probe(struct i2c_client *client)
 	if (!data)
 		return -ENOMEM;
 
+	i2c_set_clientdata(client, data);
+
 	data->regmap = devm_regmap_init_i2c(client, &max6639_regmap_config);
 	if (IS_ERR(data->regmap))
 		return dev_err_probe(dev,

