Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343765;
	b=luKf1C74jVqo+ts+n0hmSYy6+vsP1fDLOXF+FaZuWs97mM2FtnbRTKj2f/7I8XkFeNQf
	 PNW1GFtP46Z4hYqEnx+Hm67v0uHhMi8zBZpOU6P+d+oeY65CttZeGnLQlmR0VyJ791X4o
	 jpHYu+QauIN0oM0U4GsnMF40+yZaA3Eyu781hYLP3H3X/nHVuLdL+aGI4UyJqyzL2gdVZ
	 RCzKOGI48j7lqG0I51Q+qPen6ChK1rOelTd8GPM++ZiNTeIllEvO8F0QYohET6//Bmkpl
	 tl3I2vGmqRyggipDbKxrguA3YfUWDbm9taGP3bF0PT5of/IOBGaapdro9/2LRSHRS3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343765;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=krrn7SY506wCrG/qNiluieUJ/sVJGQ4gni8Kq5ijZjQ=;
	b=szEyM9ABi9jf106FEZbj6zUoF3rWNjK8uAqzzIUl9+GatW2Rbo5c2XH8a3ldZ8KjppjH
	 E9EROh95wLgdOHI36bVD5kKqzVKlx1c0d/rxOw6D9PXQ//5g626I4nTiXRYXTrjrhn7/7
	 yfCFBzyRC3o4R833evXc8ydnx3xOpg+QXSX2NsauawOhfpDuFYAJmoLDUZ72jt83IqgKc
	 aq6eHeOuiufUJxbLrDE3cdeFsGrkm8yLHHVMUBpuIEIN/1MPrFc6HV60X0iNXJNZ5Rf36
	 TACyp4EwwIqO8HRFc5/xe1Az3J7F+lhVhbWRolfezFbGB6zLgfGfBzp3FUtQeWTuEKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bnZ24Xaw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41946606A327
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bnZ24Xaw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 904BE1F01565;
	Tue, 15 Dec 2026 14:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797343765;
	bh=krrn7SY506wCrG/qNiluieUJ/sVJGQ4gni8Kq5ijZjQ=;
	h=Subject:To:Cc:From:Date;
	b=bnZ24Xaw53PRNRUlBplMm7U4p1SKh8WfebjkuyrcFc2mSmCzT0TPV8YRw2gtIMjRm
	 iNon8E86r/GHXZIh2WX4nRwxsh2f27E3cjHUFpIeNd4MleuFF6wTdLQNmIjUebbQqb
	 eDhxvzNzvGCYKp/V4hGOShzwzus7Uq7Q9gOT8q2E=
Subject: FAILED: patch "[PATCH] gpio: cdev: fix memory leak in lineinfo_changed_notify" failed to apply to 6.12-stable tree
To: l1za0.sec@gmail.com,bartosz.golaszewski@oss.qualcomm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:03:07 +0100
Message-ID: <2026121507-hypnotize-defensive-747d@gregkh>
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
git cherry-pick -x b7ec917b515d0d3cdafc248d7b823b408ee1181c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121507-hypnotize-defensive-747d@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From b7ec917b515d0d3cdafc248d7b823b408ee1181c Mon Sep 17 00:00:00 2001
From: Haocheng Yu <l1za0.sec@gmail.com>
Date: Thu, 26 Nov 2026 20:47:51 +0800
Subject: [PATCH] gpio: cdev: fix memory leak in lineinfo_changed_notify

Commit 1feb5d39b05a ("gpio: cdev: fix kernel stack leak to
user-space in error path") made gpio_desc_to_lineinfo() return an error
when the GPIO chip guard cannot be acquired, introducing a new error
path in lineinfo_changed_notify().

This error path can be reached when a watched line changes state while
its GPIO chip is being removed. The state-change path may decide to
emit a notification while the chip is still present, but before
gpio_desc_to_lineinfo() enters its own SRCU read-side critical section,
gpiochip_remove() may clear gdev->chip. The newly acquired chip guard
then observes a NULL chip and gpio_desc_to_lineinfo() returns -ENODEV.
Driver unbind, hot-unplug, or device-tree overlay removal can create
this race with line request, release, or configuration changes.

At this point lineinfo_changed_notify() drops the file reference and
returns, but it neither frees the newly allocated notification context
nor queues the work that normally takes ownership of and frees it.

Free the context before returning to avoid leaking it whenever the race
is hit.

Fixes: 1feb5d39b05a ("gpio: cdev: fix kernel stack leak to user-space in error path")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
Link: https://patch.msgid.link/20261126124751.3184158-1-l1za0.sec@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

diff --git a/drivers/gpio/gpiolib-cdev.c b/drivers/gpio/gpiolib-cdev.c
index ceecce572a52..17b6285acb68 100644
--- a/drivers/gpio/gpiolib-cdev.c
+++ b/drivers/gpio/gpiolib-cdev.c
@@ -2605,6 +2605,7 @@ static int lineinfo_changed_notify(struct notifier_block *nb,
 	ret = gpio_desc_to_lineinfo(desc, &ctx->chg.info, true);
 	if (ret) {
 		fput(fp);
+		kfree(ctx);
 		return NOTIFY_DONE;
 	}
 

