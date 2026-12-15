Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342290;
	b=3/ABbYHFf26rME6AtykHp4FGUehW+qs1WNuNbG3M0Fiix6JTIwlxYsYvD9CSKiColROL
	 S2L/oLkfhcK3VrIpHmN6aeE2thfB2v5gkgvK1nD40ILbnsKjOI1knNqc0YoAv/ueqh/E+
	 9iLe3wWvEu7xII/HDfmCBXZUyYmrnJSx3gg6E7xcfhMpcjtaGASu6BxMhNk/w119ef64i
	 DYNCtoiNE1GmKGVCzNeugIlaa9Iu3Kgc5UgZmKO7FYXIA5NoNQtN0f8PJKv8W0MTArLan
	 hp8SWiwY6Q9bkhtrcp5WS/sxZXFg51VoNWOkj4vemC/3Fc3/RS+4pcF/gxMuRxKtTwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342290;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ra8jowKGYrn8vShpqDpTW2ZDfJi/oLHQMtBde16sUug=;
	b=Z41ZG5vRV1MPvoId7SZ0BDc6v2HgDkCvte7am4aYz8F2cDZnBryIViZEZaM5q+gG69LB
	 9awW7m/rGn0ULAzptFFJ6+mxjW8KAcEV+DQAb3DRINNClInYdprUU1PBX59pNzwHNtZ1a
	 mbdW9p6GZYo5q1cLtp1d+YM1zU8BEzVfmGwTeOp4+pQyXGl+SSUGgXyhbUTMSUaQKhT64
	 63sIVaXfJS0VM8rmiOcoCWcwpFABWHWSvKK/yotTi6+fnvyeDfDvHOl16nuVYHU8vp3ib
	 hOk7sII57kJ2Quw6+WUZowVFfP0Tqv2i1HYoWcwpGbwA6Vw3lbFIbh6VzPeCAhbSJ1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QCX98vIa;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZyZEqPt8;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4641D606A326
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4641D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QCX98vIa;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZyZEqPt8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797342289;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ra8jowKGYrn8vShpqDpTW2ZDfJi/oLHQMtBde16sUug=;
	b=QCX98vIaUFUn/QVqPAzPkqpO6+zt7AchVwh5oaU4gAZNBNOKa+YH+boUtTtlkQqTlOi6sP
	KA3RE18mOm1V3RQkfpcR0JRpEM7pJZPy4+SvPfDwzuba3ry3MAPWhPeXM5kFjfdcknQWOS
	Nz5z8z5J5ux3EeA6C9621qQN4ELDm2U=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-668-Y0-M7eC_N3i1DfqlzZDN8w-1; Tue, 15 Dec 2026 13:44:47 +0000
X-MC-Unique: Y0-M7eC_N3i1DfqlzZDN8w-1
X-Mimecast-MFC-AGG-ID: Y0-M7eC_N3i1DfqlzZDN8w_1797342286
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c50c9af44d6so73569066b.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 05:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797342286; x=1797947086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ra8jowKGYrn8vShpqDpTW2ZDfJi/oLHQMtBde16sUug=;
        b=ZyZEqPt8bmyI67cQd9WZ7yFegoRn6d+6M9OO+WRqUfOm7+gbaSGyTXL4ji7jBaaxOC
         fribG4KruXdlyMZPFPRh5wADR82S6df8EE/uSzmuMEucdLEvAB1xwbBZP+ojhI/Gr9LL
         PooBevXVfpbLbPcLRbmTDqBXRpr/fxPgvl3RoY7YpJLdHJwsy0QU5QmqONeLBlUAkVWZ
         I9ZuMsEqM0AyPPTHFtwCuqQZcgfR8u6x1NW2cFHvwGxNvV+9wsMQ2j8Y64H1KiSpT4Ol
         D/StEDoQGd8c7VU5+hcnrTRt9F1X/ZNtx4qVRCsbk97XXuatGHL1RfP0Lacl/53olEjy
         htPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342286; x=1797947086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ra8jowKGYrn8vShpqDpTW2ZDfJi/oLHQMtBde16sUug=;
        b=qGE63K9NCkFWeodTVfaRCHD88BKajMK+i5QZZElEs+96P+KenvsHCaXFfpbO2OFybp
         RlOio/hJ0IgWyTJBv8H7u16Vkex4vTrPQFSLe7tZGCYN80QU/O9Fs4qDyyFBgFP8rvrY
         AILiZC6S6BjPCFKOJPVBjeFmb29owyMWmhnBiEzZKAGpW4G6erHlogSKvYUpf+70/Pbx
         57tAXqX8Zzw6BHrqFtopJOgQnx0ScwId4+a2LkI0IqC3GmE8psczbqPFaFUydhkopILT
         d/ZrIswY5C6V7VyxTnHftM4DphIa9lAW0WNJnNelFCpwXVwcSkh2BWyybtWpFjurRNgr
         2Tlw==
X-Forwarded-Encrypted: i=1; AL+hErEjEW08UGqEHZTochtEy90W9bB4qiDZT2pMD6uQdKaTU4JAFKYMJgzzuGnm3oyTmxAJr3turKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWPZVoW0+EflhTDUHTUHMgEIBDMlEoEk8/lHjHJcOgUxBfUJYZ
	1uqJTaOsMHWB3TC0c9LxIH1lpEziyKLsZb/Qn0vwCkBuQRZk7avexBk6/XO7N/zvkyhoNkwXQaY
	n2nDEs6DoSk6tSvEnd3muILK2NxGYQTc77JIFWaiP89/NbwMoJ2liAYbUHg==
X-Gm-Gg: AZFdTZevbPoWgIrZQCl3SBbnEbx1CRNXKJ2o/ypVRKW3gKVe3MAK/x6oFmXXw6OfXfb
	ZHaxTw68nmUOWePKs5ieHH9Jb9ZL3pRYU5DLuTmSq9eWaWfqgA8ba8JjK8zj+w634g0xO+ZjEff
	KPd3UzSv/jklPadkgso0M+8IX0FZcbZP4UrwH+5pCu6Z6veHQjs1iwp7CWBCKlE5LTsAr7bhnms
	lxOUevAj+q8j80nxD1GOtcOiV0VQiZa8LplqM7A1+VyzTlbkQLDWmsV0ADHa2W/D+IDdKEtqm2M
	83eWurzde0ol1h8w62DXgDdhLwyt3hdeXjhjW/0wrQ2gfmfHl+G8yxhPtTzQVAyz/WRSC5t9thT
	FCtzBpiDB473eFKzQIJ/D2I6j53x5GHLg0lnZ62ICs1MiB4XfEgDXY1hfQ10Q7Z08QEwbbRgZ4R
	gUno582ydP17Q+6tYPEnm1wERuf4qSrx6K947m3PrEqzVkHOI5tx6nyn0Q6UUxwgJbLiU07IBju
	mmKGUoa+cABrmwr1nJo5WE6jr4LWqpNbAM/ZP4dD0RpzSRuV+lZ
X-Received: by 2002:a17:907:da2:b0:c51:9b3f:454 with SMTP id a640c23a62f3a-c564b3a66e4mr216961066b.18.1797342285855;
        Tue, 15 Dec 2026 05:44:45 -0800 (PST)
X-Received: by 2002:a17:907:da2:b0:c51:9b3f:454 with SMTP id a640c23a62f3a-c564b3a66e4mr216958566b.18.1797342285424;
        Tue, 15 Dec 2026 05:44:45 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578931b5sm62240066b.58.2026.12.15.05.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:44:45 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/4] ceph: don't block the monitor dispatch on s_mutex in check_new_map()
Date: Tue, 15 Dec 2026 13:44:43 +0000
Message-Id: <20261215134443.3658249-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211-ceph-mdsmap-dispatch-stall-v2-0-34a0793914af@clyso.com>
References: <20261211-ceph-mdsmap-dispatch-stall-v2-0-34a0793914af@clyso.com>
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

Hi Xiubo,

Please address the reply ordering and export target retry in the next
spin of the series.

handle_reply() checks the connection generation under mdsc->mutex,
then unregisters a safe request or puts an unsafe one on s_unsafe.
It drops mdsc->mutex before parsing the reply and looking up the
target inode. A map change can close the connection here and the
recovery worker can take s_mutex and send the reconnect first.
When the reply finally takes s_mutex, ceph_fill_trace() can install
caps from the old daemon with the new s_cap_gen. The reconnect didn't
report those caps. Just dropping the reply here would lose completion
of a safe request that's already been unregistered.

Please mark a reply in flight under mdsc->mutex before changing the
request state and clear it after trace processing and result handling,
including error exits. Have reconnect defer to an accepted reply,
dropping both locks before waiting and rechecking the session and map
on retry. If reconnect wins, close the old connection before dropping
mdsc->mutex after the in-flight check so an old reply can't pass the
generation check. This keeps the inode lookup outside both mutexes
and keeps the wait out of monitor dispatch.

An export target can also miss its only retry. The MDS can be waiting
for reconnect after replaying EImportStart even though the client has
just registered the target and has no caps there yet. The worker clears
RECOVER_TARGET before send_mds_reconnect() allocates the pagelist and
message. If either allocation fails, the session can be NEW with no
NEED_RECONNECT bit and zero caps, so delayed_work() skips it. This
also affects deferred exports: __open_pending_target() has already
cleared the pending bit. Without another map the MDS can time out.

Please track the outstanding target reconnect separately from the
queued work bit. Set it when scheduling the target, retain it across
build failures and have delayed_work() retry while the rank is in
up:reconnect regardless of s_nr_caps. Clear it on success or when
the target reconnect no longer applies, preserving the open fallback
once the rank moves past up:reconnect.

Thanks,
Alex
