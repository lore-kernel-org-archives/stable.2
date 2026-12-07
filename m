Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686809;
	b=5k800txBZkuzVHGCP245l85fM+Uur+Qg1lSlgJeGTNSjti0f5+DyjGnSbIEVsgbsBhnm
	 ntTY1kpJjJGfG6DARE6pK2zzyWJ8PxeTlJhdE0qgitumEh8jK2Z5JBGGFs8UursvHOdtU
	 RF+gP3puMI5HkeMEBkh2/xyQ+GqcMtrjLa/QyCLJUYiwLmlImmOiwa+rn5AMIMAUwjqkd
	 SwrLzKrKQMnI22CdZFnU0aHBXeEGbZSKEoP/rOLGSCkaaa+uF3WKh0rxJYsiIkc5ke46r
	 SdJNX727Z05vzyPubLkTr/7DB2TFSHVbtD2wFCVPyUBLPNHn9wpAc4TViWjZGQBPmbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=shR1WDWchNzLZ719UC6S/ElGBorFie4OjyRstJzoPaM=;
	b=xD14mNXoPofmt1xoWh0Dx+Q6T7/JdIP55r1myaxvNP6EzdwzVFNJxum489cSEWgl995p
	 tuTNI7PfOpiv7IYTvhCj5ulUkgWqZAUBXXkb7FhoTT3ifBVkyrHIEDST4D6gIfdOl8cOt
	 VNNmZX6/QGjpUSTVceOTsBXHBgE2j0mKuiymvSU7yBj0cPULTaW17TX1PVKse/mvq6/Lh
	 0eTXf5Nszf+ad7uPcc7TVjstMEeHCak9IQycQ0wHtkBGZy+cr5O27RY8fxe+Za/MLhFXv
	 uq/jrR8HlgsmLYeRc/3UcdBR+rcQBUkzysl+kI1qe2Qgiu5mL9NF7HmYxa4uXamz36g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdKEqHND;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A650E606A32D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 23:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A650E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdKEqHND
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so4326697a12.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 15:40:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796686807; x=1797291607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=shR1WDWchNzLZ719UC6S/ElGBorFie4OjyRstJzoPaM=;
        b=xdKEqHNDMH+maFvZjyMXoRBcRdhifJYOHeaFSO+g18sKGR3h3kAyV7BR9HDScNRaCx
         XM2UQMoqyGnYkgZewI7Po90SAUAEaoiDdJeLkAQtfLEjBb3ktNvSaePrTztlU3/qmilS
         Ov380ia3pY3q+kz6iveVMVCCggXoNTQcqsJXngKH6D0KROgS9ykVhyH/9MOCmtQ0NOrc
         g8QvLUPLEfeTlDzYb+MsPoUye1gf1VdW3Wj9qgulUffGUcxcSCfO5AqNEl8B5w6nZUyK
         To04b9eGClqzOGOTO9GWdmnD7K83QJNu4weSZrbUE6mJgp2CkPLadBESJYJE0iNa4Yr0
         K1BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796686807; x=1797291607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=shR1WDWchNzLZ719UC6S/ElGBorFie4OjyRstJzoPaM=;
        b=iwllajqGu+CEcXguBy9GSNSMR/iDk1zg/XizWO1mlwroVBRwBs1hAnj+EQSOt9Fzm0
         enz8AU7uKo4A8B8Jzs8E8heZ3KaNdhpo+QvCJUg3+iwhFnS4q0Z1KNIqoU31Zk36mvg2
         YJwSiIZFUXd5LBCpbmKmubUHjBe57BJjkxZjXpnfla1DsIZb2thuoQIyxAuEkVzfdAlY
         3Voal5ek8q4kZl/2xacu04Q/GcgQats0loQTbk+Z/VKnnQRNEv9C7WZFSnIDHesTYqqM
         Z3Kfnk/F4BQpbAObMnRfO6b81wsYPLVMhseFmGSm84cyJ5CLtdhbZIeiynLOcsAQ8lVN
         Y4IA==
X-Forwarded-Encrypted: i=1; AL+hErEnobZutsnPu0QrTAb07gITJG3uBo0SMw5YPR6WUUptGghymn8CKiedfV22Cuj86u0Jxyd2+ic=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SSl397DngGEdX6R2JMRgW3R2kuQI6CXCuaz5FtqmzQ5Nu0XRE
	PXcc8o11ils5DIVwyh3EJFsaXWGcpvCcurdHS853sF2rEBj/gufFpp56mtOUXweV
X-Gm-Gg: AZFdTZcYsueBEGrrqFCv6Vqm8GpcLcPfsOS8ZNB6zkg/JRhYp95bpKx3/r/NDs2S/LI
	06shB3jsd+vVLN+Ia6YnWNwzvks5BBgqYXClaKigc0y87hrXrucKr1sSNbpBOvDBxQAudhdVjnc
	PAXi7k7Y2Vr11fbnB0jbVtd/bMcK5bFcJojk/lJ4k6p0/6EeNMuhh2FNy6r0z/GYtxTPGkse/Fx
	Y5xNrc1ZhlfCS970+uZUeAvy7rjSs5WnaFRrYkDiVm9Uwe9RVboqHFPvgBfxKJni6B96mO5pdZP
	tRgaoQyGH9geXq/EzwMJMDaX+NadA9f/H3q6u76QkJY6OK16DwYs+rXJaH2opRNhOPRAx1FqXmu
	BQ/Y5XXMpaSGfutbylJWBSE5WZ/iswsAg1lqSq1qjE6Uye46lAgKlWR2x9ALejiWcn5/4iLJ1O6
	xurAZVGg5Pf8dzJ9sYHuszSESEH+sUv3qtnp8Jtb+wWMGJZ/Pz0tBLbKChjr45F5gGnnwJBdeRU
	mXrAHFXVqx+L6qw/lBqUozJJv/M2tx6SQjjPW+m4Yjzat5pnS3UDZ5mg2ALOOGrek/5sRYhO0qD
	nXpdw22e12QU/x7Agkk3s3aihbjWZP/yAxT30DjEh+epkQr2oWLRdh29KOXolJj8mpeKhIHO5Wc
	n/D2GzuDGqk8UL+Sl0unCQvA1ZHCtwES8DGyWOctekQf2fo0yA/82DBBJA5gu
X-Received: by 2002:a17:907:3cca:b0:c51:3cb6:5b11 with SMTP id a640c23a62f3a-c52625e3e32mr800272866b.49.1796686806702;
        Mon, 07 Dec 2026 15:40:06 -0800 (PST)
Received: from localhost.localdomain (ip-80-113-117-72.ip.prioritytelecom.net. [80.113.117.72])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b825csm467171666b.43.2026.12.07.15.40.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 15:40:05 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: icb@fastmail.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gael.blivet@gmail.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] ksmbd: delete only the stream whose handle has delete-on-close
Date: Tue,  8 Dec 2026 00:40:03 +0100
Message-ID: <20261207234003.5659-1-mike.michalo@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207170958.3058447-1-icb@fastmail.org>
References: <20261207170958.3058447-1-icb@fastmail.org>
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

Hi Ian,

I tested v4 on ksmbd-for-next 5144810f9d77, built with KASAN,
PROVE_LOCKING and DEBUG_LIST and run in a QEMU VM. The share was on
ext4 with streams_xattr, with two users.

A small reproducer covered three cases:
- a delete-on-close open of one stream, while a handle of another
  stream of the same file closes first
- FileDispositionInformation on a stream that has a second handle
  open
- a delete-on-close open of a stream by a user who cannot write the
  file, while the owner closes a handle of another stream

Without the patch, all three cases fail. With v4, only the marked
stream is removed, at its last close. The other handle reports
DeletePending, a new open gets STATUS_DELETE_PENDING, and the second
user gets STATUS_ACCESS_DENIED. NumberOfLinks stays 1 on both
handles.

smbtorture smb2.streams and smb2.delete-on-close-perms give the same
results with and without v4. KASAN and lockdep reported nothing.

Tested-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

One issue not caused by this patch, but in the same area: the stream
branch of smb2_rename() writes the target xattr with flags 0, without
m_stream_lock and without looking at m_streams. So:
- a rename onto an existing stream succeeds without ReplaceIfExists,
  and also onto a non-empty stream with it. smbtorture expects
  STATUS_OBJECT_NAME_COLLISION and STATUS_INVALID_PARAMETER.
- the source stream is never removed, so the rename is a copy.
- it can overwrite a stream that is marked for deletion and still has
  handles. With v4, that rename still succeeds, and the renamed data
  is removed when the target's last handle closes. The data survives
  only because the source is not removed, so a fix that only removes
  the source would turn this into data loss.

smbtorture's checks for the first point only run with
torture:samba4=false, and against ksmbd the test stops before
reaching them, with and without v4. That may be why it went
unnoticed.

I can send a fix on top of v4 that does the rename under
m_stream_lock, or you can fold it into your series if you prefer.
Let me know which works better.

A minor point on v4: ksmbd_vfs_may_remove_stream() follows
xattr_permission() and may_write_xattr(), but not
security_inode_removexattr(). An LSM that denies the removal still
fails only at close. That may be fine to leave as is.

Thanks,

Michail
