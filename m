Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063229;
	b=KenX4q4N4e13i0v+6Pbgm7rOofHIIxZJhXCzaTn5mt3zAspTt9J5AMEAB2wVieRjTBj5
	 8DayuYDhj6v2stBeE1rzwlhum8tueRP7/PzIxfS4LO+LbANIUA8i77Q6HQW08lWZJqHkA
	 TXrmhLWO73OVINmcZ1YVzjRCQrD4GeE1iSHSSjQ/+MEzo6UoEZflghEFMPcMX9QD6StWv
	 z6oI9z7/tMOXJQd1BU+E64MejEcQSM20tF+SnUH/RbpZ8+24xJG088JGrw/rlJUNzUE8g
	 rH0d6+62S7J282YVPdJ6f7HKSUvuGOWhFZZay/PZHQ5nPzptEAQ7DjuZiqwnCPbZeOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hS00FiHSugPUVeI3Ms83PEyqxLDttPmXA3TO3JIteM4=;
	b=1ec+6WhhBLSgiEb4iEg27ZSm/kQ/3Usq16mZRsfeszPH/TzKHvn30jT/X5uDkXKlkMhL
	 WSDrJfFlje76fGgOcQCPl6lkATryad9XM2P4hh28gS8/7QsdOMOPnFY9CPJNOdrKONZW9
	 fM8xdy5w9Km6Iu0+cs2w9mzkWW6tKFaBj71hKKO6mSen/26TnvCwqonFF1wWfJTQChfGg
	 p2wGiAH8R3f95dvVwSiT1SHvjL4f0B2E68geK6AQxf9l7G0R006Mpz6uFiPj6quX1djC4
	 wTfodxkk5q8oLVciC2MR6oAsXspA+RPOTlW6I+g7++Hi67tDWsgxZa38YSRVf91awug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvz.org;
	spf=pass smtp.mailfrom=openvz.org;
	dkim=pass header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b="ZqnV/YFe";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60662606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60662606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvz.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvz.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=ZqnV/YFe
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so242842f8f.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvz.org; s=google; t=1796063227; x=1796668027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hS00FiHSugPUVeI3Ms83PEyqxLDttPmXA3TO3JIteM4=;
        b=ZqnV/YFelpj7VAv5+MuuHBKk8TzKakRVv0FX+7tZwEx0HLphzy0cvoD2tX+0nhROmI
         H4h6IW0/ChWs0U/mZHDxV960l+8+c6SodfVepNDx0B9dmEYTBRhg4MqTD8rtvncKZAVV
         5kte13rDsMg+FxrCTWk/pXoMswrRflLozqAiqn79Ot6CNei6bi0BRLPheV78yRE3+7DW
         0HRSAJ2fhRId0d9p+b0xlvV+zHFvIu8YJsLLyNXG5RGca8L8VceaoKCx6tAbd56yQB3h
         5L/b5ynF6yavXegkjubBBEFhUynPBUFbD3rXvUbxsTNNvvtdErqYC8SNgZZllsL/nQQ4
         HZqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063227; x=1796668027;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hS00FiHSugPUVeI3Ms83PEyqxLDttPmXA3TO3JIteM4=;
        b=R/UzUozU3evmqVgcZaTCH8aN0OnHRD9vvPdIQ2xsweiNS5mhdlFp6QSyyHBwqg0Rmv
         gpxXJAnehh7YMEez0QGMKgqFuOq+7wsBpPNT+qmlS5GWltrM0zmJlTiCMdv7jlRfxjkp
         nEzK3k7KYD1qr++Y7WAjTtX0BK8jkC1CHtBq4EztiiC0QRUOpyLAEz/3hsVfERDLRY+8
         HGiW/g91U/9q8aQ+Zlxm8meO/e9JxK56jWKVVS2Y05ZAewie7mtWqKPSTbz0Srw22I4N
         cLQx/+0m96x/Vk1jN/pw34Lcb0IouXRB0Hf3jTd8Hn4ZI9J9BDgDvqJiwEMf2PY7ncMf
         CV/g==
X-Forwarded-Encrypted: i=1; AL+hErEMkx/fkngIctn/Z2LooK87LbLHIdACloHYPjuJMIY4zCDQPVGn5f36HnYpxQcRaIDZ8MVHNKM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+M80Up6vN4oOvvc2JnrmMtDdPowIDYl451WjXSmf0WWrskE3jg
	akkLWg2j1p4++FdxNfxZkD2P2Rhl6t4mlP/JF7WZWAuLo25KmuOCKvDHosDS86817e4=
X-Gm-Gg: AZFdTZeuxDD4hMSiBrl01picvAe8e6w0jLTXqtQY2oa6huyUROo+C2d00wB8E6KNVGF
	Eej5vJs5kDZHl0dincNimvIWCT8iO0sfJ6Mn7QNBIKH9KFiHURNYp0Zyc1EL0hHIITjgLQOOEpc
	ysgAph6DYoWHdclINrwRCny518G1gq1QGh8XB9hOeem5PR6KY7ymkgXXfIsGHe/HyXRRPTYRTzN
	ZH3YFMOwvNsszOfEKlkpDu2WrzDEiW6lx2wIG/1+RYKhaSaqCghu3Ao5ky7TBdO8sSmghYpHgAU
	81cRPMjLVBXOcXoHDlHXEOZ7BLr8FxpHRyEZ2mJoUCkxXHJ8COMXjSLLWB8l9zyjJtKCksTu09p
	LLSEHwt4D/FP3RIR8aOSDdMj6sWt3ukCc9CAa+0/YKCWtL5QWxopdxI7eUb89lYtpIoYaszL5QX
	5LDCdddbyeSDmDAFMQyNAVk2LW3yQXpGtoFwu/FwntQgHaF0p7AXdtefuPlU3ys8aWhwPfR3Nc3
	oJlvXzWnxVRSNwJXsUvLkaCm1lxOUgYj9OSj/iihvvtNi1DASIx74MoFG/x9CmD60NFBzMVXOs2
	Ns6SdL3ghP3p7lxkELhJzKg5nUQ=
X-Received: by 2002:a05:600c:1546:b0:4a1:fc98:1cb1 with SMTP id 5b1f17b1804b1-4bb887c2cb0mr748299565e9.2.1796063226667;
        Mon, 30 Nov 2026 10:27:06 -0800 (PST)
Received: from artemis.sw.ru ([2a06:5b06:b600:300:5748:a9a4:9c41:84f3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm63908482f8f.7.2026.11.30.10.27.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:27:06 -0800 (PST)
From: "Denis V. Lunev" <den@openvz.org>
To: agk@redhat.com,
	snitzer@kernel.org,
	mpatocka@redhat.com,
	dm-devel@lists.linux.dev
Cc: bmarzins@redhat.com,
	thornber@redhat.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	den@openvz.org
Subject: [PATCH v3 0/3] dm era: a metadata device that never comes back
Date: Mon, 30 Nov 2026 19:27:00 +0100
Message-ID: <20261130182704.2728591-1-den@openvz.org>
X-Mailer: git-send-email 2.55.0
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

We move running containers between machines without restarting them,
and their block volumes travel with them, so dm-era tells us which
blocks changed between copy passes.

About one move in three ended with the volume dead rather than moved:
the metadata broke, every commit after it failed, the target reported
"era Error", and the writes it tracked began to fail, which takes the
workload's filesystem read-only. Rebuilding the device recovers the
tracking, not the filesystem.

Three unrelated causes, all of which the kernel log blames on the
space map, which is the victim. Two need no bad luck: multipathd asks
every target that appears for its status, so one is asked exactly
while it resumes, and again while it suspends. The third is older and
wider - a transient read failure in the persistent-data library leaves
the space map short, and the next commit makes that permanent. dm-thin
and dm-cache reach it too, where it costs a transaction rather than the
device, because they can abort and dm-era cannot.

Each patch is reproduced on a kernel whose only modification is the fix
under test. Patch 3 must not be backported before patch 2, nor before
cca2c6aebe86, where the resize goes through the worker the two would
refuse.

v2: https://lore.kernel.org/dm-devel/20261124122601.436965-1-den@openvz.org/
v1: https://lore.kernel.org/dm-devel/20261118110239.2910290-1-den@openvz.org/

Changes since v2:

 - patch 1 releases the block allocated for the copy on the paths that
   fail, which v2 left leaked. v2 argued that releasing it is wrong
   while the space map is in bootstrap mode, where blocks are handed
   out without a count to decrement. That was wrong: sm_ll_extend()
   calls dm_tm_new_block() in exactly that mode, and its error path
   already decrements the block it allocated, so the two neighbours
   differed for no reason. Reported by the Sashiko AI review.
 - the unwind label that takes the original's reference back is named
   for what it does rather than for releasing one.

Changes since v1:

 - patch 1 no longer moves the decrement past the copy. Holding the
   copy's write lock across dm_sm_dec_block() raises the number of
   blocks one task holds, because the decrement starts by shadowing a
   bitmap block of its own, and the targets size their dm-bufio reserve
   for the peak without that.

Denis V. Lunev (3):
  dm persistent data: put back the reference a failed shadow dropped
  dm era: refuse metadata rpcs once the target is suspended
  dm era: construct the target suspended

 drivers/md/dm-era-target.c                          | 10 +++++++++-
 drivers/md/persistent-data/dm-transaction-manager.c | 13 ++++++++++---
 2 files changed, 19 insertions(+), 4 deletions(-)

-- 
2.55.0

