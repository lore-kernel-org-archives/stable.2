Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726811;
	b=WUqrU/fxOjy4F3rIiglYhwsgZeswj47aKt9103Ditt+2RfXU3FozOlQ7D3naHcpEfhUm
	 YVMyU7N8Xi3MF9i446j/8VLfXBDCcztRxB3Uh5Ezkm1Iikg3U3ffucBD957BXVNLAMRSL
	 0zOU6gsBN+mfVHLtmKLZ6iLOE8iYqpMhrN5etWNDfYU4p5tfuqh9OzOXHCm7rLKylhJPR
	 5jQtbZAx00Vxi8jRyDHAd1gbYjOK9jjgHNCk2MSN+McKy5Jm8lS7VHBUpHlbdw0x2awuY
	 yz1qVEGXjL6ACrQDp4ioa/qbCetD+4Y0ox2zBUbhucbQU4BJuckSck+UAmFnOSv2iwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LAB6X2Xqc+K+rIWYu3QRXnQ4czN+zPV/dxpDRPAau1c=;
	b=VHIJOI1cYWppwsQEoJrwffE/LDcXg1c1y3j0VIjg6H6qEQqaYnQCvC4DH0uD4VLL6/BY
	 hcbXW7bWsvWwfJhPTAnYXYnLSnSkubRHLJYO4pTHk2BqmUwl8iEjWFVtmb4tGBTvLuZV2
	 0Skp++BAzWf/ZqXfxuyRPE9cmbEBBR1ucOlaYCXqQGFm2M+mkF0dp/b4LdWyvxTq/H0aP
	 p2osAdwGjXgiFz3e5OMxY7XvYVmDz5h8EF9khGgl2hv9chlY+ws/etl9AOD966pLDun92
	 /cb+N5MGbLfZHWMFLW1WWCJBp5s5hqP7RrZP6pRXYcJnD6AQ/bS/3dpcObZRh/QBhHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RetFF1dn;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B895606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 10:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B895606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RetFF1dn
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so8045185e9.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 02:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726810; x=1797331610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LAB6X2Xqc+K+rIWYu3QRXnQ4czN+zPV/dxpDRPAau1c=;
        b=RetFF1dnWo/wwxl7wmqYQK6mQccLuikCEgoOvNA5/fe4w+vn/M7d0Tftl3xphAruIw
         ckHY66Q+KJn+Z7/Wl8InQ+l27mKITR8rW0fgzsb8pB7PV4fasmQvhjy/eWS66l7upM3g
         vNyJldt0iHFpQ3DyvHKbZiv5IQBgwLBVh1XBpM9P5c9rsF1NPDEYCZIRKTtM7sCA3hWR
         xI1e46gwyAwnm0B1mU+3pd14M+IqK5ZKXQjVqsjCo/SzScVjcQgc7akp1teZXGg4l8xh
         GP1cHkZh5Bm8bvPUV/T0lICx69YMy7RQrEsI7MpMbIw4GFYcRJbZ23AVd0xCtyN2qsrB
         5l7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726810; x=1797331610;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAB6X2Xqc+K+rIWYu3QRXnQ4czN+zPV/dxpDRPAau1c=;
        b=R+Oj3/DRMGyn7NAXhsGa1xvww6tfTD/mZAy5AriCxx0zRZTRY5AWhEKdXfY/vB3WcZ
         qvRidgE9U49OpkG/XjqaHii1PtgzRt5lxIq4FT6yfP9hpNc3DK/IJCClRnfcImZiC79p
         iuB+WqAiZ+WoyQ5/Mm1rYcmLKTd0Tj2reB+Fwsjf2XB9PP5Hxkiho/vPl1JXCXc6uIe7
         GpHFMoD+Tg3yOTx1qOgBLhhIAG3rbtfJicD8sp7ieQf+uI0eER+DmKgI+J8hVSOChMu4
         rVx6U3xntBDLtPN5ArnBivazm6NtvrD2x1FQfc5Fp6TfEAz0p7I2LrBOIwP48pe3Ms95
         sh9w==
X-Forwarded-Encrypted: i=1; AL+hErGVrRFe9makQh/pgVsagFDvuiIcQIkTIaZKAu5+HA0lRBiHq3sCfC7cv4930nXiRFoGlH2OcUM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/y53GXV5T2tDt+MSi6vmYr597o0UqqUEhbGcKCVOoh1jgkSz1K
	T/nRYslgfu9eNhAvDCQUdQvCH3rheQzaeVOg+9/0YIef7Ik3A1amrLvr
X-Gm-Gg: AZFdTZfVZ8kna6UoRvXMCM5udKeIVWOwoSNbEcDeqWzna8VUZ970FujEw3D46DgL8rt
	1DnS56irAYKrE888jSSqIMm4j2TCFq+r47CplpmpxVih5ypHQcLS8rgVXkrJqA7hfPtHa8RBvdu
	uqjVNJGViCpimsH5OCc/V6Vv6yjjYOx6XOjy/mNcl1Gdutdh3wt/lB/DlWi2U5Xb0uuHeIZVx90
	mnfKb7kPEWRQVQy0ucAaM5B1HZ2LvCcUG5cr1OeZc25sIX+A3y3u0ctB+6FRA7TxPGpG/KebALG
	XsdDE1q5J00/hbuTZx11Zpl6RIcfwg6Ea+E9+lf5eb8iX9XnG3ZT1qxXMv6yvjgEddjvSEP+Ixm
	m5GkgrZGFHbfm06xBAHPlBouKSzdMvYuyH/sldPGG/1KsCGq9gdciAdCyd2gONDyP0fwvvrEUV6
	VfcEHJzstPvcPFMvh1OThy3czcOOWKPFjKcaQfI6fi8qoldavT7gCbZ52/elnTt1H4aWAMS3d5M
	9prjdxUY94G+vOQ93pQR5kZlwW7lXxFlvA+Qss3OgnD7cjtKM/vmtSoMc9vYzg0vqs7hxbDhOu+
	lDiPDNquodhDOiT8G0rndASe7w==
X-Received: by 2002:a05:600c:4688:b0:49e:65f2:db64 with SMTP id 5b1f17b1804b1-4bc06bae1cdmr46091305e9.5.1796726809844;
        Tue, 08 Dec 2026 02:46:49 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c55014sm44269725e9.2.2026.12.08.02.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:46:49 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Zhi Wang <zhiw@nvidia.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH] drm/nouveau: fix a memory leak in r535_gsp_rpc_push()
Date: Tue,  8 Dec 2026 11:46:37 +0100
Message-ID: <20261208104637.792243-1-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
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

Since commit 9802f0a63b64 ("drm/nouveau: fix a use-after-free in
r535_gsp_rpc_push()") every fragment of a large RPC is sent as a copy,
and the caller's message is freed only if the reply is not an error.

The message is leaked if a fragment cannot be allocated or sent, or if
the reply is an error. No caller frees it: r535_gsp_cmdq_push() frees
the message it is given on both success and error, so callers treat a
pushed RPC as consumed.

kmemleak reports it when the first fragment cannot be allocated:

  unreferenced object 0xffff888141940000 (size 163840):
    comm "insmod", pid 4806, jiffies 4294989688
    backtrace (crc f2232866):
      kmemleak_alloc+0x61/0xd0
      ___kmalloc_large_node+0xc0/0x130
      __kmalloc_large_node_noprof+0x25/0x90
      ...
      __kvmalloc_node_noprof+0x54/0x210
      r535_gsp_rpc_get+0x4b/0x260 [nouveau]
      0xffffffffa78de195
      do_one_initcall+0x116/0x6b0
      do_init_module+0x266/0x810

Free the caller's message on every exit of the large RPC path.

Fixes: 9802f0a63b64 ("drm/nouveau: fix a use-after-free in r535_gsp_rpc_push()")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Found while reviewing a 6.12.y backport of 9802f0a63b64.

I do not have an NVIDIA GPU with GSP, so I tested it with a small test
module that calls r535_gsp_rpc_push() of the loaded nouveau on a fake
GSP in memory (the unnamed frame above is its init function). Tested
on a 6.12.88 debug kernel with KASAN and kmemleak. Without this patch
the message leaks in all five error cases; with it, the message is
freed once in every case and KASAN reports nothing.

 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/rpc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/rpc.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/rpc.c
index 3ca3de8..733e382 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/rpc.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/rpc.c
@@ -685,13 +685,13 @@ r535_gsp_rpc_push(struct nvkm_gsp *gsp, void *payload,
 		/* Wait for reply. */
 		repv = r535_gsp_rpc_handle_reply(gsp, fn, policy, payload_size +
 						 sizeof(*rpc));
-		if (!IS_ERR(repv))
-			kvfree(msg);
 	} else {
 		repv = r535_gsp_rpc_send(gsp, payload, policy, gsp_rpc_len);
 	}
 
 done:
+	if (payload_size > max_payload_size)
+		kvfree(msg);
 	mutex_unlock(&gsp->cmdq.mutex);
 	return repv;
 }
-- 
2.43.7

