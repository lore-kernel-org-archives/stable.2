Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163543;
	b=5FKaqtOb1iTXGLOBRikVvYfnAt6KUMRIY2ANcorp6CmX66ZO3gqECOUeyii+8PXF6Ycj
	 JnqyJ4dmJoDh7ISbFA9Ue5XksGt5ivsdQAsaD4i+tAe4jnUjp1PL77F9LRV/hdD4JAPxk
	 jJQjygJL8Si1cRtv0ZBw4dfFO7Vub1ZYdzvLl/uL0KgtkXvXAyATYSavS6aAjKJVX6/CM
	 S7ezwpls0MfmmBkR2jSBsy5071mcspz6A7I4/Fjt/HZIAnfvAJaxHZjwPy8SxrwKk2Ac4
	 ZwnV3Ifdmgm/iD5mbgdntkqb09bz2FII8N18QyP8b8r4iBedKqVBfwMaBuMK2x5861Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163543;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Mailer:X-Mutt-Fcc;
	bh=UZ48MngefBJdWf0J8QKgc4p/60pjqTYdCLU+OvMSko8=;
	b=K4P/VaSiLSPTRvrMqMjJPz8A4t1eJlpX94LrpAmIfIMV1Wd2NGw4sJFgl7KJztt+tXU5
	 yeta1+ZrQPhJzIulRqqVjiz78OZaA9qAueaxXlXQhxjChCMzj+/g4El3E9NjRBiHpXLig
	 Ev/pL34NHsDyahVdVitQPlR6nNFtv+ziOPgiFoZpun0DimdM4VxpP245t18gzz85ZGm5O
	 bTY6/KbHjmr5TFzjtVpSYYzaJja4LfUItMW8QeMaiO1kUHNcNUeSYpBj1iq2ocN6a2yHr
	 e8tx5jwMCUXS2x6raV1ydrFVXEh6+rO56M/aF9tjKhO/PsLchufIZEk7x4IG1rHDJHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cMsjJOg6;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=P6AoQPIT;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B09CF606A322
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 22:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B09CF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cMsjJOg6;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=P6AoQPIT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796163542;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=UZ48MngefBJdWf0J8QKgc4p/60pjqTYdCLU+OvMSko8=;
	b=cMsjJOg6SsWAL4sEa6Jc4FX68R0cK/RZx2gysfoNqxqsmXMDKzjyb1Lq8soMuZeb17c3yu
	HePy3SAQRDOjiIBfjzjMaOwEGCZEDzviki9gx3IFfLK8yMRYeOql92r/7ZDcF68mmCBofw
	nVvdbn+C4sso29gIMkXxtPXpsdMwQdM=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-9-tOyQQe5aPqiDJEKr_EYRhA-1; Tue, 1 Dec 2026 22:19:00 +0000
X-MC-Unique: tOyQQe5aPqiDJEKr_EYRhA-1
X-Mimecast-MFC-AGG-ID: tOyQQe5aPqiDJEKr_EYRhA_1796163539
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a009f82bedso88039305e9.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 14:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796163539; x=1796768339; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UZ48MngefBJdWf0J8QKgc4p/60pjqTYdCLU+OvMSko8=;
        b=P6AoQPIT4D0C1orQRMMa4NGmcfZaEy1cK2XYRaL7wghhns2KlSsoN2X5zk5yTCqTGK
         G6izGAAwNhhNRRyTuNs8hkzpr/OXf5eWQPjHjFLycS5ll6QqfE+DFs+7NCnppVlIv0XQ
         KLZWX95q9rVKQKY5BC4qHUdv5nKm7oTIgJhR9bbkJqqAt7doWvI5spk12Ubtj18OgJOo
         jnAv9e+Tln0Z3p9RSfZXqFRrpQrNZ5+wz4PeBM26Kblnzv5RdeagkFpx+Bk2ununyAD1
         TntVAoHATuR1u/FWvAoEkN5J5L9LiMttTy3MXgTTSQC22UZQsJ95E6KSwiGF13i3iO0B
         z0tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163539; x=1796768339;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UZ48MngefBJdWf0J8QKgc4p/60pjqTYdCLU+OvMSko8=;
        b=AAMQ3T1ApctxZnuiJCDRnCv5Hmji5WJskugCBm21gqAi11Kur32x1B9icwe77QNcdG
         9DFmCDZFVv49CHR2DCtPl0eQUbJ1ytSBxBtohwzxmOhu3xx27IXS5YEpF83JW5UfJgnR
         Ykr1QLNVWQOH7W4LRblKIDiItC4b3Xl75+lCOUc1X2U5pA5HALnaaw5kW+rmPZPoGM3X
         WW9PWKYlA0FOjCiyVU+Dumf43ZSe/OM88sl747/j9HSnKuEV2ZBGI4G95bKGG8DfGZRD
         rYe6rFPodQehrWQGAJ62K1E7iV1lw1qoX5X4gab/VpqIwrTtl3C/yJBNtdJgNkgfGXju
         E5WQ==
X-Gm-Message-State: APuU4Z99r6B4xPJDexH1Z3RJ0AYR1qPreMkazQdgtn/PAtloAg6j9qQq
	JF5SQ5JBu2Y+PW3wlek0Oa+QOepkHuQIo5gd7iOh6Ea7J+F4k+o7wJbgoldnTYOzsApEZ6QPRtS
	zpYLvZp1W2ODTU7imM7EX1Qj2w7WHMMslqeFwmskjaGmtv2N8ZNQvrfyHH9yV8qLtKw==
X-Gm-Gg: AZFdTZeOsIkrNozH7+6q8NfAbiZed7/mIAfL8I/NlOHHQJSgw4nKwNQB1Gt/A+uaTal
	LFB5J75MtgAxPjEB/SeKOsGZS4DSUm9jX4LzGz7g7D1tcYfXUn+Qb/vNhQvWdCmMrE5LwgULqH8
	JAzkVzFbFjq5Peopw0nNVTlBV5h4Fpiye6tB/GEz8EayTh9/gFAhQZMeFhoibOiziWfgwTKqC6f
	K4+ep4zwfpulM2QTrXuj7i2CzQ4J47Y9uOc0WtWP1QteaUwBIOxCtwcvUEwRPxkfQyPf9eWMae6
	zRBWtvAgBC2abwPSYPKNB0b4/lyD6cMhnvvnBXRky0oUiVqZM8GSFVAruT7ayQbr8xViYzN88PQ
	r5tfjyB5bj54qDIg27Q+LWWTA0nnzhtZiE1F1PWED9Q==
X-Received: by 2002:a05:600c:1d8c:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bb8882358dmr761272065e9.31.1796163538638;
        Tue, 01 Dec 2026 14:18:58 -0800 (PST)
X-Received: by 2002:a05:600c:1d8c:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bb8882358dmr761271725e9.31.1796163538138;
        Tue, 01 Dec 2026 14:18:58 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm73481653f8f.42.2026.12.01.14.18.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:18:56 -0800 (PST)
Date: Tue, 1 Dec 2026 17:18:53 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org, Seohyeon Maeng <bioloidgp@gmail.com>,
	minki@morningstarsec.dev, YanXin Li <fadouse@pm.me>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Linfeng Sun <linfeng.sun.dev@gmail.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org
Subject: [PATCH] vhost: reject used ring batches larger than the ring
Message-ID: <66327153423e98bd10778bac1f29c26ba633e02a.1796163071.git.mst@redhat.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent

A compliant driver never has more than vq->num buffers in flight at
once, so a batch accumulated before used->idx advances never exceeds
vq->num.

Reject used count > vq->num in
vhost_add_used_n()/vhost_add_used_n_in_order().

Cc: stable@vger.kernel.org
Reported-by: Seohyeon Maeng <bioloidgp@gmail.com>
Reported-by: minki@morningstarsec.dev
Reported-by: YanXin Li <fadouse@pm.me>
Fixes: e2b3b35eb989 ("vhost_net: batch used ring update in rx")
Fixes: 4afb52c2af44 ("vhost_net: batch update used ring for datacopy TX")
Fixes: bfcde6b64769 ("vhost: fix dirty logging for in-order used ring entries")
Cc: Jason Wang <jasowangio@gmail.com>
Cc: Eugenio Pérez <eperezma@redhat.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
---
 drivers/vhost/vhost.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index d1831f4e09981..a00151932e4e5 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -3181,6 +3181,7 @@ static int vhost_add_used_n_in_order(struct vhost_virtqueue *vq,
 {
 	vring_used_elem_t __user *used;
 	u16 old, new = vq->last_used_idx;
+	unsigned int total = 0;
 	int start, i;
 
 	if (!nheads)
@@ -3189,6 +3190,12 @@ static int vhost_add_used_n_in_order(struct vhost_virtqueue *vq,
 	start = vq->last_used_idx & (vq->num - 1);
 
 	for (i = 0; i < count; i++) {
+		total += nheads[i];
+		if (unlikely(total > vq->num)) {
+			vq_err(vq, "Added %u > %u used heads\n",
+			       total, vq->num);
+			return -EINVAL;
+		}
 		if (vhost_put_used(vq, &heads[i], start, 1)) {
 			vq_err(vq, "Failed to write used");
 			return -EFAULT;
@@ -3245,6 +3252,11 @@ int vhost_add_used_n(struct vhost_virtqueue *vq, struct vring_used_elem *heads,
 	bool in_order = vhost_has_feature(vq, VIRTIO_F_IN_ORDER);
 	int r;
 
+	if (unlikely(count > vq->num)) {
+		vq_err(vq, "Added %u > %u used entries\n", count, vq->num);
+		return -EINVAL;
+	}
+
 	if (!in_order || !nheads)
 		r = vhost_add_used_n_ooo(vq, heads, count);
 	else
-- 
MST
