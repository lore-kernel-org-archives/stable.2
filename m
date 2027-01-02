Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900149;
	b=UwIoumexFIkRnhXXLJYq+dfN/htL56r/DosiuHJ9pd8Z2Sw8Uyyfv1mJuyzq3BRUMYmh
	 ViwkFcUvRJX1aUhtf4kmusM7CDIoJbxf/EH/aYJNRm9ybu29mk2jLE+oE/m64wq8/WhxC
	 4911bGmXIW2gws+NrwA2Yqd6gLS76XlzvJa+oQGCkVxPmeYLEwU50MlkEoXy+RrEf7ee1
	 p62TKZ0MRWzTqa8l/fhkvbQ3YiLdOj5c8S4NS3/ty9DAka3Mp6uAK/s/fAdB2zv3hvX+l
	 0mkZQdglqtPmubX1QXyONyr1Lp6AyujhCSmQtK1UYS10niT2aNYuUisMzdV5F2KQtBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900149;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=grzuz44j+0IZwydc83YXNpPkQdD79Z7+NWSEYEUsPHE=;
	b=jk5a59VIZNMReuvNdoo/myrhMGxNKTdWD+wn+7wVHRxxrsEj674s9XieQ+NPw4+PwP3I
	 J/CBe3TpYpc/oP82mefiur+1+XY5UgDpz3nSOVw3yzX3aUniYSUZ/cVocM4C07EPtq8mX
	 yE3L3Vn25Bubxkl4HdF+Kl+jil3nEa/rjct6nLeceukW9NkhAQ2qqaYXimYxLuO1PBgG0
	 inXSIWqvd2Qi+haSVx4PBt8mbuCNrVDTnvMijOwLNfz+wmjWp0ui15BeYABYA9dDCeBK5
	 NCeLMNaumckXfrNwmmx61u1BUEr9q85nPMUP0SuIFBly/lnHTX0F3sq1eQEfYkIbjNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zfIq88QK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B946606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zfIq88QK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FDB11F000C4;
	Sat,  2 Jan 2027 14:29:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798900149;
	bh=grzuz44j+0IZwydc83YXNpPkQdD79Z7+NWSEYEUsPHE=;
	h=Subject:To:Cc:From:Date;
	b=zfIq88QKjG6EufxtG7X2dVaiQh88LmJjpJjLgpWiOcgDDCFQNMPvY+5YRS3+zDAfO
	 BCuqWaktem1HJqukamGC4xiCBBo0tuwYdS5yYdFSz5mQHEoTRYAvhwSp8QXMPDTJrf
	 UPrLieEyNe642JMWallT8g5NufhPH8xBBs+x6sko=
Subject: FAILED: patch "[PATCH] rpmsg: virtio: Reject a message shorter than its header" failed to apply to 6.18-stable tree
To: lian@is.s.u-tokyo.ac.jp,mathieu.poirier@linaro.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 02 Jan 2027 15:29:32 +0100
Message-ID: <2027010232-grunge-preachy-5b1e@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 55f8464acbac850d44493073cb516ae91173f495
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2027010232-grunge-preachy-5b1e@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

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

