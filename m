Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001809;
	b=x4LIQyTKPmfHlbLpKErrnmak42PL3/FMN9tPi7Qol29vCgECdFlBIgQn1R0uMEmZajp8
	 4YjJBQkotYwj0xpWbkwuLGN08Yvz7lIW8xQHgIbT9fer+HjnMpjxIgi6vDjkk+waH+sCt
	 HO2hnehAocN0LngF82DYQj6NY3Evc15btb+f0bJaZ0EFk1xamMREyCgOm2dLMbNrpnIB4
	 DlQKhf70KpHabJqYJMPTI8pPC/v/wMa0AOf82ei+GN5yvULKUn6GM9ImtDYL+dh31aeES
	 6120CExRh9nSLNItJIJkBwZGqGM9oKmFlqxvYFR+x4TCZaSrlXQB+eEbjaq2tQlt9LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4gyLy+bKW0VZf/YUnOZV9wdRLlJzjRh5NAMzeVIRni0=;
	b=RzlzTV11Z4C7SZSalyw9Sb099iibbpPA031oXvJJtidgISDdSD9uYSB88UvVmI7OqC4h
	 VVFG/y1tP7Ccu7BNvBHUDKs2u3mu8g1QRyM/0cf82UaoFWClvriuaFiTqsXo7CeQoC241
	 3owdY18l63mbkCquyQz635GUHSMfK4QJFmgBTRCr8ehmCS5PeBEqhmxhyPAkMtYA3sgjf
	 Hgq9uDwIOYqLRMgpWK+EVmpLj4CB0531vP6DziQtH3WWpKevBAzLZbwfAmoXY6EfnfsWS
	 3ernetSsbq9mv84cd/WED3xr+ayQRrtv3tep4MBzXe4SDHd5jYL9xwcSi+Knz42yKNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Um81yq/G";
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0FF9606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 04:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0FF9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Um81yq/G
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f77259413aso7782265ad.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798001808; x=1798606608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4gyLy+bKW0VZf/YUnOZV9wdRLlJzjRh5NAMzeVIRni0=;
        b=Um81yq/GGny/JC0fBPjM/oReuiMFLsZvhgAttERZxkLaX9jx5FLyZjBvtpf24leAY0
         K0obVLa28BGkF5AnWh6xb7pwKQ3Wc1XDjEeu1B1pZrVprEQOcobvFN+UYVV8OoOcxpcF
         pSX1+yCo+QSgV/2yDAUMDNfOxw/Lyon/VcdddDaKqulWUW8tDt9gKOqtkJagQZwqcPxW
         ui+OfEAT7aK0MGEbrldO3vPRGaIwK9Cqc0vW/NfsHkF9qju4uzME2iktyPQnkVpX4fXE
         +NQUPXyg2pPQT/b2MN3JEKU5/0afmp69phkTvaEidyyGYRm4I++QJXalgUQ33E2nhiSx
         GO+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798001808; x=1798606608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4gyLy+bKW0VZf/YUnOZV9wdRLlJzjRh5NAMzeVIRni0=;
        b=x91cPL+26ULNQbHZ3ZYTJLaky+qSbs/0gNbaQ/bjjDV2NguWybDlVM3M/amq89cGZZ
         KHTHrXxnp+eJZtmO9TgrnSngVBCovsoIG3kQkmqnAGESi634HsdMYLozVuKfg6FW8vH8
         IuhCL2FYpBj7HlqsUvaL7GhIRjOvwlV3WhJRogczsrnd3ufVaKOnDZbJIybJqqAZe9UC
         AtvoZ0vVehn5Ah0j7+TvBVf2nGNYRRWluRKJVA/9I+824jT07rn03HeJLFvYICf52AMx
         fG51jPbCof/UwX30U0cewMTS3OflsQoALOzlpg5esqul+7+N9buyjFJnsqOJrKIQMhZb
         xQnw==
X-Forwarded-Encrypted: i=1; AL+hErH6Q7YQL7Q2Y/px6cplKrA29ja0gdUoj2OkisCQENjkoJtoHZZcStF+2Ba3TiOcqHKSRsdfH0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEosVwbHDkcWwZnp4hzGqvLEtVbMlby5isFLvqX+dmd+OIg4fUY
	QHaRtaxvzOcrciM3OPF0+FxrLeDAbpdbRy5c593jj4JOJCtXfwWsA5ia
X-Gm-Gg: AZFdTZfZPWBx+jMMcdvrmQ17KAzAbY7EK37I3yVdTDl3rDdND5Dfr3vVVcay8gE6EnY
	ETy462SJ9Q0Y0bCrKApRd2BpfgHoZOQbE54/MOBx8IYEwR2ObMEeYX4HQ2XhxVqvjNE/cw/uvlU
	ri/oCYVhCtIUlw5Irup6sZMIxnJ3hu4kbOsK/50BW16lrimAB5dhzBsLpPnMrhipAJdNbUkgVNp
	vhMDdVRi7ynGvQBUR5lTFFjiPX2B25fZ+s1pmXtgU50J3Ug1eQcfBs1UuXQ202T13tYFQKNZ1OV
	B45ScbgerMCrJZcUJHTBipdMcCfON4YgNZ7DpzHNNNDBHImLWVOUTexD4Kx2+TdOpBiTQHvsIEq
	epoZZ1DCGujN3dcFSE9s/dzu+hxUKywQCIhPgl7eWfY/EHbjhkg4bQBmdKli2v6UBnYxa0hdq+0
	BgCP+O4mi69QPS5QLWVV18iud8W+JFm8Hvfewl2Qy2NnUpGvizgsEy8IB0SXXZwkoIxYP2BUTPJ
	d+jQQZntmAYqshIzpdk9jVEfIAXvacN4aMOOBlmsaxjJPdOeroSzXiwMO0fXaBFc3S9wDhhqZ6I
	zAufJ919gXvm19jtH3tjwjGelYmMpS/bKaa6ko/Rf/23hS1wbG7RfIfvpQD4uSuiDt477ADcqcv
	HxOX3uVW+g3/z48Mo
X-Received: by 2002:a17:90b:1a88:b0:3bb:b6dd:5299 with SMTP id 98e67ed59e1d1-3bbbb31d877mr3974846a91.17.1798001807898;
        Tue, 22 Dec 2026 20:56:47 -0800 (PST)
Received: from FLYINGPENG-MC2.tencent.com ([43.132.141.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm10960391a91.4.2026.12.22.20.56.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 20:56:47 -0800 (PST)
From: Peng Hao <flyingpenghao@gmail.com>
X-Google-Original-From: Peng Hao <flyingpeng@tencent.com>
To: ast@kernel.org,
	daniel@iogearbox.net
Cc: bpf@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] bpf: Fix abuse of kprobe_write_ctx via tail calls
Date: Wed, 23 Dec 2026 12:56:42 +0800
Message-ID: <20261223045643.55814-1-flyingpeng@tencent.com>
X-Mailer: git-send-email 2.47.0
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

A KPROBE program that writes its ctx gets kprobe_write_ctx set, and
__perf_event_set_bpf_prog() and kprobe_multi refuse to attach such a
program to anything but a uprobe. Commit 611fe4b79af7 ("bpf: Fix abuse
of kprobe_write_ctx via freplace") closed the freplace way around that
check, but tail calls are another one: bpf_prog_map_compatible() doesn't
look at kprobe_write_ctx, so a writing program can be put into the
PROG_ARRAY of a non-writing KPROBE program, and the latter can be
attached to a kprobe and tail call it:

  ctx-writing prog attached directly to kprobe:          Invalid argument
  ctx-writing prog put into caller's prog array:         ACCEPTED
  non-writing caller (tail-calls it) attached to kprobe: ACCEPTED

The writing program then modifies the pt_regs of the probed kernel
function, which is exactly what the attach check is meant to prevent.

Record kprobe_write_ctx in the map owner and require it to match, the
same rule the freplace fix uses. A uprobe program that writes ctx can
still tail call other writing programs, and the owner is set by whichever
of the caller or the callee is seen first, so both orders are covered:
bpf_check_tail_call() at caller load time and prog_fd_array_get_ptr() at
map update time.

Note that this also disallows mixing ctx-writing and non-writing uprobe
programs in the same PROG_ARRAY, matching the freplace check above.

Fixes: 7384893d970e ("bpf: Allow uprobe program to change context registers")
Cc: stable@vger.kernel.org
Signed-off-by: Peng Hao <flyingpeng@tencent.com>
---
 include/linux/bpf.h | 1 +
 kernel/bpf/core.c   | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index fdbf638300fc..8fe0077de7ed 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -297,6 +297,7 @@ struct bpf_map_owner {
 	bool jited;
 	bool xdp_has_frags;
 	bool sleepable;
+	bool kprobe_write_ctx;
 	u64 storage_cookie[MAX_BPF_CGROUP_STORAGE_TYPE];
 	const struct btf_type *attach_func_proto;
 	enum bpf_attach_type expected_attach_type;
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 0b8456f2dce9..8fdf054b55eb 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -2536,6 +2536,7 @@ static bool __bpf_prog_map_compatible(struct bpf_map *map,
 		map->owner->jited = fp->jited;
 		map->owner->xdp_has_frags = aux->xdp_has_frags;
 		map->owner->sleepable = fp->sleepable;
+		map->owner->kprobe_write_ctx = aux->kprobe_write_ctx;
 		map->owner->expected_attach_type = fp->expected_attach_type;
 		map->owner->attach_func_proto = aux->attach_func_proto;
 		for_each_cgroup_storage_type(i) {
@@ -2548,7 +2549,8 @@ static bool __bpf_prog_map_compatible(struct bpf_map *map,
 		ret = map->owner->type  == prog_type &&
 		      map->owner->jited == fp->jited &&
 		      map->owner->xdp_has_frags == aux->xdp_has_frags &&
-		      map->owner->sleepable == fp->sleepable;
+		      map->owner->sleepable == fp->sleepable &&
+		      map->owner->kprobe_write_ctx == aux->kprobe_write_ctx;
 		if (ret &&
 		    map->map_type == BPF_MAP_TYPE_PROG_ARRAY &&
 		    map->owner->expected_attach_type != fp->expected_attach_type)
-- 
2.47.0

