Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706653;
	b=ThLuxeUONrJNHW7gHYNKPMQA+PTipdP8CXhUWNjiYBgM3yBjpVaO7IjP9HB2LXFLpLOJ
	 qyxGX77PP8WTb1j0b5Br9QEv+YKR2onn2qWg2PnFvn/M3aLloTE8dU+ntRVSVm3H5BU2P
	 1fq12eD53hGiVyRljAQl0ttQT24Nhn5ZSYUq3ELU9lqu48ZpAMdFfUw99jT1pyjLkkhfn
	 cU3xcduvoRCJbe/wITdaDDiBwNWKCd/JoU5WwT1N3mW/irishcTVgFj7CZrWnS9+Bt0SC
	 gU0nIimE44XhT2uPM+vFauRM33rppfWykCOlXvg5Q1dIGDpYV4iw+k6nLc2g59DFfjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=//1A6ue0v2/oWf/nJY457lqX/D3gl/p/Q7VV3jWypBM=;
	b=BOYK1owgNXMlA3I+bjmkrK6AsiVmsp+fPk9rC3AemV354hTQpveKFBfVi7+XVhGMhcrh
	 4cjJfWCd85/wlxBu2l26yPavjh00mObUQHVWfM0XHdYswYXKAVYJSGbEvJkLNgsia3Ibc
	 /IoBnRiBLBvOklU74A710dJNXDg+wSjYzXKylv6gz2uYjvyezt7DTt07iwZRMMPGHc7J3
	 VYNvlLKDrB/ET/FY6ZVlrPUQT4YT3R6+ieNjD6vYQ5rYLkx2yVfkFYaD2tCL4vuZGuA5A
	 VNUei9IJmy2mhZP7147BNO7XBlRj+EyGeVwsrqOPrsK/eGupK44DxHmBsXTpoYNZJoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbf3T7Ly;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32274606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 05:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32274606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbf3T7Ly
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b439e37813so2800668a91.3
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 21:10:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796706652; x=1797311452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=//1A6ue0v2/oWf/nJY457lqX/D3gl/p/Q7VV3jWypBM=;
        b=mbf3T7Ly0ziN7V44mnYYo0OThyHmzQ/NhSQswG6Aghu9KLyKQVIQldbivsg8EBQn4u
         uVqYF9ZHnYzPMDBjEPZka85ZenlIP/DnWhCnNk1ByqkPz7Bd3QmuD6qdQuarMrCTr3d2
         krQMmOqzvG88HESjRIq6ItBOu320wxsOG00yu6LXHZCedZykCOjg8x4Jho4eZh4dSHEt
         ULbE+d1EKD1aLV2flhjHI4iBQfCDfzo7zVwEygFBiAXuQ12chK3E19AzURxwwj6PBWea
         3215Kc36ggNV4T0KCF5M5LSmKzvt6x5bpM4KzGyFnRoNsmnG064RxKTZWGePgAPgFsoD
         3lUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706652; x=1797311452;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=//1A6ue0v2/oWf/nJY457lqX/D3gl/p/Q7VV3jWypBM=;
        b=2bSZCc9Aocc/u3xBmOKOyOhU+610+og2evDPy/qiRbcwoLXVU207nLvHamxLuRp3j8
         zaXYAYdGYAdhRTtjBJPCaRkLlDTmnWb+CHtocvZ3eGg8fTGFa0wAx7sD5hvA6TS3SdIF
         /VpTlw5odzFvVEslxnM9bj35Bi5YOuLKmt11FfjyB4Un+8BUtO33XHzwz3X+eRGfpQNW
         N9nFJv6pZO3Sg3mITP0+pvHF/e4tFTWMq/mwJVhnNrcaN/BZ9tjs2nn2xW67Y9+DRtMA
         6wBHhNQR24MFgBAddX+yZqzLeYCz2DywZkc6ENYepQRGHN5HEE/EgKNRelSm2XHvn9Ni
         GJBg==
X-Forwarded-Encrypted: i=1; AL+hErEuHuJySqMQAkbVpMdLIpvszG0hikjQ9FCcNtFbbIdk8m7uuokiBc5g7cUefsApT/XM8ZqgQQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlRz1oD796zDUWxEoOkJsCppSjpkH0uisUWzU8/xf889jYwpVJ
	eukOTKMzpKKC+wgjhhfR35CqYntyBdgNWgQxjfbyEj8Bb+kmD0yvYNU=
X-Gm-Gg: AZFdTZdpJj5qf2zw2I1FSp3sHzYF6Y17lY38aiL/BTfz0WgYBZ3Ff63h0V3z27wc+4V
	OQ3appifEqHVRJmH+uH/bVsebqBw7L+7dHc8TMPOmwcO9lgmvzlgAt/QcT1JOBRZQuTHs3p+KRw
	vdAksZDtXRGLZtNHPGv4B/BU3dGgGXfFpG8WSEsGGVlnjjUSWyTIcJrWcOY8DUtnbd2mgDI70nz
	Akoi24zvi02sSnp7xjYrcsYAxZbSTJTWc0OKE0uwMFRIe4uflDN7uKY45hZ6AU0860IZhSn0981
	7vItHc0BTQCmd8ooAEvFfEWvhsBuPpzdP7RMNsgkRcCKb4Fl3Q7MsjU2AxY1tid6SPP251lmxrs
	JShCOWw37+AH6Y8ZMvbXoWxD7GbeMyAnj6hz3PMopZm8Qyh9pSZKovjpyxlYCmUm6MXUJHSYdew
	Vyj1Md2iUTMfxGe7HQkOj3JleQGiYv2dPlD+QWzkspgRV+mH4EjDXT1qLMnRQeDDIu9JyhWntgO
	N1WAq0LX5vp0QC5t4yzpniydlVK0yUT0btHtVNBmDkdOMIBM7whfoeZ5IsbkLfSzzen9w2GqqDL
	bWO5nJG/k6gfz/bo1cVOZBi11Iv0Fu1+IRYJJeY1rcn0FukbhCQaqDUyYjhTFDJPVMUpmfGWkSf
	7qZQCDiSOANy6qA==
X-Received: by 2002:a17:90b:1648:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b5e062264cmr11244433a91.25.1796706652340;
        Mon, 07 Dec 2026 21:10:52 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bde0d4dsm2183224a91.14.2026.12.07.21.10.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 21:10:52 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Tomasz Figa <tfiga@chromium.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	Xuanzhe Yu <xuanzheyu6@gmail.com>,
	Yige Jiang <yigejiang86@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] media: videobuf2-core: fix dma-buf leak on __prepare_dmabuf() failure
Date: Tue,  8 Dec 2026 13:10:46 +0800
Message-ID: <20261208051046.18219-1-yigejiang86@gmail.com>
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

__prepare_dmabuf() takes a reference on the dma-buf of each plane with
dma_buf_get() and keeps it in the local planes[] array until the plane
is attached and stored in vb->planes[].

Commit 95af7c00f35b ("media: videobuf2-core: release all planes first in
__prepare_dmabuf()") made a failure of attach_dmabuf or map_dmabuf jump
to err_put_vb2_buf, which only releases the planes already stored in
vb->planes[]. The references still held in planes[] (for the plane whose
attach failed and the planes after it, or for the planes after the one
whose map failed) are never dropped, so those dma-bufs, and the memory
behind them, can no longer be freed.

attach_dmabuf can fail for arguments under userspace control, so a
process with access to a video device can repeat this at will.

Clear the local pointer once a plane's reference has been handed over to
vb->planes[] (including the dbuf_duplicated case, where only the
attachment is shared), and go through err_put_planes on these failures,
so that the remaining references are dropped before the acquired planes
are released.

This was found by an LLM-assisted static analysis tool under
development. A reproducer using the vim2m test driver under QEMU, with
no kernel change, confirmed that each failed VIDIOC_QBUF left a dma-buf
alive after all file descriptors were closed, and that none is left with
this patch.

Fixes: 95af7c00f35b ("media: videobuf2-core: release all planes first in __prepare_dmabuf()")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---

Notes:
    How this was made: the bug was found by an LLM-assisted static analysis
    tool under development; the patch and changelog were drafted with an AI
    coding assistant, and I have reviewed and tested them.
    
    A reproducer is available and will be sent to the maintainers
    privately, per Documentation/process/security-bugs.rst; it is not
    posted here.
    
    Testing (arm64, QEMU virt, v7.4-rc6 292ac9b693fa, vim2m, 256 failing
    VIDIOC_QBUF calls from an unprivileged process):
      without this patch: 256 dma-bufs still alive after every fd is
        closed, VmallocUsed +153616 kB
      with this patch: no dma-buf left, VmallocUsed +16 kB
      control run (same buffers exported and freed, no failing QBUF): no
        dma-buf left on either kernel
    W=1 build of videobuf2-core.c: no new warnings.

 drivers/media/common/videobuf2/videobuf2-core.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/media/common/videobuf2/videobuf2-core.c b/drivers/media/common/videobuf2/videobuf2-core.c
index 66d5cf1e1aea..40a23b70f090 100644
--- a/drivers/media/common/videobuf2/videobuf2-core.c
+++ b/drivers/media/common/videobuf2/videobuf2-core.c
@@ -1487,6 +1487,7 @@ static int __prepare_dmabuf(struct vb2_buffer *vb)
 					vb->planes[plane].dbuf_duplicated = true;
 					vb->planes[plane].dbuf = vb->planes[i].dbuf;
 					vb->planes[plane].mem_priv = vb->planes[i].mem_priv;
+					planes[plane].dbuf = NULL;
 					break;
 				}
 			}
@@ -1503,11 +1504,12 @@ static int __prepare_dmabuf(struct vb2_buffer *vb)
 			if (IS_ERR(mem_priv)) {
 				dprintk(q, 1, "failed to attach dmabuf\n");
 				ret = PTR_ERR(mem_priv);
-				goto err_put_vb2_buf;
+				goto err_put_planes;
 			}
 
 			vb->planes[plane].dbuf = planes[plane].dbuf;
 			vb->planes[plane].mem_priv = mem_priv;
+			planes[plane].dbuf = NULL;
 
 			/*
 			 * This pins the buffer(s) with dma_buf_map_attachment()). It's done
@@ -1518,7 +1520,7 @@ static int __prepare_dmabuf(struct vb2_buffer *vb)
 			if (ret) {
 				dprintk(q, 1, "failed to map dmabuf for plane %d\n",
 					plane);
-				goto err_put_vb2_buf;
+				goto err_put_planes;
 			}
 			vb->planes[plane].dbuf_mapped = 1;
 		}

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.50.1 (Apple Git-155)

