Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407974;
	b=q8iA7ySlDq9eot3BQ8LeNyephCBvSYtjSt5WZKFwPqvsOEO6Wjma6samNZcbT9x9CsTW
	 /z3eXXhgGHtvDldC3Y9QU3qIrID/E3rR2RIjMHBwusL1CnEUhgNfntuVhf/IDTsf8Gibw
	 S6OtQiAUJzG/qdOixZ94IkLmcamdvpukNFeeYtQZw5F1Kb865hcucIAfxbYiQzwAnZd69
	 NZsSABn1vxaY6ziUMpd7k5WYY+/csjhSxdamZOLK3BtS6491QDd1mv4Mo5Kj0+4/nBuH/
	 5Dh4JUi6QYsynwZCleuWr+/bZH1QbD996HWJaKpNI/XccmNY4q4xmFosMc2tJaxZTMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407974;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=city9V3H8uZzxHLwUaz/+n0UMwUn+YD8YjLIzf6JXkQ=;
	b=ifLbIJd3vRnEHwBR3RFIBICm+v/pGChMHTpp63NncQ2r9bH1ud26WQGVr3sfaK34u/eh
	 1Pw3bfOMsldKrv4KyQZ/IZhV6gWT1OxUcSzNBFGENT/8oFi5YanaDBW7k/0ABQqJQfLHU
	 UK3Dayxr8XkW+WnXe6GodPr13fkIGeMtgfljFHMw198caOL7rgF/4gwRA/l1ukzXw0LZb
	 GgXbpgdIA5NrwRyHiCIBBf/14VSOFrrso3Y+wtPzEQ9P4COcqVTRFEbiwTNweYo3zPgoJ
	 9qzStGntc1Ly3UIPoRZp1W92N0h+gAXOQBaSFlpq+nf9csD40e6LQprrnTQ/FNhh8FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1XpgYwhI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F4F606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1XpgYwhI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3D181F00936;
	Wed, 16 Dec 2026 07:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797407974;
	bh=city9V3H8uZzxHLwUaz/+n0UMwUn+YD8YjLIzf6JXkQ=;
	h=Subject:To:Cc:From:Date;
	b=1XpgYwhICrWVJ5jU+D9S/xS8kfHEUER1uEP0EaNpmlED8wplFto8Vrgg1HD8C2dpa
	 zBXIQUOT1zCMYmuxw4kJJhqFuMhvOOFs1Lyc4u37dd0PhTilfyQ3qa3k0CUliUy0AF
	 EzePUVjy6ZJ1/FfWXDxbG7ZklFMtux2V/3gh3iH8=
Subject: FAILED: patch "[PATCH] Input: raydium_i2c_ts - validate report parameters" failed to apply to 6.1-stable tree
To: pooyan.azadparvar@gmail.com,dmitry.torokhov@gmail.com,meatuni001@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 08:56:09 +0100
Message-ID: <2026121609-robin-squid-9403@gregkh>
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
git cherry-pick -x 47d15cbc6b0d602f237108e415f15e57640fb7c7
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121609-robin-squid-9403@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 47d15cbc6b0d602f237108e415f15e57640fb7c7 Mon Sep 17 00:00:00 2001
From: Pooyan Azad <pooyan.azadparvar@gmail.com>
Date: Mon, 28 Sep 2026 18:26:16 +0200
Subject: [PATCH] Input: raydium_i2c_ts - validate report parameters

The controller supplies packet and per-contact sizes used to allocate and
parse touch reports. The driver trusts these values without validation.

A packet size smaller than the two-byte checksum makes report_size wrap,
allowing the IRQ handler to read beyond the report buffer. A zero or
undersized contact size can cause a divide by zero or make the contact
parser read beyond a record.

Validate both sizes before publishing them, and reject reports that
describe more contacts than the input device has slots. Return main
firmware query errors from initialization as well; otherwise rejecting
invalid parameters would not stop probe or firmware update.

Fixes: 48a2b783483b ("Input: add Raydium I2C touchscreen driver")
Cc: stable@vger.kernel.org
Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
Signed-off-by: Pooyan Azad <pooyan.azadparvar@gmail.com>
Link: https://patch.msgid.link/26ac42dd18a98c4928cbe7f6b6adb4b396be4c8e.1790612085.git.pooyan.azadparvar@gmail.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>

diff --git a/drivers/input/touchscreen/raydium_i2c_ts.c b/drivers/input/touchscreen/raydium_i2c_ts.c
index d046eba4b12d..68ada037f694 100644
--- a/drivers/input/touchscreen/raydium_i2c_ts.c
+++ b/drivers/input/touchscreen/raydium_i2c_ts.c
@@ -21,6 +21,7 @@
 #include <linux/interrupt.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/overflow.h>
 #include <linux/pm_wakeirq.h>
 #include <linux/regulator/consumer.h>
 #include <linux/slab.h>
@@ -64,6 +65,7 @@
 #define RM_CONTACT_PRESSURE_POS	5
 #define RM_CONTACT_WIDTH_X_POS	6
 #define RM_CONTACT_WIDTH_Y_POS	7
+#define RM_MIN_CONTACT_SIZE	(RM_CONTACT_WIDTH_Y_POS + 1)
 
 /* Bootloader relative info */
 #define RM_BL_WRT_CMD_SIZE	3	/* bl flash wrt cmd size */
@@ -332,6 +334,7 @@ static int raydium_i2c_query_ts_info(struct raydium_data *ts)
 	struct i2c_client *client = ts->client;
 	struct raydium_data_info data_info;
 	__le32 query_bank_addr;
+	u8 report_size;
 
 	int error, retry_cnt;
 
@@ -341,6 +344,17 @@ static int raydium_i2c_query_ts_info(struct raydium_data *ts)
 		if (error)
 			continue;
 
+		if (check_sub_overflow(data_info.pkg_size, RM_PACKET_CRC_SIZE,
+				       &report_size) ||
+		    data_info.tp_info_size < RM_MIN_CONTACT_SIZE ||
+		    data_info.tp_info_size > report_size ||
+		    report_size / data_info.tp_info_size > RM_MAX_TOUCH_NUM) {
+			dev_err(&client->dev,
+				"invalid report sizes: packet=%u contact=%u\n",
+				data_info.pkg_size, data_info.tp_info_size);
+			return -EINVAL;
+		}
+
 		/*
 		 * Warn user if we already allocated memory for reports and
 		 * then the size changed (due to firmware update?) and keep
@@ -352,7 +366,7 @@ static int raydium_i2c_query_ts_info(struct raydium_data *ts)
 				 ts->pkg_size, data_info.pkg_size);
 		} else {
 			ts->pkg_size = data_info.pkg_size;
-			ts->report_size = ts->pkg_size - RM_PACKET_CRC_SIZE;
+			ts->report_size = report_size;
 		}
 
 		ts->contact_size = data_info.tp_info_size;
@@ -428,7 +442,7 @@ static int raydium_i2c_initialize(struct raydium_data *ts)
 	if (ts->boot_mode == RAYDIUM_TS_BLDR)
 		raydium_i2c_query_ts_bootloader_info(ts);
 	else
-		raydium_i2c_query_ts_info(ts);
+		error = raydium_i2c_query_ts_info(ts);
 
 	return error;
 }

