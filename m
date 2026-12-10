Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919492;
	b=47SCBMEcHD/2YW4Bh1LFvANTwxe/OK7X8D3y1vWmTqz1K4rlOk3g0vcSoph6vkFpsTDT
	 egMgwLhX9a2M8F3o7IrC5ZUykRyKI5xpnIoMPznEb9uKwqsYLF6Ll8q0jQcFOh9MuMXuF
	 4Ui9k2lL3dhU/DHHEEhmag3T5kKvjypHjItggg7ivp+AqkdpM42i18Kyd6bHezIDum1Ac
	 3ZwKTCCckPAN5TZghpGkQyxjSm8mOewzHOtDeyCZ4O2offex5tHEebhB9tH+OujKb2ZMR
	 sMGIUJmjHhuKYIHfBTk0BaTKQz7zwiOyHmqzH9nhDU3QiMdvB1FDcnL3j3nGcawGmRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919492;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=ecz0Y4M1u9Z4SuOo4WcTZ0wZZuZDOdFLuuIBbp8IhOY=;
	b=cUV3lehnyy36m4DEZ+DtZHxM50m83JV6Ok4dK83fvH3/KDKMpaeMBWPdBb1EnbFXjLst
	 +z3RBVQRvcy9jBqQuYy/YsZnRGFVEXm1c2DwtiNGo9nG9BCV7iNgqLvvVCsgpubPtqw/x
	 3QTqjAsJMQLoUtedP132nPQWNJLaCHiQoBuAMV5bLl+4XxZTOTWff7tUozeH6wLNp1BEI
	 Y3ACShZT8TQg/7Ws+8WF2kbtxIOJ+tXbQdb7dZzqdQd1NwvutkZXtfz0uHBWZ70hGxgBG
	 NEf4r0D6g02ygAS30xMK7WkJBaK0CSPw/VQodMUXBP2Wit/eRytQvZ3Ietyb/J5fHRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ovn.org;
	spf=pass smtp.mailfrom=fe-bounces.ovn.org;
	dkim=pass header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=NPaYROHa;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=JgUcHTvo;
	arc=none smtp.remote-ip=121.127.44.73
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB346606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB346606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ovn.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.ovn.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=NPaYROHa;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=JgUcHTvo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ovn.org;
 h=Content-Type: MIME-Version: Message-ID: Date: References: In-Reply-To:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=fe-13eddc7e57; t=1796919484;
 bh=ecz0Y4M1u9Z4SuOo4WcTZ0wZZuZDOdFLuuIBbp8IhOY=;
 b=NPaYROHaYAZosl0sO0VwbuZIFqJuAEYY+2sDEZgNJpYJUXX6E8T+SrOfEIiPoyTSvA10ACcjh
 T/WDDp4gPPLK3KLP7FX5tthNTJVoshkfLOieW4F84881RyXn8J/CGEIfdn3OgD0+0P7MPQ948Te
 Jgq76GD/WsHUyIZh2B2kjR8=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Type: MIME-Version: Message-ID: Date: References: In-Reply-To:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=default; t=1796919484; bh=ecz0Y4M1u9Z4SuOo4WcTZ0wZZuZDOdFLuuIBbp8IhOY=;
 b=JgUcHTvoSMuzRGCpA2shwH80DH0V1xm7DzoRDcP7xh4h8LuS2zDW7s30c95ciz4dJkjafMPbO
 +82SltXRzmgRB1KHn+DOStaUgcW+sw2L9edmdDtDbL8ZCZrSkBjzt6AJI9xCjm2KTN1aiQ5Vd73
 hWyMAbz8ot/UIa9rkuMS7VA=
CFBL-Feedback-ID: 6b1ad0bb743f1561de569db4:60dd39b87113c6d3cfc474e66068806c
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b1ad0bb743f1561de569db4
X-Forward-Email-Sender: rfc822; aconole@ovn.org, smtp.forwardemail.net,
 121.127.44.73
X-Forward-Email-Version: 2.19.50
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Aaron Conole <aconole@ovn.org>
To: Minxi Hou via dev <ovs-dev@openvswitch.org>
Cc: netdev@vger.kernel.org,  Minxi Hou <houminxi@gmail.com>,
  aconole@redhat.com,  davem@davemloft.net,  dev@openvswitch.org,
  echaudro@redhat.com,  edumazet@kernel.org,  horms@kernel.org,
  i.maximets@ovn.org,  i.maximets@redhat.com,  jhs@mojatatu.com,
  kuba@kernel.org,  linux-kselftest@vger.kernel.org,  matttbe@kernel.org,
  netdev-bot+sashiko@kernel.org,  pabeni@redhat.com,  shuah@kernel.org,
  stable@vger.kernel.org,  willemb@google.com
Subject: Re: [ovs-dev] [PATCH net v7 3/3] selftests/net/openvswitch: check
 that a failed set keeps the features
In-Reply-To: <20261127173039.ovs-features-v7-4-houminxi@gmail.com> (Minxi Hou
	via dev's message of "Fri, 27 Nov 2026 12:43:15 -0500")
References: <20261127173039.ovs-features-v7-1-houminxi@gmail.com>
	<20261127173039.ovs-features-v7-4-houminxi@gmail.com>
Date: Thu, 10 Dec 2026 11:18:00 -0500
Message-ID: <87pkv99kjr.fsf@bytheb.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Minxi Hou via dev <ovs-dev@openvswitch.org> writes:

> Add a set-dp command to ovs-dpctl for the kernel's datapath SET command,
> and two tests that use it.
>
> The first test clears the features of a fresh datapath, sets the dispatch
> bit with a valid pid list, and clears them again. It then sends a set that
> would set that bit with an empty per-cpu-pids. The request has to fail
> with EINVAL, and the datapath has to keep reporting the features it had,
> which a kernel that records them before the change reads as 0x8 instead of
> 0x0. A second request sends OVS_DP_CMD_NEW for that name from an outdated
> client, which makes the kernel drop the features, and a further set has
> to work.

This is a narration of the exact test case step-by-step.  Just write:

"The first test checks that a set with an empty per-cpu-pids is rejected
with EINVAL and leaves the features untouched, and that an outdated
client's OVS_DP_CMD_NEW still drops them while the datapath keeps
accepting sets."

> The second test covers the recirc bit. It sets that bit on a fresh datapath
> and sends a set that would set the dispatch bit with an empty per-cpu-pids.
> The rejected request has to leave the recirc bit in place. A kernel that
> records the features first reads 0x8 there instead of 0x4. A datapath
> holds that bit only when the tc skb extension is compiled in, so the test
> prints the reason and skips when the kernel answers EOPNOTSUPP, and any
> other failure of that request fails the test. CONFIG_NET_TC_SKB_EXT
> depends on CONFIG_NET_CLS_ACT and both sit under CONFIG_NET_SCHED, so the
> selftest config fragment selects all three.

Same as above, maybe this can be shrunk as well like:

"The second test repeats the rejected set with the recirc bit field,
which must stay in place as well.  The kernel only accepts that bit when
CONFIG_NET_TC_SKB_EXT is enabled, so the test skips on -EOPNOTSUPP and
fails on any other error."

Not sure that we need to worry about mentioning the CONFIG_ stuff.

> The reference count itself is not visible from user space, so the steps
> that use an outdated client only show that those paths run and that a
> datapath keeps working across them.
>
> set-dp sends the features it is given. When --features is left out it
> sends the features the datapath reports, and it refuses to send the
> request when the datapath reports none. A pid list that is not a list of
> numbers is reported as such, and empty entries are dropped.
>

The following 2 paragraphs are already explained in code.  Drop them.

> A failing run deletes debug.log, and ovs_sbx sends a command's stdout into
> that same file, so the tests report a failure reason on stderr. stderr
> still reaches the test runner from inside ovs_sbx, and unlike a duplicated
> stdout it is not a second handle on the runner's pipe. The daemons the
> suite starts outlive the script, and one that inherits such a handle keeps
> the pipe open after the script exits, which leaves the run hanging until
> the harness times out.
>
> Every step that can fail says why it did. A datapath that cannot be read
> is reported as that rather than as a feature mismatch: ovs-dpctl prints a
> missing datapath and exits 0, and it leaves the features line out when the
> kernel does not report them, so the check reads both cases from the output.
> ovs_add_dp() registers the cleanup command before it returns, which used to
> make it return the status of that registration rather than the status of
> the add-dp it ran; it now keeps that status and returns it, so a datapath
> that was never created is reported as such.
>
> Signed-off-by: Minxi Hou <houminxi@gmail.com>
> ---
>
> v7: two fixes from review and CI.
>
> ovs_add_dp() ran add-dp and then registered the cleanup command, so the
> function returned the status of that registration. A datapath that was
> never created therefore surfaced as "the datapath features could not be
> cleared". It now keeps add-dp's status and returns it, and both tests say
> when the datapath was not created. Sashiko.
>
> The prints added here used percent formatting, which ruff counts as new
> errors in this file. They use f-strings now.
>
>  .../testing/selftests/net/openvswitch/config  |   3 +
>  .../selftests/net/openvswitch/openvswitch.sh  | 201 ++++++++++++++++++
>  .../selftests/net/openvswitch/ovs-dpctl.py    |  74 +++++++
>  3 files changed, 278 insertions(+)
>
> diff --git a/tools/testing/selftests/net/openvswitch/config b/tools/testing/selftests/net/openvswitch/config
> index 15685d242813..38fa1477b7cd 100644
> --- a/tools/testing/selftests/net/openvswitch/config
> +++ b/tools/testing/selftests/net/openvswitch/config
> @@ -2,10 +2,13 @@ CONFIG_GENEVE=m
>  CONFIG_INET_DIAG=y
>  CONFIG_IP_SCTP=y
>  CONFIG_IPV6=y
> +CONFIG_NET_CLS_ACT=y
>  CONFIG_NETFILTER=y
>  CONFIG_NETFILTER_ADVANCED=y
>  CONFIG_NET_IPGRE=m
>  CONFIG_NET_IPGRE_DEMUX=m
> +CONFIG_NET_SCHED=y
> +CONFIG_NET_TC_SKB_EXT=y
>  CONFIG_NF_CONNTRACK=m
>  CONFIG_NF_CONNTRACK_OVS=y
>  CONFIG_NF_CT_PROTO_SCTP=y
> diff --git a/tools/testing/selftests/net/openvswitch/openvswitch.sh b/tools/testing/selftests/net/openvswitch/openvswitch.sh
> index 21444657a040..0006546f15b4 100755
> --- a/tools/testing/selftests/net/openvswitch/openvswitch.sh
> +++ b/tools/testing/selftests/net/openvswitch/openvswitch.sh
> @@ -24,6 +24,8 @@ tests="
>  	nat_connect_v4				ip4-nat-xon: Basic ipv4 tcp connection via NAT
>  	nat_related_v4				ip4-nat-related: ICMP related matches work with SNAT
>  	netlink_checks				ovsnl: validate netlink attrs and settings
> +	dp_features				ovsdp: failed set keeps bits
> +	dp_features_recirc			ovsdp: recirc bit survives
>  	upcall_interfaces			ovs: test the upcall interfaces
>  	tunnel_metadata				ovs: test extraction of tunnel metadata
>  	drop_reason				drop: test drop reasons are emitted
> @@ -115,11 +117,15 @@ ovs_sbx() {
>  }
>  
>  ovs_add_dp () {
> +	local rc
> +
>  	info "Adding DP/Bridge IF: sbx:$1 dp:$2 {$3, $4, $5}"
>  	sbxname="$1"
>  	shift
>  	ovs_sbx "$sbxname" python3 $ovs_base/ovs-dpctl.py add-dp $*
> +	rc=$?
>  	on_exit "ovs_sbx $sbxname python3 $ovs_base/ovs-dpctl.py del-dp $1;"
> +	return $rc

Technically, this could be its own commit from what I can tell, but
maybe its okay in this case since we add some additional failure
associated case.  The commit message buries this a bit behind a giant
wall of text.  I think it's okay to say that we propagate it because the
new tests actually care about the return value now, but you need to call
that out.

>  }
>  
>  ovs_add_if () {
> @@ -1409,6 +1415,201 @@ test_netlink_checks () {
>  	return 0
>  }
>  
> +ovs_dp_features_set() {
> +	python3 "$ovs_base"/ovs-dpctl.py set-dp "$@"
> +}
> +
> +ovs_dp_features_check() {

This feels like it can just be folded into ovs_dp_features_expect

> +	local out
> +
> +	# A datapath that cannot be read and a datapath that reports other
> +	# features are different faults, so they return different statuses.
> +	# ovs-dpctl prints a missing datapath instead of failing, and it leaves
> +	# the features line out when the kernel does not report them, so both
> +	# have to be recognised in the output. It prints the value with %X, so
> +	# convert before comparing.

The above comment is not needed.

> +	out=$(python3 "$ovs_base"/ovs-dpctl.py show "$1") || {
> +		printf '# could not run ovs-dpctl show %s\n' "$1" >&2
> +		return 2
> +	}
> +	case $out in
> +	*"No DP found"*)
> +		printf '# the datapath %s does not exist\n' "$1" >&2
> +		return 2
> +		;;
> +	*"features: 0x"*) ;;
> +	*)
> +		printf '# the datapath %s reports no features\n' "$1" >&2
> +		return 2
> +		;;
> +	esac

Shouldn't the above be ovs_fail "...." calls?  Also, as far as I can
tell, nothing cares about the return value being '2'.

> +	printf '%s\n' "$out" |
> +		grep -q "features: 0x$(printf '%X' "$2")\$"
> +}
> +
> +# info() writes debug.log, and a failing run deletes that file, so a FAIL
> +# would reach CI with no reason. ovs_sbx sends a command's stdout to that
> +# file too, which is why this writes to stderr: it is the one stream that
> +# still reaches the test runner from inside ovs_sbx. Do not duplicate stdout
> +# for this. The suite spawns daemons that outlive the script, and a second
> +# handle on the runner's pipe keeps it open after the script exits, which is
> +# a run that never finishes.

The above comment is also not needed.

> +ovs_fail() {
> +	printf '# %s\n' "$*" >&2
> +	return 1
> +}
> +
> +ovs_dp_features_expect() {
> +	local rc
> +
> +	ovs_dp_features_check "$1" "$2"
> +	rc=$?
> +	if [ "$rc" -ne 0 ]; then
> +		# The check already said why it could not answer; this adds the
> +		# expectation that was not met.

Snip this comment

> +		ovs_fail "$3"
> +		return 1
> +	fi
> +	return 0
> +}
> +
> +# EOPNOTSUPP is not in the base errno list and its number differs by
> +# architecture, so ask python instead of hard-coding one.
> +ovs_errno() {
> +	local n
> +
> +	n=$(python3 -c "import errno; print(errno.$1)" 2>/dev/null)
> +	if [ -z "$n" ]; then
> +		printf '# could not read errno.%s from python\n' "$1" >&2
> +		return 1
> +	fi
> +	printf '%s\n' "$n"
> +}
> +
> +# dp_features test
> +# - a set with the dispatch bit and pids is accepted and reported back
> +# - a set with an empty per-cpu-pids is rejected with EINVAL and leaves
> +#   the features as they were
> +# - an outdated new request drops the features, and sets work afterwards
> +test_dp_features() {
> +	local t="test_dp_features"
> +	local dp="dpfeat0"
> +
> +	sbx_add "$t" || return $?
> +	ovs_add_dp "$t" "$dp" ||
> +	    { ovs_fail "the datapath was not created"; return 1; }
> +
> +	info "clear the datapath features"
> +	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 0 ||
> +	    { ovs_fail "the datapath features could not be cleared"; return 1; }
> +	ovs_sbx "$t" ovs_dp_features_expect "$dp" 0 \
> +	    "features were not cleared" || return 1
> +
> +	# 8 is OVS_DP_F_DISPATCH_UPCALL_PER_CPU, the bit that makes the
> +	# kernel read per-cpu-pids.
> +	info "a set with the dispatch bit and pids is accepted"
> +	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 8 \
> +	    --per-cpu-pids 1,2 ||
> +	    { ovs_fail "the set with dispatch and pids failed"; return 1; }
> +	ovs_sbx "$t" ovs_dp_features_expect "$dp" 8 \
> +	    "the accepted set was not applied" || return 1
> +
> +	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 0 ||
> +	    { ovs_fail "the features could not be cleared"; return 1; }
> +
> +	# ovs-dpctl sends the empty list as an attribute with no payload,
> +	# which is what the kernel rejects.
> +	info "a set with an empty per-cpu-pids is rejected"
> +	einval=$(ovs_errno EINVAL) || return 1
> +	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 8 \
> +	    --per-cpu-pids "" &> /dev/null
> +	rc=$?
> +	[ "$rc" -eq "$einval" ] || {
> +		ovs_fail "the empty per-cpu-pids set failed with $rc"
> +		return 1
> +	}
> +
> +	info "the rejected set keeps the features it had"
> +	ovs_sbx "$t" ovs_dp_features_expect "$dp" 0 \
> +	    "the rejected set changed the features" || return 1
> +
> +	# An outdated client that asks for an existing datapath again makes
> +	# the kernel drop its features. The datapath keeps working.
> +	info "an outdated new request drops the features"
> +	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 8 ||
> +	    { ovs_fail "the datapath rejected the dispatch bit"; return 1; }
> +	ovs_sbx "$t" python3 "$ovs_base"/ovs-dpctl.py add-dp "$dp" -V 1:0 || {
> +		ovs_fail "the outdated add request did not run"
> +		return 1
> +	}
> +	ovs_sbx "$t" ovs_dp_features_expect "$dp" 0 \
> +	    "the outdated new request did not drop the features" || return 1
> +	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 8 || {
> +		ovs_fail "the datapath stopped accepting sets"
> +		return 1
> +	}
> +	ovs_sbx "$t" ovs_dp_features_expect "$dp" 8 \
> +	    "the reset datapath took no features" || return 1
> +
> +	return 0
> +}
> +
> +# dp_features_recirc test
> +# - a datapath that holds the recirc bit keeps it across a rejected set
> +# - an outdated new request drops the features
> +# - the bit needs CONFIG_NET_TC_SKB_EXT, so the test skips without it
> +test_dp_features_recirc() {
> +	local t="test_dp_features_recirc"
> +	local dp="dpfeat1"
> +
> +	sbx_add "$t" || return $?
> +	ovs_add_dp "$t" "$dp" ||
> +	    { ovs_fail "the datapath was not created"; return 1; }
> +
> +	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 0 ||
> +	    { ovs_fail "the datapath features could not be cleared"; return 1; }
> +
> +	# 4 is OVS_DP_F_TC_RECIRC_SHARING. The kernel takes the bit only when
> +	# the tc skb extension is compiled in.
> +	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 4 &> /dev/null
> +	rc=$?
> +	if [ "$rc" -ne 0 ]; then
> +		eopnotsupp=$(ovs_errno EOPNOTSUPP) || return 1
> +		if [ "$rc" -eq "$eopnotsupp" ]; then
> +			# info() only writes debug.log, which CI does not keep.
> +			printf '# no tc skb extension, skipping recirc\n' >&2
> +			ovs_exit_sig
> +			return "$ksft_skip"
> +		fi
> +		ovs_fail "the recirc set failed with $rc"
> +		return 1
> +	fi
> +	ovs_sbx "$t" ovs_dp_features_expect "$dp" 4 \
> +	    "the accepted recirc set was not applied" || return 1
> +
> +	info "the rejected set keeps the recirc bit"
> +	einval=$(ovs_errno EINVAL) || return 1
> +	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 8 \
> +	    --per-cpu-pids "" &> /dev/null
> +	rc=$?
> +	[ "$rc" -eq "$einval" ] || {
> +		ovs_fail "the rejected set failed with $rc"
> +		return 1
> +	}
> +	ovs_sbx "$t" ovs_dp_features_expect "$dp" 4 \
> +	    "the rejected set dropped the recirc bit" || return 1
> +
> +	info "an outdated new request drops the features"
> +	ovs_sbx "$t" python3 "$ovs_base"/ovs-dpctl.py add-dp "$dp" -V 1:0 || {
> +		ovs_fail "the outdated add request did not run"
> +		return 1
> +	}
> +	ovs_sbx "$t" ovs_dp_features_expect "$dp" 0 \
> +	    "the outdated new request did not drop the features" || return 1
> +
> +	return 0
> +}
> +
>  test_upcall_interfaces() {
>  	sbx_add "test_upcall_interfaces" || return 1
>  
> diff --git a/tools/testing/selftests/net/openvswitch/ovs-dpctl.py b/tools/testing/selftests/net/openvswitch/ovs-dpctl.py
> index 1615843c225e..a65fd4e194e7 100644
> --- a/tools/testing/selftests/net/openvswitch/ovs-dpctl.py
> +++ b/tools/testing/selftests/net/openvswitch/ovs-dpctl.py
> @@ -2301,6 +2301,25 @@ class OvsDatapath(GenericNetlinkSocket):
>  
>          return reply
>  
> +    def set(self, dpname, ifindex=0, features=None, per_cpu_pids=None):
> +        """ Send OVS_DP_CMD_SET for a datapath. """
> +        msg = OvsDatapath.dp_cmd_msg()
> +        msg["cmd"] = OVS_DP_CMD_SET
> +        msg["version"] = OVS_DATAPATH_VERSION
> +        msg["reserved"] = 0
> +        msg["dpifindex"] = ifindex
> +        msg["attrs"].append(["OVS_DP_ATTR_NAME", dpname])
> +        if features is not None:
> +            msg["attrs"].append(["OVS_DP_ATTR_USER_FEATURES", features])
> +        if per_cpu_pids is not None:
> +            msg["attrs"].append(["OVS_DP_ATTR_PER_CPU_PIDS", per_cpu_pids])
> +
> +        reply = self.nlm_request(
> +            msg, msg_type=self.prid, msg_flags=NLM_F_REQUEST | NLM_F_ACK
> +        )
> +
> +        return reply[0]
> +
>      def create(
>          self, dpname, shouldUpcall=False, versionStr=None, p=OvsPacket()
>      ):
> @@ -2961,6 +2980,26 @@ def main(argv):
>      deldpcmd = subparsers.add_parser("del-dp")
>      deldpcmd.add_argument("deldp", help="Datapath Name")
>  
> +    setdpcmd = subparsers.add_parser("set-dp")
> +    setdpcmd.add_argument("setdp", help="Datapath Name")
> +    setdpcmd.add_argument(
> +        "-f",
> +        "--features",
> +        type=lambda x: int(x, 0),
> +        default=None,
> +        help="Datapath user features, defaults to the current value",
> +    )
> +    setdpcmd.add_argument(
> +        "-p",
> +        "--per-cpu-pids",
> +        type=str,
> +        default=None,
> +        help=(
> +            "Comma separated upcall pids; an empty string sends an empty "
> +            "attribute"
> +        ),
> +    )
> +
>      addifcmd = subparsers.add_parser("add-if")
>      addifcmd.add_argument("dpname", help="Datapath Name")
>      addifcmd.add_argument("addif", help="Interface name for adding")
> @@ -3057,6 +3096,41 @@ def main(argv):
>              ovspk.upcall_handler(ovsflow)
>      elif hasattr(args, "deldp"):
>          ovsdp.destroy(args.deldp)
> +    elif hasattr(args, "setdp"):
> +        rep = ovsdp.info(args.setdp, 0)
> +        if rep is None:
> +            print(f"DP '{args.setdp}' not found.")
> +            return 1
> +        pids = None
> +        if args.per_cpu_pids is not None:
> +            # Empty entries are typos in a list the user did write, so drop
> +            # them. An empty string leaves pids as [] and not None, which
> +            # set() sends as an attribute with no payload. The kernel reads
> +            # that attribute only when the same request also sets
> +            # OVS_DP_F_DISPATCH_UPCALL_PER_CPU, and ovs_dp_set_upcall_portids()
> +            # rejects it with EINVAL when its length is zero or not a multiple
> +            # of four; the selftest sends the empty one and expects that.

This comment seems overly verbose.

> +            try:
> +                pids = [int(x) for x in args.per_cpu_pids.split(",")
> +                        if x != ""]
> +            except ValueError:
> +                print(f"invalid per-cpu-pids: {args.per_cpu_pids}")
> +                return 1
> +        features = args.features
> +        if features is None:
> +            features = rep.get_attr("OVS_DP_ATTR_USER_FEATURES")
> +            if features is None:
> +                print(f"DP '{args.setdp}' does not report its features")
> +                return 1
> +        try:
> +            ovsdp.set(args.setdp, rep["dpifindex"], features, pids)
> +        except NetlinkError as ne:
> +            # args is (code, message) for the errors pyroute2 raises; anything
> +            # else is still worth printing rather than raising IndexError here.
> +            msg = ne.args[1] if len(ne.args) > 1 else str(ne)
> +            print(f"set failed: {msg}")
> +            return ne.code if ne.code > 0 else 1
> +        print(f"DP '{args.setdp}' updated")
>      elif hasattr(args, "addif"):
>          rep = ovsdp.info(args.dpname, 0)
>          if rep is None:
