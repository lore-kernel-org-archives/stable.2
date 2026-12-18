Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596759;
	b=pf9Dsd1JSPkF9bhpMTpVprFLYEz/u/ycTcYDEdkdB4v9Whv4Tb1dec34Qy6UP1OWvRYI
	 PFmG3L0p9klVYnETfoaDeR1UyAS8Z2W+I45OUC244xjMOx4rwBiOfhkuR5nCh+wDeQN7k
	 RGZ/yi7/SizWaM0YMD4Mt+LcMqJs5BQRtL5zXhGv7DOOcjX9N4mpJisysGgjcS9qJRGN9
	 eLxuiTx3+hgteonM5viBGRHDl+K3GWChaEMXfU7sZ2bQUb/qEH2RIuN5BzT12JdUxSjS/
	 vmxNOqQsOr9riaz3hwbQmZ2rYlkSTxLOxseZaWYGJ/vfv0S3GqQoYv5Z06Vp6UGhsFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PWhNswdYDzOCHaoxY4WMeWsLkig+IQQYZ/iC7KXYQr8=;
	b=Pt6KTtFIh8YYXsTDDzCSK4w3NEAVe+Cbu+kkuyFPb25zZ0jWq2NOK0qRj//PfJv1oJvb
	 im8MViY1Jj4GmGaxYFIcL1CWzL8OqSaOsWSYUtG8vCYSJEWjsEaqW0mjsTxIqtNW7vYwU
	 GTCpJyrtHNISGjgTrwDSdtq1klXhSGNbAaULYl14GUIl67Q9ZIl6/BHZWmbM6IxA/DoUR
	 K6LZzxJHRsChFyIMiC9Re5+yrIUm9yUEIYea8Lk8GsrEGreUkf5NhdinFg/9XCtByrjQ9
	 hamz7oz+yLmJwqg6y/qmvZ/idC9TLsLuKsZ2/XePPS1LkAJEN24qJJFLKHW92Lh2pKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XgJMZFeU;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12805606FA95
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12805606FA95
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XgJMZFeU
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so18776325e9.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596758; x=1798201558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PWhNswdYDzOCHaoxY4WMeWsLkig+IQQYZ/iC7KXYQr8=;
        b=XgJMZFeUbuAdymLKi8/IjzFEBM43xPoTVEuo4fseorfUGlG6fQy1jwXzS4L0lTcwEv
         Qtk0xi+wwNDr0JuKvAtlV8BGpYB6jKa7Vb72dzh+M3/izkc651fFvs/yaz4x8I4mfdyK
         AAo8kkvpBol/mEZC+Y9vclnzsIdKKrowNf/7NwT16iPa600rBjiQNAze/C/pkAzmjAHr
         nDuFAukxtMBEJ+pynrFZgAfUyLQUE7Ka9qrYmgaLf0efRZ+GmFStv7Mn5dlynWDsWtni
         2JMuwuFYTSTd+O7woAwpAbZHqQQtjqzkDa0KekGUc86nhSvxfIo4LnLfThjcxkB3a4+r
         aimQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596758; x=1798201558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PWhNswdYDzOCHaoxY4WMeWsLkig+IQQYZ/iC7KXYQr8=;
        b=PSHs7O45hrC9pbyCfem0v2+YAuZIanRWvkt6T4VKDWRIuTlxXXTMJQt0YhxK8Khkp9
         Hh5BbtD+9UG7A2UmlEywtkldLp+jHwc3UpHcGzbVzRNqafJ4QQfDG9PSB+fUuvRw6n3p
         Y5DyAznxXjltNHcnhYGjLb+uMXZMNYMogOhL631zo/otI7Rras3++jQOrKDt/Xe5+RC4
         iCgSk3/IIBujaZ8OBMx1pUgCuFOptxHIEPouxJNOBPvcnqw5lnBiPbVh/rWKggzIybrV
         TZhGDLH/Zwuuadnh4B8fwvtCSuNDE7qtwHu65bg3hp80OeZZxLfvv2EYE6qi5RUGyk9c
         mvUQ==
X-Forwarded-Encrypted: i=1; AL+hErGWObEXFNHovUHyv6qMWYOLrOy/Olhh4eox1PHh0tbVCFVZ3gVKYDXbP/nrpXqOEde3PZbgya8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHFWrlF9vklNWQj7kAzo+b77qPVGVP/V5npDzXw1RDfkXXOOsQ
	XpjzpgocBGjJ7jELcaGQ4ETgAwYnX1zSb1x/RyrGY9Lo41RUdwr+O3R5e0dpaN/hUvI=
X-Gm-Gg: AZFdTZdoltdoMV1I0mQIk9MQOPh1JhI2LqTSp9W9+VOZUVcBGIb5ZdZBZOorqtKrCbp
	zFpVbcVAkyL5IhWxProrlMsK+yzRgjgeCu5W/4O5A6CPP6DNev2vM9Bcgg1+RQPzTYhmPm7bnx/
	zz22yLy1wTlpvAG+mIesDn13SBGynkVe/8yioWkpPGDNDAOiGyzjoFg5zTqKCjjbouDE8Lo8Sbq
	HVHqyN7qjJSDI4vok8HB9+uZu7GgzCdMpMFkUYnNrIQ5wux/d4lH0SIz5q6J8aH3cw8G5XphLUl
	H7dMRSPTJBlbw7CR2cUTSS+u1ki28pDcdbjfH9kI9C5sbgJrPlxgdFuepOzbKVbin9iFapr/ugX
	ImXwRt/2Yy5zG9IxLrf4WN1mZJPa2qE/0gLATUilwKor4VSCEf+fR6urDHsj+LmtEciFQglMONb
	PKG68Rk4Yd5jEopsJTleSPb58tVkBSsMxSllAgdYQg0dGCZTUKkLOXXcO3YxxViSd18PweT7BAl
	YM/M+d9mxbFZUQl+Rtl388j5S+ViYqWn6KdYqEUUxHHbmpgDDBS4CcOgYzVqcWuRJ7F3U/gjo3s
	3wXEz8YTl8ApZWpTYEDpXFtYWacmstLbsyLSPSYOvx5f274SEWUklIv7zUIYFptpJy9BNQx/Nso
	V79gENBb3ysMQlvTkEDWSKD1b9vkfNOLwNNrDFdiYBEEKnRa1Vk0=
X-Received: by 2002:a05:600c:34cc:b0:4bd:8168:edab with SMTP id 5b1f17b1804b1-4bd9e0a64fdmr94641015e9.6.1797596757677;
        Fri, 18 Dec 2026 04:25:57 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:57 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 34/51] ceph: complete async creates that fail before the inode is published
Date: Fri, 18 Dec 2026 13:25:08 +0100
Message-ID: <20261218122526.3429257-35-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

If an async create fails, ceph_async_create_cb() shuts the new inode
down and clears its CEPH_I_ASYNC_CREATE, but only if it finds the
inode.  If the request completes before ceph_finish_async_create() has
published the inode, e.g. because the MDS replied with an error
quickly or because the teardown of the session failed the request, the
callback finds neither the inode in the dentry nor a target inode.
ceph_finish_async_create() then sets CEPH_I_ASYNC_CREATE anyway, and
nothing clears it, so everything that waits for the create hangs.

While the request is still marked CEPH_MDS_R_ASYNC_PUBLISHING, leave
the callback to the creator, which runs it after publishing the inode
or failing.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c       | 35 +++++++++++++++++++++++++++++++++--
 fs/ceph/mds_client.h |  1 +
 2 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 6de8c5db1fe3..ea973eb80e61 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -620,11 +620,21 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 {
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct dentry *dentry = req->r_dentry;
-	struct inode *dinode = d_inode(dentry);
+	struct inode *dinode;
 	struct inode *tinode = req->r_target_inode;
 	int result = req->r_err ? req->r_err :
 			le32_to_cpu(req->r_reply_info.head->result);
 
+	/* not published yet: the creator calls us */
+	spin_lock(&dentry->d_lock);
+	if (test_bit(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags)) {
+		set_bit(CEPH_MDS_R_ASYNC_DONE, &req->r_req_flags);
+		spin_unlock(&dentry->d_lock);
+		return;
+	}
+	spin_unlock(&dentry->d_lock);
+
+	dinode = d_inode(dentry);
 	WARN_ON_ONCE(dinode && tinode && dinode != tinode);
 
 	/* MDS changed -- caller must resubmit */
@@ -671,6 +681,22 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 	ceph_mdsc_release_dir_caps(req);
 }
 
+/*
+ * The creator is done publishing the new inode, or failed: whether the
+ * request completed before, leaving the callback to the creator.
+ */
+static bool ceph_async_create_published(struct ceph_mds_request *req)
+{
+	struct dentry *dentry = req->r_dentry;
+	bool done;
+
+	spin_lock(&dentry->d_lock);
+	clear_bit_unlock(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags);
+	done = test_and_clear_bit(CEPH_MDS_R_ASYNC_DONE, &req->r_req_flags);
+	spin_unlock(&dentry->d_lock);
+	return done;
+}
+
 static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 				    struct dentry *dentry,
 				    struct file *file, umode_t mode,
@@ -804,7 +830,8 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		file->f_mode |= FMODE_CREATED;
 	}
 
-	clear_bit_unlock(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags);
+	if (ceph_async_create_published(req))
+		ceph_async_create_cb(mdsc, req);
 
 	/* forwarded meanwhile? */
 	ceph_mdsc_resend_async_create(mdsc, req);
@@ -974,6 +1001,8 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							       &as_ctx, &lo);
 				new_inode = NULL;
 			} else if (err == -EJUKEBOX) {
+				if (ceph_async_create_published(req))
+					ceph_async_create_cb(mdsc, req);
 				/* before its number may be reused */
 				iget_failed(new_inode);
 				restore_deleg_ino(dir, req->r_deleg_ino);
@@ -985,6 +1014,8 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 				goto retry;
 			} else {
+				if (ceph_async_create_published(req))
+					ceph_async_create_cb(mdsc, req);
 				iget_failed(new_inode);
 				new_inode = NULL;
 			}
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index b4c6998200e7..239c8d6f3558 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -366,6 +366,7 @@ struct ceph_mds_request {
 #define CEPH_MDS_R_PINNED		(11) /* took CEPH_CAP_PIN refs */
 #define CEPH_MDS_R_ASYNC_PUBLISHING	(12) /* async create not linked yet */
 #define CEPH_MDS_R_ASYNC_RESEND		(13) /* resend once it is linked */
+#define CEPH_MDS_R_ASYNC_DONE		(14) /* completed before it was linked */
 	unsigned long	r_req_flags;
 
 	struct mutex r_fill_mutex;
-- 
2.53.0

