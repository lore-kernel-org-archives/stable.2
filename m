Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078883;
	b=wzomsgGw2WwIfRcT54VYa7K8NXCl2kyT1pPEA3N+Z278bqvYo2pnj3OK2S8WnwlGf0Ws
	 S7z9gxmqb1nVRkm1dvMkvqIOW1tysyjz0mec/NSHKkkBBc1MiR2O+uaX/94b6pjzb/Qsh
	 uAaEtDvTSO5l94VU23UMYocW9/wL0Q/jOEuGySaZUGpNP9N28ODpRtgrXE4+jI193j3vt
	 puuBsiIXnIdJdrV4tpM7bhyiGO7z0nyeck2KQP8LiHxgTIPeZGOfabOpop7mV/RHXIPhn
	 qTYH1sdmqvlPFCH7xrpWPsjnBIXd8lLg7s57lcjBWgX0k7BzbAM28fupJfsgrpIksvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MXMTL1MqGAKm0QU4sl0FB+WxEyUolCWApEn1gYTn36w=;
	b=d5tXMiz0xe9kKgVfNJTzxqHIKmeSn7fEFbzKd0rATctENSiaXwAyxAfOoXehHhR8S+Sr
	 pAQT+kr19MENypH5PdBMIM/tymhsLwvriwdpXZyfUq4PIozh7PoOyYz6XkDIZIbdT5AqN
	 IGeEtEeK8+tV4lL0cXFcqq/Q6wls3tWZuVeT8JPWa8KbGeFzAliqhGxAIWiaUYM8VTATf
	 bmguIS+qppwrLsCENTGipiWAMLcd/GV/ce0VPWNxGPDqeapNQd7X3a6f/HoZ8mHATSp76
	 WnB4uYVcFbAVHaSlUL3ypZ7+4aSeM9DeYWECP/S9y216usM2gF3s+163+LLLBBY8Meg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nifTFfm4;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4610F606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 02:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4610F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nifTFfm4
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f23caebb97so1563335b3a.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 18:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078883; x=1798683683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MXMTL1MqGAKm0QU4sl0FB+WxEyUolCWApEn1gYTn36w=;
        b=nifTFfm4kqM0pTIw+jkYD/lNtfc49J8DFgDgfPKfHpKAleV3b/LGPqCyGcDLz/sVzo
         aKcKH7xA4yOyE6isfI8dND+aPUjyxcVkvOgAyrUpSgKR9/7ehdGpvUcIZ61LyMQbI9eD
         Imaw4xN94hG1wNIoqOV0tWdFPJa/FVfpJIeY8jZWMR+Z69kdR0bO9NhNlyFwrmruH7sZ
         oApPGhEiPC1S68vtLLnVDfMhyOfWrfPPnkDL4EdZwA5Jb+jVGh2vSlAz8Ksa0XQF+evH
         aougsy8gBGxTM6pIlSjqn85ckiIKP3hpTgZitFPYMVsGtQRb7rw+Pk+yUplue0FlduYi
         FfFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078883; x=1798683683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MXMTL1MqGAKm0QU4sl0FB+WxEyUolCWApEn1gYTn36w=;
        b=Zl1UHrm/wTHB7zYSPtohzrpzj0R2oGqZ58pJwbn3V98oe7IJUDrTJflWHYYMJCCDNP
         WlPbPOAnxkECa038tcfARJSEXEp56DE6GAH2omo70ITEg2Wx6ILBvCutL4ckK6Xw9I4k
         wlVVzt6lKsVKJNSqXVBWXxPVkDapnergYQTwSaJwuHJIgHUKze6vs3fmhm+pNGLm2DcL
         Cu5Z0rfkpZKR8Xm1de5zByiBCOPAxgs1tixR6FNIVZ5ZLs+6lrd6Rq+sBo8EdBSDXSpO
         TUXWiyALgdXgIMgkw5ifHTWwN2eDWtHlO10TgU1vZ1VqNEAyNbu/BoX5qUQnEv+rP+0c
         8mvw==
X-Forwarded-Encrypted: i=1; AL+hErGpsQpQgIWAO5baKMApATg2Wvvokqqi4/KOu9o464m1ysjEH5yYgHYzKG7mwe9VcCzt65gF1KQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyhx3t7H9NloXvcSjGU1NXtdrP5CI3St9KMbhJZyf0IQl4bMs5
	KwUTCp+0Uf0YzrdAJQ0X6mr4vt/YLBBUa+mhY569lomiL7Xv6bjyxmSl
X-Gm-Gg: AZFdTZePXhbXwCX6YZVhgsQWkOYh8wHU90GzvJq2MsRokUoa+TrTOsRYQ2ggAyedtNu
	jvmiAtX/54HYmtLO4WErL7ga3sXb6ThFXFMZA67BGr1cJJgsVj73HP3nhunwBfKjzLhOzSocIFX
	c6mHlpSoM8vGPD8T5ACvZWsKetKz12zNdp6shApY5f0YPv1/93xvv/MwVghyF33KCgKI+JTuF35
	IVTQHs6c29j8SAfSAtOrQfRBLqzB6noiCWluwWMQwoyOm/ZJbmx2gSMQtsjP6n3upA+G5jCSXzF
	lCij0mViuxYiOoC6U6ILOwmCjG7XQ+6kXfu30+qpxzF0Q1c99yCjDGfVTM24LVgkQ9WxF5v6Aoj
	ESoUekAjzWKqLRGhz3sPCiIqPNZKonJw5QgtrNeaGgsmaCjA0f4qoOUTJW3hmycufn/nJ89+oQL
	ZuY8u8sPNA/0EL0rUHHINxp3kRmocPXbL2K2gmqg8kemszpbrpiCPsfWynfgCg55e2Z44LpRykz
	v+pT27xa1H69RF9rA/QEudtQcEC4ueCUadRfxhTBZ2s4m07IYLB5jUBvTgqTzk5na40fWEsA1Wz
	UDobuhXzSURxcg9T4Vztg0qXWHQV7ztJF7h4dDUxh4yrgMPFNt2Tb0R25SnvuOQhV2BXDCu6mnj
	6TP0yqsHdGBnE15aI2uS1jcrpL9ywc9RRtlu0TjRPUrvd+BO//7AnQVvjbUI8odrTX8w3OhJ755
	r3
X-Received: by 2002:a17:90b:224f:b0:3bb:8113:3f13 with SMTP id 98e67ed59e1d1-3bbbbad0a1emr6536771a91.60.1798078882598;
        Wed, 23 Dec 2026 18:21:22 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm8821194a91.2.2026.12.23.18.21.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:21:22 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v14 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Thu, 24 Dec 2026 11:21:12 +0900
Message-ID: <20261224022113.517-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221051409.1009-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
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

v14:
 - When stripping empties the DACL on CREATE: if neither owner nor
   group was supplied, return -ENOENT so smb2_open() takes the
   normal inheritance path (Windows DACL + security.NTACL).
   If owner or group was supplied, skip ksmbd_vfs_remove_acl_xattrs()
   and apply them via notify_change() (Sashiko).

v13:
 - Replaced v12 early -ENOENT (which dropped owner, group, and
   DACL_PROTECTED) with conditional skip of
   ksmbd_vfs_remove_acl_xattrs().

v12:
 - When stripping removes every NFS mode ACE on a CREATE, return
   -ENOENT before ksmbd_vfs_remove_acl_xattrs() (Namjae, Sashiko).

v11:
 - Restored smb2pdu.c and smbacl.h changes missing from v10.
 - Fixed Fixes trailer: cb19d0ef4513, not 818336c6eff7.

v9:
 - Replaced posix_open parameter with strip_nfs_mode (Namjae).

v8:
 - Reverted to the original ACE-matching criteria
   (ACCESS_ALLOWED + num_subauth == 3).

v3-v7:
 - Iterative fixes for edge cases in parse_dacl() and
   set_info_sec().

v2:
 - Rebased onto kernel.org ksmbd-for-next HEAD.

Hyeonwoo So (1):
  ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

 fs/smb/server/smb2pdu.c |  7 ++---
 fs/smb/server/smbacl.c  | 74 +++++++++++++++++++++++++++++++++--------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 69 insertions(+), 15 deletions(-)

--
2.53.0
