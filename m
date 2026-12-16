Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417713;
	b=myeo0AtOmfidUgdlRLRBrNPHhdmtbXFP28No3EGXaysQjYsut+EddAp2rFgLtT7I8qie
	 rb3gq7e42CZXF6gMMGwYOC0LGGOzleEjMpu2tjGaXCHXi0rnds5D5tYMERm8XaUlCpTDo
	 nNscTR4ZiPd1rzPI2O655iGrLZvYU/YrzF5y/XF1WW3mAekLrnXnpM5kgT+GEyDSng6si
	 twN891cn/GAiDc0Oz6SFSHHkam05mnWCklBu26PQskJ+x89dQdBqWdOewJiGWBwFkuoPY
	 yGmg6rD1dzT+tjFxXpXo6CLaGvnLe1C6c/zhBbbP7uXEPbtixLd5u8znWyxG9IjjG/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1qXjgtRNMJlJKRnZplwu0MYqoi/BeZ8jumaqJcXJm3E=;
	b=GQPjaLB5T1LCaW7adUP5vFKIuTX2wPYIj0QZztrffn4w7shduPRf8zJGN291rggYsYOD
	 ayX+7xsNW2wAXRWUKC5cnTFr0HqMAsN+9hwMePSmC7oTylS/CTYLNMhWtDjf2Rfeeot43
	 8tl3d/hPzwz7PT12fYWiVUMkQk9O+XqIK9zzKF2hqhUmbaG8HKZTpkIr+/V7MCGJ05T2h
	 FJO6cqDifsPEiwsYtN4bFTUajMa+AVGSwluOLiOspJmYpPeBCY5GlhUXGKIDFiUI2Qt33
	 wBo7UWKn/EmJ0ss9IYnnI0/IlX3yYzYLVZbqxYZh8RpW+y3Uujel5AbLnyPvWIY9SpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Df3QJklw;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A097C606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A097C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Df3QJklw
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-91e7af9a67fso10867106d6.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417711; x=1798022511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1qXjgtRNMJlJKRnZplwu0MYqoi/BeZ8jumaqJcXJm3E=;
        b=Df3QJklwASX6eSK0Imw7ShA2445gmTAY8+xHp1G0HH6yMOMfHpm4JfMEr6sdOX+E8z
         lTAcgBpnn4leA/g7tZwORvEWots4dkygH0LpuZmIJLSEHuSHbIu9/CydtGNwPfwp1TlH
         fv8JukLe6CA6zBsVO0gSqn78tTN/EC+ELgtrO8NWT2BgzCt6fHHEhxaIGmfNQp2Oi6Bx
         LoGOkpO22CfBNwHUInbNtO1LFyO1HCSc9+adqDf168IhPWr7y3Dg00LIIOtkKiMAOJMR
         Wh+RZDGfuiI+yISKbpFZSqf67huXDxOrdHzZeG/BlGdFnn+a7m5hO+pBV4siyqNGdBAj
         3TgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417711; x=1798022511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1qXjgtRNMJlJKRnZplwu0MYqoi/BeZ8jumaqJcXJm3E=;
        b=VUxxP3NPB4HQFsW5yX52tkrZTxqT/CkJBL/pTSnu63DHWtcB2w63gJfM6eE8VviRSo
         ts0nbRtMAqBwjI+MdjyQiwcjGtw313GpnhM8ZG46j3FLdmK0Dl+1SEoMmKxE2jQqyGQp
         AmBzrasBy5xz/xfrYbMkiSiiS+FK+xxXZuR5bOmoCh3aVQveqQTsfA93tO6cltquGgMK
         ZvS+fFq71aN+aq3tgPo33rWHc/WJzjdW1xmULli/n6F/eOqXFhNvwi36upno0pMFmonv
         t0heroqDX7yAHsty4PMoTcL9ZXZ7anmDnUSRRYhep6eBUZA28wx+jltkN+yToMziTx1d
         0jzQ==
X-Forwarded-Encrypted: i=1; AL+hErFqbRyvw6y1P0If1No83vk4jix6wluqZt2oYFNuclPiIlq2ZafZPOCAh3+dATVpuo/7admStGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbwJ/udJ0PJGDtjhDSjfdG7k0N+A8zBRQqABsT80WiqW97iRyl
	+wnPiYIfrXwRhZYJXDuVw1QHt6D8m8q4bJshkhY2shgSvglyk7+LBbGT
X-Gm-Gg: AZFdTZcI8lvogEZgnjwz4Nj+FodI+/cyfoCM+COl3SSm/2Ix2l0A8oqwGfqxJK1Tu7Q
	0L5CWWV4im2WjW9VUhYaSD9JSQwhIHtwTSk7IfBXc182vQVAD9zoaVOEVkMRcWhiDcmRcA8TJRW
	WfsRi2PuxVDe3JuGZCTglTcUwH5QBkl+6zj/Hcp6GLGjIJ41nHbLE5nSbc2yjCJ5gUMPRzeuqtu
	ofCpf79A19kA0mL50dm66jBFKvF3yl3FVJ4mGmctkjNXxSkko5rPL/YCTq6AL0erVDiwVC6ekAN
	QN0+ZNKDqh6gTeU7bZpeS8A7BewqtQQ3NtbKB1nIraq+v712CMXGXirG7yXZu1HQ2vEScVAO61v
	A7QoeO+Z9E7sbbpebjylBKB9puFW1yIhie0Tg7ImsbLc6d/EKny+hsNK0NPNQrACHaFfRMnr/cT
	+VKiIqnGdU7pyptbBLMs0Ced7m4FK/BOKomjotNgHsLJdpnR71d3lTcbzUxWK2eKlfurm2y7uil
	kvS0+lIAC5IirqInQPCRWuc0Oi1Mf2jHIOhZcnw0Nw4qbWc+MZGXDstyYT2MOF8Obvdh0Qa8bpO
	vafVrnUg+ii13e2erUR2Q3yx2I0dIxRku+NKIrpUoqUL1h/qVr5cyZcT5MABL0gMbJEEYsWZhM3
	G+BNlZg==
X-Received: by 2002:a05:6214:dc2:b0:924:3f41:e317 with SMTP id 6a1803df08f44-9243f41e401mr6958766d6.20.1797417711213;
        Wed, 16 Dec 2026 02:41:51 -0800 (PST)
Received: from houminxi ([61.170.224.199])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm15988926d6.15.2026.12.16.02.41.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:41:50 -0800 (PST)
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
Subject: [PATCH net v8 3/3] selftests/net/openvswitch: check that a failed set keeps the features
Date: Wed, 16 Dec 2026 05:40:13 -0500
Message-ID: <20261216104013.2701388-4-houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216104013.2701388-1-houminxi@gmail.com>
References: <20261216104013.2701388-1-houminxi@gmail.com>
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

Add a set-dp command and two tests for failed feature sets. The first
checks that a rejected set leaves features untouched and that an outdated
OVS_DP_CMD_NEW drops them. The second checks that the recirc bit also
survives a rejected set, skipping on -EOPNOTSUPP.

ovs_add_dp() now returns the add-dp status so these tests can report a
missing datapath.

Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
v8: Fold the feature check into ovs_dp_features_expect(), use ovs_fail()
for diagnostics and explain the ovs_add_dp() return value (Aaron Conole).

 .../testing/selftests/net/openvswitch/config  |   3 +
 .../selftests/net/openvswitch/openvswitch.sh  | 157 ++++++++++++++++++
 .../selftests/net/openvswitch/ovs-dpctl.py    |  67 ++++++++
 3 files changed, 227 insertions(+)

diff --git a/tools/testing/selftests/net/openvswitch/config b/tools/testing/selftests/net/openvswitch/config
index 15685d242813..38fa1477b7cd 100644
--- a/tools/testing/selftests/net/openvswitch/config
+++ b/tools/testing/selftests/net/openvswitch/config
@@ -2,10 +2,13 @@ CONFIG_GENEVE=m
 CONFIG_INET_DIAG=y
 CONFIG_IP_SCTP=y
 CONFIG_IPV6=y
+CONFIG_NET_CLS_ACT=y
 CONFIG_NETFILTER=y
 CONFIG_NETFILTER_ADVANCED=y
 CONFIG_NET_IPGRE=m
 CONFIG_NET_IPGRE_DEMUX=m
+CONFIG_NET_SCHED=y
+CONFIG_NET_TC_SKB_EXT=y
 CONFIG_NF_CONNTRACK=m
 CONFIG_NF_CONNTRACK_OVS=y
 CONFIG_NF_CT_PROTO_SCTP=y
diff --git a/tools/testing/selftests/net/openvswitch/openvswitch.sh b/tools/testing/selftests/net/openvswitch/openvswitch.sh
index 21444657a040..b6dc6747e21c 100755
--- a/tools/testing/selftests/net/openvswitch/openvswitch.sh
+++ b/tools/testing/selftests/net/openvswitch/openvswitch.sh
@@ -24,6 +24,8 @@ tests="
 	nat_connect_v4				ip4-nat-xon: Basic ipv4 tcp connection via NAT
 	nat_related_v4				ip4-nat-related: ICMP related matches work with SNAT
 	netlink_checks				ovsnl: validate netlink attrs and settings
+	dp_features				ovsdp: failed set keeps bits
+	dp_features_recirc			ovsdp: recirc bit survives
 	upcall_interfaces			ovs: test the upcall interfaces
 	tunnel_metadata				ovs: test extraction of tunnel metadata
 	drop_reason				drop: test drop reasons are emitted
@@ -115,11 +117,15 @@ ovs_sbx() {
 }
 
 ovs_add_dp () {
+	local rc
+
 	info "Adding DP/Bridge IF: sbx:$1 dp:$2 {$3, $4, $5}"
 	sbxname="$1"
 	shift
 	ovs_sbx "$sbxname" python3 $ovs_base/ovs-dpctl.py add-dp $*
+	rc=$?
 	on_exit "ovs_sbx $sbxname python3 $ovs_base/ovs-dpctl.py del-dp $1;"
+	return $rc
 }
 
 ovs_add_if () {
@@ -1409,6 +1415,157 @@ test_netlink_checks () {
 	return 0
 }
 
+ovs_dp_features_set() {
+	python3 "$ovs_base"/ovs-dpctl.py set-dp "$@"
+}
+
+ovs_fail() {
+	printf '# %s\n' "$*" >&2
+	return 1
+}
+
+ovs_dp_features_expect() {
+	local out
+
+	out=$(python3 "$ovs_base"/ovs-dpctl.py show "$1") ||
+		{ ovs_fail "could not read datapath $1"; return 1; }
+	case $out in
+	*"No DP found"*)
+		ovs_fail "the datapath $1 does not exist"
+		return 1
+		;;
+	*"features: 0x"*) ;;
+	*)
+		ovs_fail "the datapath $1 reports no features"
+		return 1
+		;;
+	esac
+	printf '%s\n' "$out" |
+		grep -q "features: 0x$(printf '%X' "$2")$" || {
+		ovs_fail "$3"
+		return 1
+	}
+}
+
+# EOPNOTSUPP is not in the base errno list and its number differs by
+# architecture, so ask python instead of hard-coding one.
+ovs_errno() {
+	local n
+
+	n=$(python3 -c "import errno; print(errno.$1)" 2>/dev/null)
+	if [ -z "$n" ]; then
+		printf '# could not read errno.%s from python\n' "$1" >&2
+		return 1
+	fi
+	printf '%s\n' "$n"
+}
+
+test_dp_features() {
+	local t="test_dp_features"
+	local dp="dpfeat0"
+
+	sbx_add "$t" || return $?
+	ovs_add_dp "$t" "$dp" ||
+	    { ovs_fail "the datapath was not created"; return 1; }
+
+	info "clear the datapath features"
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 0 ||
+	    { ovs_fail "the datapath features could not be cleared"; return 1; }
+	ovs_sbx "$t" ovs_dp_features_expect "$dp" 0 \
+	    "features were not cleared" || return 1
+
+	info "a set with the dispatch bit and pids is accepted"
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 8 \
+	    --per-cpu-pids 1,2 ||
+	    { ovs_fail "the set with dispatch and pids failed"; return 1; }
+	ovs_sbx "$t" ovs_dp_features_expect "$dp" 8 \
+	    "the accepted set was not applied" || return 1
+
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 0 ||
+	    { ovs_fail "the features could not be cleared"; return 1; }
+
+	info "a set with an empty per-cpu-pids is rejected"
+	einval=$(ovs_errno EINVAL) || return 1
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 8 \
+	    --per-cpu-pids "" &> /dev/null
+	rc=$?
+	[ "$rc" -eq "$einval" ] || {
+		ovs_fail "the empty per-cpu-pids set failed with $rc"
+		return 1
+	}
+
+	info "the rejected set keeps the features it had"
+	ovs_sbx "$t" ovs_dp_features_expect "$dp" 0 \
+	    "the rejected set changed the features" || return 1
+
+	info "an outdated new request drops the features"
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 8 ||
+	    { ovs_fail "the datapath rejected the dispatch bit"; return 1; }
+	ovs_sbx "$t" python3 "$ovs_base"/ovs-dpctl.py add-dp "$dp" -V 1:0 || {
+		ovs_fail "the outdated add request did not run"
+		return 1
+	}
+	ovs_sbx "$t" ovs_dp_features_expect "$dp" 0 \
+	    "the outdated new request did not drop the features" || return 1
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 8 || {
+		ovs_fail "the datapath stopped accepting sets"
+		return 1
+	}
+	ovs_sbx "$t" ovs_dp_features_expect "$dp" 8 \
+	    "the reset datapath took no features" || return 1
+
+	return 0
+}
+
+test_dp_features_recirc() {
+	local t="test_dp_features_recirc"
+	local dp="dpfeat1"
+
+	sbx_add "$t" || return $?
+	ovs_add_dp "$t" "$dp" ||
+	    { ovs_fail "the datapath was not created"; return 1; }
+
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 0 ||
+	    { ovs_fail "the datapath features could not be cleared"; return 1; }
+
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 4 &> /dev/null
+	rc=$?
+	if [ "$rc" -ne 0 ]; then
+		eopnotsupp=$(ovs_errno EOPNOTSUPP) || return 1
+		if [ "$rc" -eq "$eopnotsupp" ]; then
+			printf '# no tc skb extension, skipping recirc\n' >&2
+			ovs_exit_sig
+			return "$ksft_skip"
+		fi
+		ovs_fail "the recirc set failed with $rc"
+		return 1
+	fi
+	ovs_sbx "$t" ovs_dp_features_expect "$dp" 4 \
+	    "the accepted recirc set was not applied" || return 1
+
+	info "the rejected set keeps the recirc bit"
+	einval=$(ovs_errno EINVAL) || return 1
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 8 \
+	    --per-cpu-pids "" &> /dev/null
+	rc=$?
+	[ "$rc" -eq "$einval" ] || {
+		ovs_fail "the rejected set failed with $rc"
+		return 1
+	}
+	ovs_sbx "$t" ovs_dp_features_expect "$dp" 4 \
+	    "the rejected set dropped the recirc bit" || return 1
+
+	info "an outdated new request drops the features"
+	ovs_sbx "$t" python3 "$ovs_base"/ovs-dpctl.py add-dp "$dp" -V 1:0 || {
+		ovs_fail "the outdated add request did not run"
+		return 1
+	}
+	ovs_sbx "$t" ovs_dp_features_expect "$dp" 0 \
+	    "the outdated new request did not drop the features" || return 1
+
+	return 0
+}
+
 test_upcall_interfaces() {
 	sbx_add "test_upcall_interfaces" || return 1
 
diff --git a/tools/testing/selftests/net/openvswitch/ovs-dpctl.py b/tools/testing/selftests/net/openvswitch/ovs-dpctl.py
index 1615843c225e..338bc1c53553 100644
--- a/tools/testing/selftests/net/openvswitch/ovs-dpctl.py
+++ b/tools/testing/selftests/net/openvswitch/ovs-dpctl.py
@@ -2301,6 +2301,25 @@ class OvsDatapath(GenericNetlinkSocket):
 
         return reply
 
+    def set(self, dpname, ifindex=0, features=None, per_cpu_pids=None):
+        """ Send OVS_DP_CMD_SET for a datapath. """
+        msg = OvsDatapath.dp_cmd_msg()
+        msg["cmd"] = OVS_DP_CMD_SET
+        msg["version"] = OVS_DATAPATH_VERSION
+        msg["reserved"] = 0
+        msg["dpifindex"] = ifindex
+        msg["attrs"].append(["OVS_DP_ATTR_NAME", dpname])
+        if features is not None:
+            msg["attrs"].append(["OVS_DP_ATTR_USER_FEATURES", features])
+        if per_cpu_pids is not None:
+            msg["attrs"].append(["OVS_DP_ATTR_PER_CPU_PIDS", per_cpu_pids])
+
+        reply = self.nlm_request(
+            msg, msg_type=self.prid, msg_flags=NLM_F_REQUEST | NLM_F_ACK
+        )
+
+        return reply[0]
+
     def create(
         self, dpname, shouldUpcall=False, versionStr=None, p=OvsPacket()
     ):
@@ -2961,6 +2980,26 @@ def main(argv):
     deldpcmd = subparsers.add_parser("del-dp")
     deldpcmd.add_argument("deldp", help="Datapath Name")
 
+    setdpcmd = subparsers.add_parser("set-dp")
+    setdpcmd.add_argument("setdp", help="Datapath Name")
+    setdpcmd.add_argument(
+        "-f",
+        "--features",
+        type=lambda x: int(x, 0),
+        default=None,
+        help="Datapath user features, defaults to the current value",
+    )
+    setdpcmd.add_argument(
+        "-p",
+        "--per-cpu-pids",
+        type=str,
+        default=None,
+        help=(
+            "Comma separated upcall pids; an empty string sends an empty "
+            "attribute"
+        ),
+    )
+
     addifcmd = subparsers.add_parser("add-if")
     addifcmd.add_argument("dpname", help="Datapath Name")
     addifcmd.add_argument("addif", help="Interface name for adding")
@@ -3057,6 +3096,34 @@ def main(argv):
             ovspk.upcall_handler(ovsflow)
     elif hasattr(args, "deldp"):
         ovsdp.destroy(args.deldp)
+    elif hasattr(args, "setdp"):
+        rep = ovsdp.info(args.setdp, 0)
+        if rep is None:
+            print(f"DP '{args.setdp}' not found.")
+            return 1
+        pids = None
+        if args.per_cpu_pids is not None:
+            try:
+                pids = [int(x) for x in args.per_cpu_pids.split(",")
+                        if x != ""]
+            except ValueError:
+                print(f"invalid per-cpu-pids: {args.per_cpu_pids}")
+                return 1
+        features = args.features
+        if features is None:
+            features = rep.get_attr("OVS_DP_ATTR_USER_FEATURES")
+            if features is None:
+                print(f"DP '{args.setdp}' does not report its features")
+                return 1
+        try:
+            ovsdp.set(args.setdp, rep["dpifindex"], features, pids)
+        except NetlinkError as ne:
+            # args is (code, message) for the errors pyroute2 raises; anything
+            # else is still worth printing rather than raising IndexError here.
+            msg = ne.args[1] if len(ne.args) > 1 else str(ne)
+            print(f"set failed: {msg}")
+            return ne.code if ne.code > 0 else 1
+        print(f"DP '{args.setdp}' updated")
     elif hasattr(args, "addif"):
         rep = ovsdp.info(args.dpname, 0)
         if rep is None:
-- 
2.56.1

