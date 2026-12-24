Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095222;
	b=tBXaHSqAbm21nX/HJdm81ZNtv9k+6awCcKXBZDsKFCS2r0DB2BQjNnE/ynkzluPKstsu
	 4RkMSz5nLc+ZmuY+gqr0OouIYV4UrOe1YFI8srPNEgGWFgnlIa4QVllm2BRG4xfZEmG54
	 3yyCyppYEnAcMDzPkMLQ7TwCS27esfN3GVGV7o1n10r/daddadHmH9eTPvqe5xTfiws4O
	 u5L7c9D+cd+U7HljaChudv2vhKOD4Kpbq1pyIsZnx+Fl/hitunMd2dZy+IT+YpHHxphBY
	 ogOszYZBorafUkRF9zVNhfSelLlMJs+eYntL6CmDX3blBtZPBtyGAKLoidu5aCc92ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G91ljsVSdMOPszRYYJDO7jB1NIxgwkEcr/IQg/W88Vk=;
	b=FZvHhw8y0gt6MqVNxshLKWT4ojScNm/AVNkkRlZd6w0rHANendTD+oTqfObE0QYI0wdg
	 UJWIFnkx2HeJukcx91nLRDdfzSvGa5oRA4d1KAQCDzc9cFJpPklzh0n19mjS5Jiu7YVzm
	 txImdCEfVkYOgd7CLWuBdkxyo6tmPlWCMO9cB69DjU1daasA9ugj0kGgRv6O8z8a8vKTX
	 kU6KfpUNdRYKr+rx3X433Fgnwddd5olE234ySEOwB6Vb3w3L8W9g9CP/eXh5hfsDRwxio
	 piHDxtu7Jmvm3/fdJSiirj90M+y5iJNCBBjIFo+x9sYT7p4EDmxQrZz35JP1hRUeYcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vkr4mk7G;
	arc=none smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD39606A687
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 06:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FD39606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vkr4mk7G
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-97ccbba8e86so643938241.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 22:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798095220; x=1798700020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G91ljsVSdMOPszRYYJDO7jB1NIxgwkEcr/IQg/W88Vk=;
        b=Vkr4mk7G0ODUsVLOKYgjTpjFtCpfGryKeqXQLhNQpNhv55/lSdX10VgMt9S/5eeitM
         jnz55ZxfSNU8lIByHOWQWWOVwK2gtC03curA9GQCIQ+mUDGVKLwlqhdp3V/wSeldkhPc
         m9uJ4mmPbAwfjkqM1oqFI5bIJcIw9gA1Nikgks1FGCjZ4n7uORvTwq8s9nUCLJ2/os3y
         9hvG19T94nDmkS1/2r+ugKwlYtURHAZjHARR4rmw/GLtJJOsDMMY1WFXueNtUZNo0B1j
         OMvyb1qzfp2fs4qWjXoxooWgxB5Ov3Wdm+GVQK7c5Mg6P4FXT7cpBmC/XNNhaFtypmeu
         WOIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095220; x=1798700020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G91ljsVSdMOPszRYYJDO7jB1NIxgwkEcr/IQg/W88Vk=;
        b=HNr1re8O4FINmca3nHM/rNdOKyOxI3+rvVzP10YLDWpje66SCZfAi2UEfc5jh+kuMx
         4H6PwQpjS2wCTvISAtExIx8Qx6oKYto6p8qZffZUzdv5KW2MkkGvKOXiuJepEr7Y38jj
         FP+cm0NkkUJlpfXOZzfl8IqtYUYYIwXHlvUYcqg4Kdd71DK0pypFLKuF7i+WPD6mukfT
         uE81jv5OVf1CFsF2F+CTnbhszFYxSpjx4NlaFsi1sUjBpdP2DgW81ymkhAmP35cVg/1b
         2/0/7Jd/ohv11v2BJ3jq9TOyR0QTxCXxyAszDcrvkXJt6bXtW46cLS21xY1vl3ytzGG2
         pfyA==
X-Forwarded-Encrypted: i=1; AL+hErH4/yaxaHWYCdknda2kbK6V19mXjKex3z0Qp739qCduXVmyMF/Cs8D0h07uDE0NPa7Dgk/qXrw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ0fyfDDoW61WSfs+ZERATQMP/9n5BpLiZoaPEmbOR5a/p/iZE
	DgBkSMrkfBmxsfDucnMivqI9AM7l7styRGUcNZelQq5Ii715mlXTPGyT
X-Gm-Gg: AZFdTZeGbKkTpdOmdWWIQLKN3O8BrISHFrB5Fm8qTCWu3lu2ramN+4i3/6ryV7CbxNB
	rG20cpo21FYaBVTBYKJ6V7itHcyG9Q712dqQ1UrRDwyV7l/G9Ag1djtUve2Za/x055K0xEd4zeA
	YO0SLhuylNdPXFFlJ1YRXojaYJvQYmsvsdjPxEsDaq5+QWZqDiV45FXlud/bT0WhhRCmcO4d7UL
	qpUJ2aOlBRJe5yzhqKumHbYu/WO2/duI1wbljsZjyRT1s7QFaFddvSMktPziomnZXYLoA2T5qwg
	KXerB9C5pSC5wCzT7pJTpmCtbcBZAImvMuL7ZtolxznYGYI96o7imXxo37CaKCmtDZMB+KcLost
	JTNr5tR0RmQgaHp7BZOprd3uIflL7ewwhSOU3gmCguRiMNPbBnE8IFo2heIkKwt4HKovufMVMJK
	1EsRyZUfJtBgizAL6PFJxVTKNFT8faPOXrjXRhQPCEADar+XWSAl4lvTBpZ10w/Hpq5txuJ2Uz4
	ml8+TdNhww1OsrdrGQ4IyiwtIpgbNtsIAXC2e+mimawaC7xilRCuztpQptk1IVYBVEkdAgn6niq
	isd2MQvuFPMpN/lHcvotg5i40sozNpoOh7J6CBI7cNyIGCfJW5IY9PTHbzmIWyOrTDFU7+UvoKD
	BClOZTw==
X-Received: by 2002:a05:6102:5126:b0:7dd:899f:20ed with SMTP id ada2fe7eead31-7ddc00c19c7mr2345916137.26.1798095220100;
        Wed, 23 Dec 2026 22:53:40 -0800 (PST)
Received: from houminxi ([61.170.225.237])
        by smtp.googlemail.com with ESMTPSA id ada2fe7eead31-7dd9087b5cesm4765236137.3.2026.12.23.22.53.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:53:39 -0800 (PST)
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
Subject: [PATCH net v9 4/4] selftests/net/openvswitch: check that a failed set keeps the features
Date: Thu, 24 Dec 2026 01:52:46 -0500
Message-ID: <20261224065246.3615325-5-houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224065246.3615325-1-houminxi@gmail.com>
References: <20261224065246.3615325-1-houminxi@gmail.com>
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

Add a set-dp command and tests for failed feature sets. The non-recirc
test checks that a rejected set from zero leaves features clear and that
an outdated OVS_DP_CMD_NEW drops them. The recirc test checks rejected
updates from zero and with an existing recirc bit, and skips on
-EOPNOTSUPP.

Enable CONFIG_NET_CLS_ACT, CONFIG_NET_SCHED, and CONFIG_NET_TC_SKB_EXT
in the selftest config fragment so kernels built with it can exercise
the recirc test.

Propagate add-dp and cleanup-registration errors from ovs_add_dp(), and
do not register datapath deletion when add-dp fails. When a test skips
after creating sandboxes, clean up every sandbox and report a test
failure instead of a skip if the cleanup script or directory removal
returns an error. Keep the suite SKIP exit status when only the helper
test can run. Cover these runner behaviors with a host-only helper
test that does not need the openvswitch module.

Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
 .../testing/selftests/net/openvswitch/config  |   3 +
 .../selftests/net/openvswitch/openvswitch.sh  | 497 ++++++++++++++++--
 .../selftests/net/openvswitch/ovs-dpctl.py    |  67 +++
 3 files changed, 537 insertions(+), 30 deletions(-)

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
index 01f1f5660814..96cf9e72ccb2 100755
--- a/tools/testing/selftests/net/openvswitch/openvswitch.sh
+++ b/tools/testing/selftests/net/openvswitch/openvswitch.sh
@@ -24,6 +24,9 @@ tests="
 	nat_connect_v4				ip4-nat-xon: Basic ipv4 tcp connection via NAT
 	nat_related_v4				ip4-nat-related: ICMP related matches work with SNAT
 	netlink_checks				ovsnl: validate netlink attrs and settings
+	runner_helpers				ovs: test runner helper failures
+	dp_features				ovsdp: failed set keeps bits
+	dp_features_recirc			ovsdp: recirc bit survives
 	upcall_interfaces			ovs: test the upcall interfaces
 	tunnel_metadata				ovs: test extraction of tunnel metadata
 	drop_reason				drop: test drop reasons are emitted
@@ -97,22 +100,22 @@ sbx_add () {
 
 	# Create sandbox.
 	local d="$ovs_base"/$1
-	if [ -e $d ]; then
+	if [ -e "$d" ]; then
 		info "removing $d"
-		rm -rf "$d"
+		rm -rf -- "$d"
 	fi
 	mkdir "$d" || return 1
-	ovs_setenv $1
+	ovs_setenv "$1"
 }
 
 ovs_exit_sig() {
-	[ -e ${ovs_dir}/cleanup ] && . "$ovs_dir/cleanup"
+	[ ! -e "${ovs_dir}/cleanup" ] || . "${ovs_dir}/cleanup"
 }
 
 on_exit() {
-	echo "$1" > ${ovs_dir}/cleanup.tmp
-	cat ${ovs_dir}/cleanup >> ${ovs_dir}/cleanup.tmp
-	mv ${ovs_dir}/cleanup.tmp ${ovs_dir}/cleanup
+	echo "$1" > "${ovs_dir}/cleanup.tmp"
+	cat "${ovs_dir}/cleanup" >> "${ovs_dir}/cleanup.tmp"
+	mv "${ovs_dir}/cleanup.tmp" "${ovs_dir}/cleanup"
 }
 
 ovs_setenv() {
@@ -120,7 +123,21 @@ ovs_setenv() {
 
 	ovs_dir=$ovs_base${1:+/$1}; export ovs_dir
 
-	test -e ${ovs_dir}/cleanup || : > ${ovs_dir}/cleanup
+	test -e "${ovs_dir}/cleanup" || : > "${ovs_dir}/cleanup"
+}
+
+ovs_cleanup_sandbox() {
+	local sbx rc=0
+	local -a sandbox_names=()
+
+	IFS=' ' read -r -a sandbox_names <<< "$sbxs"
+	for sbx in "${sandbox_names[@]}"; do
+		ovs_dir="$ovs_base/$sbx"
+		export ovs_dir
+		ovs_exit_sig || rc=1
+		rm -rf -- "$ovs_dir" || rc=1
+	done
+	return "$rc"
 }
 
 ovs_sbx() {
@@ -133,11 +150,21 @@ ovs_sbx() {
 }
 
 ovs_add_dp () {
+	local rc cleanup_rc=0
+	local del_dp_cmd
+
 	info "Adding DP/Bridge IF: sbx:$1 dp:$2 {$3, $4, $5}"
 	sbxname="$1"
 	shift
 	ovs_sbx "$sbxname" python3 $ovs_base/ovs-dpctl.py add-dp $*
-	on_exit "ovs_sbx $sbxname python3 $ovs_base/ovs-dpctl.py del-dp $1;"
+	rc=$?
+	if [ "$rc" -ne 0 ]; then
+		return "$rc"
+	fi
+	del_dp_cmd="ovs_sbx $sbxname python3 $ovs_base/ovs-dpctl.py"
+	del_dp_cmd="$del_dp_cmd del-dp $1;"
+	on_exit "$del_dp_cmd" || cleanup_rc=$?
+	return "$cleanup_rc"
 }
 
 ovs_add_if () {
@@ -310,7 +337,6 @@ test_dec_ttl() {
 		'dec_ttl(le_1())' &>/dev/null
 	if [ $? -ne 0 ]; then
 		info "no support for dec_ttl - skipping"
-		ovs_exit_sig
 		return $ksft_skip
 	fi
 
@@ -595,7 +621,6 @@ test_icmpv6() {
 	    '2' &>/dev/null
 	if [ $? -ne 0 ]; then
 		info "no support for icmpv6 key - skipping"
-		ovs_exit_sig
 		return $ksft_skip
 	fi
 	ovs_del_flows "$t" icmpv6
@@ -849,7 +874,6 @@ test_psample() {
 	'in_port(1),eth(),eth_type(0x0806),arp()' 'psample(group=1)' &> /dev/null
 	if [ $? == 1 ]; then
 		info "no support for psample - skipping"
-		ovs_exit_sig
 		return $ksft_skip
 	fi
 
@@ -953,7 +977,6 @@ test_drop_reason() {
 		'in_port(1),eth(),eth_type(0x0806),arp()' 'drop(10)' 2>/dev/null
 	if [ $? == 1 ]; then
 		info "no support for drop reasons - skipping"
-		ovs_exit_sig
 		return $ksft_skip
 	fi
 
@@ -1262,7 +1285,6 @@ test_sctp_nat_connect_v4 () {
 		&> /dev/null
 	if [ $? == 1 ]; then
 		info "no support for ct/nat actions - skipping"
-		ovs_exit_sig
 		return $ksft_skip
 	fi
 
@@ -1429,6 +1451,399 @@ test_netlink_checks () {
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
+	local einval rc
+
+	sbx_add "$t" || return $?
+	ovs_add_dp "$t" "$dp" ||
+	    { ovs_fail "the datapath was not created"; return 1; }
+
+	info "clear the datapath features before testing failed sets"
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
+test_runner_helpers() (
+	local tmp space_base rc out cleanup_registered registered_cmd on_exit_rc
+	local fail_rm_target fake_cleanup_fail ovs_base
+
+	tmp=$(mktemp -d "${TMPDIR:-/tmp}/ovs-runner.XXXXXX") || return 1
+	trap 'rm -rf -- "$tmp"' EXIT
+
+	info() { :; }
+	rm() {
+		if [ -n "$fail_rm_target" ] &&
+		   [ "$3" = "$fail_rm_target" ]; then
+			return 1
+		fi
+		command rm "$@"
+	}
+	ovs_base="$tmp"
+	on_exit() {
+		cleanup_registered=1
+		registered_cmd="$1"
+		return "$on_exit_rc"
+	}
+
+	ovs_sbx() { return 7; }
+	cleanup_registered=0
+	ovs_add_dp box dp
+	rc=$?
+	[ "$rc" -eq 7 ] && [ "$cleanup_registered" -eq 0 ] || return 1
+
+	ovs_sbx() { return 0; }
+	on_exit_rc=9
+	cleanup_registered=0
+	ovs_add_dp box dp
+	rc=$?
+	[ "$rc" -eq 9 ] && [ "$cleanup_registered" -eq 1 ] || return 1
+
+	on_exit_rc=0
+	cleanup_registered=0
+	ovs_add_dp box dp
+	rc=$?
+	[ "$rc" -eq 0 ] && [ "$cleanup_registered" -eq 1 ] || return 1
+	[ "$registered_cmd" = \
+	    "ovs_sbx box python3 $tmp/ovs-dpctl.py del-dp dp;" ] || return 1
+
+	mkdir "$tmp/box" || return 1
+	printf 'true\n' > "$tmp/box/cleanup" || return 1
+	sbxs="box"
+	ovs_cleanup_sandbox || return 1
+	[ ! -e "$tmp/box" ] || return 1
+
+	mkdir "$tmp/box" || return 1
+	ovs_cleanup_sandbox || return 1
+	[ ! -e "$tmp/box" ] || return 1
+
+	mkdir "$tmp/box" || return 1
+	printf 'true\n' > "$tmp/box/cleanup" || return 1
+	fail_rm_target="$tmp/box"
+	ovs_cleanup_sandbox
+	rc=$?
+	[ "$rc" -ne 0 ] || return 1
+	[ -e "$tmp/box" ] || return 1
+	fail_rm_target=
+	command rm -rf -- "$tmp/box"
+
+	mkdir "$tmp/box" || return 1
+	printf 'false\n' > "$tmp/box/cleanup" || return 1
+	ovs_cleanup_sandbox
+	rc=$?
+	[ "$rc" -ne 0 ] || return 1
+	[ ! -e "$tmp/box" ] || return 1
+
+	mkdir -p "$tmp/box1" "$tmp/box2" || return 1
+	printf 'true\n' > "$tmp/box1/cleanup" || return 1
+	printf 'true\n' > "$tmp/box2/cleanup" || return 1
+	fail_rm_target="$tmp/box1"
+	sbxs="box1 box2"
+	ovs_cleanup_sandbox
+	rc=$?
+	[ "$rc" -ne 0 ] || return 1
+	[ -e "$tmp/box1" ] && [ ! -e "$tmp/box2" ] || return 1
+	fail_rm_target=
+
+	space_base="$tmp/space dir"
+	mkdir -p "$space_base/box" || return 1
+	printf 'touch "%s"\n' "$space_base/ran" > "$space_base/box/cleanup" ||
+	    return 1
+	ovs_base="$space_base"
+	sbxs="box"
+	ovs_cleanup_sandbox || return 1
+	[ -e "$space_base/ran" ] && [ ! -e "$space_base/box" ] || return 1
+
+	# Exercise run_test branches with only external commands stubbed.
+	python3() { return 0; }
+	lsmod() { echo openvswitch; }
+	# Invoked indirectly via eval in run_test.
+	# shellcheck disable=SC2329
+	test_fake_skip() {
+		[ ! -e "$tmp/skipbox" ] || return 99
+		mkdir "$tmp/skipbox" || return 99
+		ovs_base="$tmp"
+		ovs_setenv skipbox || return 99
+		if [ "$fake_cleanup_fail" = yes ]; then
+			printf 'false\n' > "$tmp/skipbox/cleanup" || return 99
+		else
+			printf 'true\n' > "$tmp/skipbox/cleanup" || return 99
+		fi
+		sbxs="skipbox"
+		return "$ksft_skip"
+	}
+	# Invoked indirectly via eval in run_test.
+	# shellcheck disable=SC2329
+	test_fake_fail() {
+		[ ! -e "$tmp/failbox" ] || return 99
+		mkdir "$tmp/failbox" || return 99
+		ovs_base="$tmp"
+		ovs_setenv failbox || return 99
+		printf 'touch "%s"\n' "$tmp/failbox-ran" \
+		    > "$tmp/failbox/cleanup" || return 99
+		sbxs="failbox"
+		return 1
+	}
+
+	out=$(run_test fake_skip "fake skip")
+	rc=$?
+	[ "$rc" -eq "$ksft_skip" ] && [ ! -e "$tmp/skipbox" ] || return 1
+	case "$out" in
+	*"[SKIP]"*) ;;
+	*) return 1 ;;
+	esac
+	case "$out" in
+	*"[FAIL]"*) return 1 ;;
+	*) ;;
+	esac
+
+	fake_cleanup_fail=yes
+	out=$(run_test fake_skip "fake skip")
+	rc=$?
+	[ "$rc" -eq 1 ] && [ ! -e "$tmp/skipbox" ] || return 1
+	case "$out" in
+	*"[FAIL]"*) ;;
+	*) return 1 ;;
+	esac
+	case "$out" in
+	*"[SKIP]"*) return 1 ;;
+	*) ;;
+	esac
+
+	fake_cleanup_fail=
+	fail_rm_target="$tmp/skipbox"
+	out=$(run_test fake_skip "fake skip")
+	rc=$?
+	fail_rm_target=
+	command rm -rf -- "$tmp/skipbox"
+	[ "$rc" -eq 1 ] || return 1
+	case "$out" in
+	*"[FAIL]"*) ;;
+	*) return 1 ;;
+	esac
+	case "$out" in
+	*"[SKIP]"*) return 1 ;;
+	*) ;;
+	esac
+
+	out=$(run_test fake_fail "fake fail")
+	rc=$?
+	[ "$rc" -eq 1 ] && [ ! -e "$tmp/failbox" ] &&
+		[ -e "$tmp/failbox-ran" ] || return 1
+	case "$out" in
+	*"[FAIL]"*) ;;
+	*) return 1 ;;
+	esac
+	case "$out" in
+	*"[SKIP]"*) return 1 ;;
+	*) ;;
+	esac
+
+	mkdir "$tmp/runnerbox" || return 1
+	printf 'touch "%s"\n' "$tmp/runnerbox/ran" > "$tmp/runnerbox/cleanup" ||
+	    return 1
+	out=$(
+		test_runner_helpers() { return 1; }
+		ovs_dir="$tmp/runnerbox"
+		run_test runner_helpers "fake runner fail"
+	)
+	rc=$?
+	[ "$rc" -eq 1 ] && [ -d "$tmp/runnerbox" ] &&
+		[ ! -e "$tmp/runnerbox/ran" ] || return 1
+	case "$out" in
+	*"[FAIL]"*) ;;
+	*) return 1 ;;
+	esac
+	case "$out" in
+	*"[SKIP]"*) return 1 ;;
+	*) ;;
+	esac
+	command rm -rf -- "$tmp/runnerbox"
+
+	# runner_helpers must not change all-kernel-tests-skip exit aggregation.
+	out=$(
+		exitcode="$ksft_skip"
+		all_skipped=true
+		test_runner_helpers() { return 0; }
+		run_test runner_helpers t >/dev/null
+		echo "$exitcode $all_skipped"
+	)
+	[ "$out" = "$ksft_skip true" ] || return 1
+
+	out=$(
+		exitcode=0
+		all_skipped=true
+		test_runner_helpers() { return 0; }
+		run_test runner_helpers t >/dev/null
+		echo "$exitcode $all_skipped"
+	)
+	[ "$out" = "0 true" ] || return 1
+
+	out=$(
+		exitcode=0
+		all_skipped=true
+		test_runner_helpers() { return 1; }
+		run_test runner_helpers t >/dev/null
+		echo "$exitcode $all_skipped"
+	)
+	[ "$out" = "1 false" ] || return 1
+)
+
+test_dp_features_recirc() {
+	local t="test_dp_features_recirc"
+	local dp="dpfeat1"
+	local rc eopnotsupp einval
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
+			return "$ksft_skip"
+		fi
+		ovs_fail "the recirc set failed with $rc"
+		return 1
+	fi
+	ovs_sbx "$t" ovs_dp_features_expect "$dp" 4 \
+	    "the accepted recirc set was not applied" || return 1
+
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 0 ||
+	    { ovs_fail "the recirc feature could not be cleared"; return 1; }
+	ovs_sbx "$t" ovs_dp_features_expect "$dp" 0 \
+	    "the recirc feature was not cleared" || return 1
+
+	info "a rejected set from zero keeps recirc disabled"
+	einval=$(ovs_errno EINVAL) || return 1
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 0xc \
+	    --per-cpu-pids "" &> /dev/null
+	rc=$?
+	[ "$rc" -eq "$einval" ] || {
+		ovs_fail "the failed set from zero returned $rc"
+		return 1
+	}
+	ovs_sbx "$t" ovs_dp_features_expect "$dp" 0 \
+	    "the rejected set enabled recirc sharing" || return 1
+
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 4 ||
+	    { ovs_fail "the recirc feature could not be enabled"; return 1; }
+	info "a rejected set keeps an existing recirc bit"
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 0xc \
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
 
@@ -1602,18 +2017,21 @@ run_test() {
 	tname="$1"
 	tdesc="$2"
 
-	if python3 ovs-dpctl.py -h 2>&1 | \
-	     grep -E "Need to (install|upgrade) the python" >/dev/null 2>&1; then
-		stdbuf -o0 printf "TEST: %-60s  [PYLIB]\n" "${tdesc}"
-		return $ksft_skip
-	fi
+	if [ "$tname" != "runner_helpers" ]; then
+		if python3 ovs-dpctl.py -h 2>&1 | \
+		     grep -E "Need to (install|upgrade) the python" \
+		     >/dev/null 2>&1; then
+			stdbuf -o0 printf "TEST: %-60s  [PYLIB]\n" "${tdesc}"
+			return $ksft_skip
+		fi
 
-	python3 ovs-dpctl.py show >/dev/null 2>&1 || \
-		echo "[DPCTL] show exception."
+		python3 ovs-dpctl.py show >/dev/null 2>&1 || \
+			echo "[DPCTL] show exception."
 
-	if ! lsmod | grep openvswitch >/dev/null 2>&1; then
-		stdbuf -o0 printf "TEST: %-60s  [NOMOD]\n" "${tdesc}"
-		return $ksft_skip
+		if ! lsmod | grep openvswitch >/dev/null 2>&1; then
+			stdbuf -o0 printf "TEST: %-60s  [NOMOD]\n" "${tdesc}"
+			return $ksft_skip
+		fi
 	fi
 
 	printf "TEST: %-60s  [START]\n" "${tname}"
@@ -1625,20 +2043,32 @@ run_test() {
 
 	if [ $ret -eq 0 ]; then
 		printf "TEST: %-60s  [ OK ]\n" "${tdesc}"
-		ovs_exit_sig
-		rm -rf "$ovs_dir"
+		if [ "$tname" != "runner_helpers" ]; then
+			ovs_exit_sig
+			rm -rf "$ovs_dir"
+		fi
 	elif [ $ret -eq 1 ]; then
 		printf "TEST: %-60s  [FAIL]\n" "${tdesc}"
-		if [ "${PAUSE_ON_FAIL}" = "yes" ]; then
+		if [ "$tname" != "runner_helpers" ] &&
+		    [ "${PAUSE_ON_FAIL}" = "yes" ]; then
 			echo
 			echo "Pausing. Logs in $ovs_dir/. Hit enter to continue"
 			read a
 		fi
-		ovs_exit_sig
-		[ "${PAUSE_ON_FAIL}" = "yes" ] || rm -rf "$ovs_dir"
+		if [ "$tname" != "runner_helpers" ]; then
+			ovs_exit_sig
+			[ "${PAUSE_ON_FAIL}" = "yes" ] || rm -rf "$ovs_dir"
+		fi
 		exit 1
 	elif [ $ret -eq $ksft_skip ]; then
-		printf "TEST: %-60s  [SKIP]\n" "${tdesc}"
+		# Capability checks may skip after sbx_add() registered cleanup.
+		# A non-zero cleanup status is a test failure, not a SKIP.
+		if ovs_cleanup_sandbox; then
+			printf "TEST: %-60s  [SKIP]\n" "${tdesc}"
+		else
+			printf "TEST: %-60s  [FAIL]\n" "${tdesc}"
+			ret=1
+		fi
 	elif [ $ret -eq 2 ]; then
 		rm -rf test_${tname}
 		run_test "$1" "$2"
@@ -1647,6 +2077,13 @@ run_test() {
 	return $ret
 	)
 	ret=$?
+	if [ "$1" = "runner_helpers" ]; then
+		if [ $ret -ne 0 ]; then
+			all_skipped=false
+			exitcode=1
+		fi
+		return $ret
+	fi
 	case $ret in
 		0)
 			[ $all_skipped = true ] && [ $exitcode=$ksft_skip ] && exitcode=0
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

