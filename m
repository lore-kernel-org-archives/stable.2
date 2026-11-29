Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795987477;
	b=bRcdvKHMmnQD4p11vrs23lrvNKLuC/GBV3yOdYrz15xXs3fBGT9BLJ8wF7lcW3CvtDnq
	 gB6r4PZi2CtHtpCVSXZF+4YtxEc8hFWwRcNWjwg6TXubi6dUnK2JyZ6WgvdnZbuapwPSv
	 uqHKch2lsLfUyG77NgDaX8FvhkJKaa9P4GIoXkKkaukG8PxXi3wPTqLpI/VSz4gDYd9t+
	 oVS7Ucga6cDebMnvk5GtBjsYfTxmGg+bTD3gbEfJDCILQ66x1H9Cyt9dMyUvkjdGQHAOc
	 esW/Q6t0aqi9j3x8m/e+GHO5Lz6xvjLMgE+1SGwKncvRUugeyjknSLA1xYwqyOedxaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987477;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xazhAqeFOXTXZjgIapHOSEr77+Hzn93clN6lSohDOVo=;
	b=J/c9aXv5NRwmOs1iT4ZkyF6TdIDfU1iC3WphkMcltM0b0O97H11qsAfldD5Has/863gT
	 3THlRmBh4jKOPzZe+mKeGgtoPaDgYOmGCmRbBlEXthLYUixeRtzCib/UegN0GCELcM4Fe
	 jzKf5yu03yQAdz+Rdjiy/HWj+5bXzoviQLA3Hys00aZb9ny6VOEzFHyHlzD1wfX6mzme6
	 o6UgVqKhBAynBTVKuZ3wSkXZyboCLuCLdqTzsT8yWNX1eJ9YDzDaMlDR3mh1J20BqV+yL
	 3S/K48piHiw+MdxZ+Id3nb6ZVMqX25bM1sUfbgG6kJxp9BYdxt4edg8iFpcAurtPIMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0Y2zneK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E4A9606A329;
	Sun, 29 Nov 2026 21:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0Y2zneK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795987477;
	b=nAf/nnNGhnd8ZVn9Cv7Xj/I0tx7USfseB3cVYovPBYcvdstwRsru0VnPgLAf63neCgvb
	 V757E+Mz6s4Jf5sGXLYT0OOQNXFHx1QKSh6/2Fjy0RBYUoetg/ejnxb/MWFO6s3Y5smGa
	 Edcq59TstHz3eAgXvDcJ6y03mSQzP9QEs7TSJaweWD319yK83UxVog+emtRM5U5jNS5TD
	 5uDikdzy1M4v0v/hRhLv52fKHrHCI+6FPeuJ1PGZ/BYg2eF0KiOMIf0+D4s6crBYhndbU
	 25McbjzZLTDqNGobG9ZSMQKv18Tfd8dY4X0tGXBtHNiim2Ep44jz4aHfV4ySY6Y2h5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795987477;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xazhAqeFOXTXZjgIapHOSEr77+Hzn93clN6lSohDOVo=;
	b=XUfgzyI8Epyy8FWyEqRb6l0zdXOITZJlvBazN5JsYOzDIXy4/JVcXYqJN3DM7IF8SOGk
	 ENKF2gdtZUYfXLY0SFLbVWC+9LahmrYYzs6fNMJsUiTfjUKp8uJAzTZZzQcQjqd8/YoD2
	 iNNSi0NE3UORbW4/Tkwyr8t76XXvnp2VOfGGBpRmri8Zl/AU3SwG5jNw8khzus3nUCysa
	 0fjJq+DEQwbj//ACMopFYYjHnL4aYNeRORqKHJvpO9zRzvYVXjHfpcQ9QTNfNOwC+WVz5
	 xKsCaa6qfo702j3ecQuP7ootYSu5T5RE/lGvZ0g9Li8mnvMLtXPLHBeOKo2uhpjpSjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C72CE1F00896;
	Sun, 29 Nov 2026 21:24:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795987477;
	bh=xazhAqeFOXTXZjgIapHOSEr77+Hzn93clN6lSohDOVo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=L0Y2zneK/aC9zM3fSoRS1VEwBDcNDB02ug43plIoVgDzef1NSFd9dA1bslvvWQj51
	 TUCXO//VTYQSiqCORxpREV39qhBEG5aXrz5gaxFW8SW+0uQoFahCp+jcly5p1cmcEc
	 ibp1iVYAhvWcdQ0eZQZMmBwqzZhiVmdnGfzAHs8jLz2lv6AIjZDQ5ENiIW6g5UbG4N
	 pHAZ90TPQnvgQSWMDh7zcV82u7SZO49fRPXt0sxsXUMSXUezLqLCs9mDQym6gl+MC6
	 DdPz8lCFWRKFMNaEa4OJZDeGrjHDXaPqbruturs9oVcsd1VL+BW5pYhLLmF8WMJx+o
	 cy8nzIShscOLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5730C4E5A6;
	Sun, 29 Nov 2026 21:24:34 +0000 (UTC)
From: Daniel Scheller via B4 Relay <devnull+d.scheller.gmx.net@kernel.org>
Date: Sun, 29 Nov 2026 22:24:27 +0100
Subject: [PATCH] media: dvb-frontends: mxl5xx: Fix xpt_nco_clock_rate
 register fields
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261129-mxl5xx-fix-ncoclock-v1-1-e1746f39f139@gmx.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyNL3dyKHNOKCt20zArdvOT85Jz85GxdE1PLFFMTixTLNAMjJaDOgqJ
 UoDzY1OhYCL+4NCkrNbkEZJRSbS0AItFJDHcAAAA=
X-Change-ID: 20261129-mxl5xx-fix-ncoclock-459d548d9f02
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Gero Graubner <j-l-p@gmx.de>, stable@vger.kernel.org, 
 Daniel Scheller <d.scheller@gmx.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795987474; l=2751;
 i=d.scheller@gmx.net; s=20261129; h=from:subject:message-id;
 bh=OZjfCS3rn9bWiGRE3R/zTLxFwva39x2pFZYwCGZGTw0=;
 b=3kc5AF9pz+t/p8nsQ9paZQ/Csehtv+HFx7d+HyeMSdDDSCHWLlS1jSMKREORcjlpPTJ6zhWZe
 bsacPC/3RtGAmhRhAOLV179hD/ietloJEKM1XuOLA6fx9Q+k9xhmn4R
X-Developer-Key: i=d.scheller@gmx.net; a=ed25519;
 pk=2LcH+xQ4VWOYJQT3ZdSU/QHVsQ0fbgmqrzjNQvHryDw=
X-Endpoint-Received: by B4 Relay for d.scheller@gmx.net/20261129 with
 auth_id=1685
X-Original-From: Daniel Scheller <d.scheller@gmx.net>
Reply-To: d.scheller@gmx.net
Content-Transfer-Encoding: 7bit

From: Daniel Scheller <d.scheller@gmx.net>

The xpt_nco_clock_rate array contains incorrectly resolved register field
definitions.

When the original register field macros were converted into explicit
values, the XPT_NCO_COUNT_MIN base definition was mistakenly used for all
eight entries, overlooking the individual XPT_NCO_COUNT_MIN0 through
XPT_NCO_COUNT_MIN7 definitions in the original register header.

As a result, the numeric suffixes were appended to the bit widths, causing
values ranging from 80 to 87, while all entries reference the same
incorrect register address and bit offset.

Resolve the original XPT_NCO_COUNT_MIN0 through XPT_NCO_COUNT_MIN7
definitions correctly to restore the intended register addresses, bit
offsets and field widths.

This also fixes the UBSAN-reported negative bit shift caused by the invalid
register field definitions.

Reported-by: Gero Graubner <j-l-p@gmx.de>
Link: https://lore.kernel.org/linux-media/8b020d3b140ec3ac5036ee85ebf45f9796275d1e.camel@gmx.de/
Fixes: 3c4e04153f9a ("media: dvb-frontends: MaxLinear MxL5xx DVB-S/S2 tuner-demodulator driver")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Scheller <d.scheller@gmx.net>
---
This fixes the UBSAN reported by Gero Graubner as reported via Link:. As
this very likely happens in earlier kernel versions aswell and the code
or rather table in question exists in unchanged form since the initial
merge around 4.15, I think this is a good candidate for a stable backport.

@Gero If you like, please try this patch and check if it fixes the issue
for you.
---
 drivers/media/dvb-frontends/mxl5xx.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/dvb-frontends/mxl5xx.c b/drivers/media/dvb-frontends/mxl5xx.c
index 64d83589dfc4..faa2ff63175b 100644
--- a/drivers/media/dvb-frontends/mxl5xx.c
+++ b/drivers/media/dvb-frontends/mxl5xx.c
@@ -1432,10 +1432,10 @@ static int config_ts(struct mxl *state, enum MXL_HYDRA_DEMOD_ID_E demod_id,
 		{0x907001D4, 4, 1}, {0x907001D4, 5, 1},
 		{0x907001D4, 6, 1}, {0x907001D4, 7, 1} };
 	static const struct MXL_REG_FIELD_T xpt_nco_clock_rate[MXL_HYDRA_DEMOD_MAX] = {
-		{0x90700044, 16, 80}, {0x90700044, 16, 81},
-		{0x90700044, 16, 82}, {0x90700044, 16, 83},
-		{0x90700044, 16, 84}, {0x90700044, 16, 85},
-		{0x90700044, 16, 86}, {0x90700044, 16, 87} };
+		{0x90700044, 16, 8}, {0x90700238, 0, 8},
+		{0x90700238, 8, 8}, {0x90700238, 16, 8},
+		{0x90700238, 24, 8}, {0x9070023C, 0, 8},
+		{0x9070023C, 8, 8}, {0x9070023C, 16, 8} };
 
 	demod_id = state->base->ts_map[demod_id];
 

---
base-commit: b7ac871daee981f1963f632586ff9b9d898ce5dd
change-id: 20261129-mxl5xx-fix-ncoclock-459d548d9f02

Best regards,
--  
Daniel Scheller <d.scheller@gmx.net>


