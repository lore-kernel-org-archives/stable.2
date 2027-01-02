Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900156;
	b=lqRK3feKEMeWjTIdbyDroQg4uq3c0FSSfvksYjAcYCenfcDWcozDeEVWnfFcNrrW9kYQ
	 JdLAXElzJFo8yugaoOyyqhLJ6OuwITXLNEp6BH0GvCbUJPrlhSwjK2FLg7ke5LSX9H3xa
	 j4x5wLn0/Mrh0aOevjoMoqPazpDN4sAxPlZHxcbGigh216NPuVDv8Ad+ws9e1llJZ58Qu
	 xxuyi2UTR0feaJSUqlhBnYxgKIeulFCiL+zbP4rP7tVKFHysWDAiq+ybJLEYWQM7OH38M
	 /IgUlt8GwlJf5FONPrCKVo2AjzG4T2Ba2m9nqj2anbHA0lbXzEHgYB6FXN0oqG5CNQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900156;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=f7W/csXBaPev2S7NPKtWVdxSBWMioQ4khVvdd4fzYnE=;
	b=5bkjRytD33Y/JKg+Oci1c6TR/t2eXcEsZ1Op7Q1aTp7Hwo3QN5LOf43M8W6BtmmuJJc1
	 7RoBLKuECIaH7MeXte4fiH0OU3oWvXnP1KFOvYgHKNPTMR4NSeikeT8Ym/qdLYsEEyVxD
	 GJRNfKLHxVL8Y9+almTeXZysppVdH6rC/lijLZQVbzX+UrH0PoJ6x/NhpgPw/qS8V+6Q0
	 9jm7eqotYgvk8iWbOvZcASJ+MAHE+XegXef6bAYNmIghdZAfyxiWdilTkeWU5nC0/bPDe
	 FkkY9DUn74y5y/CxcjvEevV10YFScuB+PFqc7vjgTF+HY0n48WmFt0H3JH2hVLKsMrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="naBAfG/e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B233606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=naBAfG/e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5161F000CA;
	Sat,  2 Jan 2027 14:29:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798900156;
	bh=f7W/csXBaPev2S7NPKtWVdxSBWMioQ4khVvdd4fzYnE=;
	h=Subject:To:Cc:From:Date;
	b=naBAfG/eDC2/iVQZX65jy47Y1FxvRIVYehcX92kXA9+eSSatyDnOqaRfe65Sh7fan
	 qDTw8pVF0FSO8xwRqH4TZA9CVD4SlANf2oB02bfmSZVkyV977F4FG0yFQf8RG1nVGq
	 Zs028Ueo4Yy81sWAHcZ+md79d7yTZayw/Cj/RTrE=
Subject: FAILED: patch "[PATCH] rpmsg: virtio: Reject a message shorter than its header" failed to apply to 6.12-stable tree
To: lian@is.s.u-tokyo.ac.jp,mathieu.poirier@linaro.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 02 Jan 2027 15:29:33 +0100
Message-ID: <2027010233-cadet-gloomily-613f@gregkh>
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
git cherry-pick -x 55f8464acbac850d44493073cb516ae91173f495
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2027010233-cadet-gloomily-613f@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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

