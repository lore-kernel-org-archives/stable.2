Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005405;
	b=xEIyPMGKloEm96nQTyutNtSvacl89FzV3mxoe3pkFCwdMjCY9o7GHVGFCpFaaPA5wuS8
	 4ThjC5TgTR02gGqqnbYWzl4GfyAysxT0S6WDraTtgiNkPs1/jUW1aA6TuHNBN4Stjf7rm
	 p5X3ysk3QSPVcHe+/eWODlTYlz4D8kegYw/W9g/c1431j9baQzdmhJE3mjaBPqpP2r6dR
	 1cmDbVfQYEsM1evs7zBq1sr2qgyPrANyzmiqbARRBt4mpQ1obU8PYv/6MLZaeKDjNnc7G
	 hB2w0Nx2Ss2O2X1CZpOlAaivEWDKG0/MRYqwwKuN2di7DXccm2VQjsBHcn54bnoPsCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bh2QthhyyN0xfU0neEosovCGjKY5tQKqQktKl+x6ahQ=;
	b=MkR5UIDABfLGlbsK9JogE8m80QXk7KPjFCTLvd111pNXcNJAWAuKnVqVHyxxIq8VcdrO
	 ioROzb2zOPwmmyaN2WXHs3Lt6apBkQWzTysZMk8/rnxhMIKlJCYvQKAADdG4lw/ojsU86
	 T0zZ7d+RK0UcBrP1HHSZHheFx/TMGvAw84mZp2uVMB+kwA1sRvf0lsUHgVLVXp0JXh+sc
	 k63loPZMajDr1aDUYBa+dF3ecAygR90WXOR3d/S33najFz7TU5AI2jUS7kBC5Sxl9jWeG
	 Aeg+W0M+o/64p7BHj6fXYZks3kFLahkyUb8u/G9OlPN9Al0jcu2iSe3rdIfgMqEqjVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqL9mGt6;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE98E606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 05:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE98E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqL9mGt6
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so14729915e9.2
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 21:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005403; x=1798610203; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bh2QthhyyN0xfU0neEosovCGjKY5tQKqQktKl+x6ahQ=;
        b=RqL9mGt6tlErAvAGviVvQU1G7dmQyY/88/4P3BgUn9IaOtbHKMohi4jmntKzuiVmqp
         yb6fMsrvgV2L7eLGe8tCgTnPSSOgkT6Xrct9aDyrBt6RtDhsX8oxF1hf9ccdRRGx4Rny
         0UgtOqHzo/x7ydeG1wVWrH/Cy+iQ8TndUyymcyp9lHYCuhj3RhOpZBEW2BNPbiS0zHkQ
         BjHH+Dv99HPS6rkZemwGziBROJ+iEgGNRUcnRv/s+K9p+8E9rvBmXNEHh+bTbeJB3EaM
         EwaWedrQudX675gJoErBKxk0bhmE4GDbqddzAJeZeERDsikNLKGiC5LkjqG7Ln3AMst4
         pxqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005403; x=1798610203;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bh2QthhyyN0xfU0neEosovCGjKY5tQKqQktKl+x6ahQ=;
        b=rvTY6Q/GP7caHwhI6zr+YGM7eXiUZBGy6xye5wYDLB8vOVqnV3DlW4Uzv2bICBXFRE
         yD/e4zn7dpe6ZxQIpS9prNgCM02FZmTjcKxBPX9KeaTblfQsAYS7LQHyFDUL+Yf9Zt8x
         JW7GvRqEJkbkt8ejO0gA2pfQUVfTtObadDQQrNTqO6S6AfSmQP5ZzY32ALqvOp0ciZV3
         dXm4JuCSduko41WNYkO4M8tUfnA3kF9OXEuf/VoCWtaNnM8uRmfJB8jQ/T9tPlB8JDCT
         QplQ4enLmDR3LE8o1WejXY22xLKcvdiC1Xmnkrc9sxrEHh0fx5cjfhDxhkPErlxIIY9k
         WRbg==
X-Forwarded-Encrypted: i=1; AL+hErEbLGevnD7YBjw/0/dcrU8iyiXMRB8rdluHl1gRIGWGYHmC3CJa3B7cn6MM7ETGpjpqs5qPfAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJAs7V0ZE7hBthXWR5lGoXHPy4wAHrU3zlHGkwqxD97PrYIwOs
	sK3wK4IJKa3EcdyB6mUi2HDIgP5QVNjOsvHVWsP2yqF1Fb4WCfsLlG0E
X-Gm-Gg: AZFdTZeRCzFLA9lew1quiVU2EXbv97CGVbzTQKkjEjLVyJm5QQpkIPqFnz1pzL3DsQw
	PwARcW3+o0glB+EJ4D+P7w86GD+eqo52nsSY29lylYltnnmyUmmTa+YLSPogxWODcEytAcOhf7e
	wRRCHqpHvfhLY/kJPQnhCirtzMsddpl9LpF2SuwYkOKeqc+VMtG+ksy/Dn4KjrVfmD3szz1oRU6
	iwVB4YaI48CPwrpvP03k5nu3A2dJEAXsrlbcQzX/3FMuiAza5HLJVrr/eAd2fdx9wf3gZsUE7Vt
	W8qXstB1J32vCoP1IlPOpSN169ViqRnE1osBmNmel26zLPre01AAH16IWodeHiKsMe+I687IIbU
	by+BWbSEYeNvC7ehHNx0lqkamgTgQ25h9SJBnIGo8BFH7ym6V4KTKbUVEiLEvyQzjmSVjAooHXr
	yLJfsewRxQ+X9yDgi1e2HJFK94zVPqjbkagBMKeoNpYlAtrXPt7WYGQRv7e0rHNlut7FWfVt8Uc
	CUAO6aPf1qV4m78iH52dMN3jVXpauR1FtqVZAA8GuB37lTCS7mts/p7N2ggQvuE2J+8ApEay2HG
	7rdJl1oJEeSe+B08nby+k3WFSIkwfOYQ2Hk6XPZH+4ZPsC/9I1M2PUq+5pNrHra4iIt3Z6OMWZ3
	wLRHtkpNazbEt4g83cu7QSIblU7mNaHdPb1lOvw==
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a349 with SMTP id 5b1f17b1804b1-4bdcf895608mr73710825e9.7.1798005403110;
        Tue, 22 Dec 2026 21:56:43 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46fbcbdsm161535605e9.4.2026.12.22.21.56.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:56:42 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v3] drm/qxl: fix lost release ring notification in garbage collection
Date: Wed, 23 Dec 2026 06:55:54 +0100
Message-ID: <20261223055621.431448-2-megia.oscar@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223055621.431448-1-megia.oscar@gmail.com>
References: <20261223055621.431448-1-megia.oscar@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After further investigation, I have discovered the root cause of the
stall, which manifests as the following error:

    [TTM] Buffer eviction failed

I observed that upon exiting qxl_garbage_collect()
—just before the error occurs— the state is as follows:

[   45.461983] qxl_garbage_collect gc end prod=3685 cons=3685
               notify_on_prod=3686
[   45.483887] qxl_garbage_collect gc end prod=3688 cons=3688
               notify_on_prod=3689
[   45.519273] qxl_garbage_collect gc end prod=3692 cons=3691
               notify_on_prod=3692
[   61.996800] [TTM] Buffer eviction failed

This indicates that the host has pushed new data after notify_on_prod
was assigned. However, this new data will not trigger
a notification, thereby breaking the notification chain.

After assigning notify_on_prod, a memory barrier must be inserted
(the order is critical), followed by a re-check to ensure that
prod has not changed; this guarantees that notify_on_prod holds
the correct value.

Fixes: f64122c1f6ad ("drm: add new QXL driver. (v1.4)")
Cc: stable@vger.kernel.org
Signed-off-by: Óscar Megía López <megia.oscar@gmail.com>
---
v1: Check if prod updated on qxl_garbage_collect().

v2: Updated Fixes and Cc.

 drivers/gpu/drm/qxl/qxl_cmd.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/qxl/qxl_cmd.c b/drivers/gpu/drm/qxl/qxl_cmd.c
index 0be2c4334b74..514dbfc06505 100644
--- a/drivers/gpu/drm/qxl/qxl_cmd.c
+++ b/drivers/gpu/drm/qxl/qxl_cmd.c
@@ -160,10 +160,20 @@ static bool qxl_ring_pop(struct qxl_ring *ring,
 	spin_lock_irqsave(&ring->lock, flags);
 	if (header->cons == header->prod) {
 		header->notify_on_prod = header->cons + 1;
+
+		/*
+		 * Order the store of notify_on_prod before the re-read of prod
+		 * below, or a release pushed in between is lost for good.
+		 */
+		mb();
+		if (header->cons != header->prod)
+			goto clear;
+
 		spin_unlock_irqrestore(&ring->lock, flags);
 		return false;
 	}
 
+clear:
 	idx = header->cons & (ring->n_elements - 1);
 	ring_elt = ring->ring->elements + idx * ring->element_size;
 
-- 
2.56.1

