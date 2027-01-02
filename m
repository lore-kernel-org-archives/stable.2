Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900152;
	b=eHFsHcTRQqYIBPk84pg8CscX9IdkdQ5TYhVg17JEEFzHVsz0HCrEdQ2fpqKkGfJg+yQU
	 I2zxCTWZUEOtb26ZHkkRQWDEa2LcvPqZ7hohMM63Du8RI9kNRGZy2OAAjyXFX4CU0vV7n
	 Bs6RiPKS3n8rXp1Nn+L05I4bTq2aWHPKVYrm5nbukUiWTN5ZQ3LPWGhHbr8GxMPOw2mFj
	 uZwwaCMVQH9Vx8fGcSJESi01Xw1+8sNe3Oh1LU0lNyPQaXRXJpmCNViEHDskUyFUDPmNr
	 F1WesF+385puPTej8VPBH+eKDeYn2uK5ZAEJod635ekNr+eky2VJqMav/yAyshPx6cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900152;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=C0cflnOdRRnS2BEWyYVSPZCx1DjcKLo3+fzccd3/J6o=;
	b=XC+F/NZQVi+cupTXmR5HvV8/MtLsG68hG5SDWMb1pcMfuBKDTBpsTgouuj5DYtqM1rY8
	 Edqbfkbj0kfzCC2Ovj5MT+xIubdb6nj46uJ1RDMo4hdoi+1roRuMKY213iwJu/nOzCy6f
	 ITUfMBX3JpsqEQSydedhT1apaMdmb6wHgkoSwLTQEaPPQeb2qMBFDSQp6JCvJ3cZJhE0X
	 85Z1o/M3xX8eVpQODyPZsxBvdyiPTvC3lIiA/FMZ13J8bgKcgTObRJEF9l8ErbMvdJkVn
	 y5BT8Nr7gPBaUTpv7JMWUeACkRXhAhqMIQz2Vy1cqX/j6hxBp8mBOyIYkRxRfJge3NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D3oxS7PR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4738606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D3oxS7PR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F07361F000CA;
	Sat,  2 Jan 2027 14:29:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798900151;
	bh=C0cflnOdRRnS2BEWyYVSPZCx1DjcKLo3+fzccd3/J6o=;
	h=Subject:To:Cc:From:Date;
	b=D3oxS7PRu5L3Zm85vksJtMRyuktu+lXiGrBi3kJAU6ouFpO4LyKexal32Q2dxHz22
	 C30yM5FJ/OSbGmS2hpEtCNyBzJ+oGgfjlhTVBzdeAhWpKrAKIQHD2R7lojnmnjNpCr
	 kkazIidrYwsN9S1wVUj1GPFsIspQEmZEcLrFtOOc=
Subject: FAILED: patch "[PATCH] rpmsg: virtio: Reject a message shorter than its header" failed to apply to 6.6-stable tree
To: lian@is.s.u-tokyo.ac.jp,mathieu.poirier@linaro.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 02 Jan 2027 15:29:33 +0100
Message-ID: <2027010233-excavate-grandly-3c7b@gregkh>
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
git cherry-pick -x 55f8464acbac850d44493073cb516ae91173f495
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2027010233-excavate-grandly-3c7b@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 55f8464acbac850d44493073cb516ae91173f495 Mon Sep 17 00:00:00 2001
From: Lianjie Wang <lian@is.s.u-tokyo.ac.jp>
Date: Sat, 7 Nov 2026 08:23:22 +0900
Subject: [PATCH] rpmsg: virtio: Reject a message shorter than its header

rpmsg_recv_single() checks the msg_len field of a message header against
the used length with an unsigned subtraction, so every msg_len passes
the check with a used length shorter than the header. The rx callback of
the destination endpoint can receive a message of up to 65535 bytes,
longer than the default receive buffer of 512 bytes, so rpmsg_char can
copy the whole message into an skb and read past the buffer:

  BUG: KASAN: slab-out-of-bounds in rpmsg_ept_cb+0x4d/0xb0
  Read of size 65535 at addr ffff888002484010 by task rpmsg_echo/140
  Call Trace:
   rpmsg_ept_cb+0x4d/0xb0
   rpmsg_recv_done+0x29f/0x840
   vring_interrupt+0x32a/0x540
   vp_interrupt+0x146/0x180

Compare the sum of the header size and msg_len with the used length, so
no subtraction wraps.

This patch is assisted by Claude Opus 5.5.

Fixes: 9648224e564a ("rpmsg: validate incoming message length before propagating")
Cc: stable@vger.kernel.org
Signed-off-by: Lianjie Wang <lian@is.s.u-tokyo.ac.jp>
Link: https://lore.kernel.org/r/20261106232322.1093165-1-lian@is.s.u-tokyo.ac.jp
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>

diff --git a/drivers/rpmsg/virtio_rpmsg_bus.c b/drivers/rpmsg/virtio_rpmsg_bus.c
index de4af75ee162..f93d0f172504 100644
--- a/drivers/rpmsg/virtio_rpmsg_bus.c
+++ b/drivers/rpmsg/virtio_rpmsg_bus.c
@@ -677,7 +677,7 @@ static int rpmsg_recv_single(struct virtproc_info *vrp, struct device *dev,
 	 * the reported payload length.
 	 */
 	if (len > vrp->rx_buf_size ||
-	    msg_len > (len - sizeof(struct rpmsg_hdr))) {
+	    sizeof(struct rpmsg_hdr) + msg_len > len) {
 		dev_warn(dev, "inbound msg too big: (%d, %d)\n", len, msg_len);
 		return -EINVAL;
 	}

