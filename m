Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708099;
	b=hNJE3+FDXTHK+ZY74u0X8gF2uv3Q4mmHImgfENAKK7vqedzTBkp0kU1dvLcNJkvvhOYF
	 qGiFvLYIq1RoZY1lhWTBig/QpFi1nw1OPXT4cBdC/RXnlk8w5QtduoFiSK5cyNmnAY2+y
	 50E13icUu9zE0bCMXSm7z1n2s5u5AkDBKZMBrX7OU4StpaGAGY844ArIp9+cJJ4S1/DiB
	 EQV5AxmE8jl2UYTMPNVaBF89YwHN/SLttdpUCyGNQaOLLUgjK4sJnm8XDhSh6bIspLiTb
	 bR+5IaBOUIej2IlrlAbH0LCpU2cuSvJo7QqWe9I2LlemjKwOZG2G5YnjCguXsZLUX0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BjdcmHY64cJXh03WlN/1WEMSEUtjAeo4Dsoy03eJv0g=;
	b=Hiyb7uWlPa7gBhIrzcBYJoDUugwAkz8g2YvPXAnAQ0C4sLhNHkr4mQn2pZR1m+Hbb8Up
	 4dY/fdsVIU//UCypRItznD4WMmHDgH8L+JDmzw6JwymeN9vzLlb9s1U2s+k15ieyotHZA
	 KfuZ/MmemfTJ+TiljIrDuDz/rC+hEc4g86gUqG9Wqdg2qa8h58fg0zIJ1hrody+uaZLoH
	 HT0DcNFSBA/dH26tikUzhhpRx1SOzphoO7TiPNN9kl5+rk+kthVb68hf3FihjdDg8SSjk
	 b5zzB7SUnhHrC19KPwZ/HQwnMoA66LBmY96h148aT0k8IMtDWAPH+JzozOMT8sdIVfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+nvplVK;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8292A606A339
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 19:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8292A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+nvplVK
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so1088688f8f.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 11:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797708097; x=1798312897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BjdcmHY64cJXh03WlN/1WEMSEUtjAeo4Dsoy03eJv0g=;
        b=Y+nvplVKJmHd1esoGmiYU/6bAzriQR52F/brfSEVcWlXGoLmA17EzMcol5rz9BwpQj
         3NULZG+7X7fHBA3IN72pSoj5PZhW16csilaTQTvTGZY7k+NBjja7VDHxiDjiQPCW0HLc
         ikpJVDkLdhuqQU03Q4JAyABadsuEXlF/QXC1oRUfSSpq9/Pb2w0uAu7VHPz95plwuL6C
         c0MCRliaXDbaC378ntPWjBV1wKJod2mZIJ6Zozs5J+sRJ2Te20zdFTZFRR4eD5XVnjgq
         bgREgv20/H3aG70nzoA0MORn81r4HZ4zGyZKDIjjeNiXgF8Rrv7KBiTPVf4O7Rh37mMZ
         E9YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708097; x=1798312897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BjdcmHY64cJXh03WlN/1WEMSEUtjAeo4Dsoy03eJv0g=;
        b=vTp5cfSNIQKuBRitMR56ruFjNxUC0Ke5zfIuVQwOXW4YhV1st7n9zY44Upcu4k60JE
         lWV/kohC2vHp5yXSPzOSrmjLAqusDi9elfe5caSbr7oHXv5mdroJ6k6d7CanSONjA5gM
         J6k8DkKHwTYJewpAqX8WyGRP3bdFRhQo9iui5j+NIRN4+7DscWozb/x7GCpVUDy+IUet
         98gyihcHK/TruQutCzatsrWBQstiuvuFwpHFyv9lRebvUA3b0jh5gmfNjkkq85S+RUD5
         3/Q3eySUKytX72PYOObJNuL2zdly+C0Bzz8ZlePX6dYUEqxy2QRGjJdi/X3mPLBo4Rp4
         ULXQ==
X-Forwarded-Encrypted: i=1; AL+hErENr7nmEYkWSuz8Rj/mrRMY9p2X5zyxnyckq56v/uQ89iT1QRCf+oo20bL8atqAGm0nzJYE3i8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnY3AnUDnnXsiLQLuWhsvJIWLTW6ya912AP1jqsZZLYByZGZez
	Sxm6WzUotZPU2Pnsdo2c9ujENWfJC2inWx53CiF1F6vMm/GWKleL93GObaukg792jlw=
X-Gm-Gg: AZFdTZfu8VncFIKagsZyI2AWl6XmH7TWAn9N27wjsstR7v6h9rV4yjSgKAOVPvwltdC
	6QEH76OcGoR4SxEluagvWa9MgP7wdUD3MHAEtlsxr9DpXndJlJG9dK8qGpakwsQAHf/mCmwba9N
	YHkXhBDXqhyzM+fxMeXy2VdEVdceFPxTBI9p1OYW/LDw2hTE+EICqPwu+oK22gY8dQ7uq0ennI1
	FaTlp69JBJDxF5BdWJEz53aGsC91eOxJ82Pdh2rstwwiHO9io1zwC7SSFdsj5w7VH5suVJ1Tlvi
	yMXGozG2+5aPaqPoKsRjnAnIO5mmnzNsA0eRTydTPEA3EQx0vPJcycMTQoqk3q7pZLYFqMx6ePU
	yJRvh9KNreBqhczGpxqFUNVjgtTJbkh1VCNyiSYI5htjOHOPYOrUvguxmgyFY/jX7THFOcFWLnG
	kBBaaiDucEoCzi9JntBTM182c8hrRCxoHHCHKSM6x1SmJ4wLE7fmlzpY6M6E1Ch9sEzbVkW4ULH
	wMk+yUUnMTXnHpP1kXrn9PlukuBHxQ2U1SKpAolTAPbqPv5maMBbtxUSAwg1ldn8yVGUv3Q2XKt
	uqQx58d9s2w91IZJBZj2U8fQE1SVJytSI+9mpbDBmTEOaXikFvxsNWr0HDU8zwBUK9rwVN9uR3z
	PqRECbFhy+iE8UKu0+k953MjxHxqQe4IDCw==
X-Received: by 2002:a05:6000:454f:b0:4e8:ce77:9a6f with SMTP id ffacd0b85a97d-4eee26709e1mr3082962f8f.14.1797708096827;
        Sat, 19 Dec 2026 11:21:36 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a452sm5892074f8f.32.2026.12.19.11.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:21:36 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Josef Bacik <josef@toxicpanda.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Christian Brauner <brauner@kernel.org>,
	linux-unionfs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/4] ovl: refuse ACL entries for ids the stashed creds do not map
Date: Sat, 19 Dec 2026 20:21:31 +0100
Message-ID: <20261219192132.26827-4-amir73il@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219192132.26827-1-amir73il@gmail.com>
References: <20261219192132.26827-1-amir73il@gmail.com>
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

With the override_creds mount option, setting a POSIX ACL can add an entry
for a user or group that the mount's own credentials don't map, which
those credentials couldn't set by themselves.

The syscall translates the entries in the caller's user namespace.
Overlayfs then sets the ACL on the upper file with its stashed
credentials, and with override_creds they can come from a child user
namespace, which maps fewer ids.  But vfs_set_acl() only checks the
entries against the user namespace of the upper file system, and nothing
checks them against the credentials.

Fix by returning -EOVERFLOW for such an entry with
ovl_creds_has_mapping(), as for chown and create, before ovl_set_acl()
changes anything.

Fixes: 539a0879de47 ("ovl: allow to specify override credentials")
Cc: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---
 fs/overlayfs/inode.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index 6aede807a5133..9f871b174afd9 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -578,6 +578,21 @@ int ovl_set_acl(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (!inode_owner_or_capable(idmap, inode))
 		return -EPERM;
 
+	if (acl) {
+		struct posix_acl_entry *pa, *pe;
+
+		FOREACH_ACL_ENTRY(pa, acl, pe) {
+			if (pa->e_tag == ACL_USER &&
+			    !ovl_creds_has_mapping(dentry->d_sb, ATTR_UID,
+						   pa->e_uid, INVALID_GID))
+				return -EOVERFLOW;
+			if (pa->e_tag == ACL_GROUP &&
+			    !ovl_creds_has_mapping(dentry->d_sb, ATTR_GID,
+						   INVALID_UID, pa->e_gid))
+				return -EOVERFLOW;
+		}
+	}
+
 	/*
 	 * Check if sgid bit needs to be cleared (actual setacl operation will
 	 * be done with mounter's capabilities and so that won't do it for us).
-- 
2.56.1

