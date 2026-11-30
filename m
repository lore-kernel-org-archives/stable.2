Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048917;
	b=T+Wu26FOSpzfUP5B/HfsO0BWYOa5U35I46+E8bIo/P8K/HAAzYk57T+jtJPyaHtVANgA
	 voPhUz1zP84izL/84NNd4PIleFezI7jsyCUK/NF4nJCiA3Vy50wu3Z4oRmL6NhEEf/evO
	 SmQNhc6jSy/Y7o1H/B/QaiEzkDm6Y+fWpPI8x8TaCpmby/h7h7d6BXlUWgnM14OCd7FGw
	 VHOHVy0Gv5C2ET2iJ81dZpaL60NOyZIOqY9iprssOoQN5+BGqQgRdr3nIHHew8T+dj7ZK
	 qNmLRjx8Iv7sSgVrL4NI4RvfOLN4xlbUH94Pj1XkNqBjz2m/9nGRj+1GYKD8TrAmYsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048917;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=cPFHCIF0HrAESLVswOzgjwoStHSmi0EVusJ2VrrZGBs=;
	b=Ilsgf9PtMfhBQl1lkZcFDzs3nSu7QJR+0OsUxe91zbp5TO7ZTJzjMlc/rvBqGYZ0nGXc
	 00dzbCd/tww3AfByX/Ffx/Q/TRDdLcTbdl+z0/G78SbT0NhO0MRtZeJn4hW62qCcoMrkQ
	 DFdcd+TWxyMpXfZYUYOE6gyA28liVUGXr/GJNrLWsMJQIDZh7X35PPiY3ytSBwxMRgFyt
	 6mM28wSvTDAeLQYnX8YIdR39b1CMYql1rtWvMgh9tVbv7H0x7Y0VwxYk6hX3pqGb6Dsy0
	 un2Y7AOWORYUCkBSEa9o67EYqG+dCigjWPBhY57XYph8yaFqWOfnRE+fIHCupQ1oM/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Xi+U4u6a;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E19606A6AB;
	Mon, 30 Nov 2026 14:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2E19606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Xi+U4u6a
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 85C644E4181F;
	Mon, 30 Nov 2026 14:28:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5C4396007C;
	Mon, 30 Nov 2026 14:28:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E105611EA03F7;
	Mon, 30 Nov 2026 15:28:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796048914; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=cPFHCIF0HrAESLVswOzgjwoStHSmi0EVusJ2VrrZGBs=;
	b=Xi+U4u6azpaAhLyq0+wVdanHcv/knevKkl6ol+5v8twfjhyTHykyrOkxQyJjOEbfusodgj
	wnlxhJX15h6oXJ3HaXp4EVbZgwSg3AuICVFP7dyxftPdnT/TTUqsjWXydgVfNtqgPUklNE
	PnsI4W/+1bvvmByWE0KhZ5p0JJEdMHvxEWdY9PpaFFGk+iUB4yxILod3+1z5RNRHS3+1PW
	vOwcwn2divDmr140PsPJLHmAO+6g+l5W2ByPE5n68aHTLbBW8avX42zOKi8LOiboZDkakA
	Vo6sckqpXQU+DgkczUesvt/cZvTZ/4t8kOYczmIgrPVtbWSDEKL+u8lkjlsosA==
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Date: Mon, 30 Nov 2026 15:28:19 +0100
Subject: [PATCH v8 11/11] i2c: cgbc: Fetch the status of a write transfer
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-cgbc-i2c-storage-devices-support-v8-11-83734a668a98@bootlin.com>
References: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
In-Reply-To: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
To: Lee Jones <lee@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org, 
 "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>, 
 Markus Haberlander <markus.haberlander@rosenberger.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

From: Markus Haberlander <markus.haberlander@rosenberger.com>

A write transfer sends the I2C command to the board controller and
returns without reading the controller's I2C status, while a read polls
the status until the controller is no longer busy. The status of a write
is therefore never fetched:

- the write reports success before the bus transfer has finished, and
  an error such as a NAK is only reported by the next transfer;
- the controller keeps the status of the last write pending. On a
  conga-PA7 (BIOS PA70R026, board controller CGBCP032), a board reset
  with a write status pending does not power the board up again: after
  a reboot that follows a write on the general purpose bus, the board
  stays off until it is power cycled.

Read the status after a write as well, as the read path does: poll until
the controller is no longer busy, return the error it reports, and treat
any state other than idle as an error.

Tested on a conga-PA7 with v6.18.64 and "i2c: cgbc: Propagate hardware
errors when polling read status": without this patch, a write to an
absent address returns success, the next read fails, and a reboot after
a write does not come back. With it, the write itself fails, the next
transfer succeeds, and 14 reboots, each right after an acknowledged or a
NAKed write, all came back.

The patch and this changelog were drafted with the help of Claude
Opus 5.5 and reviewed and tested by me.

Fixes: 6894f640b8f3 ("i2c: Congatec Board Controller i2c bus driver")
Cc: stable@vger.kernel.org
Signed-off-by: Markus Haberlander <markus.haberlander@rosenberger.com>
Reviewed-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
Tested-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
[Thomas: Use USEC_PER_SEC]
Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
---
 drivers/i2c/busses/i2c-cgbc.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/i2c/busses/i2c-cgbc.c b/drivers/i2c/busses/i2c-cgbc.c
index c936b650a2d7..cf4a55506148 100644
--- a/drivers/i2c/busses/i2c-cgbc.c
+++ b/drivers/i2c/busses/i2c-cgbc.c
@@ -254,6 +254,22 @@ static int cgbc_i2c_xfer_msg(struct i2c_adapter *adap)
 		ret = cgbc_command(cgbc, &cmd, cmd_len, NULL, 0, NULL);
 		if (ret)
 			goto err;
+
+		ret = read_poll_timeout(cgbc_i2c_get_status, status,
+					status != CGBC_I2C_STAT_BUSY, 0,
+					USEC_PER_SEC, false, adap);
+		if (ret)
+			goto err;
+
+		if (status < 0) {
+			ret = status;
+			goto err;
+		}
+
+		if (status != CGBC_I2C_STAT_IDL) {
+			ret = -EIO;
+			goto err;
+		}
 	} else if (i2c->state == CGBC_I2C_STATE_READ) {
 		xfer.write = 0;
 		xfer.read = len;

-- 
2.53.0

