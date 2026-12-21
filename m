Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839570;
	b=NQZAieuxn6jO3wOqQo0lLo0s8Q13OIFPTvUI9UrdS405RB3JUSUHtKd+kxXeYIbjRfep
	 RrO9NrgvviCxDQhe3diryeco/QnEAbDv0msY9FDr26mYItu+O7h7pq2aw00YBjzsa4JTv
	 XHxb4i9pKs7/oHBS+Tgr0HLOuKTFcm+kKagHERuxpTeLRgskmktNd3pZDIOd9evLlZ1xU
	 h84j7tAXnHWGSm5HN+20zmb7hEE+bYzy2u+ca8wVkg7KTqmM+6iHevIDfNW1setJpZUlD
	 G6I92d9VqKzaUX7tLAU0JgHgsPW9yPgUaok/WsTayfNJhzSnWbK7/kojiFeLORXklig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kL7uPibOGg4ftIB+yOPJiiaLD8y5EnuWQciApGfVkYQ=;
	b=kiyF5EmO2uidl7cggOm5T1Sbo1foeldLcdVbgI/1DGnie4d8PQXYWucLYGZ3CiHem7vV
	 uJuqujVwTJyP46eVBdPD3z4iE74BGtOfmpvkCHdrJ9Tlb1zuUdT3SU8YkZ54RdYPKkkZ5
	 IPRXBUBuHaaX26PTS69HjMOf7lfteJoONqVPPwFCsSeCU92K7vP4je0IGtl3RzLBwhyiY
	 W3fComGAlRlYA2QwVChwF2Ets5wrzZMN0XepHfX6PW1nqJrEkIOWAK8lrEu7lpSePHXgB
	 t9tRVjmd5rhIwX6BseH7ohqF4AVVXmhFompgA33c0dEFQiwLhBmLM+wrtshB6dbn1Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=WW+nltv2;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17BEB606EB37
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17BEB606EB37
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=WW+nltv2
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso1543330f8f.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839568; x=1798444368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kL7uPibOGg4ftIB+yOPJiiaLD8y5EnuWQciApGfVkYQ=;
        b=WW+nltv27WDBdxoXbenAJ7O+D31RtuQjhfsKIzKXTyAzUuqli0KGFuYgXezYT4AAXK
         +0ZoK+kKsp6CAqqt8j7RTZbtpSeefY7qAAjSGH7HwRAdlKX4UiOmOBGoBeQfGeX0IWIH
         r473pW++P6yfnHZ6tsw7f/cu1t9gSR9a+v6vfj/jeWfn+DcDcm+FAKFm+noPttDEE0zt
         eWV7jFjG6PuSyBcc7ovAIswum9fRatVPv75oXOfJ3Xu6a21cflIgsHp87HVgmTJ+mv6A
         a5IgvLkaIAkwsBAvBLQ4zjdAVI9FiUdqZxaNs/pcO5AE/GsyuPXCNbSzQqKvwNH2ked4
         zkuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839568; x=1798444368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kL7uPibOGg4ftIB+yOPJiiaLD8y5EnuWQciApGfVkYQ=;
        b=MZ6xM0wWptO60cTFPX8ncct9rT4M6HfBSfNkH9ob6nzIPuCbYdg+rffMImaiuiOqqd
         XJjyLWKSATs2zK4SZDD7bX4ZXL+LKOdWHiOM9+Blera+PnS7fNxJQ02Yy+cHf4Traibs
         oHKDANO5YYKZKxf7zWE3j0eVVbo+p7Fk57ZoImNNmozSMHVa7p9wQjyff5wGCGcFvqZ/
         1IjHRBOAyc30dJIhfZJmDXcfx9YkSAvhyvwJvOfn5nPFHXSJ1izTb6GrySoVJZfz7ab4
         3b7r3WQEIiuPffxZ9s8BcmPrXsyKhQq8Am8TcQkF3guJ1atZBao/pIBJqcCEB1tbK8s+
         Z3xA==
X-Forwarded-Encrypted: i=1; AL+hErHCHw/GgIE7vOEmttDqlIJZHnj1xIrcFMH8F3AxNCDn/YPd73e3s7Q7PHgdyoc/qw3Mst+aTkQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEibHW1r/e3dSsroLejGcA0WaAbg04nTRT5KAli49CO5iQ7VCGb
	RuQ3zH7WqYRGWN9+3AkYFM/LLA24HH0LJXUlAO97GaO1CCd+wSdDzXwA+vsXKXWQ9aM=
X-Gm-Gg: AZFdTZfbVdQ2VBto4F4uGDUP8fPTtq11ZuKZiMaZYrsdRLVApr3Mn/pC1Qk1x1hTgJy
	kVLkzfxRpwcJJ3jdfE+FN57XDIy6l1TUyqgBgf9oVDF2l4n9Ytgbi1ZzttAfkVJXtQSdwx+CV8E
	uUPKQX9/raEqz54d4giQpOlMUqjiz9nXLTZhOjY/Z+7qRMUe4tq9ziw/Ip4QwjtZ30aGT/3rjwO
	6busNkkvxYYjXvG7GB2yiBa6xVvXqjqUNnHJAyeIU58QO3rSmBUce2mWZxS4xkMiSMOW2dYRqwP
	QAXobhuaXqn9SjXWjCkEfAxGlQVRNP6UeyeAKEoX8T5ydkBh/YgbzoG2NwrHyXm2YipwmTFSEro
	9xuXJuGzGwyFwC/ATPNsKNQ7UD2tCtva7WF1YBeFUa3hi/EdfMY2qC0d/9dwvMoAZats7ky8C2W
	UGCKJpsWckBJgmNsxHXzwaxKkgaFVUIAzlWut5kooPLpzewYRKNCo13Y2PSCNxat70Pe5nrvEhG
	+hHEdO+SDZRa/C5nTQpRN0YhA2LjVCc12Ju//i1zTCUNmTgBmnDEPExHpHpto2OMhHB3Wdrv3JD
	BqBKX69dgYc8cslBvZoF+DNi9QalWX0sdooEHtNeqTxEib+faEsSLVDwmkfoE3VBrARt0XcIlhV
	+cUPAUiWyxEFMqZ6PvjOrmuUVv1p9/XZQbzsblVbkonQiKShu6Q==
X-Received: by 2002:a05:6000:2006:b0:4eb:ef33:8fec with SMTP id ffacd0b85a97d-4eee32f1c03mr11281592f8f.15.1797839568506;
        Sun, 20 Dec 2026 23:52:48 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:48 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 32/64] ceph: split ceph_inode_shutdown()
Date: Mon, 21 Dec 2026 08:51:37 +0100
Message-ID: <20261221075220.308494-33-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

Split the part that marks the inode shut down and purges its caps,
under i_ceph_lock, from the wakeups, the invalidation and the inode
puts afterwards, so that a caller can shut an inode down within its own
i_ceph_lock section.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 33 ++++++++++++++++++++++++++++-----
 fs/ceph/super.h |  3 +++
 2 files changed, 31 insertions(+), 5 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index c3cc84637e8f..ac8094498e3d 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -3450,23 +3450,34 @@ int ceph_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	return err;
 }
 
-void ceph_inode_shutdown(struct inode *inode)
+/*
+ * Called under i_ceph_lock: mark the inode shut down and purge its caps.
+ * Returns the number of inode references to put with
+ * ceph_inode_shutdown_finish().
+ */
+int __ceph_inode_shutdown(struct inode *inode, bool *invalidate)
 {
 	struct ceph_inode_info *ci = ceph_inode(inode);
 	struct rb_node *p;
 	int iputs = 0;
-	bool invalidate = false;
 
-	spin_lock(&ci->i_ceph_lock);
+	lockdep_assert_held(&ci->i_ceph_lock);
+
 	set_bit(CEPH_I_SHUTDOWN_BIT, &ci->i_ceph_flags);
 	p = rb_first(&ci->i_caps);
 	while (p) {
 		struct ceph_cap *cap = rb_entry(p, struct ceph_cap, ci_node);
 
 		p = rb_next(p);
-		iputs += ceph_purge_inode_cap(inode, cap, &invalidate);
+		iputs += ceph_purge_inode_cap(inode, cap, invalidate);
 	}
-	spin_unlock(&ci->i_ceph_lock);
+	return iputs;
+}
+
+void ceph_inode_shutdown_finish(struct inode *inode, int iputs,
+				bool invalidate)
+{
+	struct ceph_inode_info *ci = ceph_inode(inode);
 
 	/*
 	 * The caps are gone now, so wake up anyone waiting for them -- they
@@ -3481,3 +3492,15 @@ void ceph_inode_shutdown(struct inode *inode)
 	while (iputs--)
 		iput(inode);
 }
+
+void ceph_inode_shutdown(struct inode *inode)
+{
+	struct ceph_inode_info *ci = ceph_inode(inode);
+	bool invalidate = false;
+	int iputs;
+
+	spin_lock(&ci->i_ceph_lock);
+	iputs = __ceph_inode_shutdown(inode, &invalidate);
+	spin_unlock(&ci->i_ceph_lock);
+	ceph_inode_shutdown_finish(inode, iputs, invalidate);
+}
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index 3fa785e567a4..b62e0d4cdf5f 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -1276,6 +1276,9 @@ extern int ceph_setattr(const struct mnt_idmap *idmap,
 extern int ceph_getattr(const struct mnt_idmap *idmap,
 			const struct path *path, struct kstat *stat,
 			u32 request_mask, unsigned int flags);
+int __ceph_inode_shutdown(struct inode *inode, bool *invalidate);
+void ceph_inode_shutdown_finish(struct inode *inode, int iputs,
+				bool invalidate);
 void ceph_inode_shutdown(struct inode *inode);
 
 static inline bool ceph_inode_is_shutdown(const struct inode *inode)
-- 
2.53.0

