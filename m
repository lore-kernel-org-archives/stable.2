Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798028701;
	b=otndutI38+k/qeGNuYAe9lyzayyvhPpNQ9qQsYnZ4Ip3mIOb1xlmhEA+WxFnDXam56he
	 DzMHnLBhKi9VPgoDNiL8MFXEKc0cgOArQeQ3XYIiD3KzAlN9xkbuHs2WpqiuMNeuOE6Aq
	 5yx7E9718NUd5xezZCaMyGbYVahMQlYZWRLVUTYLbJ41pXzU/IiAQ5zB2hEirNuHjO6Ua
	 FoQ0Aq6+I1OBja0wjIl4UvR431uCAeu1Oj/2HUR+nKxNAgRZ6uQyoYIeoLrcv76QHVY1z
	 dESugZmMMdwW/UZZDx0T+3MOZi5kJxLdb3vW+RWNwRdk909YH/aTalYnFcyZDLCvkBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028701;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oiMeY1fQBF2W1kqYtoFcfqObD1G8QNfzyaoI5c+lDZ8=;
	b=RDnVlP11OWSna7Ns7uLvh49xLn6xq8vk2khXO/VM0TCVEKD7nqAOcMp4u6xG8cNquimK
	 fTNgTXutrUSMGWo4uQNUURcBFBYgDWaL+RNuqCdXbPERc7Qv9gIllhbXjWnEGHhUQXjFY
	 xakV7DAN3MCEmv1Cq0QCHDNqlWpXJjl5QWm+RZSqX6crlZ4uSQxSuTskJbwnAwHRunKVj
	 84qIgJ7Wkgyz4fDxpoBMZ3Y570olI0SqhZx7jY8tA2yE3E6MxWj5c02+OGLya/lGvuaAG
	 rd1WmaPQqyFrvS3wHVSTtHH6phHFUbHaoJ6dWMXKDeMbbYTj9Fd3fekBHINbRc+Qq5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MWHJGMV9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E784606A31A;
	Wed, 23 Dec 2026 12:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MWHJGMV9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798028701;
	b=WEPnIAb/1ys7PSLv5hgfpb/zsM1BmMy+pKtmNv444kgCMETQ98t8VvX6RDygn8YV+QEL
	 7m+irpE0zR7Uu2HPhQUNbPyva49hEaHT5nG7QuTWvD5bpUR85h2ecX397Nd+dISAW7AEt
	 1a+ksYG5XwQe3d6lnM8Mh11+jMAFvG/EHDj35r3B+UlaYgfGOjU83UQjGON/Jf1V14CD4
	 MphueH61X5iNAu0l6MgjxB33JJVLeFat1WMRLnLV1ncdb0FUncx5dChHLSCpGTdPLKl4F
	 i8dYOvSz4ktIW16HmdxiF55mCLTro3he6tSX5JqdgFnJ0BCWmXegn4L2aCLee7/kgiQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798028701;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oiMeY1fQBF2W1kqYtoFcfqObD1G8QNfzyaoI5c+lDZ8=;
	b=NO/hrPxL7tnVG4Fmh4MfEOea1+XvXFzgE1qlb9mXegUAtwQ6FLMbvyk8sfAft0NQahBR
	 SmhUzs1coiY3Gu31DSqCcJtjzd+aI6nID68OPg7mj15NrKVEGy0xgcTU23I5PuuWDkw+J
	 lgDV5vj57v9PfvHPizYkLjL8zIJV8Mzc8tHeUT0i0DCHpSJN7w6gQFX2RBW46+60hLzRd
	 ZHi2imkg9/FlY2mPBGsQiYhk89fgqfcjUiajEzT1u2Rlw4fgOH+fuFFHJqe7kHsfWZCcN
	 CKcJsrjOM4SDp3lOoxBqhYf+KsjbvAE+89LMMJ2u+uQMv4/ifNXdgx/KfYbavSaPbEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A19031F000D9;
	Wed, 23 Dec 2026 12:25:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028701;
	bh=oiMeY1fQBF2W1kqYtoFcfqObD1G8QNfzyaoI5c+lDZ8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MWHJGMV9VkCLSp7KHIDVUORwz6dMqqWXFrVMCcsKvUQb8jMQ+ov7pBs6zlhZVEQ7e
	 XBHcdgDUV4VKXZWqLTk5ObKNzELMBEaXSJJRDpIit6AnU6JrGFAh3JFP/qiqyISsY4
	 zxAY6i62mnFubucGq1s3GyZ1Tj/Ij7TWZEjU6jTcwC1JJUzhKkf09ouoTk79WtcXtJ
	 yLFcxcHAF8X1VI6GcDIfZKFCCEaUNE+8t0NGzWWFGOLSJ83sM71Us07yMG7J2QTMUb
	 C3TUZRSh5aDPJYBy6hyA2dCSYHKeqy51CEPFyoRFX7IHnfjj7ze8mp5vP0+ULSh+Ij
	 LYmi4cKjpsC8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0369256F97;
	Wed, 23 Dec 2026 12:25:00 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Wed, 23 Dec 2026 12:24:59 +0000
Subject: [PATCH] misc: genwqe: require CAP_SYS_ADMIN to update the card
 flash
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
Message-Id: <20261223-genwqe-flash-cap-v1-1-c29749a7d979@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAxA0auQrm0iBQnxKsbFMLRQYwacKpAQ7
 s6Ay7f4fwXjqGxwz1aIPKnpEBLySwa+d6Fj1DYZ6EpVTlRgx2H+MMrbWY/ejViSVHKra6HCQcr
 GyKLLuXw8/7Zf82L/PT6wbTtFysAidAAAAA==
X-Change-ID: 20261223-genwqe-flash-cap-42f6f588f23a
To: Frank Haverkamp <haver@linux.ibm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798028699; l=1941;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=XUEmhwSXbho2k4a1sl43xyOZvj0kIO90go13PdNDJWA=;
 b=tiwEE6Q2GQIJJQ+j2R85QOLu/Mev/v2rKXyD9e00EUKWH82PF+VwuUrL0oVUJxJD8nT7yZQWe
 pZJmV/Wh3nZAzwyx0rIEG/9TdjQoXU18uam2R5zXtUdPHeNBqbjzDap
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

The GenWQE character device is created with mode 0666
(genwqe_devnode()), and the GENWQE_SLU_UPDATE ioctl only checks that the
device is the physical function and that the file was opened for
writing. Any user who can open the device can therefore erase and
rewrite either FPGA image partition ('0' or '1') or the VPD area ('v').
The kernel computes the CRC of each block itself, so the data does not
have to be a valid image, and genwqe_update(1) warns that an incorrect
or interrupted update makes the card unusable.

The register write and raw DDCB ioctls of the same driver already
require CAP_SYS_ADMIN. Require it for the flash update as well. The
device mode and every other ioctl, including GENWQE_SLU_READ, are
unchanged, so users of the compression interface are not affected;
genwqe_update and genwqe_vpdupdate need to run with CAP_SYS_ADMIN to
write the flash.

Fixes: eaf4722d4645 ("GenWQE Character device and DDCB queue")
Cc: stable@vger.kernel.org
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Found by reading the source with LLM assistance; not tested on GenWQE
hardware. I first sent this to security@kernel.org by mistake; Greg
asked for it to go to the public lists.
---
 drivers/misc/genwqe/card_dev.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/misc/genwqe/card_dev.c b/drivers/misc/genwqe/card_dev.c
index 5a07e8403e97..2f58cdf91d38 100644
--- a/drivers/misc/genwqe/card_dev.c
+++ b/drivers/misc/genwqe/card_dev.c
@@ -1150,6 +1150,9 @@ static long genwqe_ioctl(struct file *filp, unsigned int cmd,
 	case GENWQE_SLU_UPDATE: {
 		struct genwqe_bitstream load;
 
+		if (!capable(CAP_SYS_ADMIN))
+			return -EPERM;
+
 		if (!genwqe_is_privileged(cd))
 			return -EPERM;
 

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261223-genwqe-flash-cap-42f6f588f23a

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


