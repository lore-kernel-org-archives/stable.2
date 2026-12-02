Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224432;
	b=HpVEgXXEAiodRIMrJ/7XNy/Z6mqPdd00Hsf3T+hGYgnp4PWHP+S7tHHbKM+4m1brWrOx
	 PNs8s+nV95y1TAK0ogGyMtaEKeeW/HKYwynttQJ8aYBYmWQsSDiqhMX8bdqCSlcDTvFQz
	 S5XArF3ojR+EHdqUjoMAHuEWkWIkX2E09vH4gve4wwfnIO+sgMeanp784Gz9cTayq8l33
	 VZu3Di9lNdYwWWbr2iy1/G2G5Xzd1DL9haqmCqs69WGGPZVP/hcZd5O8eVD4wOpR+bLJp
	 JaUpS74hygm2SlvKWVytzuOI4TFjV1HwWeXYF3+7qP+2uF0vLfwjOC75/ExRl4oH/LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224432;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1wJHpaWuhaFR2t7eB1sBgOkEpN4hzwcGDBK/kqHwS/0=;
	b=giPF0QTT0G04zdGifOTYPC43BYPAkmtfr37ZvR5DKW5v/k+2tW9MrQQS/wO8401woG43
	 60QgjatYMkh6LCFMW4VrMC8SP7f5BYfcs2ORHiEbkItDpOjMEbZ+XsCS8CKeWp0xdXol4
	 gCRFm0+Asbz+hwrb0cRYXXW0D0p7sbRvsm++Rs0MtOLylnCoDWc9iXjexb/GZkMrDpf6d
	 h9+gjsBgsVMR4xqkiXgAIiD1Y0UzvPBW/DjKe4tbxvtCh+1zPner9tLCRo4/Id6Jr1Gxj
	 XXfE133VckwOGwCJv8VteLn4hNBNkFLa77kieeDsiB3uf/WvZ/2i5Fl9aTR+qPoTyxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DsERvjlF;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WN3MyAVg;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37016606A32D
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37016606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DsERvjlF;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WN3MyAVg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796224432;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1wJHpaWuhaFR2t7eB1sBgOkEpN4hzwcGDBK/kqHwS/0=;
	b=DsERvjlFSqm/KOYnzbPy4sAHdAfSlRLJ3yDBXW1oPcAB+OMi2hs9GtYcLEZKZ/1+3jU8Jy
	KBwtoh1+iwXrc4tvgiVO04xf7fUvYmX0wP9Ba/yK1UBV0gZOD+HLa0lniSKmpUM50KHZNA
	K9QBZMo3MCiVA3PWl4hYP2IibQadlo0=
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-149-qjEpk-9dOS-1isXvBSkcog-1; Wed, 2 Dec 2026 15:13:48 +0000
X-MC-Unique: qjEpk-9dOS-1isXvBSkcog-1
X-Mimecast-MFC-AGG-ID: qjEpk-9dOS-1isXvBSkcog_1796224428
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc48fbca26so2658521137.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 07:13:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796224428; x=1796829228; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1wJHpaWuhaFR2t7eB1sBgOkEpN4hzwcGDBK/kqHwS/0=;
        b=WN3MyAVgBPPSrWC/g76Ll3inAoNsE9XLjUogPe4t8H2hARV+swDNHoFDZXBvZMTuLA
         mbWMHE36e1U8NPRwL0LmfgJ5iSLiM5aJybj9tyZITgAZBKExbdxxCBSnN4/vSGnka5cm
         lhmFIKKlEBEhf93NycyXspJaXjXeWuextvtj9IaREGod+w9tmxj21zmvBEG7CoU8DMa+
         32vmHjU3bEU1q10+PMTAl3EJdQFxIVRvWIKYMYbNux2y5DCULC8JX1/dz/DV10eScJ+Y
         MZTkn7gXKOdDn59CEBqWFYnBvtwtKy9zs5x9v/VAukISDZGppTJdm18GIiw+AZzhDUJj
         fEAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224428; x=1796829228;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1wJHpaWuhaFR2t7eB1sBgOkEpN4hzwcGDBK/kqHwS/0=;
        b=tSkySMHZq806ET3GiVEzoYKHzoBZpH+taore+KhIhqQLf8BFdPIRiMLdxWIxzK022h
         6zFrjNrRZkzAlDCoGPwLcmGlxK6V/3uGdxb7Qa9JCVy14cSLByTshg+JlL8skgXR2ery
         kDCtadRSSxvw2flNSAz7bLYFGC7p/UGYnN5zghujYMVX3pZMAd7ImybHQ0s480NWPkEk
         6PBS43YcgtVGDi9MMoS2b4zkRX7hhRsRI1rGt6OUTkbn1rG6SG/hnWZ1Nc7dQJhgcj31
         QWREN4SkrFnLBop7s8EKj02QxAl77Jq9VrCFLoo6k50SYYUShnjL7/85Pr4c0GE4uK6W
         ZNZw==
X-Forwarded-Encrypted: i=1; AL+hErEUu3kVfIUxv/+1kae93ZFbXetZR3QvY3O0Q6uQP6KyT3ARg15Dq7EBiBM2rl9s8BbdG1B+mLI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ftPeHbpEnJhc3yGvcOFuIf28z9LUBienRcvbOUKf3eDa1qTF4
	mMcaCz0uT1D5476HASSRS7TBDgEP4h05j9myjGTiNlp9mbGLK6Jbxqqs3YLhGHl+ufeJ2AA6sLE
	80DWIwU8Hcrne/BPF4aL45kp5cQJvbutGbLd7PStF8OBiVDyTq3PLi7lQEA==
X-Gm-Gg: AZFdTZfdLTNQYSUA0oK/2MNC3GFzfaiXUN4BvQAcseqmp4r72uwI2voALRniUBpD23j
	1z/TRUNI+vVMUwT/2rsNiuGNBIHLWWt/Hhy0uDKDzYpqJs8vKK0ZjKW6XGF8khBHYulTegNAh+8
	jgJ2WR6PN75KpkBZU9BI/po6TUB6sPsZYhkY+JWAGDD9C2WMgWEvc3vFzI4Tm4vYBsPdUHV83FL
	wK2zQwfR5r0qQafxKgJjri1MeWo5IfQF7nmCwJ7XGdRtCKyQctimjMmuLoMgV0ssqmDEe08mV/c
	/fMIPizz5b//WDmy7yxaoTCsCKXnTsrtvWuRtWlXYTtfQJQ1W+FvXrR8pAUJiawVSr9lWhx1F3n
	PLS61iUHiZw2tjw+S1/B+l2ebFLVNGE/PrSlCvZbBgwxI7m+OhbwixVNV7FaoDKoCdCYYRUVVN8
	dHSnmzx3QOVFrK3kdO/eb7W2+hnPHUZGGLTBF/L2zYTwEbmAlY27Qyf/3iNCCxe9wyY0vAMAPXL
	P2K/cgenQVFppVYeIfVYEPFUnUVKalBYwYbyRh2dl8qB1uX1WcP
X-Received: by 2002:a67:e115:0:b0:7ce:6474:7216 with SMTP id ada2fe7eead31-7d7443257cbmr20213933137.36.1796224427528;
        Wed, 02 Dec 2026 07:13:47 -0800 (PST)
X-Received: by 2002:a67:e115:0:b0:7ce:6474:7216 with SMTP id ada2fe7eead31-7d7443257cbmr20213866137.36.1796224426856;
        Wed, 02 Dec 2026 07:13:46 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0a454sm350519526d6.35.2026.12.02.07.13.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:13:46 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Kaho Jiang <kj2864@nyu.edu>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	co+408fcc361565713f@bugs.sh
Subject: Re: [PATCH v5 2/2] ceph: defer the blocklist and fence off the MDS worker
Date: Wed,  2 Dec 2026 15:13:43 +0000
Message-Id: <20261202151343.640309-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202045041.130195-2-kj2864@nyu.edu>
References: <20261202045041.130195-1-kj2864@nyu.edu> <20261202045041.130195-2-kj2864@nyu.edu>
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

Hi Kaho,

Thanks for splitting the bounds fix and moving the fence work off the MDS
worker. The deferred path still needs to keep the client fenced while it
handles the error and the blocklist operation.

On kernels where i_state is a struct inode_state_flags, the new I_NEW test
does not compile; inode_state_read_once() is the accessor used in this
tree. On a snap-trace failure, discard_new_inode() consumes the target
reference but leaves r_target_inode pointing to it. It also wakes waiters
while the incomplete inode is still hashed. iget_failed() marks the inode
bad, unhashes it before waking waiters, and puts it; it is a candidate for
a target still being initialized. The request's reference needs to be
detached safely, with the create, async-create and unsafe-request paths
retaining the references they need.

A direct writer can pass the shutdown check and wait for snap_rwsem while
the snap update fails. In try_get_cap_refs(), rechecking the fence after
taking snap_rwsem and before taking the cached context would stop that
waiter, provided mount and recovery cannot clear the fence. That check
alone does not cover writers that already have a context or queued I/O.
For a wider local gate, ceph_osdc_abort_requests() fails ordinary OSD
submissions after its abort latch is installed. Its placement in the
failure paths needs a lock-order check, and a writer can still enqueue
while the abort is waiting for the OSD-client lock. A wider gate needs
an ordering shared with submission and resend paths. The abort cannot
retract a write that has already reached an OSD.

One direction for mount and recovery is to keep the corruption state
sticky for the lifetime of the client, separate from whether fence work
is queued or running. A matching mount or an already-started clean
recovery must not make the corrupted client usable again. Coordinate
recovery with the worker so a nonce reset cannot make it blocklist a
replacement identity.

The monitor wait needs a bound on the version request as well as the map
wait: ceph_wait_for_latest_osdmap() calls ceph_monc_get_version() before
waiting for the map, and this call uses a zero map timeout.
wait_generic_request_timeout() may be useful for a bounded version-request
variant, with cancellation and late replies handled. Separating local MDS
request wakeups from the remote wait would let local cleanup progress;
sent and unsafe requests still need their completion and ownership rules.
Moving the whole ceph_mdsc_force_umount() earlier also requests session
closes and does not retract writes already sent to OSDs. A denied or timed-out
blocklist is not confirmation that the OSDs exclude those writes.

For testing, fail snap-trace allocation after allocating a new target
inode, with a concurrent I_NEW waiter, and check the inode's lifetime and
what the waiter receives. Pause a direct writer at snap_rwsem while failing
a snap-array allocation and check that it cannot submit the old context.
With a client allowed to blocklist, let the command succeed and then
withhold the version reply to check request and unmount progress.

Thanks,
Alex
