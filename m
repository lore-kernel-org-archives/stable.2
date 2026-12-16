Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417647;
	b=f95rb1YC0zJIrVT87Nv/8vzTtKzk7hrIXcI11kBva+k457P3oK+QqurqQ5PzSYGIkpVJ
	 qJxVQDnQ9+YgMXgbB6a30on/etLIKMr4TFBvT8N8ZpckzfSR3bPrvXQlGC+xRdibl8q1i
	 59B4oAicDDzljOmO/g00FUgZeu5Vryv19rI9ZRrA+KnN4ksQdIl3A8hYzr9/wfcYg/X6u
	 iGNt5htNmm7mZo9A+JY0dvlmqrsXZUKXuXglisYMp4jycT0tTBuHI7W0+NeNEecdsNVwx
	 44U4h0xkcB/9sgP4YDyJJOILs5w5T7WUvCL3M6LMQb/IC/X+/5o4yEgs4P0+HlwQkeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h4Myi4a5Lb69zbrEKTenxohTxBaJNsp/sRlCPR8yRS0=;
	b=xm+MVolrb3QOU2WGgeC3/7ivolANBsRI2Oq7wrvyRlo7Jdqp5N1MqP7YEjNe2K9k9QbZ
	 O7zsugmNZUhOBiPz9vZqFm1dA3eppPFvnmFDLINwNN0/HneLO6yWLqS7OwElf4/wLIgkQ
	 fKhh6Q86fm+QJxIbjFDnyhBHt5PtFll63Zu/9I0reXMcUrUfiCoPwweG5Aegd654V2kDD
	 tcw2K7fNGEzTXnjIKMOaZRp4OnWuQPmuxxwsmRDZkURqowma8UfMLVu7T1sndz6aAjNxx
	 JZiJKeP2ssa5RAF/zoN9Np/QI9fEmd5culpTyU+rSEBMKmpKmz8A4GbuJKQM1auhP6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hteEBqHJ;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60693606A322
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60693606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hteEBqHJ
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-923e8a3a857so17823626d6.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:40:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417646; x=1798022446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h4Myi4a5Lb69zbrEKTenxohTxBaJNsp/sRlCPR8yRS0=;
        b=hteEBqHJxTIkTaX45SP+gkIJDRNhmRaqd05vIzPGIfKJL7swbdSX2JZQTloQHB71Eu
         yt4LvUqMTgJ12csdCemUBA4g/99TxZvAFIsk54LlJDIvAShcuXfRb0Gv4SiUdUdxVC4P
         8P4N4QpVYklqZeKx27SCfNMsXEfDVhjSEx2QLmNyNSBzKFvdO+ELK8t2WtKZEuRqb4mf
         +SaNe0Ikhvgvic5OVWLQphYBU6AZkkEochAxaRuiTPppItyHqLvxThWvMmSb9kIpiabo
         evfribneaYeecDhl4R2LBoBRu2EkQSyT+rimC5Tvea7mWzU8pMK2vBGC8gOYnnsyBKXQ
         9ojQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417646; x=1798022446;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h4Myi4a5Lb69zbrEKTenxohTxBaJNsp/sRlCPR8yRS0=;
        b=mimb2f8SyaR/RungCW1fdGfLTWLK9FI7GB4JU8bJoaGbcd+z+S6OvlGjEvU6DretSm
         Rj8f3d9OTriXKqr9TEzgYRl01z1aF8RwQr4z/CAsUgtYJUDDhUcLVUy+zsuLG+0Rn98T
         Y1o3RrtEGowdRii1zpFWvSyMpEqLjbHfmUEsvA0UtHf0KDTpeWmUL4QK+nUKUtSl1Yu3
         YJG8+l9d7Qzy4yQNB3ggwcKw4BoLSYw953n3a1jOiadGnUjchqc0Pm+ifDsaaw6j5BdX
         ZykQmTrLvv6aL+9t0R+7znKFXfXKjPeoOH7dxxNFsVmqSTbYaFB/BnwcAYBfdJHnuDyQ
         0daw==
X-Forwarded-Encrypted: i=1; AL+hErFopk7X6QLsqyg8WYIEFMRcr/kjhSKACXV45MNheU2hewbg85TfBY91FHg+Gb3XrcfoKPcmFH8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjo/o0x8BBXxkErdbzDVCQRiPjg2MyoOb7SnHyOsD40Csb5g7C
	K7DL5guHWKPti5HvtsQs4tiAZ9QME5Adj4q54sa9TvxAyRRW1tuSIFaqoT4k/D3H
X-Gm-Gg: AZFdTZfSFSPiz3SIyFTlJfLVJsWmMHefuBIQPh9KQCXOWzBVbnBAOggzsQQ5BEp5w5T
	L09cps+hG410ZYWOmaXgBf/zpHlZzSkkuMgDlnKq6dRsbm/trCmMMTJhjxCSCL5ho0QomhI6g8/
	Un4wmMzn4ZjBgaUeQp3bnFHiAIQTbKGQoYnaYbTWoiZUplrEzAxtxDIvuDLlKZQ0o8Ojp5vrSSK
	GVLIChTGdWs5RNDpBTj86GMetEZ4qc6iHxwjjbkXtVgqlhrtSYnp82ahPwCpOya9qp+FAJIOtlc
	j2ogB+M/oenwijH6ClPUUZO85Mr28gI4kYR/KG75Ytvl1k2j4dLxfipVemfLkw4Tx4S/GsNt4Vr
	mN4sHEMYItfcTwruXYl3XJhJNJR0JZ4w613rHps3cPdLZfBUSccdWfnvk5/89nmfmyMFYJBtywd
	kNYqfuOKbhjbh/orhaygAA/J2iwanCxq3lYsjbpbYbKVEEkwz2Bq6NsrIZME0ANohMmqK5tkZfA
	koZRaqImEFnJm9pAPKuHcndMlXi8O2eqSREh9UYuNQVM7Sds8jQivHlpiYr1AofF02VyCQplgku
	zYATerL4OxkCBLQeCIJjtEdSiavXUd8XO2CSsE1yX7WyxBQZImeuXqjOp9bcAaEBFpd9vzuCI3c
	I/hgOxA==
X-Received: by 2002:a05:6214:5d8e:b0:924:3054:ed3e with SMTP id 6a1803df08f44-924364cb9b0mr34970426d6.1.1797417646220;
        Wed, 16 Dec 2026 02:40:46 -0800 (PST)
Received: from houminxi ([61.170.224.199])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm15988926d6.15.2026.12.16.02.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:40:45 -0800 (PST)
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
Subject: [PATCH net v8 0/3] net: openvswitch: fix a feature leak on a failed change
Date: Wed, 16 Dec 2026 05:40:10 -0500
Message-ID: <20261216104013.2701388-1-houminxi@gmail.com>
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

A failed OVS_DP_CMD_SET can change the datapath features even though
it returns an error. Update the features only after the per-CPU port
IDs have been set. The first patch fixes a separate issue: an upcall
must use the same features for zerocopy and padding.

LLM-assisted code inspection identified both issues. The failed SET
was reproduced on the unfixed kernel. The upcall race was not
triggered. The OVS selftests passed on the patched kernel, including
dp_features and dp_features_recirc.

Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
v8: https://lore.kernel.org/netdev/20261127173039.ovs-features-v7-1-houminxi@gmail.com/
- Shorten the comments and commit messages following Aaron Conole's
  review. Use ovs_fail() for test diagnostics and fold the feature
  lookup into the check.

v7: https://lore.kernel.org/netdev/20261124145033.627044-1-houminxi@gmail.com/
- Clarify the upcall and reference counting comments. Propagate the
  add-dp exit status in ovs_add_dp().

v6: https://lore.kernel.org/netdev/20261118065435.2367014-1-houminxi@gmail.com/
- Split the upcall fix into a separate patch with its own Fixes tag.

v5: https://lore.kernel.org/netdev/20261115163134.3202677-1-houminxi@gmail.com/
- Use an empty per-cpu-pids attribute to test a rejected SET.

v4: https://lore.kernel.org/netdev/20261110174651.972936-1-houminxi@gmail.com/
- Report test failures outside the sandbox log.

v3: https://lore.kernel.org/netdev/20261108123424.2825403-1-houminxi@gmail.com/
- Use one setter for the feature bits and split out the recirc test.

v2: https://lore.kernel.org/netdev/20261107113403.797779-1-houminxi@gmail.com/
- Skip the recirc check only on EOPNOTSUPP and update the test config.

Minxi Hou (3):
  net: openvswitch: read the datapath features once when sending an
    upcall
  net: openvswitch: do not record user features when the change fails
  selftests/net/openvswitch: check that a failed set keeps the features

 net/openvswitch/datapath.c                    |  63 +++++--
 net/openvswitch/datapath.h                    |   4 +-
 .../testing/selftests/net/openvswitch/config  |   3 +
 .../selftests/net/openvswitch/openvswitch.sh  | 157 ++++++++++++++++++
 .../selftests/net/openvswitch/ovs-dpctl.py    |  67 ++++++++
 5 files changed, 276 insertions(+), 18 deletions(-)


base-commit: 3caa9b7e43fc622e8edefb207a69941472b46570
-- 
2.56.1

