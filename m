Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687728;
	b=sAVPUbQiDoHxyUK04G5NyPVFvt9hEejRbqNMMJlwJsgop/GOA4cia+RnAVswheUJjcWk
	 jn3b4D8mNJohFIJlaWut1QJSfXcOh95/XudItdZEwAYlJb/hJXSg8Je4Xbc7s0/LYHE75
	 0b9DhCBcufQ8QeCIk21xrUmmHXz7cq3BqtKdKiq3oMWPkNtK7MrZN2tIfDzNy5TnsAs7p
	 5ryrFHYNjMGHEYxHmuwll1Z0Thobpn39If+Oidz6vAoxRZRxxpXZ49tSpepJj1pzEocun
	 PsXclhsfo5BlmFoKbGSlNOCk2pXUVWRd4evFEW8K1FCD0FlaWGIwaXoBgV992IKpgFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687728;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ktqy/Vo9Rm4H51/hluE2UxdWT9vTgutjJ8BUw9amVRs=;
	b=ly9x4zD4H0uimNjZ2rdgg0voV+UMHIpu6fVrKgBo63lF9nT4FKrZ0djtPYK3vi1SHeCE
	 ewUGgagchlJ6JTvbrGIZvlRxDLn8YRfR2v7Kyzuc22ty00YTfXZuZnClHa/Zupn1/tkqx
	 pqXSe0DWy50iM3KkL1jT61jV54S7OdSfIZFGFDXoiJH28FKyb8XJiI9oWPrtZP3AvNoT/
	 H6RQOPPzfQPoTP4y90dRCxELwWqYXvxyR7kLgTHwXcRH9YbwtueXFqt9yJD0En85CuxPu
	 LcDv+hqGcf1zMP7zmvD7XRjV+gYX6iBtjLenkToZwA5BMu+341lbJcuR+kTvseD62DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=imrJQkXf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36895606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=imrJQkXf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E2301F000D9;
	Sat, 19 Dec 2026 13:42:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797687728;
	bh=Ktqy/Vo9Rm4H51/hluE2UxdWT9vTgutjJ8BUw9amVRs=;
	h=Subject:To:Cc:From:Date;
	b=imrJQkXfkms4UCbJVf7lMOLhHzRcvRrCIazmBt1irB2jeOQ33tj8gAqtDikjzFCGs
	 4MlP/CpGiwLJ3HmiiTkkpZvrB5jlFYdAIYzYgZGQhJrJCl2ecEwq/CLNBLRWlVEctm
	 MEbqLrydqLYzF+49WAtgSnGqBUiiMwUECU/xb5jk=
Subject: FAILED: patch "[PATCH] hwmon: (adm1029) fix out-of-bounds read of fan_div in" failed to apply to 6.6-stable tree
To: ayushkumar2.0ds@gmail.com,linux@roeck-us.net
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:37:17 +0100
Message-ID: <2026121917-overdue-broadcast-62c0@gregkh>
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
git cherry-pick -x da769950efffad05ea688190a8c9ac920067bb53
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121917-overdue-broadcast-62c0@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From da769950efffad05ea688190a8c9ac920067bb53 Mon Sep 17 00:00:00 2001
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Date: Sat, 12 Dec 2026 01:57:51 +0530
Subject: [PATCH] hwmon: (adm1029) fix out-of-bounds read of fan_div in
 fan_show()

fan1_min and fan2_min are fan_show() attributes with index 2 and 3,
which fan_show() uses for data->fan[], a 4-entry array, and also for
data->fan_div[], which has 2 entries and is the last member of
struct adm1029_data. Every read of fan1_min or fan2_min with a fan
reading other than 0 or 255 reads past the end of the driver's data:

  UBSAN: array-index-out-of-bounds in drivers/hwmon/adm1029.c:175:20
  index 2 is out of range for type 'u8 [2]'

and computes the minimum with whatever follows the struct as its
divisor.

The minimums use the divisor of their fan: take fan_div[] modulo its
size.

Found by running the driver against random register contents with
UBSAN enabled.

Tested with the same change on Linux 6.8 against a simulated chip, with
and without it: UBSAN stays quiet and both minimums are read back. Not
tested on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: cae2caae7825 ("hwmon: New driver for the Analog Devices ADM1029")
Cc: stable@vger.kernel.org
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Link: https://patch.msgid.link/20261211202751.72157-1-ayushkumar2.0ds@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>

diff --git a/drivers/hwmon/adm1029.c b/drivers/hwmon/adm1029.c
index 5602989dfd2f..ad51b9ca80a0 100644
--- a/drivers/hwmon/adm1029.c
+++ b/drivers/hwmon/adm1029.c
@@ -169,17 +169,19 @@ fan_show(struct device *dev, struct device_attribute *devattr, char *buf)
 {
 	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
 	struct adm1029_data *data = adm1029_update_device(dev);
+	/* fan1_min and fan2_min (index 2, 3) use the divisor of fan1 and fan2 */
+	int div = attr->index % ARRAY_SIZE(data->fan_div);
 	u16 val;
 
 	mutex_lock(&data->update_lock);
 	if (data->fan[attr->index] == 0 ||
-	    (data->fan_div[attr->index] & 0xC0) == 0 ||
+	    (data->fan_div[div] & 0xC0) == 0 ||
 	    data->fan[attr->index] == 255) {
 		mutex_unlock(&data->update_lock);
 		return sprintf(buf, "0\n");
 	}
 
-	val = 1880 * 120 / DIV_FROM_REG(data->fan_div[attr->index])
+	val = 1880 * 120 / DIV_FROM_REG(data->fan_div[div])
 	    / data->fan[attr->index];
 	mutex_unlock(&data->update_lock);
 	return sprintf(buf, "%d\n", val);

