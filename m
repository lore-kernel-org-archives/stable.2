Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796276226;
	b=eAsPaYmufqfVLZhyWqlDWiVT3wC4ktXYmD8BUFc/u2NabkP3EA9HmcJDf1nBYFQ42w8r
	 Ijob9wx3FyQeXx7AnBzU+kDn/HbX8wq46qSu/5+ufW+E/h8m6BXo0bdCbB/2KtPadmszC
	 My59v7F5X1MC9qzxXt6bVIhLdwKAV5Ooyef4Sivz+c0hxokUCRhMAq8byCrJzmw8XJlW5
	 Q+qna6cI1e83uI7uQGKjKIPpMPq4dYORgHO6dIAezHwNDWui9pqOnCq5LADrObvDDCzAF
	 C0yNiDdq7148a+Jp+vfWxBddmzIvVvqj1uhwwErKHSj2HxovDWN7LjKo7K/WkXiBz5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276226;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TXHzx+BlMzpfngbQZBKKbQvA4lPMyK/msKqZhd80AT8=;
	b=wqNF0qlsIHifkkoleWguxq8WG5fDCR7h7swZfeeUCaN1q7sFFCcwK5+3+6Bcdt221uVL
	 alxjjeZyMX314Ci7tM3eAIyfjtclECJdlQKKNcQMDtXKCcxXmCoyRenW2d+Xmfn87Xu1/
	 PyteHN+EO9KUyh6yF+thB2Q3PbC0LksufV8QC7y2SV+9znwPwJF2NEJ6NWvDALq71xbSc
	 2cehJV4NzE58kocjfw6l9M6+rwAyoWI8rIZqECuoMg+XwXrguUKLezaIwtVrdZbSyRbbU
	 +b27tHWj83Vp1iFkgvd8IThK0I1nVVJtVNkxNzl6xlVEAHIUiJx7vfZhydYwa1Tq96Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zEh2UL62;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC27606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 05:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zEh2UL62
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 947431F00896;
	Thu,  3 Dec 2026 05:37:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796276226;
	bh=TXHzx+BlMzpfngbQZBKKbQvA4lPMyK/msKqZhd80AT8=;
	h=Subject:To:Cc:From:Date;
	b=zEh2UL62CIzdcMZhWBtx5uNYYInl7k56XlgheGxiGH8yUgDBSJrh+jhBWv0smxXyT
	 1yBTzqnzdlDzkaKRWTAtW74AmqI2kHOQmEtn+CTZrZayX/ioJGdZ9x1VK+xTy5V2RE
	 gtXUs6fAHKdBe7gHBfRt8imIQV2uf6o589+CjRow=
Subject: FAILED: patch "[PATCH] hwmon: (dell-smm) Reject a fan_max that the BIOS cannot take" failed to apply to 6.6-stable tree
To: rosenp@gmail.com,linux@roeck-us.net
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 03 Dec 2026 06:36:38 +0100
Message-ID: <2026120338-primal-sublevel-2691@gregkh>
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
git cherry-pick -x 69624d7d821ec7d3f9801e86acf555a8edc82f99
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120338-primal-sublevel-2691@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 69624d7d821ec7d3f9801e86acf555a8edc82f99 Mon Sep 17 00:00:00 2001
From: Rosen Penev <rosenp@gmail.com>
Date: Fri, 13 Nov 2026 22:20:23 -0800
Subject: [PATCH] hwmon: (dell-smm) Reject a fan_max that the BIOS cannot take

The fan_max module parameter is used without any range check, unlike
fan_mult. dell_smm_init_hwmon() allocates the nominal speed table with

	devm_kmalloc_array(dev, data->i8k_fan_max + 1, ...)

and fan_max=4294967295 wraps the count to 0. devm_kmalloc() then
returns ZERO_SIZE_PTR, which the first successful nominal speed call
writes through.

Values above 255 are also meaningless: the fan state is passed to the
BIOS as fan | (speed << 8), so the higher bits end up in other parts of
the request. Large values that do not wrap still cost one SMM call per
state and fan while probing.

Fail probing if the maximum fan state does not fit in a byte, like the
existing check for fan_mult.

Fixes: 81474fc2fae9 ("i8k: Add support for configurable maximum fan speed value")
cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Link: https://patch.msgid.link/6d3b86acf6713e9286e60ecf788582e840946238.1794633179.git.rosenp@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>

diff --git a/drivers/hwmon/dell-smm-hwmon.c b/drivers/hwmon/dell-smm-hwmon.c
index 5ec487843faa..47c06376aa52 100644
--- a/drivers/hwmon/dell-smm-hwmon.c
+++ b/drivers/hwmon/dell-smm-hwmon.c
@@ -1248,6 +1248,12 @@ static int dell_smm_init_data(struct device *dev, const struct dell_smm_ops *ops
 		return -EINVAL;
 	}
 	data->i8k_fan_max = fan_max ? : I8K_FAN_HIGH;
+	/* The BIOS takes the fan state in a single byte */
+	if (data->i8k_fan_max > U8_MAX) {
+		dev_err(dev, "maximum fan state %u is too large (max %u)\n",
+			data->i8k_fan_max, U8_MAX);
+		return -EINVAL;
+	}
 	data->i8k_pwm_mult = DIV_ROUND_UP(255, data->i8k_fan_max);
 
 	return 0;

