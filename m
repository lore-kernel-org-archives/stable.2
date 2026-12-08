Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724493;
	b=vJG8NETGrQe9DkBSUPK5LR8mierG3iyNM8ufsovn23hIUo8gUdO3H8Od6eIn/RRXdqCZ
	 dRxm9oQBlm9S1RfIWh+WEFdgLRPEA39QmzK27yFgC5sVfxQA1cujq7Luq49HJXNgbOeDb
	 5+qfz6EI0MtP/HnXJB5qDY+2WHc+l6uUA6Lud9AvcR9wI5RtRqi1kW1B8ViGHkwcgw96e
	 z4OEV/qbm8GQPB5d0x229WfB0dQPboigdpRuL9WlXPb4C5DDzi3Rabpi9T6HA0wLSbcj8
	 tQ46xvdE2FkJ8zvJNBwg+vhe7g8jkVWNxLXbBs5/kED/fWWXzUQrj3OX3StPQzOP4sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=g9aSzqNZpzaylmq94kdO4YRu4iieG+8aZBl3mXbMmxs=;
	b=5cu75AWNjFsH5R1NBF2fRfsii+fqawNYY/a5uxL19J/mSiMbUac81m9yUR7dhsKU+Zy2
	 1n8WcYmu/MPDxOMSZd38iunLZK7t/2Naqf+cM+RGQneNvOSFAMRTgIporuergvFXH8UL3
	 UajNfBhYvgugNwQ+zJ13i7zm4PyQ16i7TRrBaTMoQMZyvRyp+xI/nyVS/byOb3cpGk7in
	 7kS75ZXeS9HkeSRLM1CZJF8F0EudY/jUv3/iWpnxh8w7QQp9BgpWHXD1piioJiAiNRsdQ
	 rR+CsCJz2jII8Ph6jZc4Lom7PQuxBijt6hkuMUf3rKR4arrL02Inc5XAuYL3EShP0zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUpigQxM;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04591606A336
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 10:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04591606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUpigQxM
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so2888531f8f.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 02:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796724491; x=1797329291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g9aSzqNZpzaylmq94kdO4YRu4iieG+8aZBl3mXbMmxs=;
        b=uUpigQxMurp8mBqbs2mvZxx2cG9+BEINls6uhKRrWeScAgspL22YWh7sSe318jo8Dh
         AGve/3EIS4YqN+FPBSqk05iTpIIvPCpOcokJJug/xTL/GYPvT+qUi7cl3+NJ/PzwOVNq
         8HVLPrjpdsoigM1CS2h30t3U7ke373ZATMtDV2WOBhekPToG4PxGymLKei7wIlMjvIP3
         FV3u6v6NWZxxCwZCEd9GbHsOd88JdkhdL2i+T9wOkbSUAOr2UiW3qbKtnLlkKxHI9bFt
         D8ukKQ1AKSHB+xZ/Q3wH2C7xH4ybz8HcIBdWmzk0qkHK0H6Pw0ZqS2VRYHUAoLd4N9eZ
         BKAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724491; x=1797329291;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g9aSzqNZpzaylmq94kdO4YRu4iieG+8aZBl3mXbMmxs=;
        b=Z7wVXwuqAneVp6Ri0jEc1zqJu/to//3wkkAY4V3UbuYe0Y58b3p/rBGTP2ngqjlIv1
         CQXkAdtVo5Apc4aCEAfBtSbNb3m2Anudwb2rhZnmEtdweREAwSRoe3VbFK1jhyE05XRq
         esHJFPGiH77E7PosJfM8izogSGaz/TeyZPN2IYfddRjV7WtzgubqetI4M/jQPqnKuFue
         0lVIqn0ODUpArDQeVtFb6bmwqh3/TzxVM7RVSeg+l2GP/pcV+RvsXcoU0RebVMnlaZ8q
         RYlKZpePd+DNMdlugC+rayjUPwaFClwWDxWy9Y0KxwO3iEntxr1F+NeWMGrdHFjTrsgm
         q/eA==
X-Forwarded-Encrypted: i=1; AL+hErEzb3c71O0eTZ9i8tYkvCECMbbHbr1VRbSt3LrOAHR12k+UQ55E9shcopHJnEIS5Vz4JYdceJQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2ZnGPxcD2s+iGrpBZALgjwpCW+vG1U462BS9YZOluKOgV1KkU
	n2MQi5Xes0Q1ulW3C7NtG9WWGs6RiUCziyvD3sG6ae5LuyUCE+UriqRD
X-Gm-Gg: AZFdTZct+TmI4yxa0RUGnPpiYl72v/rc3529WdnhYMYLPq5o4LBcJE7fDS33AhwheXd
	Q0/qDbmAu3ogxbYzpMHAJcXDuRdTrg0XvMBwROMZ+Gj8Vh80IACUU5IneFxhyG+MqHJYaP0UIUN
	te9CeFpORzV38scoVejbehbigFQ3TGR6OnqZDZ1ebn/FTxIhpp2WAqj3muPyAMZ991Y2XdJeuTA
	8yqSrUxh9vyPNlCAJmqyJx6zRFE5fCNAleSjNU3yNC6gfRFZjf27kGDBhdSbA7R7+/CE9vddml3
	z2kEfEx7aJJLulu3S/TX1IoMn91sHr6xOCfdelxgKI6vg6Pa9zWp+H1n3RZOatotag1gS6b9XEQ
	sPaAi8dAAzCNR3LCHJE6PfLjn1phxn5qhWXn6YPjSP9h7TBPUjS51PIZBUM7+r2uwmE/Z4EA9Yg
	2WWxDLl2HYg9LBOwGTjP0pDxi0G1fiwKz9wSu4CAnb3I8tnhi/eTIcrhCdzfW9fLKais7hTIUqS
	VrV4esX1/3AccHPaf7wI5uHYTGrPUE4rGFYzUnWyEEq4GOdluBaLZ618OFRsvv6NIPHhIphQ+xY
	GZ+Iy636t0gdy1QDvMqu9I9OeI2OjhwyX21TAgx7kcdK9XAicAc1/TMDkLqgLXOsE7QNEYtlxE6
	LgqOiAWHYv5M=
X-Received: by 2002:a05:6000:491e:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4d1eb0300fcmr27927669f8f.31.1796724491080;
        Tue, 08 Dec 2026 02:08:11 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dbf82ff3adsm9629980f8f.19.2026.12.08.02.08.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:08:10 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	linux-unionfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] ovl: compare lower idmaps by their mappings
Date: Tue,  8 Dec 2026 11:08:06 +0100
Message-ID: <20261208100808.1221072-2-amir73il@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208100808.1221072-1-amir73il@gmail.com>
References: <20261208100808.1221072-1-amir73il@gmail.com>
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

With index=on or nfs_export=on, overlayfs fails the mount if two lower
layers on the same filesystem have different idmaps.  It compares the
idmap objects, but every mount_setattr(MOUNT_ATTR_IDMAP) call allocates
a new idmap object, even for the same user namespace.  Container
runtimes, such as podman with --userns=auto, idmap each lower layer
with its own mount_setattr() call, using the same user namespace, so
their mount now fails, although all the layers map the same ids.

Add mnt_idmap_equal(), which compares the uid and gid mappings of two
idmaps, and use it to compare the lower idmaps.

Fixes: 720f40c05b27 ("ovl: reject different lower idmaps on the same fs")
Closes: https://github.com/podman-container-tools/podman/issues/30442
Cc: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Cc: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---
 fs/mnt_idmapping.c            | 37 +++++++++++++++++++++++++++++++++++
 fs/overlayfs/super.c          |  2 +-
 include/linux/mnt_idmapping.h |  1 +
 3 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/fs/mnt_idmapping.c b/fs/mnt_idmapping.c
index bed57094cef00..70c3ff74933f7 100644
--- a/fs/mnt_idmapping.c
+++ b/fs/mnt_idmapping.c
@@ -340,6 +340,43 @@ void mnt_idmap_put(const struct mnt_idmap *idmap)
 }
 EXPORT_SYMBOL_GPL(mnt_idmap_put);
 
+static bool uid_gid_map_equal(const struct uid_gid_map *a,
+			      const struct uid_gid_map *b)
+{
+	u32 nr_extents = a->nr_extents;
+
+	if (nr_extents != b->nr_extents)
+		return false;
+	if (nr_extents <= UID_GID_MAP_MAX_BASE_EXTENTS)
+		return !memcmp(a->extent, b->extent,
+			       nr_extents * sizeof(a->extent[0]));
+	return !memcmp(a->forward, b->forward,
+		       nr_extents * sizeof(a->forward[0]));
+}
+
+/**
+ * mnt_idmap_equal - check whether two idmappings map the same ids
+ * @a: the first idmapping
+ * @b: the second idmapping
+ *
+ * Each idmapped mount created by mount_setattr() gets its own copy of the
+ * idmapping, so two mounts idmapped with the same user namespace have
+ * different idmapping objects.  Compare the mappings themselves.
+ *
+ * Return: true if @a and @b map the same ids, false otherwise.
+ */
+bool mnt_idmap_equal(const struct mnt_idmap *a, const struct mnt_idmap *b)
+{
+	if (a == b)
+		return true;
+	/* The nop and invalid idmappings have empty maps */
+	if (!is_valid_mnt_idmap(a) || !is_valid_mnt_idmap(b))
+		return false;
+	return uid_gid_map_equal(&a->uid_map, &b->uid_map) &&
+	       uid_gid_map_equal(&a->gid_map, &b->gid_map);
+}
+EXPORT_SYMBOL_GPL(mnt_idmap_equal);
+
 int statmount_mnt_idmap(const struct mnt_idmap *idmap, struct seq_file *seq, bool uid_map)
 {
 	const struct uid_gid_map *map;
diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index e61aab1999d36..36a9d7e1372b9 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -1157,7 +1157,7 @@ static int ovl_get_layers(struct super_block *sb, struct ovl_fs *ofs,
 
 			if (!fs->lower_idmap) {
 				fs->lower_idmap = idmap;
-			} else if (fs->lower_idmap != idmap) {
+			} else if (!mnt_idmap_equal(fs->lower_idmap, idmap)) {
 				pr_err("lower layer '%pd2' conflicts with idmap of another lower layer on the same fs, mount with '-o index=off,nfs_export=off' to override.\n",
 				       l->path.dentry);
 				iput(trap);
diff --git a/include/linux/mnt_idmapping.h b/include/linux/mnt_idmapping.h
index 78eeef4c29965..79f159ae20e34 100644
--- a/include/linux/mnt_idmapping.h
+++ b/include/linux/mnt_idmapping.h
@@ -123,6 +123,7 @@ int vfsgid_in_group_p(vfsgid_t vfsgid);
 
 const struct mnt_idmap *mnt_idmap_get(const struct mnt_idmap *idmap);
 void mnt_idmap_put(const struct mnt_idmap *idmap);
+bool mnt_idmap_equal(const struct mnt_idmap *a, const struct mnt_idmap *b);
 
 vfsuid_t make_vfsuid(const struct mnt_idmap *idmap,
 		     struct user_namespace *fs_userns, kuid_t kuid);
-- 
2.56.1

