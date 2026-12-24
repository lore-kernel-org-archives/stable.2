Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095184;
	b=h/lbGiW6kKepI4uVbMj7TOm/d+uWknv+QZ8zNxAMDQ1PUvRDwlP+LLvBvERbU4qMY4HF
	 PuePgoXivP4UZWAAsml3cqt8NNNirMquxBHDX6+KwnpuVPYayVOdfPjFAv0tbj8uh5Fpm
	 3AmFN9+3SOjehr4I5ikFdljbBaV8iPRO//M/N/u0zZEoHC95pob04mjhFjXiJ1zTgVaO0
	 IB/6LBVFngkMTr9rMjmYGPRmaqtm910dgv+pyZDorf6dP25Nmfo/UXrhIU93vODm8Tmku
	 9LoFgaM+hA9KALJXE7asdgF1o53Fno72ctpUpOImKt4rjmeFimkauq9dHTBvkuvANsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sNVbEoowdATwcHDEImLU3oW+HPOdtBPETwg4XsKXq+8=;
	b=F9tk+v0dM0YusQYsXci3XRIBgJKJJu9p/R2q7VNn0kdd3PjdK20szD4He/WFBbvzIYCN
	 mVWYzfblFZnxZ/RmAMTX8JbvnUgP25uglTpfSmVL53+hXNd/3fRN7duWcPYK1rhcXFeut
	 k3D+joJdn3BypmGs6n/H5kxPz0BLm+iYN6n8CH6a0AvbLYM5LhwJF7mn+jcsNWAdfvCTW
	 98WGz+jGT8QoBroCK9cW9KTccYoLRAXMVCpN8mpJafLbdzn4sletf9WkUQeSHlsp6ug8R
	 tQ8L14BquYs0QE2MAjsVsmpX3gagQZnTvSDFxgV7XvR6V7K4A2fe4IFidTl16l2l4rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=heRo0KDN;
	arc=none smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90764606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 06:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90764606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=heRo0KDN
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-9a36f27140dso679596241.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 22:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798095182; x=1798699982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sNVbEoowdATwcHDEImLU3oW+HPOdtBPETwg4XsKXq+8=;
        b=heRo0KDNorC37wN3D1rpyzYJeKsOcxyUK5/wouvuSWN1vELt1z1Uy/LNo/lgCyddmy
         4cGk3uqUj50WCMa61QmP3ofyVfl/Os3bj79ZwULIZZEVvcm5cOTUSwFdw0WFIpquMPsz
         8mtvLPXOUpe3ARW1rKGF+gP3SDb4A+Byp9A59PzlEJa+QwHZHoo71LNOZjO6eEuY3K7B
         peSkZ+iUm7M5lFYgTm98fFlqY1bpGWXljMQb2Mbu62CpAK9yZTaNJeopX/Ck1h59l3FN
         zCBCuf7Nmrn1DpC9NHVySlBLjiGia7wbKHm/myrI5Ux7CMSGvRz/qz5OcrJ1SsRF5fA1
         GXDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095182; x=1798699982;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNVbEoowdATwcHDEImLU3oW+HPOdtBPETwg4XsKXq+8=;
        b=sEsygQZ4R4rdTbA4q9vjZMmfX+DosgcrW07vPQ/I4KE2j0ewOU7xvqRlB6z1wnAbui
         QqQk/de6RXTOUG8xJumLeaniKqbE06cWw+8YCTvDOXgAAoo1x6m0bYUozi6/6hKvAI+9
         nZexdaJekT3/A++cDqr7jAtfbunJ47KFfaJWhl2zW1ERjpFSc6gYAVHvMI4E+ZCgnN0w
         Y/NLYyDksURQWjMjiLIyT4I7cM8mcVdNj1g3gk6iCCgKb2jAxVo37MoS/1WI/nSl+axE
         yvESjLFXcgSITVh/lHTCQIBHZhe5mpmRZ6SgGx7svPwGsKu/ubumXVZsI2FpfbfOwC5D
         4kcQ==
X-Forwarded-Encrypted: i=1; AL+hErGCI36ZAXWwNFNaP6umZopNxfUz69/5MRA9y1UEZo5BulrJI36TMXgbjboeS5DRko6T7HZ9HHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEe70gXQHfVg0rdzpAmUyjDQN1M0GOcacC78zzk90EnS/G/29y+
	PvdDbR8CJJ/W0eaL2yG9oLf8Wx4nr8N185/CZusdg/NwiuKLEXn07uqwcibL4qbQ
X-Gm-Gg: AZFdTZe2bWkOpfQBgIf88I5iMGmdX57FKM0vRrJdl3LnwVKdEzU9sRtjUSkFJUfyoNm
	TOnUKDZdFTFPJVs+oDXAhnpUCDX5TCbO/VXWK3GikNieKmZbXp7F0JjnkhkxvvA0j2Flxw8bH1N
	NFpPJ9XqCS46XtMYKre2fQELVKPfweBi8tEv9NVKttnwJjeAncIAagI7E8aTIOEXywfMGyTp7MT
	+XfOSuL4b7cfxGLajz7kwqf6RYTEE27ebcK7QsWwzcG+dx8t0Me7XLXxnCpOILvqV5CweafnIAn
	T85R+iNMqoagYTNYQLzJc3iI2KzUxUuglLY2cxai7s9hTsZob3NEJ4KZSPl7ZdqgtqdPNo9Eaxf
	1awqzIvDbAVpQXu5Tf/tzmvlpGJLaFRRoMnzCse7otPVo+yPn8xriqLQszozEihyqqlAplSvvCb
	MEYCqWcPvu4bSb0203g7lb3Q3rx5koE6Hwu9PK9h/9/F2mUByWimudlQT5aN4MPX4f7ad4milvc
	G+xG3uUc0KrWlG7bVCATnJGIaI1iC0HE/hsawWQ+IrtmkNDngRRAZw6kavjgDTGdcRRdcEXZOMB
	wrW+j0WIz//JWcWulNCDXIE8o+ysO71wHIEq5YI88Yy3C7w0UFDk8MLzZQw22y6WxSY7yvUkco1
	wo5UxQg==
X-Received: by 2002:a05:6102:441e:b0:7db:2856:2dc3 with SMTP id ada2fe7eead31-7ddc005bf57mr2887877137.29.1798095182356;
        Wed, 23 Dec 2026 22:53:02 -0800 (PST)
Received: from houminxi ([61.170.225.237])
        by smtp.googlemail.com with ESMTPSA id ada2fe7eead31-7dd9087b5cesm4765236137.3.2026.12.23.22.52.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:53:01 -0800 (PST)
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
Subject: [PATCH net v9 0/4] net: openvswitch: fix a feature leak on a failed change
Date: Thu, 24 Dec 2026 01:52:42 -0500
Message-ID: <20261224065246.3615325-1-houminxi@gmail.com>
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

A failed OVS_DP_CMD_SET can still record user features without taking
the tc skb extension reference that OVS_DP_F_TC_RECIRC_SHARING holds.
Separately, an upcall can pad a non-linear skb if two reads of
user_features disagree on OVS_DP_F_UNALIGNED.

Patch 1 reads user_features once for the upcall. Patch 2 updates user
features only after the fallible per-CPU port-ID update and keeps the
recirc bit and its reference in sync through one setter, including the
new_vport() failure and old-version OVS_DP_CMD_NEW paths. Patch 3 moves
the remaining three lockless reads to READ_ONCE() and updates the
locking comments, split out as its own patch. Patch 4 adds set-dp and
the regression tests.

Paolo's v8 2/3 review asked for a separate _ONCE() patch, plain loads
under ovs_mutex with WRITE_ONCE() on writes, and reverse Christmas tree
locals. The setter and clear helper in patch 2 already use plain loads
and sorted locals. Patch 3 is a separate patch in this series rather
than a standalone cherry-pick, since it relies on patch 2's helper and
datapath.h text.

Link: https://lore.kernel.org/r/ec046c91-279b-410c-8bdc-1a08869fea38@redhat.com

The failed SET was reproduced on the unfixed kernel. The upcall race
was not triggered on a running kernel. Readback tests check
user_features, not the internal static-key counter. The kernel and
modules were built and tested in a virtme-ng guest on net main
c7e9456f54e0: all 22 selftests passed, including dp_features,
dp_features_recirc and runner_helpers. bash -n, py_compile, shellcheck
(no new warnings or errors) and checkpatch.pl (--strict
--max-line-length=80, 0 errors and 0 warnings) also passed.

Sashiko's Low review items on v8 and Paolo's review mail were the inputs
for this version. An LLM coding assistant helped draft and review the
code, selftests and messages, and ran the build and selftests. Review of
the final patches and DCO sign-off are by the human submitter.

Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
v9:
- Split the _ONCE() and locking-comment changes out of patch 2 into a
  separate patch 3/4 (Paolo Abeni). Series grows from 3 to 4 patches by
  adding that new patch; the series name and the other three subjects
  are unchanged.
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

Minxi Hou (4):
  net: openvswitch: read the datapath features once when sending an
    upcall
  net: openvswitch: do not record user features when the change fails
  net: openvswitch: annotate lockless user feature readers
  selftests/net/openvswitch: check that a failed set keeps the features

 net/openvswitch/actions.c                     |   2 +-
 net/openvswitch/datapath.c                    |  66 ++-
 net/openvswitch/datapath.h                    |   6 +-
 net/openvswitch/vport.c                       |   2 +-
 .../testing/selftests/net/openvswitch/config  |   3 +
 .../selftests/net/openvswitch/openvswitch.sh  | 497 ++++++++++++++++--
 .../selftests/net/openvswitch/ovs-dpctl.py    |  67 +++
 7 files changed, 592 insertions(+), 51 deletions(-)


base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
-- 
2.56.1

