Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900164;
	b=CNT04Z90Udjx7IkVr6se5w4eDWnLBev13ErdN/5uf1/Rz+JYW6zhXN1iuRNP/kgPh6O+
	 lSKQBHDKr52WgOsBoWH57uJ8E9c//g6RVD1cZF6UCS/NoNtal6nRC95uk1jfErpqEHLEV
	 5BQ+kfmulVkm9n8MVmTcQ5uLoDeyygVzUz52ABl+SbkoeXBULReCdQD/mL3qWP43yWPJC
	 AiaPMnRl9fUlWyv3oa0hbsjuXSko0PwS+Boq+OG36puxmqn+tlkG3KXoV9j7LruOpu7RS
	 VxhkWtyXUzxW4laXNfG0dY3za4A2ceyCf/l4SOhAAk34qFozpfzWdW6g1KAXx1n3gkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900164;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OQcKSlkp/vZZoThjhSey+K/Fu0nYZw7DqFYcVeBMKAY=;
	b=C8mZ3rcCkzTzYj1KU52TrSzADOL1mr+oOvIvXlcW9f4fMGo44EoTEPO9AINO4fi6AtnK
	 RrY9DANmTu7r9trwau7aOkuZI8FAcfoVsLfHLkI7J2W9g9urCXJlEe2X7tLXohezCVqAi
	 TEVVSZ50nBwAzlhmH67btHhWbLS+Uny1x8qgztL/VHaqTq8qakBFlaGrnmbn0OjYYRQps
	 Vu6NrTodm+PONuyyTqOyb4zqR9cMvwL7Mo1i0Tdm6pygUKjPGd7Ns9EBVKEgHqM1HQ2Zv
	 Zz/M/my/Jy7CqZbZwnuHUBrjREFB8zIc8um7gGu9FTuMG2sa9o9hyWpsK65ME1uSbAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=If5ew9+F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57852606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=If5ew9+F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B89061F000C4;
	Sat,  2 Jan 2027 14:29:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798900164;
	bh=OQcKSlkp/vZZoThjhSey+K/Fu0nYZw7DqFYcVeBMKAY=;
	h=Subject:To:Cc:From:Date;
	b=If5ew9+Fn8MV8lnbtIC3JHjnZgMjN2DsuNddl2t9KYWMkOMaMz+x48uZm9EM9uaYN
	 8ODb2tGOO+sc1YwJSEDG4RfDIm+1iayuF0gjYE8Hu4CqyCAybn1vtJMcFQ710W7Jvt
	 Htjsl+nXFt/yEl3qpkPF1H6MUSnwfP0c4oN1WOqY=
Subject: FAILED: patch "[PATCH] hwrng: virtio - fix copy_data() handling of partial reads" failed to apply to 7.3-stable tree
To: leixiang@kylinos.cn,herbert@gondor.apana.org.au,liuwei@kylinos.cn
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 02 Jan 2027 15:29:50 +0100
Message-ID: <2027010250-linguist-demeanor-2862@gregkh>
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


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x 79d5fee2c3b6ee5f7c4fe8aa2d79b0f5eee83111
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2027010250-linguist-demeanor-2862@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 79d5fee2c3b6ee5f7c4fe8aa2d79b0f5eee83111 Mon Sep 17 00:00:00 2001
From: Xiang Lei <leixiang@kylinos.cn>
Date: Thu, 5 Nov 2026 15:17:33 +0800
Subject: [PATCH] hwrng: virtio - fix copy_data() handling of partial reads

vi->data_avail is decremented on each read, so it holds the remaining
bytes rather than the total length. Subtracting vi->data_idx from it
again in commit e3046eeada29 ("hwrng: virtio: clamp device-reported
used.len at copy_data()") undercounts the bytes left after a partial
read. This can leave vi->data_avail nonzero without queuing a new
request, causing virtio_read() to hang on have_data.

Clamp vi->data_avail to sizeof(vi->data) - vi->data_idx instead.

Fixes: e3046eeada29 ("hwrng: virtio: clamp device-reported used.len at copy_data()")
Tested-by: Wei Liu <liuwei@kylinos.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Xiang Lei <leixiang@kylinos.cn>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>

diff --git a/drivers/char/hw_random/virtio-rng.c b/drivers/char/hw_random/virtio-rng.c
index de1d0113ce6c..892720b1ac6f 100644
--- a/drivers/char/hw_random/virtio-rng.c
+++ b/drivers/char/hw_random/virtio-rng.c
@@ -70,7 +70,7 @@ static void request_entropy(struct virtrng_info *vi)
 static unsigned int copy_data(struct virtrng_info *vi, void *buf,
 			      unsigned int size)
 {
-	unsigned int idx, avail;
+	unsigned int idx;
 
 	/*
 	 * vi->data_avail was set from the device-reported used.len and
@@ -81,13 +81,13 @@ static unsigned int copy_data(struct virtrng_info *vi, void *buf,
 	 * steered into adjacent slab memory, including under
 	 * speculation.
 	 */
-	avail = min(vi->data_avail, sizeof(vi->data));
-	if (vi->data_idx >= avail) {
+	if (vi->data_idx >= sizeof(vi->data)) {
 		vi->data_avail = 0;
 		request_entropy(vi);
 		return 0;
 	}
-	size = min(size, avail - vi->data_idx);
+	vi->data_avail = min(vi->data_avail, sizeof(vi->data) - vi->data_idx);
+	size = min(size, vi->data_avail);
 	idx = array_index_nospec(vi->data_idx, sizeof(vi->data));
 	memcpy(buf, vi->data + idx, size);
 	vi->data_idx += size;

