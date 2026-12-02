Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220823;
	b=kd8ze/wy8nP1r5RlQI3zz+SZjnoPo31LwDbel6/v4UMsP69x998yKwy24PKvPV6CCDMy
	 /8qx3Lqsgr5zuemOMB7blfGW9o3P5Z2a6T9u/s1ULL7eVzKhpPYgZdZFW3t6jFvrkmNI8
	 jPJdEPsfHIMF193RT7XsdoBbkIoNcPdYPgMajSzZmOQVWzaF6IS1n3TdvCwUniukn8ax2
	 +96hU8Y1UbJFdDmt3K+m2Tv8fC62aWdXpOLCDV+JNKv+su/vIgNa/wsCsaAeq+PuquMb2
	 q0k8Gkh/IOTICKgAzOmPJUBFITk0HKnNdGG7J++uLRAu3KeO1BRaLW2bY5MM1UwkfUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220823;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=a7zZsGxZ6tyf/eqOjtFQc97BvCtYiqpYb7dYoQAWEss=;
	b=GPi5qAUDGReih5jte46pwzvji1vaGumW2hNJNzqUIk74XhDQrM8Lr2Q7L7Lp8v6a9aQX
	 OPw5Av14jNQ/Cf0LhlAfxX6omkLNM76WP3gjZhapdvbDvmB6e8mWZrF8uKhlnPugPE8Fl
	 d3PNdQypptNDDtA0ntyInyeYXeD6BNT4ftsB9QT74d9uDloOgYhpmYlRd49W5DhDDmOO1
	 KsgY+7IGFDQwh4G2mJHT3avT3jeoZwvQCk80IX5/uhYThXyplPajTVeidUXCGfv683I/S
	 C1wHsBOvsGtGyMYkx+88Qqyf9ZBCTD3zhMvbW98Omp1SBGvjMAelWAa0CuJzgXmc8aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dBR7woen;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A27606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dBR7woen
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9343D1F00897;
	Wed,  2 Dec 2026 14:13:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796220823;
	bh=a7zZsGxZ6tyf/eqOjtFQc97BvCtYiqpYb7dYoQAWEss=;
	h=Subject:To:Cc:From:Date;
	b=dBR7woenD8OgzysfTx6ffyc95wc+OiWPSB0LIzgTMK4a8QcNJwr84gZL/hqwYRp1G
	 /QH5uYN36oCpcPyLMpSDzUdJzVx1GDs0eh8dx0xBvlhPWq53shdDQjLKYUOoBycCMb
	 CXMGqoVrQzcKAA1IonrJgkY01gnNqjGw1HZq9qc0=
Subject: FAILED: patch "[PATCH] drm/vc4: Fix firmware reference leak in vc4_hvs_bind()" failed to apply to 6.12-stable tree
To: vulab@iscas.ac.cn,mcanal@igalia.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 13:41:45 +0100
Message-ID: <2026120245-tag-sculptor-57d0@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x af200e91c7b996177aa90981b2f0e794b085d43a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120245-tag-sculptor-57d0@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From af200e91c7b996177aa90981b2f0e794b085d43a Mon Sep 17 00:00:00 2001
From: Wentao Liang <vulab@iscas.ac.cn>
Date: Fri, 6 Nov 2026 09:20:16 +0000
Subject: [PATCH] drm/vc4: Fix firmware reference leak in vc4_hvs_bind()
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The firmware reference taken via rpi_firmware_get() is leaked when
either of the devm_clk_get() calls for the core or display clocks
fails, as both error paths return without releasing it.

Fix it by moving the firmware lookup below the clock lookups, so that
the reference is taken right before the firmware property is read and
released immediately afterwards.  The rpi_firmware_find_node() call
moves with it: the device node reference it returns would otherwise be
leaked by those same error paths.

The candidate was found by our static analysis tooling, and this change
was prepared with assistance from DeepSeek-V4.1-Flash and GPT-6.1-Sol.

Fixes: 2a001ca00ad5 ("drm/vc4: hdmi: Rework hdmi_enable_4kp60 detection code")
Cc: stable@vger.kernel.org
Suggested-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Link: https://patch.msgid.link/20261106092016.2282805-1-vulab@iscas.ac.cn
Signed-off-by: Maíra Canal <mcanal@igalia.com>

diff --git a/drivers/gpu/drm/vc4/vc4_hvs.c b/drivers/gpu/drm/vc4/vc4_hvs.c
index b1fb096858cc..537aaa992129 100644
--- a/drivers/gpu/drm/vc4/vc4_hvs.c
+++ b/drivers/gpu/drm/vc4/vc4_hvs.c
@@ -1677,15 +1677,6 @@ static int vc4_hvs_bind(struct device *dev, struct device *master, void *data)
 		struct device_node *node;
 		unsigned int max_rate;
 
-		node = rpi_firmware_find_node();
-		if (!node)
-			return -EINVAL;
-
-		firmware = rpi_firmware_get(node);
-		of_node_put(node);
-		if (!firmware)
-			return -EPROBE_DEFER;
-
 		hvs->core_clk = devm_clk_get(&pdev->dev,
 					     (vc4->gen >= VC4_GEN_6_C) ? "core" : NULL);
 		if (IS_ERR(hvs->core_clk)) {
@@ -1700,6 +1691,15 @@ static int vc4_hvs_bind(struct device *dev, struct device *master, void *data)
 			return PTR_ERR(hvs->disp_clk);
 		}
 
+		node = rpi_firmware_find_node();
+		if (!node)
+			return -EINVAL;
+
+		firmware = rpi_firmware_get(node);
+		of_node_put(node);
+		if (!firmware)
+			return -EPROBE_DEFER;
+
 		max_rate = rpi_firmware_clk_get_max_rate(firmware,
 							 RPI_FIRMWARE_CORE_CLK_ID);
 		rpi_firmware_put(firmware);

