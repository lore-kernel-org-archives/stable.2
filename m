Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900202;
	b=NFmztJ9p/y3NmuwMT383m4E02cxIBlbg4Fup2ymBAkUrkzCCNAYFVRtbvpBuEr4zCVDS
	 KcbHNWZHEgybDcOQIJhffPsZcAxrt1eQ2O5JVDdYl9+88nueghAp1qNmmH0L2TjYl8RMA
	 qxKj9aax7TLX3c7Oaec4na7l53ff46hkTPZ3gX560EqFR8x37g+HzNsHR5/BmmoIWmUTA
	 ArjDP7UOKm/jPTdlqtW5DMAMw7pdr3Pzum80IeLBuGBJ6HlBqJZVyiqRA7ON+hioBPAbs
	 +nlReSPrWJVuVypGUH56/UgZxSBXPRtfgRbeFA3rphpmlGSsZyayOa7DK6Tht0e/I9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900202;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VqTatyIRK8wzrrXzrf28/FnR+Kh/U7/rhfpxUN72ebs=;
	b=c2VwSeJa82WoFm0XzTcti1RK4/5yvdIrrdUBPvM9RSEmiUSUPwU74HJuEmTpMK3oC7NS
	 XlE2ixdaoeJSokcJw3NJTjmBq1KzanmdtWholTAcH9nJ4ob0y2ZKwhU9A9npfrWMQPtiM
	 q+nsAW4xvPzoRNC9AwbSN1FB7EPLJAnsEYdZ7iMJerb8Dx/P+Fxl43HFCuL8Qao95sl41
	 k0l5XmiLpsb1Ziv7/tcTm9vrt7OqLf0K6Ap9ZiCT03LsDMf7/GEkEx9CHlpbEyRAmd8i+
	 eF4evi2gO8skMDi6/D2CdvmxIMglIub/Dhgzbmmk1ilQ/K6FAzkLowiIzfEYCndBOFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nlGINTEp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FD4606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nlGINTEp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D07E41F000C4;
	Sat,  2 Jan 2027 14:30:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798900202;
	bh=VqTatyIRK8wzrrXzrf28/FnR+Kh/U7/rhfpxUN72ebs=;
	h=Subject:To:Cc:From:Date;
	b=nlGINTEpd+A0gOCN3PmsZD9bHavzf/pN7WNquyJpPDvFsZs8NTfL27KM5msvHCkIs
	 LNYYoKtv2lJ8th3aDDTFe0rI4sh5zBSdN3EFGjJRADksETa3y+KfqNQZ5c/dqJX171
	 7+Hj/6+YfE4KVph+5U1HP5FW1pTYHx/Afp3iN8G4=
Subject: FAILED: patch "[PATCH] ALSA: virtio: Always refresh buffer_bytes and hw_ptr in" failed to apply to 6.1-stable tree
To: lee@kernel.org,tiwai@suse.de
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 02 Jan 2027 15:30:26 +0100
Message-ID: <2027010226-condition-caravan-d6dc@gregkh>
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
git cherry-pick -x dde8942c3f2851f627417a44646da24f213f1416
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2027010226-condition-caravan-d6dc@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From dde8942c3f2851f627417a44646da24f213f1416 Mon Sep 17 00:00:00 2001
From: Lee Jones <lee@kernel.org>
Date: Fri, 11 Dec 2026 13:07:16 +0000
Subject: [PATCH] ALSA: virtio: Always refresh buffer_bytes and hw_ptr in
 virtsnd_pcm_prepare()

When virtsnd_pcm_prepare() runs with vss->suspended set, it skips
updating vss->buffer_bytes and vss->hw_ptr.  If the buffer size was
reduced after suspend, the stale larger vss->buffer_bytes causes
out-of-bounds indexing into vss->msgs[] on subsequent trigger or
message sends.

Update vss->buffer_bytes and vss->hw_ptr unconditionally in
virtsnd_pcm_prepare().

Fixes: 575483e90a32 ("ALSA: virtio: introduce device suspend/resume support")
Closes: https://sashiko.dev/#/bug/linux-c32d4261-64e3-4172-9143-d26242adb5fa
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261211130835.3757133-8-lee@kernel.org

diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
index a4b944a8a484..976cd5b0408c 100644
--- a/sound/virtio/virtio_pcm_ops.c
+++ b/sound/virtio/virtio_pcm_ops.c
@@ -280,9 +280,6 @@ static int virtsnd_pcm_prepare(struct snd_pcm_substream *substream)
 				vss->sid);
 			return -EBADFD;
 		}
-
-		vss->buffer_bytes = snd_pcm_lib_buffer_bytes(substream);
-		vss->hw_ptr = 0;
 	} else {
 		struct snd_pcm_runtime *runtime = substream->runtime;
 		unsigned int buffer_bytes = snd_pcm_lib_buffer_bytes(substream);
@@ -296,6 +293,9 @@ static int virtsnd_pcm_prepare(struct snd_pcm_substream *substream)
 			return rc;
 	}
 
+	vss->buffer_bytes = snd_pcm_lib_buffer_bytes(substream);
+	vss->hw_ptr = 0;
+
 	vss->xfer_xrun = false;
 	vss->suspended = false;
 	vss->msg_count = 0;

