Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798518235;
	b=og/8xNkdbYLKzVWkM0ECIRmRVIpX6/CnSX7V36eOnBO27Gqv4SV/5V0lj5hmAC7BANjK
	 eG4LQcXalcO6dnT3D98//2E59Cq4DXKfi4EItKZalEeyXaq+fehNsi1kwNXXnUYH2VRoy
	 J05xiWWDROd6iXt/8Rr+SI00PalNfxpfJWILwachuTEvSQWaEEpeq1/odb6XVlhW2GFGE
	 3BLcmU6cmskL5i8ENf7tjuygoL0GKWu8rqcgnSfLG85aQR4umxZNZ2E5cV4Jbct4r1he3
	 b7jv0Z1OFCb6jO6eAKJjBTls6U+Z2oPpCp0baSJ7U9sGVaL/sha9xDEs3dbduvUIE1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798518235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xrz8u5I1U9Onv658ZpFIpSMza4BEbiccboWFyScDlvA=;
	b=v+vbotrT/DrI4CvOEXenoRpfle6Sx8b4O49Yum9vG2OBBZ19ZgnjOhCkrJr2gF5mA3pN
	 TOMy34XtqgpQyiM7bZ939vUv86Zp6L+djOPWW0Lbv2K2RjuSaeQmVxVwljL4JBqQzPh01
	 QHZsKanrIhYspHC14mdDdru9OSVXZlHYk4+79uYE7hFW1GkVtmST+2MNi/jeEnDBm0eDl
	 phN9WX5WZfOklbCLUm5P5toCAX2RK88G4kl37KGbqcZPxxmb5yDD2ViFvFd/VkF15gQj8
	 KZO7JeLGlWzVIfTcAefwAPD9OxFhqp+Rl3HN1xXjHyyiBjHB8Fe6OCLQT8Y/q3NbxjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKXcz11d;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D785606A330
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 04:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D785606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKXcz11d
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa42d64daso9931852eec.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 20:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798518234; x=1799123034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xrz8u5I1U9Onv658ZpFIpSMza4BEbiccboWFyScDlvA=;
        b=NKXcz11dd9OCW197peitMu+6FoWerKyQq/N73xV5/BAa0GCkL732oz5Q0KXgKY3nL0
         w3jOn4dmXR45bVJ0Ma8vNL8nHqgk76Ws5eZWT441LUsXGr/xlNn9eOzxXwPAqPb0vgog
         qbSeOdMjuFuE7WWEuYzeCNDcYEYihBOlgqoxMazmWmd/GOt6ewHMIHkqRXAO3pcTBai8
         5PmDh3IDUMOCNJhAQLVrP5e7oTcffM9Zjq/jefcDR5OnIfASybeQ7V/OB+s7Iys0HVNO
         YFjipBBwzQ/Scmvggc7LG8iGPW4ftrm5ktC1e+QYqgXdoPfLe6/gRnVhzJ+Ha+sV7nGC
         8wvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798518234; x=1799123034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xrz8u5I1U9Onv658ZpFIpSMza4BEbiccboWFyScDlvA=;
        b=z1zQ0Qy2Kk5rugU5T1gdfyGIbJgAf6qJpV/N9hCaUC5X2JMNrpvkFZIr0yjcj9IWMt
         g8nS713nErKcDFPA+BIuukWK+tlmKvcS7M55wbKhtoW56LgdjKukURcZmURvK7PYGS18
         K4pkwtePVctGPJWj33/yLcRClmEWewXyuh9BUBrzcCwsoXuzCQvHu+yI4Fdncy26LvNk
         wzN1lHCoAb3vAHDe30b97kzDc4RpEqW2fldBYQCl9Gz8F3E/Bopm8aphMu4FtRG6LqVZ
         OfUlGj1IiSmm+q5LX+imz14Mm1WbnIhqn3SJ6UlTITCjbsow2aQWXXcDIS7F1eTg2kRe
         Vjew==
X-Forwarded-Encrypted: i=1; AL+hErE92E+p8o7zK1JZPX4uNF6fsHK+tXK9WIbLNjfutpaAQqZFxmkTyDUZ37Cx1E2bys7Rv6+8kvM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfOheRo5TuWF37q4yGtW/4Yxo0+xvQM2f9aQppQ6nDknQdNJ4s
	4E6fjmgNcQ93958g38Bc9ZCgXyp7vJdLICKgDwi46jjDxGsfECSnIht5vIdQqEh6
X-Gm-Gg: AZFdTZd6+Yt+pvGVeVZ7EqnH/rMb+83k1X5dCP1wwYrjchC5PErpu4rFX0xVFN0jM9o
	3TlmlDes3djURKHtm/NVGXN64Fwl/SkJTLDtAhgxnf0IlUGm7i/z5czcpFGWoASZVgRCPgLyBbP
	/AvEnCdc89ZT/YPVkTH562QSvnnLvuwQ7DweoCSpYxuLPXbZt9VRC4kpmHBELPlCIaC7BOsM6HM
	Qj49A+fZqbez/lAtFx4dnRcXhBHSEPnsRrO0eTlnno0HR5KnQ3WEC8JgpEh30Pl8/x2FilwCsMI
	ZduI57cbz6CsBZKRB8XoSN8opU5yWA9E/phm/Qv249/2MHyN0Qtg1V+DXZG+6soV7FnUCl4w0Wy
	Nhgi7jgVpiiPlQxpIqILWTKxY8HpuDWD7IHzyvcyaEzuWNtWcQn30JtE0PQPBAGyTy7k6Opfu+7
	rxEkrwTF5sszJwuG3y4zeFDK9pljozUU027zkmwX4S71ne5SeToaJxLWA3CNiEjPgF9EnmRfM5l
	Mxq3Oxsr58tKa1mEpkFwBYm6eDTP7w42YPoKJeVPrDatUH27LIYiXWzQNYZm3BXoIfBxiuRr9UU
	EGIFTZksBJ0ohCfI1XMCsfnJnsQgmu8/f+3Y9fcJqxqbrKlRWxgB2/13v56fp5U26nknscE5N9I
	cE4EEmni7tS9aGa90flod8E0683IE+m1WL1cXdoZ5rlXnMcvsqAZ4uXY230fxWCbwePMDB7Q7Nr
	oYmPVP75nqj8rf1uYhCJpzyx1ugE6wF+n3DtrY0hdHEA==
X-Received: by 2002:a05:7300:a90c:b0:386:9f89:aa80 with SMTP id 5a478bee46e88-38b142e5dacmr33818965eec.0.1798518234404;
        Mon, 28 Dec 2026 20:23:54 -0800 (PST)
Received: from kdev.multipass (mx-ll-183.88.46-196.dynamic.3bb.co.th. [183.88.46.196])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm73197282eec.15.2026.12.28.20.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:23:53 -0800 (PST)
From: Nichakul Cheevachukiat <nckcvckforwork@gmail.com>
To: ammarnegm2023@gmail.com
Cc: dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+1e2ef9bcb29af666b2e6@syzkaller.appspotmail.com,
	syzbot+f8a0f50ead274d8516d3@syzkaller.appspotmail.com
Subject: Re: [PATCH] Input: atkbd - disable event_work before unregistering input device
Date: Tue, 29 Dec 2026 11:23:48 +0700
Message-ID: <20261229042348.2413-1-nckcvckforwork@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216143800.461-1-ammarnegm2023@gmail.com>
References: <20261216143800.461-1-ammarnegm2023@gmail.com>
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

Hi,

I tested this patch on mainline 19ccdec18fd3
(v7.4-20033-g19ccdec18fd3) in a QEMU VM with 8 vCPUs and 8 GB RAM,
with KASAN (generic) and lockdep (CONFIG_PROVE_LOCKING) enabled,
using the syzbot C reproducer for extid=1e2ef9bcb29af666b2e6.

Without the patch, the reproducer triggered "KASAN:
slab-use-after-free Read in atkbd_set_repeat_rate" on the first run
(1 of 1).

With the patch, I ran the reproducer 20 times: no KASAN report and
no lockdep warning.

Tested-by: Nichakul Cheevachukiat <nckcvckforwork@gmail.com>
