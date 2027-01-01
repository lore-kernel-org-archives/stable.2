Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797267;
	b=HQEugycPiWYRpMkzbzshNPswvtnmO65UhnsrmE/1p+r4kdsK5LF9aH/Hhp70O9Tx65Ag
	 EeUQgWnGxbtWLBseR0APEwwew3wsD/B3TVsPSlFYCqmHMT+yHL8tMdlmkGkeaOPbLLa0C
	 7+g5c3Y/Z5CUEP9rfzNt8mKQYTBbMuOICjf5UIlF8Wu+hDWFgTVGhF9jiFsg92GnNxQdy
	 4RCpWlAR8gGNnLGGDxvu8CJNKTpRq9f08MIgeWiNiTh6m6JmpjnxkMPPvioJEVhVjFhF8
	 KVDFL5YKEruo/INEyYwx5GR69/j9x74Y+Rhr+R7eHHsxcashcDiHRxdo4lZjlJXFSwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uN6fjfCXs4nBgRggxnU5f80tJdhyfB6bBN4XDZqFu1U=;
	b=iTKnwQjNEh174BYg24SA6sNAhcs9M40EV+Ta07jD7qBuV/i/T+IldPy8TQr4M7xH7oJZ
	 4j5tQgi76nFV1pNg806OHxVth9FCUkIHYeX61ifYolqdT7KmMKoofHk/m8HieWHuJiyQL
	 HjnSoCSz2JN4M6r4JZcFp8FAGD0F59cx7yl9SEvdboNJKG1FTIDv5zsjxfVxxCXicZ8Ia
	 YoQZnDIZI3CT/x/D3NxrlNOw1gLBVvcu2bgnJF34GbNLFNJMbgzUnELbCw4/5qfEr90H4
	 NhfjqPClCW6qCjrXH6BsNehrUyAuEvFFx6zcxUCOA9FQrRMzKna3hI0qpTIQSD2F3qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bEzoPmDH;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE54606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 09:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE54606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bEzoPmDH
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f1da282e4cso6200299e0c.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 01:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798797265; x=1799402065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uN6fjfCXs4nBgRggxnU5f80tJdhyfB6bBN4XDZqFu1U=;
        b=bEzoPmDHiu/PtYsiXG6gY3B9FdmIhi8i1egevLN48lIkJSJRPPJr9jaZTEEtmj7xSE
         kRhcwHIkiTIrhp22T5yxvh3XWabQ6yLCQjZ3l7TvtnNu39Uqv5c6ReOTZhtC4cOFPZ05
         FRyk4kipISkfZnMWG2AJgwonK/vbmi/wkooGysBLaw/bhDDfdesg00wrK75L0U/0P64p
         vTxbx4KeH/xP1Cvb661TnIe6g8G0qHzveB/MrCzsNZuMCbwVcBSe53sfNVLJlBR8GzZf
         Rwjrc1euuM5lwpRfX46vUjDSSSuueib+S1xuMC6IUBdl9R4Yv5xLRahZRPi7qQNY2F58
         4Law==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798797265; x=1799402065;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uN6fjfCXs4nBgRggxnU5f80tJdhyfB6bBN4XDZqFu1U=;
        b=ZpOcwVYEW3f5cjdViu/nROHRIjGxIuR127xWEYjr3/KdKdGSvD8AenrRoSiUinI3v2
         TpRJNLRZVJ06scFKvmcT/lxDjsyjLi2FQWKhhsBCr0JrJgIJR1P/76SWWVuUGH97Szs6
         tsmr16mqKyQzhVnzEhgmucIR4JOkTva0RQ6ptK1J34OKji8GaClZR16/V+5LI9DRTkBW
         uaxB5hEiO30gA+8t4OGZsz3KABRrGuezTsCEIYBo6OElFp/fihL9/qHBidwPNca2sPQW
         7K5KkzwiOwxFE3yQzCWeZbsT+yZ6gJKrdLRSHPrhNRx64qcSq6qAqdLJRpg2Xji6kuCC
         xf7A==
X-Forwarded-Encrypted: i=1; AL+hErEgUI53Ff+PkvVMdjZ5mjMautXQKg6sXnWrcJejm0hLnZgOscUsNYjmMBq95+RamW6fg5krOpk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIsWI7Z/xInXvkAOKAyx0jBcUJkN9mFxE7/A76R9mCHRce4ylf
	o0grf0jZ+6asBH4LB0MPULCBmclL/fSDiQ+b56dANIyhj3XaqQm5KxJz
X-Gm-Gg: AZFdTZdmJIPY3kp6ml8Agh7e2DjHbGaQas+11AP0CH7azP/mTAk1iOMAr+x7gyi3gEk
	DjJyyZd9wFyYVbDZOWNLudDtf3g6mX4rwLhZZygeridVrLMqT6giw+8cxpOtmC79ZFHtj8mvi6W
	XIDXAEc+2/TJjursmNcvFsU9iUl6E4dXRQNgZ1ZmnILi0NZgZRJ/cvPQRRHv3Tumk7KLlvBURmd
	PL6QnrQxNPyleLfHTP3s1ehwGQfK56yMS67obE/+LlmBK2jMNjmzTIJOqamuhmANmQD1MtC1cHx
	gOv/37EUxPJQRSN3N4JPw1cX9A5chfdLMgmjnz764qRFn3Ym2bPmIwLKWtY81stQsKHE4E6oj++
	XRzzvmzCgS1Zm2gjiJ+D8yZqlPH04w2wbAkxsgFFhAVgrOXuLZ5E9AobOC2mOv1UrxPv180kjla
	bzsxEEfMQ5DWTtWZQzfdgSesXEcacn99e9LNi0lkLtUWs9D9vk5NHxSlwE+oGVSUJO9jiyB4o3N
	tQBHal+OxzGPLyUQGicT9cSb+EFJZSV65UkDXN1zJ5bpMQgYri76TFfFtg4JDrny/lAWGNd4KJB
	sHTSpGKqh11V6dwbw5rx9yfRmTtfiUQsUcRXN5x8JnuuDWkuzbPgVorPChvBI4A9pxouAJ8Ku/K
	mkHL/Okk=
X-Received: by 2002:a05:6122:4f83:b0:5e9:5e79:aa5 with SMTP id 71dfb90a1353d-5f1f4bb1bb6mr6306564e0c.7.1798797265556;
        Fri, 01 Jan 2027 01:54:25 -0800 (PST)
Received: from houminxi ([61.170.226.198])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50fe5sm10268882e0c.2.2027.01.01.01.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:54:24 -0800 (PST)
From: Minxi Hou <houminxi@gmail.com>
To: netdev@vger.kernel.org
Cc: aconole@ovn.org,
	davem@davemloft.net,
	dev@openvswitch.org,
	echaudron@ovn.org,
	edumazet@kernel.org,
	horms@kernel.org,
	i.maximets@ovn.org,
	i.maximets@redhat.com,
	jesse@nicira.com,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kselftest@vger.kernel.org,
	matttbe@kernel.org,
	pabeni@redhat.com,
	paulb@nvidia.com,
	shuah@kernel.org,
	stable@vger.kernel.org,
	tgraf@suug.ch,
	willemb@google.com,
	zoltan.kiss@citrix.com
Subject: [PATCH net v10 0/3] net: openvswitch: fix a feature leak on a failed change
Date: Fri,  1 Jan 2027 04:53:42 -0500
Message-ID: <cover.1798727565.git.houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series contains three functional fixes for OVS datapath feature state.
The complete selftest changes from v9 remain in a separate local validation
overlay and are not part of this public series.

Patch 1 uses one user_features value for the upcall hlen and padding decisions.
Patch 2 updates feature state only after fallible per-CPU PID work succeeds and
balances the TC skb extension reference on feature transitions and error paths.
Patch 3 annotates the remaining lockless user_features readers.

The local validation overlay was built with virtme-ng. Targeted runs of
runner_helpers, dp_features, and dp_features_recirc passed. The full OVS
selftest run did not complete; it timed out at psample. The test kernel
configuration did not enable CONFIG_NF_CONNTRACK_ZONES, so that separate
configuration-dependent path was not exercised.

An LLM coding assistant helped prepare the code and messages and ran the build
and targeted tests. The submitter must review the final patches and confirm the
DCO sign-off before sending.

Changes in v10 since v9:
- Drop the explanatory comment from patch 1, as requested by Jakub Kicinski.
- Remove Reported-by and Link from patch 2, as requested.
- Keep the full selftest patch in a local validation overlay, not this series.
- Rebase the three functional patches onto net/main 32e1a480465c.

OVS maintainers: please review these fixes and provide an Acked-by if they
look correct. No OVS maintainer Ack is recorded for this version yet.

Historical versions follow. These entries describe the earlier posted
series, not additional changes or test results in v10. In particular,
v9 contained four patches; v10 contains only the three functional fixes.

v9: https://lore.kernel.org/netdev/20261224065246.3615325-1-houminxi@gmail.com/
- Split the _ONCE() and locking-comment changes out of patch 2 into a
  separate patch 3/4 (Paolo Abeni). This added a fourth patch to v9;
  the series name and the other three subjects stayed unchanged.
- In patch 2, use plain loads under ovs_mutex and sort setter locals in
  reverse Christmas tree order. Use READ_ONCE() only on lockless
  readers.
- In test_dp_features_recirc(), test rejected 0xc sets with recirc clear
  and set instead of setting dispatch only with recirc set.
- Do not register datapath deletion when add-dp fails, and propagate
  cleanup-registration errors. Run SKIP cleanup for all sandboxes via
  ovs_cleanup_sandbox(), failing the test if cleanup fails, and drop the
  per-test manual ovs_exit_sig() calls on skip paths. Keep suite exit
  status as SKIP when only the helper test can run.
- Add the host-only runner_helpers test for the runner changes.
- Rebase on net main c7e9456f54e0.

v8: https://lore.kernel.org/netdev/20261216104013.2701388-1-houminxi@gmail.com/
- Shorten the comments and commit messages following Aaron Conole's
  review. Use ovs_fail() for test diagnostics and fold the feature
  lookup into the check.

v7: https://lore.kernel.org/netdev/20261127173039.ovs-features-v7-1-houminxi@gmail.com/
- Clarify the upcall and reference counting comments. Propagate the
  add-dp exit status in ovs_add_dp().

v6: https://lore.kernel.org/netdev/20261124145033.627044-1-houminxi@gmail.com/
- Split the upcall fix into a separate patch with its own Fixes tag.

v5: https://lore.kernel.org/netdev/20261118065435.2367014-1-houminxi@gmail.com/
- Use an empty per-cpu-pids attribute to test a rejected SET.

v4: https://lore.kernel.org/netdev/20261115163134.3202677-1-houminxi@gmail.com/
- Report test failures outside the sandbox log.

v3: https://lore.kernel.org/netdev/20261110174651.972936-1-houminxi@gmail.com/
- Use one setter for the feature bits and split out the recirc test.

v2: https://lore.kernel.org/netdev/20261108123424.2825403-1-houminxi@gmail.com/
- Skip the recirc check only on EOPNOTSUPP and update the test config.

v1: https://lore.kernel.org/netdev/20261107113403.797779-1-houminxi@gmail.com/
- Initial version: failed SET feature update fix and selftests.


Minxi Hou (3):
  net: openvswitch: read the datapath features once when sending an
    upcall
  net: openvswitch: do not record user features when the change fails
  net: openvswitch: annotate lockless user feature readers

 net/openvswitch/actions.c  |  2 +-
 net/openvswitch/datapath.c | 61 +++++++++++++++++++++++++++-----------
 net/openvswitch/datapath.h |  6 +++-
 net/openvswitch/vport.c    |  2 +-
 4 files changed, 50 insertions(+), 21 deletions(-)


base-commit: 32e1a480465c3651c2afcf064910df15726ba5c6
