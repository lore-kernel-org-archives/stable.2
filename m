Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746878;
	b=vmJNn1ACKV/nT4waB8QogHX4Ea8k3aM0E2osWUzuyhkQkD55b+GCWvEwkycLYdKdOtUo
	 qBHEo5rkUZTVDKAwZWMMA1K127B8GW5tIOwBCyXHv4KdllZg7DGNGY3J1EVYitQwdElWQ
	 7OJVqcrGnqBpDG3qQ2axOUsHJW1q65ovq/aA5j+OeTpyAiLz4XY3m5MSNCHc3HF0dVmmC
	 BLJm3uC96fZgzoiycLrEXyiHBhX7t5/wYVicoYWR37dXfCYewmUeO+m2YGI61i8vJVWKR
	 IyTk4QcQjJ7jjbYOj0MSagtlg69qAUya2STZvDUgfaFZeVyAKgZhX6ouFlXLeiK/U1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=anGDTak+PgNqsx48XK13LOtFXqVvIgfxXsde9Gf8Z0g=;
	b=CAqvy0bKnlnONgYjU/k4OSXmzxAn+7urKo/odr/KM5lH5/f0Njr9ddBpgYWP+9Z0xQtM
	 rIJ6e5LlZDQME3Ihx+DoaC0TmerNSrORt81nU+CqiRTHLodej5NUdjssWw5OvQaYI5YiS
	 jvK9i6JxHBD6Bea6C/HcLGvRHXwEw5F13RZS6N5Mmr7LgGlBPPxfZ5ncHJvYHlNeIW7e3
	 QjCrntVwWqt5V0k+061lZSJleei1HJ7iQ2edR5YgqLhGZC85HHvs8djgsH7b6Imz6m9Kq
	 Vw1FA1Rc/9G0M17Vjo3t5jd48PJykLrTNqH/iey9tI3vVgoSFxifOgtxJuOcIWeOcKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFiOL8s3;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E17B2606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 19:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E17B2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFiOL8s3
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so4954152f8f.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 11:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746876; x=1799351676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=anGDTak+PgNqsx48XK13LOtFXqVvIgfxXsde9Gf8Z0g=;
        b=ZFiOL8s34HK6qb/23Pzz9ud8HThraeLY8TAdA6eazNHkdFjZuivTxL6Dvfr2QcRy2J
         AkwZxjYikvVgo+sXRs1JcoW8SU3guE5vc8LdHmqIwgbD6bG8fu5wJsZrkbMxyVYv3sU2
         HVo1SXohkRZDhD5ylUv0SdwPSlZ6XC2Z5s6wWOt8n21IqNnB1QHgKpFMhLGqtZv4BMRM
         vuow86RZ7oUf9Oxz1Rh3B9AHWfq8ugUQJjuI5O9sSRrApiiAf0uVKxx1IDNVQ5Y8hVpX
         MFgR2hA2wCtBhdoUDka+cT+c2JrWojpSwpTfDicN5MBKJfgXMd/Gbf1I/AHIpPSzVBdK
         zRUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746876; x=1799351676;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=anGDTak+PgNqsx48XK13LOtFXqVvIgfxXsde9Gf8Z0g=;
        b=MjyrV5CFnkn2KWQtDBbrx3IanEEf9roi6rLjyw1uQWLzv5t5BjsUYBSCF6xkAbyd1C
         uCEIjpFV114t0JT7tbKIT8HgvuUPlmuSiEhmaHkz76E1099wH96jbGyFKKFk7hhQa5fd
         sP/e4vEqM5es03igU054tosjIk0S336wCt0aRWfy5DqCpn8O0UoFBwanSzFyA6K030Bj
         8eIfDX1r8DyrCLB0xvlMP5eTSWozOsHf3lq0RprlaPdFd+UlK3IdUUcehB9yRsyTh5Zn
         Nt1kj0wypYqnGNUlELLsJzoObgUbT+FFNHfacuQgGtV3f+uVWTb68m01z6tttYvAWSgr
         /CeQ==
X-Gm-Message-State: AB4q+uGWqBMbvklX2TNwRwOnu1BgvjXOF1exZeDdcYDemCB0U/l+clxj
	YR+T2N0H54je2lJTfGtf9Y5GV7Q4bEuyygeoEr/ReHmxrw0ENU8NRHhg
X-Gm-Gg: AZFdTZeuQPYw5KlAIdpmVHEHYL/08NEC6wHAnVbY0oW9E1iquJ7nmiklznVKH4wIprD
	j30hUNPt1ndikCPxTkKiH3RZxU5Szm53fDTCqJiMSxnpuSPR4/MnMvdBvnPwd3Vy+12IoF4Mp/I
	DTDTEb3Hw36npqt7Xr+GuXDx3+mUrTFzOZOaH7qzrbeMHDDY9dpQMoloLGQKaftz+I5winUHUd2
	rwfSZn98hlLnK0Kw3Rv0T0txKlPodP/DrcRWTBy5ljD9iIyfjbeRa6usd9mxmUDgNZcTvK/x89B
	In4gpWBPkW9qu/0alkN9Rh+XEJ4rrXtKh5MFt7bXuZul61xkSVNAxRvLbZyW9BVnmH1ql1w/AZV
	osXGfO27LJZN4WtZW6q6a9/HRteUKLDO7UAEOUbY8sQjJQN6FTCMh9WqH66ZeWshjzdMbvSUKMK
	L1iTMjU6I29Y/7mJK1B6ohkviY3pX1Ai/PVGQ26xGcRuE2wf/o3ZuJ8MRYJqI8PcBNvJOBStF1l
	ikylWKN/JTHV7Yqb4vek0hbyeyJI4N42PN4D/n+pfeYQZ1JqNWu/r1PGfhdfLuTQI9kA3sZD+ef
	mLh+ik8b5CD65BcXW9u+wAUkx/N/aNp6GUm8Hqj6+AujDrKT
X-Received: by 2002:a05:6000:288c:b0:4f1:5aa3:fa82 with SMTP id ffacd0b85a97d-4f15aa3fc28mr31952423f8f.7.1798746876021;
        Thu, 31 Dec 2026 11:54:36 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm62134010f8f.13.2026.12.31.11.54.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:54:35 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>
Cc: stable@vger.kernel.org,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Andrew Melnychenko <andrew@daynix.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	Dust Li <dust.li@linux.alibaba.com>
Subject: [PATCH net v3 2/3] virtio_net: release the XDP queues on suspend
Date: Thu, 31 Dec 2026 22:51:53 +0300
Message-ID: <20261231195354.463712-3-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231195354.463712-1-omermetekaya0@gmail.com>
References: <20261231195354.463712-1-omermetekaya0@gmail.com>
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

virtnet_freeze() drops the XDP programs but keeps xdp_queue_pairs,
xdp_enabled and the XDP queues in curr_queue_pairs. After resume, ethtool
can set the number of queues again because no program is loaded, and
xdp_queue_pairs then covers regular send queues. They are not cleaned from
NAPI and stall. When XDP is attached again, the next patch would also make
it use them without the tx lock.

Give the XDP queues back together with the programs.

Found by Sashiko. Tested in QEMU with 2 CPUs: attach XDP, suspend with
pm_test=devices, resume, "ethtool -L eth0 combined 2", attach XDP again
and send traffic. The netdev watchdog fires without this patch and stays
quiet with it.

Fixes: 672aafd5d88a ("virtio_net: add dedicated XDP transmit queues")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
New in v3.

 drivers/net/virtio_net.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index cca422128a..c7341a817c 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -7315,6 +7315,14 @@ static __maybe_unused int virtnet_freeze(struct virtio_device *vdev)
 	virtnet_freeze_down(vdev);
 	remove_vq_common(vi);
 
+	/* The XDP programs are gone, so give their queues back */
+	rtnl_lock();
+	vi->curr_queue_pairs -= vi->xdp_queue_pairs;
+	vi->xdp_queue_pairs = 0;
+	vi->xdp_enabled = false;
+	netif_set_real_num_rx_queues(vi->dev, vi->curr_queue_pairs);
+	rtnl_unlock();
+
 	return 0;
 }
 
-- 
2.43.0

