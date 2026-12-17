Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526833;
	b=0MbmQ/zb9TsvdD54si3p5I/tFx0vjJPS/2Cx+TdtsYLfGTMcd+94NvzmYAIO9NPFNOeI
	 GdyUfOYwjmjXlhZRSQq+Xg8qN/4HqJuRBqRMdxkR7+IPOyQarBl0/QhpZHkn+D5NZaGLz
	 bp72PB16XSz68n1Lrph+3pjA1QP/VNARO2eV4v/ZoPAyBqtF5rSOvNonjXKnbQ6OMXRRY
	 1pL3rKjoJguYj2gdm5QPmtuijXpYY4KdoKTCOglevZErE5zwAo9/R39s7mEmCLH6zu6z7
	 dq9S2gSaBSwqu13xOMKi3pkoTisEcI4P6sF4ctD4Mvbsd6AozbWBEVHOWfQh3SSmy3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m8Cos+2U4SP+9ErJIYY+DkBEHjWWuw+QuTwFwfsCwaU=;
	b=iU1suMnpluBOZxjLrff7Vl80fVX85lSPSOdkK0F5kmaHotXX4467bQILxX+fjFh4fS2w
	 0+iSP3vPy0ZGGSFPZQVLap8pZTgl3bgrNZfQbVIjYYl7gvgT99khmtGyzYUj0PFbKaRvh
	 mic7j5REo94awGCbeLMojuGbosiu3Gh4hOBc7mFNGEQ8mWrga/U9Qg+F0nNryWgSl0LQ3
	 MHcaxDtE5BPL6WynkXFfAPfM8ovFPr42IUlx7AiU/G079JH8mWJFyjF9h+R6kel1USNvp
	 7Tkg9jWmRAvFb9Gpwnlhk/My8PFNftz5m70zaBl6/KtGyMcGzI7m/iJya0ByZRJDcJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=KDh+xew5;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DC66070548
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35DC66070548
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=KDh+xew5
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ec2361c706so587521f8f.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526832; x=1798131632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m8Cos+2U4SP+9ErJIYY+DkBEHjWWuw+QuTwFwfsCwaU=;
        b=KDh+xew5jPx8EfQdOuoOplvLvfIxsvrBEeV+ubCeA5UjqTdxTn6cyaYKbI9X748NBP
         wx6sP0i1M605QXf9mqhoj3LdNXQnaymfi0g2MfQyo3D5S/23j1ztfazI0HwVMMD8kWNl
         24kQtZ95sol/tUnhOkgnDazPZrzEjvxSHG+qy5xTeqQhqcf55C06bTZqYcvxCKaAxg+h
         nz9xNFi7XOdpQ5+U0r4hZN/izNyMrzMxrKCuF4dCdIp+UEPYyh0DV93aTZgWH1RXJ62i
         JkcTZWleHdD1DiBkrYYL5HAGF9JbPVv2Kgz/M7d28Zd7S5fCFdAJqqUQ2m4qSm2hmoVP
         PuOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526832; x=1798131632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m8Cos+2U4SP+9ErJIYY+DkBEHjWWuw+QuTwFwfsCwaU=;
        b=N83wAHLfjHKxgWj6H5Obadxa0WYAKyPyvBaMyiyysa4STPFWb40KBEpt4QJfXXnbe6
         T5NzC/mFIaIApAdGerMcXSrFz86Yvw/d6uPYVi2TZR5kmM9JzeBFi8nYGpC0dnk7UR0/
         hmKvGy9qe6PZSyyAx7qnjDfbA53Q0vhAm+gAzlMhpE3J0X0Pqqza+3zzF4ZZF2+lT2sK
         NLwN5hz77LP39v6swv1JKiYj+i/BT5ZKslZA4aLGMW7nAqFIrw98Q+nIU9YV4AQ/AfPe
         NRHU+imkQmSlrb1EW1JcWRdvKfZomgSlOg/HnqciD4qBkwoigm/t5dqF/NOH3DutMy4R
         j2cg==
X-Forwarded-Encrypted: i=1; AL+hErExoUnkccDUS8RhlR3NqqLdmGQB8Sz44xjTuYIBEnd7FsK/Ko5dVVhUSGZ2pyb2LHGcoEHEZQA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHV6wMbfHIZyDBDTl97NcFJHApjfyMn8uMoXErvlhlOj1MEHV/4
	mnXSXdHC8dZl9WnfmfQicei9NgKlcblu0HC62DszagmYoR7GusgfcqqkXJPm6UE6dhE=
X-Gm-Gg: AZFdTZdsrdSiJGuAQEh+BfsTCekpWP1ZFMsC46i39Swg5fK8voqwxdk1flkfrRE3Qo5
	F98o81A5zIqwGwdOFzsSWYlaZvcDXR0ySu9PrSjd8+DdxqoOxDwMEH7tEdyawo0RmatAtRw1Xvw
	JMd1q3Rc/uDcIt7z+HxqU4e94v6m2Hxz5IxIqduIrf8EXqSeUq+LhKeM5yQZQVjFNQlZsUTT9Tf
	ty2lfe/hl53giricvpma4dCSYoFEblYC6ri2d+/liaom3K3a0xM3FbbtBf4wwv4q44WFPvgbrob
	Bhi74DpO0YbuqmMi6dgaSjd8jRLTiGHx9hWyAAndyHs4AeLEeTpsjBEge+e00Ebx8wpmDESEKgB
	11xIFUxb86iIbbCejJJk1JDMljkEq8Gl9u1W3b8W4Kekg5BzxzIDV5F0KLPyT0VT0caDxUY+iu2
	zvhfDlLVjX7sowPw+emzDGZ073+qjYzz0ujJyic4wNvKvFXUuk8UQTe2GbhokSfmsgyWSLG7jQ0
	p7RrrysSfkaiIhsv7bfE7axxSgoDJ+KwYuWfL7MXNp+oFZ9ZCbfRN0wwGSjnWC4sb30ckBh58+R
	DsgWC3R8ZlJhvslDnbUFtyftMU5dpIe5T+VzzFtKRB1GoUSUwCr9tHQXo0agp5/I8IGmSPewDZy
	jEYxqwqVDdK4DBOwai9ZpWtNgQWM9XW3E8kINJ7PX12vTSUdjxOs=
X-Received: by 2002:a05:6000:24c8:b0:4ad:2699:74ec with SMTP id ffacd0b85a97d-4ec1d6a6415mr5456656f8f.39.1797526831587;
        Thu, 17 Dec 2026 09:00:31 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:31 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 34/43] ceph: don't reconnect sessions when the client is fenced
Date: Thu, 17 Dec 2026 17:59:46 +0100
Message-ID: <20261217165956.2732454-35-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

check_new_map() reconnects the sessions of restarting MDS ranks even
if the client is fenced (CEPH_MOUNT_FENCE_IO): it has been blocklisted,
and ceph_mdsc_close_sessions() is tearing the sessions down.

Don't start a reconnect if the client is fenced, and abort it if the
client got fenced before the connection is reopened.  If that happens
afterwards, the teardown closes the connection when it unregisters the
session.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3af299939841..8e2b8859597f 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5475,10 +5475,11 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 
 	/* s_mutex -> mdsc->mutex matches cleanup_session_requests() order. */
 	mutex_lock(&mdsc->mutex);
-	if (mds >= mdsc->max_sessions || mdsc->sessions[mds] != session) {
+	if (mds >= mdsc->max_sessions || mdsc->sessions[mds] != session ||
+	    READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_FENCE_IO) {
 		mutex_unlock(&mdsc->mutex);
 		pr_info_client(cl,
-			       "mds%d skipping reconnect, session unregistered\n",
+			       "mds%d skipping reconnect, session unregistered or client fenced\n",
 			       mds);
 		mutex_unlock(&session->s_mutex);
 		ceph_msg_put(reply);
@@ -5519,7 +5520,8 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 	mutex_lock(&mdsc->mutex);
 	if (mdsc->sessions[mds] != session ||
 	    session->s_state != CEPH_MDS_SESSION_RECONNECTING ||
-	    !ceph_mdsmap_get_addr(mdsc->mdsmap, mds)) {
+	    !ceph_mdsmap_get_addr(mdsc->mdsmap, mds) ||
+	    READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_FENCE_IO) {
 		/* not if it was closed meanwhile */
 		if (session->s_state == CEPH_MDS_SESSION_RECONNECTING)
 			session->s_state = old_state;
-- 
2.53.0

