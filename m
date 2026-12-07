Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651284;
	b=2054dvYwBtgdAZPTp6zfFxp8lGyh5Qbi1TKsfbHHwoF+jA9sA9xSSbN/0VE5e4GvXpaS
	 +rRR70ADIIGqHNtXu3kYuWtwCW2ntIGs366B3RRM/+BGDoNPbOTxaRo0JHHcizBA0HcoE
	 XTFmG3658i5/sGjPueFagDgNHmcgx1TcFhEtReRPNOTGKSge/0uPtG+Yyur2GeBmTzTKp
	 XcPwtQd+BbgROlg1t3HzMGXSBFRLUhobasnzS0oxVUgAqj2c5kCd3b4K8dku6FWKkAeY0
	 BmdxbNZqJhv2teb5WEguQvxlYWy0QKnj8/ccuvEq0Qsp3JOBsxgz5kbHijitXOQd1gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651284;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FoSQmmr728cLOFU1nJXLplo4ljeDqfVEb5VU0DbL8fU=;
	b=FOjdwS/lnzGEReJM1qGRnYDf4IWbxuDH2YyUDEwb/Rs0SkUrjcFCMrW/WhjbYa9TV7GA
	 j3DNS4w11GByWZ3vnlVoTWOqPd/0ZrFk68t6DfMAfVTUhOK4X29bgggSBRKM/6NsgFHQo
	 CqJ6M12mPkB8zIxZjAmfQuc62IBRAvwvXQeEVuuTYqG9lyYOLtJ3hy82dvc3c4rzuzhR3
	 d8Ab1HilMn6x8eACFYu84KGOLikeE/9+SqYXuSXMDPDg4HDgIM073VcaMC8Rgjq2FBwZW
	 yOMgEJQtvQPgRG44TnyrZoXnQE3hkaPD+QQ/6eBg9IzQxtOlj1wOwUliDPW9Q/WSSwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U4FLD0Yd;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="pCAEN/5A";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC00606A321
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEC00606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U4FLD0Yd;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pCAEN/5A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796651283;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FoSQmmr728cLOFU1nJXLplo4ljeDqfVEb5VU0DbL8fU=;
	b=U4FLD0Yd9hHKugqJpDzk90i/eb65YYAKiML7KcEKq/E8P/2FOdIRfDCUAmtIYcgURkYFp0
	kncsH5h3kOVAaaC2u2iXR0/IsJjgCdl8EbD31kN9J5dUPRDEqGqPe68Ib3N1bXmU3dOHqn
	8DjaV7A6dJ/KXLUwXmDkS69nO9Ui9s4=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-374-m6abhIzgNHeYh2M-U2sMnw-1; Mon, 7 Dec 2026 13:48:00 +0000
X-MC-Unique: m6abhIzgNHeYh2M-U2sMnw-1
X-Mimecast-MFC-AGG-ID: m6abhIzgNHeYh2M-U2sMnw_1796651280
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844cb60so601050685a.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 05:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796651280; x=1797256080; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FoSQmmr728cLOFU1nJXLplo4ljeDqfVEb5VU0DbL8fU=;
        b=pCAEN/5AQ3NC5vEYn54p9s4kSBgtsBDo6Z1j8kOBHjR70YchMEkM3o8JWtBnL3Ms9E
         tYgKlCQ3QUeCDZ95Yd75c+qEYrgVICoMBEewiSEj40idyoXunRgRMNKmwAJcYo+61Mkk
         mkDHlMcKt2VwMLaI+JbbCqvbeNBN6se1jQYHmU8BS6N8G8W/YGW1nB3ZikRgbNmYQX3x
         mIn1cMo5hpFgdhm67CLO0MTCFtaP7y5PY77BrWKqedQxtuuWP9uIMD0BGPYlzZSJzIfB
         mtBSMKVq0YY64SPTuiXto/5Ei+TRAKP0clr/qmDr4QRXXRtwqKmqLn74cUzyudn/dVSH
         VZ7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651280; x=1797256080;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FoSQmmr728cLOFU1nJXLplo4ljeDqfVEb5VU0DbL8fU=;
        b=bd++2YsJCWdgtRP77CcVGoAhBrz63yElMOqEUsQ8JalViWfFzH3JpjECBwZgXP+VbZ
         shXEZq7t4ofWai2/Ffx85ZomOOoHWov9DDD94jwMZibwGCK+Bfijqv7xtDHVfOw2lvoR
         FhS8MQPGS47sjdeDgYiLKVLNTk8SUffpSDP1WJPwYftFx5X5CDDVf1x+UXNufbi5LWRk
         Ba3YqL/ZgErmLqln7WU0n3c9kO/4cHVJR5jcaegdS8DrH/S9bZiuZ3XSMjohpRaDwoul
         yj5kK31NhMGQHA8b26SZSSnXDprDaQnz9xAydJoPjvP4sOj7zzrT7/J1wlHrJDqJNdW+
         gKYA==
X-Forwarded-Encrypted: i=1; AL+hErEldGqeZOOP4GW1/xmhNM0jJl8uGWGBkskFzR1YcgSx3slp2lqNWQw7TR7EmvvYA1nawNR03MY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SNKuzZR8EBl3pTErgAn+hlPUGXKe7alaClsI8B6zvXtoTpBXe
	wVQvmX3dHbxGdUDgU1mvgdQ85tQ+CeiGn8MK/Ig9KsFpas1XcX1UEuan672Ze1U31Rc++rQpm8x
	eL9CY/S/Dp0i7rQW0sx0Mq+b55RRIliDkVjNXlabk+xm4MBEu8X/yRbGe3Q==
X-Gm-Gg: AZFdTZfTAqEe1MrUkalpXl1xa7q7VcqqynqyjcoSDrsngENEy++5MI3Fd93eflW6z4d
	6XyChQsgVf/A82lQwuwZe5Db4hzw7F5g03SGGXBsHKAsHHQuW3UfbDblvReWZU4Nk0ho6WNGdjh
	ANkMyeHW0Bj5hPKMa0z6asZDJUd0BmmazvG3XCPnGVReVwwTbK4f5KdDS1DqUnKrW8/1VGWDPlx
	inYBXM7DjbB7yZsgMh3KQwj0vQHhQAQ141Ywp8FVpLh/GQlJDhy5kIanOvgtgPM+iL86QKXx7BK
	VdX6nEDIsQVY9KMMjGd7lA+9gu4UKBBtc+gVPlCZwtDGeCpw3L9UC35o3mnoWRPH2Kh+4fl+8CX
	Vf6qEK9+zqdt/LTdzVNepuxR4s+713z81RBsD5SwvjOWt1ktrv0xz57rsD2O2VO2kZ1SuvB0SDZ
	0Gl8MjywBVOBKT1v0A4ORltcKQj9euMXFkqmrDDeyvUUCInhdFiWQEPQA9d0y/Gg0mwEAoWYFto
	tFiKuqp4P+B
X-Received: by 2002:a05:620a:44cd:b0:949:82b5:402d with SMTP id af79cd13be357-94a8277abb8mr1515663085a.12.1796651279843;
        Mon, 07 Dec 2026 05:47:59 -0800 (PST)
X-Received: by 2002:a05:620a:44cd:b0:949:82b5:402d with SMTP id af79cd13be357-94a8277abb8mr1515658685a.12.1796651279265;
        Mon, 07 Dec 2026 05:47:59 -0800 (PST)
Received: from cluster.. ([13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4b93efsm926460385a.20.2026.12.07.05.47.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:47:59 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	=?utf-8?q?PATRICK_B=C3=89GOU?= <patrick.begou@univ-grenoble-alpes.fr>
Subject: Re: [PATCH 0/2] ceph: tell the MDS when a closed file no longer wants Fr or Fw
Date: Mon,  7 Dec 2026 13:47:52 +0000
Message-Id: <20261207134752.1539059-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261127-ceph-drop-stale-wanted-v1-0-763882859c5f@clyso.com>
References: <20261127-ceph-drop-stale-wanted-v1-0-763882859c5f@clyso.com>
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

Hi Xiubo,

The wanted-only update is prepared under i_ceph_lock but sent after the
lock is dropped. A reopen can send new write wants and respond to a revoke
before the older close update is queued. If the issue sequence has not
changed, the MDS can then replace the new wants with the old reduction,
so a write can wait for caps until a later update or the renewal retry.
Please ensure an older update cannot override newer demand, including
across revoke responses.

Also, if allocating the close update fails, __prep_cap() has already
changed mds_wanted. The requeued check can then skip the update, leaving
the reader's old wants on the MDS and the other writer without buffered
caps. Please keep the update retryable after allocation failure without
losing newer wanted caps or prematurely acknowledging a revoke.
