Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394449;
	b=kR47KEpPjxJwqDosZqHKSAlVaagrMWDcoLBKCm+hnsWNqMI1h9/iemcAFRRkxfO9yevB
	 IP7CPebeyWzLU/B8DBdQuCeIjzc7TkskosRLcG12X/qm0l1Hntbo5GwScUxST9m0exrCA
	 NrDvhLYJ6oE6OSDwMpjcguasJ8Zc1tBDNdDQAgt3277m8bt6/6cKxLcSOwP1dWXpS4XcT
	 hzdqNj93CThLdwXUUG4Cm1dfSIQBQdGWgAEMBoea3fbKUn7SmvGsqtCNFL1yb6b37QydC
	 +B5FPuh7KjrHVYJLCVMxyCJ9vrqVJLIVeCfYWY6HrDg2JMtdmIanPDppeedtKFztKHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=I8I41ztnBwXigFt0YhIVn1cck65c1ilr+FkHG5I7Gqw=;
	b=EcuZ6JdHvb9FgJ4+JwLRCeH4hIJXk4dCR2s5WJcYg5WC6d74GeJ2MhXG6CX43VDusSZ5
	 BA3jLuZ1X+skCyquEdYzrhbQECTH7yWnAkP5SQZKU3/1WvT3NWBhpgElOcy0SQFvLhswn
	 0o7DU8Yzg9l4E13A5bihlkrMKCf9oZ7DqSPgfd1RT1IZEirMIRxwSjTTbc3JTqSu6A6xS
	 Ad8du73O9cfpQpSJ2lYJ0M1jRtJWy7WNw+OTnb3r1jfs0JhMYhtK0xaATxGbAN/KYI9Pl
	 REKPFJKQZM2LfeUtpwkJNPe3MzikkjU8W85wWQ2CkrC0sWzg5ycF9IJwAQ7MwxQeigA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tb9viReu;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CEA606A332
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 14:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8CEA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tb9viReu
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so7401945e9.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 06:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394447; x=1796999247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I8I41ztnBwXigFt0YhIVn1cck65c1ilr+FkHG5I7Gqw=;
        b=tb9viReu2tmSnuqGkOvBvjpUFtUQvHk2MKXbgcPJmUjSU2y9dktjqL4QpUikCWHwNo
         RX6ZQ5+eeQjCspTX2oyShbZwP7sYbY4tYLbiMoS9+v+rWEQEy5ZvAPrabvTjGfy8ACzb
         h2zu8nwzap+qjVzan3MnxHFT89i+P0RgoyxaMMpFTVSHpCHNVNBMlZ15o4XhT2AiM4PJ
         wK1GqEPoyqFeqCkzH/K4ZOUfdpsMgCfihnY1LU/0HC6JO/PC5STp/60G9BMWmfuQmUYU
         jmsXQyKbnS4enS5gw5vgm1YfwQ5y5Vy/0qOZ8oMUSpUrWy6OHSh3P64KDjvI1pXy7y0b
         qRGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394447; x=1796999247;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I8I41ztnBwXigFt0YhIVn1cck65c1ilr+FkHG5I7Gqw=;
        b=MAXXOBNDdiWaqs6XB+grZYcNHmt3LTvsWK0mCCcAwqN8TjdghKXZEsyPTEgDcRveFk
         tKN3Yptd41UKeXt+S6+nKjtct3HSxniqNOh5p+F+ZEcTruWjMsF4eL4djbN4beYl3tAg
         URR1JSWxBuLbmjmJYKvyvWkRfICjFOt11/NmEaROUCDVZhRLjIwOZe/AY6GR7tSIgiky
         Flx+FyYnD446UIGdH4S5OC6wblRgDdccg2VaYSzOwK+18/cHlBJWjOtJbXJ9vHmlRTyj
         ey8vXaeibsKlsS0bPdJ/EwU1my+gpzDr2rSsqTDpjM0QyzILvBmWKl0XeqGZczkn6isE
         PQkQ==
X-Forwarded-Encrypted: i=1; AL+hErHKZxXZBI94Ei+fImSRkqiHGNtqeG4wU+6CNEVYp0W/8OSYmG3Nmv/RPQ60LfJsPBjkD7ygmjE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Phf63G64IKssVtCvfR0eh4R1Az88PLVNjTtMfW/HIIaL58zz7
	aZq9YO/PpdLYW2BtFLC9LHoh8HLLNaETSh6aa3+ZZRghY3DhrObVB+J+
X-Gm-Gg: AZFdTZecMVK9PgEPSkq6LUnIv+FyBLtWjjeXMah+n0Ar6o2vynhwHQxw1RGEn3n5JmZ
	I0TMxczlYAYEjpgi4zFVFEIwkIs5vykwDA3OYEGh/Cfjix79+WF0sMT2m5CHW3TJ8byhv8bVrY1
	pko+mdkq0nMNd1TkalFkShhu5QVWYif7V7BjeYXeGCaivPoQ/q/cMpWx/uQo5B7Id8BoQ1vly5m
	ypItQed1qF7vzsifAw/9/IZrUpH6y9wN9NDkCYKUG9xBFrlfMSVW82sOjJwV1pi36n9fmaIpy3V
	TktuhMNygZcw3BiXZ6arokMzvuU+kmwMZbHHU6Klhnib+u7L4DOATD+QWzWVmv5xXgVu++sId4G
	46KvUyBEMf9PXxPaP78Q/SrkXavqou72jBWpjMlTnjk9Q1Mr98oKBXf6xNLzbJaZ5uYMlXy+Fg5
	tGERsItrd162i/gh63yNxxHr+BJ1uNOmReYHCQ1XuQGIA1meFkCRpg+BhwZo5CyLc8KbQtLUmMr
	2jVCVPtYXz3YEnsrHAu+H4TqrRkM+Fn7dQZOAzjkWRpDngkmjEGs3PdxHrhrd56o0G8gB5Gh1Zh
	4++Swe2CztkgU4xIBSXnOxue7zqplcZ5MXAV0w0PQrFxcD7SYwhhTz6B56ZmBRKC
X-Received: by 2002:a05:600c:3b9a:b0:4bb:f078:9a47 with SMTP id 5b1f17b1804b1-4bbf0789a4amr8809965e9.17.1796394446968;
        Fri, 04 Dec 2026 06:27:26 -0800 (PST)
Received: from eldamar.lan (c-82-192-247-196.customer.ggaweb.ch. [82.192.247.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm5989649f8f.37.2026.12.04.06.27.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:27:26 -0800 (PST)
Sender: Salvatore Bonaccorso <salvatore.bonaccorso@gmail.com>
Received: by eldamar.lan (Postfix, from userid 1000)
	id B6853DC04A2; Fri, 04 Dec 2026 15:27:25 +0100 (CET)
From: Salvatore Bonaccorso <carnil@debian.org>
To: Julien Leclerc <julien.leclerc@saatchi.fr>,
	Jeff Layton <jlayton@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	1153524@bugs.debian.org,
	Chuck Lever <chuck.lever@oracle.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org,
	Benjamin Coddington <bcodding@redhat.com>,
	Christian Brauner <brauner@kernel.org>,
	Salvatore Bonaccorso <carnil@debian.org>
Subject: [PATCH 2/4] gfs2/ocfs2: set FOP_ASYNC_LOCK
Date: Fri,  4 Dec 2026 15:20:30 +0100
Message-ID: <20261204142703.1100372-3-carnil@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204142703.1100372-1-carnil@debian.org>
References: <20261204142703.1100372-1-carnil@debian.org>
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

From: Benjamin Coddington <bcodding@redhat.com>

commit 2253ab99f2e978d94693d6f63c83aa5b5d4c7839 upstream.

Both GFS2 and OCFS2 use DLM locking, which will allow async lock requests.
Signal this support by setting FOP_ASYNC_LOCK.

Signed-off-by: Benjamin Coddington <bcodding@redhat.com>
Link: https://lore.kernel.org/r/fc4163dbbf33c58e5a8b8ee8cb8c57e555f53ce5.1726083391.git.bcodding@redhat.com
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Christian Brauner <brauner@kernel.org>
Signed-off-by: Salvatore Bonaccorso <carnil@debian.org>
---
 fs/gfs2/file.c  | 2 ++
 fs/ocfs2/file.c | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/fs/gfs2/file.c b/fs/gfs2/file.c
index 0b5be4ad3a96..1b40ab240913 100644
--- a/fs/gfs2/file.c
+++ b/fs/gfs2/file.c
@@ -1597,6 +1597,7 @@ const struct file_operations gfs2_file_fops = {
 	.splice_write	= gfs2_file_splice_write,
 	.setlease	= simple_nosetlease,
 	.fallocate	= gfs2_fallocate,
+	.fop_flags	= FOP_ASYNC_LOCK,
 };
 
 const struct file_operations gfs2_dir_fops = {
@@ -1609,6 +1610,7 @@ const struct file_operations gfs2_dir_fops = {
 	.lock		= gfs2_lock,
 	.flock		= gfs2_flock,
 	.llseek		= default_llseek,
+	.fop_flags	= FOP_ASYNC_LOCK,
 };
 
 #endif /* CONFIG_GFS2_FS_LOCKING_DLM */
diff --git a/fs/ocfs2/file.c b/fs/ocfs2/file.c
index 451f0c5a5352..2bebb10a0754 100644
--- a/fs/ocfs2/file.c
+++ b/fs/ocfs2/file.c
@@ -2852,6 +2852,7 @@ const struct file_operations ocfs2_fops = {
 	.splice_write	= iter_file_splice_write,
 	.fallocate	= ocfs2_fallocate,
 	.remap_file_range = ocfs2_remap_file_range,
+	.fop_flags	= FOP_ASYNC_LOCK,
 };
 
 WRAP_DIR_ITER(ocfs2_readdir) // FIXME!
@@ -2868,6 +2869,7 @@ const struct file_operations ocfs2_dops = {
 #endif
 	.lock		= ocfs2_lock,
 	.flock		= ocfs2_flock,
+	.fop_flags	= FOP_ASYNC_LOCK,
 };
 
 /*
-- 
2.55.0

