Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745634;
	b=pIgaEot2FgjWLeOWBZREUoRgQRn1xfvLrl9OqGnf4ZDHhvzlu6QOKaIbVVKMIyziTKto
	 nYuaz/3jtJIFHQ9bYSiRHGcbxda+BoTnOzEt9miflFViYZRtqFOmjYn6g0Qgc5gs3wPbT
	 WGePW4su7DiaQiBufFf/ENQAM0rdp1bb8J7aBFwq6zjrSGy8/FpGBwYkyC+04NP8FsxEA
	 VTt6WjgjV92CJXW+WJXAKZb95X6ZKPRl56CMeP3XFXQ4tCl17ekdFgRoB578wsMpreVsc
	 6RXph+/QoQHJvi4QS4rRq2OPaQyNtQPnftAjsgxePQM+fp4pMQJV9MttQf2r5opcGxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eWU11mPKStJ5LeKaMKYreGE+tRz2suLKvuwWra9J0lA=;
	b=Qslkax8NCHfwlGrqxYtHduiDVd7kY3ZFfyUi8kKDBvPEndbk7vGAWLA9l8TzPuTzHaAd
	 u/wLttGKbwjua9GCGv34xxQ30j3CoF1wM9fDLpKn/x1MNLz74Amuqc8hYAaO7sBHy9JU6
	 9PqykYldXBmokwRiJaZ+0kU15m/N1NSC50ACPXPqN86bPwg1Hd4/lGFjyEAjYQHlcwvL/
	 h/yLwIsPX0P3ye8+THckW5AWp9Iu7Sy22eRRBp8PqQ6UDR0dhzlwth3iZE6bBWLVE0JBt
	 1+nskZcnp73MvAwbiihp2xgnNfN8GPweqY+5GTP+eM8Sj8MrKKhI6SbF5nugIIxbPJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JiFJ5PCr;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32165606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 19:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32165606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JiFJ5PCr
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bba3afdf60so4336103a91.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 11:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798745633; x=1799350433; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eWU11mPKStJ5LeKaMKYreGE+tRz2suLKvuwWra9J0lA=;
        b=JiFJ5PCrR90eJq4K9wOhackDiQ1ybyFOZG5qiipcsMLqZ1qUKXqa8B4RZadXBARqvq
         lhU1K4izNGM/nwwXoLU/CCkZ+f92Pd/l11BIjBKCuf0cCyGQpjxTT7Xe1i0ckQT+T/4i
         GzKyuPwL5Df8GIgIlW1TgDdKtTeKHWyjdaF5UpCT3BHe7gas18X1u/3TkLurypLVQ0ED
         ZYRpteLrgYePOkqZpHKKX2+JuXf9fuF5CIYxeNiA7+12CCPf8TSFbNsfP557Ov/MQW+v
         eGTzc8SlR5Nf1mlNPCXQvOYwEUcXhAIxGMCqcN6gekO1BSfh/KxMBwils7Imo6VgctU9
         sSVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798745633; x=1799350433;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eWU11mPKStJ5LeKaMKYreGE+tRz2suLKvuwWra9J0lA=;
        b=iEIy5kvlUdWGBNK/2884y98wXsCJYPQE0vSnaKKFP8bJAeQSPHKWCmC5dnekkUg5jZ
         emEMBTcH9dvnPri/Yf23IfSzzqxzwyuxSZ3L4AZqnjtO3lpLQKzHDaplcYrY/0rAgTWv
         v4VgacdzOPseFRGl5+oGSY0fR8Y06xWdTuA2c692eGaSVj3/CYcuoaW2D6t7yLlKcqgT
         /mU5XC8kCEVrcZQNwFihy3baBjDL/RHcRhQB/PsIi9maVthFwQbRBf2prKStFLQvrc6x
         6ySCGyHhI8m+7QQvVbkJOdGfLlvFUXzhrJfPaxVeLtLJ2bq16DkE3Yel5y7I9YfqQIFz
         /73Q==
X-Forwarded-Encrypted: i=1; AL+hErEbpefsE7Om1EVJRSe+9WYICF+LOrtpuGxQ5Rwij4+7hPhJeQus20BcwL5kx1AqHwudGjvT9v0=@vger.kernel.org
X-Gm-Message-State: AB4q+uETMDr3+1SP1WIfxPBNnzV7/Gg1hzcq8u6Bhl20AHSYw62LyEPF
	TauwTcekQ38NyEQixjmR5ycqfilg1/NrlvJr7M9yKNFlvAGSxwz+g21hmrvJ6sQfhEI=
X-Gm-Gg: AZFdTZet9WmvVuz4IaDJsYf+uZr6UllnvYP/r23kyWBEHGWiX499u+Sle0rKfiTEtTv
	qYawiLIuN06T8W00WLFELXz+P7o7RWWDGXjSS3ofpc1sIe+NROii1TF6osobJ8jZc6D3UfdjfHr
	tBwggY+WkNWmcb6R37hsxTGOOLHdzZLzqRSP8M4WDxZwvQTkg9nk0uz6CjmHIU2NV3idDaU2b6T
	fC1X1+OAxbuFLqxjaaRinKvsa0tuJhbIfh6rVbGO7YEcJHlrqlCUTIleIVfX7sgupqjuGlJzkRw
	z0uOVTlGom931IUejj0q5fnXMbi8B+0NDfFZMJRlMsq6BPocfA2ABXvM1Tw/xhQjfWpdotEHTnW
	H5lthkZ/WoZVXeorzF1Fp8e1Gb5ZoejBC56Rp6aG6ajsFMNiMOiXP7s2h9J7tVY0mifjZ0jybv+
	1g0ZgjrkLiMi9b7Gl4OyigOEYqzlwa2I8Ahs1japijTbznh+kaC/BLjUefagHK1CkjANCqaznhm
	RxAg1I6gd4lWoZ2lRB7WVHjEi4U8y0ge+2/pnrdC5W26iG4K7BIMwPz6rv1SnUHdAm52L/9chmT
	jbF4br7bTDx+zwMiUj7zEMJeUWqOKNxAezU2rofLE7WSOvdn7tD2wnjqDEYlnHcl/UI6Jm5uuOi
	sMO9DknFS
X-Received: by 2002:a17:90a:d443:b0:3bc:78ba:c891 with SMTP id 98e67ed59e1d1-3bc78ca215fmr10947517a91.21.1798745632472;
        Thu, 31 Dec 2026 11:33:52 -0800 (PST)
Received: from localhost.localdomain ([182.69.132.232])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm60595243a91.5.2026.12.31.11.33.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 11:33:51 -0800 (PST)
From: Arnav Garg <gargarnav2007@gmail.com>
To: sgarzare@osdev.it,
	bobbyeshleman@meta.com
Cc: mhal@rbox.co,
	decui@microsoft.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	stable@vger.kernel.org,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-hyperv@vger.kernel.org
Subject: [PATCH net v2] vsock: drop the transport of a failed connect() in listen()
Date: Fri,  1 Jan 2027 01:03:41 +0530
Message-ID: <20261231193341.8077-1-gargarnav2007@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

If connect() fails, the socket goes back to SS_UNCONNECTED but hangs on to
its transport. listen() is fine with that, so you can end up with a
listener that has vsk->transport and vsk->trans set.

The virtio receive path doesn't expect that. It skips the transport check
for TCP_LISTEN, and virtio_transport_space_update() uses vsk->trans as a
struct virtio_vsock_sock as long as it isn't NULL. If the failed connect()
went over virtio too, no harm done. But on a Hyper-V guest vsk->trans is a
struct hvsock, so a loopback connection to the listener takes tx_lock on
top of hvsock::vm_srv_id. That starts with the local port, so the lock
looks taken and the CPU gets stuck. Any local user can hang the guest.

Drop the old transport in listen(). There's no need to call its release()
first, an SS_UNCONNECTED socket never got connected so there's nothing to
shut down. listen() after a failed connect() still works.

Fixes: c0cfa2d8a788 ("vsock: add multi-transports support")
Cc: stable@vger.kernel.org
Suggested-by: Michal Luczaj <mhal@rbox.co>
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Arnav Garg <gargarnav2007@gmail.com>
---
v2:
 - just call vsock_deassign_transport() in listen() instead of the full
   reset, no new helper (Michal)
v1: https://lore.kernel.org/netdev/20261230082915.47911-1-gargarnav2007@gmail.com/

Tested on mainline with KASAN and lockdep, using a small fake G2H transport
that copies struct hvsock and hv_sock's init/connect. It still crashes
without the patch and is clean with it, and vsock_test over loopback
passes. I saw the original hang on a real Hyper-V guest (Azure), but
haven't run the fix there.

 net/vmw_vsock/af_vsock.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 4d37980f4..d755c3361 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -1989,6 +1989,11 @@ static int vsock_listen(struct socket *sock, int backlog)
 
 	vsk = vsock_sk(sk);
 
+	/* If a transport is inherited from a failed connect(), drop it.
+	 * No point invoking transport->release() for unconnected sockets.
+	 */
+	vsock_deassign_transport(vsk);
+
 	if (!vsock_addr_bound(&vsk->local_addr)) {
 		err = -EINVAL;
 		goto out;
-- 
2.50.1 (Apple Git-155)

