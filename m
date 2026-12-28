Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440797;
	b=mtBndtjyETLmWMRDlZLjf8eT0wu1QwtNk+oMCBWuBxz20t0RWZ8kqfMZf3IcaSo5q8Y5
	 U2H0nG7iDrjwkE+XtvxUCcoPvGssVnyJ95Sqf8x+oOQE5GwlJnaOdifySSTb207QrielV
	 OzZ5nGIN+L/6kvmKZR7YHdM7zcK0+m4UPCTteEb9uyGPNeclyFkjxK6wbUFO5HKZ5rL0H
	 wYEyMZpXJL3ONnXMHo2/G74caIzP8sVMyRWlUulCRDN+UzpeEN6pnoj+xHcfrOh5L6zSA
	 wOYdm1PvOOxa1PbzwbfZFAGTRYeoSS8kASTzQ7qbshEQ/+McT38/m8VxpeDHr50PTuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440797;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vxWXzoxhXLIoyUqno6qezwIuMmazUL06vizPEaK/R5Y=;
	b=hpsqWTPnrVPp63dOu4BLK8VsQq5p48hq2FDWgdcm3xKSSBNx461fQGvVuB88KgsbpdHm
	 uJQ7c92dF0lQSFLF5MZiA6asp6TA9/4/ooQMTxX+oAEJRXzA01r1aGzY5beBpIPSfC6/2
	 zx/epJz6aMSrY4EG0zFaIPUwYnf5Uwe3Gr/pUG6sTgE3kif/pK66cp1+6dk5a2HwZDVEO
	 sUKxoLXARXyKtdQo6t8UWutsYG9sao0YZqUI6+YJb+h+Z9SuHgcUiNns+b2GLh2PsbUmr
	 WGGm/uWwHSdSVs8Wr8VTRLvS3G8gQC+mUo/Vv8LMhfmA2tjKxVimk92tGfCkhURP69g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yb55mNI+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C796B606A685;
	Mon, 28 Dec 2026 06:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yb55mNI+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05B611F000DA;
	Mon, 28 Dec 2026 06:53:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798440797;
	bh=vxWXzoxhXLIoyUqno6qezwIuMmazUL06vizPEaK/R5Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Yb55mNI+/yQyTiZrf7TuJgwfpZw0HtJOmMNGtyCQ6sZHPK+v7ytaW9MFxhPJoVZJe
	 oki+ignzapw2k1jRMJ5dn8O9W6AZ4dBC5kbDV4kehCxQ9ULsvTMFbjdbtkp15xJTKp
	 lQEeqwcQ7miXWDZkoRQ9x5v/qr61BtYNnxZvEYKEfCr1PoiAEqUC92LVhjUy3A7jCE
	 9fWH9+e5FnmgkepaBUxHH9fJtNeqmjRpgfJB6ZoDjRH/+B+5gxjZYNRun9dzA/j8Es
	 fQJtGDHJd6v+UPDabjuJR9geK56+G2hYYIEVNEDs2OeLh6qHTjl1YsdFwNgR5X1rkg
	 afgwiG+LIsIAA==
Subject: Re: [PATCH net v9 4/4] selftests/net/openvswitch: check that a failed
 set keeps the features
From: netdev-bot+sashiko@kernel.org
To: houminxi@gmail.com
Cc: netdev@vger.kernel.org, aconole@ovn.org, davem@davemloft.net,
 dev@openvswitch.org, echaudron@ovn.org, edumazet@kernel.org, horms@kernel.org,
 i.maximets@ovn.org, i.maximets@redhat.com, jesse@nicira.com, jhs@mojatatu.com,
 kuba@kernel.org, linux-kselftest@vger.kernel.org, matttbe@kernel.org,
 pabeni@redhat.com, paulb@nvidia.com, shuah@kernel.org, stable@vger.kernel.org,
 tgraf@suug.ch, willemb@google.com, zoltan.kiss@citrix.com
Date: Mon, 28 Dec 2026 06:53:15 +0000
Message-ID: <179844079553.179043.18311592202089471418@kernel.org>
In-Reply-To: <20261224065246.3615325-5-houminxi@gmail.com>
References: <20261224065246.3615325-5-houminxi@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 11 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 6 (3) · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Running openvswitch.sh with the documented `-p` (pause on
  failure) option makes test_runner_helpers() block on an invisible…
- [Medium] ovs_cleanup_sandbox() sees only the exit status of the last
  command in the sourced cleanup script.
- [Medium] ovs_add_dp() still registers deletion of a datapath it did not
  create.
- [Medium] The new path in run_test() that turns a skip into a [FAIL]
  bypasses the `-p` pause-on-failure handling.
- [Medium] on_exit() returns only the status of its final `mv`, so
  ovs_add_dp() can report success when writing the cleanup entry failed.
- [Medium] ovs_add_dp() leaks the kernel datapath when cleanup
  registration fails.
- [Low] The dp_features test is labelled "ovsdp: failed set keeps bits",
  but test_dp_features() issues its only rejected OVS_DP_CMD_SET while…
- [Low] The patch bundles several independent logical changes under a
  subject that describes only the feature test.
- [Low] The new set-dp PID parser in ovs-dpctl.py main() silently drops
  empty components from non-empty lists.
- [Low] selftests/net/openvswitch: test_runner_helpers() couples to
  run_test()
- [Low] selftests/net/openvswitch: wrong feature mask in
  test_dp_features_recirc()

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but default
  datapath creation in OvsDatapath.create() fails on a single-CPU system.
- [Medium] This problem wasn't introduced by this patch, but run_test()
  skips every kernel-dependent test when Open vSwitch is built into the…
- [Medium] This problem wasn't introduced by this patch, but run_test()
  ignores cleanup failures after a successful test.

--

selftests/net/openvswitch: check that a failed set keeps the features

This patch adds a set-dp command to ovs-dpctl.py and two tests that check
datapath user features after rejected OVS_DP_CMD_SET requests. It also
propagates errors from ovs_add_dp(), cleans up sandboxes when a test skips,
and adds a host-only test for the shell runner helpers. The selftest config
fragment gains the options needed for the recirc test.

> selftests/net/openvswitch: check that a failed set keeps the features

[ ... ]

> Propagate add-dp and cleanup-registration errors from ovs_add_dp(), and
> do not register datapath deletion when add-dp fails. When a test skips
> after creating sandboxes, clean up every sandbox and report a test
> failure instead of a skip if the cleanup script or directory removal
> returns an error.

[Severity: Low]
This isn't a bug, but could the runner changes be split into a separate
preparatory patch? The subject only describes the feature test.

In openvswitch.sh, the patch also changes the return semantics of
ovs_add_dp() for nearly every test, moves skip cleanup into run_test(), turns
some skips into failures, special-cases the exit code aggregation, and adds
test_runner_helpers(), which is larger than the feature tests.

Documentation/process/submitting-patches.rst asks to "Separate each logical
change into a separate patch."

As posted, anyone taking this regression test alongside the Cc: stable commit
"net: openvswitch: do not record user features when the change fails" also
has to take the runner rework.

> diff --git a/tools/testing/selftests/net/openvswitch/openvswitch.sh b/tools/testing/selftests/net/openvswitch/openvswitch.sh
> index 01f1f56608147..96cf9e72ccb2f 100755
> --- a/tools/testing/selftests/net/openvswitch/openvswitch.sh
> +++ b/tools/testing/selftests/net/openvswitch/openvswitch.sh
> @@ -24,6 +24,9 @@ tests="
>  	nat_connect_v4				ip4-nat-xon: Basic ipv4 tcp connection via NAT
>  	nat_related_v4				ip4-nat-related: ICMP related matches work with SNAT
>  	netlink_checks				ovsnl: validate netlink attrs and settings
> +	runner_helpers				ovs: test runner helper failures
> +	dp_features				ovsdp: failed set keeps bits

[Severity: Low]
Is this label accurate for test_dp_features()? The only rejected set in that
test is sent while user_features is already 0:

    ovs_dp_features_set "$dp" --features 0
    ovs_dp_features_set "$dp" --features 8 --per-cpu-pids ""   (rejected)
    ovs_dp_features_expect "$dp" 0

No bit is set before the failing request, so a kernel that cleared
user_features on the error path in ovs_dp_change() would still pass.

The only check with an existing bit is in test_dp_features_recirc(), which
skips when CONFIG_NET_TC_SKB_EXT is off.

Would starting from OVS_DP_F_UNALIGNED (1) and sending a rejected 0x9 cover
the existing-bit case without the tc extension?

> +	dp_features_recirc			ovsdp: recirc bit survives

[ ... ]

> @@ -97,22 +100,22 @@ sbx_add () {

[ ... ]

>  on_exit() {
> -	echo "$1" > ${ovs_dir}/cleanup.tmp
> -	cat ${ovs_dir}/cleanup >> ${ovs_dir}/cleanup.tmp
> -	mv ${ovs_dir}/cleanup.tmp ${ovs_dir}/cleanup
> +	echo "$1" > "${ovs_dir}/cleanup.tmp"
> +	cat "${ovs_dir}/cleanup" >> "${ovs_dir}/cleanup.tmp"
> +	mv "${ovs_dir}/cleanup.tmp" "${ovs_dir}/cleanup"
>  }

[Severity: Medium]
Can on_exit() return 0 when the cleanup entry was not written? The commit
message says cleanup-registration errors are propagated from ovs_add_dp(),
but on_exit() only returns the status of the final mv.

If the echo or cat fails with ENOSPC on a full filesystem, the error is
ignored. The mv can still succeed and replace the existing cleanup file with
an empty or truncated one, which also loses entries registered earlier.

ovs_add_dp() then returns 0, and the datapath and any previously registered
resources are left behind after the test.

test_runner_helpers() replaces on_exit() with a stub, so this path is not
exercised there.

Should the three commands be chained so that a failed write is returned and
the old file is kept?

[ ... ]

> +ovs_cleanup_sandbox() {
> +	local sbx rc=0
> +	local -a sandbox_names=()
> +
> +	IFS=' ' read -r -a sandbox_names <<< "$sbxs"
> +	for sbx in "${sandbox_names[@]}"; do
> +		ovs_dir="$ovs_base/$sbx"
> +		export ovs_dir
> +		ovs_exit_sig || rc=1

[Severity: Medium]
Does this catch failures from anything other than the last cleanup command?
ovs_exit_sig() sources the cleanup file, so its status is that of the final
line only.

on_exit() prepends entries, so the first registered command runs last. In
test_dec_ttl(), for example, ovs_add_dp() registers first and the file ends
with del-dp:

    ovs_sbx $1 ip link del $4 >/dev/null 2>&1
    ovs_sbx $1 ovs_cleanup_netns $3; ovs_sbx $1 ip netns del $3
    ovs_sbx $sbxname python3 $ovs_base/ovs-dpctl.py del-dp $1;

destroy() in ovs-dpctl.py also turns ENODEV into success, so the last line
nearly always returns 0.

If ip netns del or ip link del fails and del-dp succeeds, rc stays 0 and
run_test() prints [SKIP] with the namespace or link still present. A later
test that reuses names such as client and server can then fail at ip netns
add.

The commit message says a cleanup script error is reported as a test failure.
Should each command's status be accumulated instead?

The failing script in test_runner_helpers() is a single false line, so it
doesn't show this. A false followed by true would.

> +		rm -rf -- "$ovs_dir" || rc=1
> +	done
> +	return "$rc"
>  }

[ ... ]

> @@ -133,11 +150,21 @@ ovs_sbx() {
>  }
>  
>  ovs_add_dp () {
> +	local rc cleanup_rc=0
> +	local del_dp_cmd
> +
>  	info "Adding DP/Bridge IF: sbx:$1 dp:$2 {$3, $4, $5}"
>  	sbxname="$1"
>  	shift
>  	ovs_sbx "$sbxname" python3 $ovs_base/ovs-dpctl.py add-dp $*
> -	on_exit "ovs_sbx $sbxname python3 $ovs_base/ovs-dpctl.py del-dp $1;"
> +	rc=$?
> +	if [ "$rc" -ne 0 ]; then
> +		return "$rc"
> +	fi

[Severity: Low]
Does this step test what its messages describe? The datapath has
OVS_DP_F_TC_RECIRC_SHARING (0x4) set, and the rejected request is 0xc,
which is 0x4 plus OVS_DP_F_DISPATCH_UPCALL_PER_CPU (0x8). The request
never asks for the recirc bit to be cleared.

On a kernel where ovs_dp_change() stores the new features before
ovs_dp_set_upcall_portids() fails, user_features would end up as 0xc.
The check for 4 would still fail, but because the dispatch bit was
added, while the message says "the rejected set dropped the recirc bit".

The case that is not covered is a rejected change from 0x4 to 0x8. There
the same bug would clear the recirc bit and return before
tc_skb_ext_tc_disable() is called, leaving the tc extension enabled with
no datapath flag to account for it. That is the opposite direction from
the 0 to 0xc case tested just above.

Should this step send --features 8 with the empty --per-cpu-pids, either
instead of 0xc or in addition to it?

Named variables for the feature bits, instead of 4, 8 and 0xc, would also
make it easier to see which bits each step is meant to change.

[Severity: Medium]
What happens here when the datapath already exists? The commit message says
deletion is not registered when add-dp fails, but EEXIST does not produce a
non-zero exit status.

OvsDatapath.create() in ovs-dpctl.py swallows the error:

        except NetlinkError as ne:
            if ne.code == errno.EEXIST:
                reply = None

main() then prints "DP '%s' already exists" and returns 0, so ovs_add_dp()
registers del-dp for a datapath it did not create.

test_dp_features() and test_dp_features_recirc() use the fixed names dpfeat0
and dpfeat1. If one was left by an interrupted run, or belongs to something
else on the host, the test changes its features and then deletes it.

EEXIST can't simply be made fatal, because test_netlink_checks() and the new
outdated add-dp steps rely on exit status 0 for it. Could add-dp return a
result that lets ovs_add_dp() tell the two cases apart?

> +	del_dp_cmd="ovs_sbx $sbxname python3 $ovs_base/ovs-dpctl.py"
> +	del_dp_cmd="$del_dp_cmd del-dp $1;"
> +	on_exit "$del_dp_cmd" || cleanup_rc=$?
> +	return "$cleanup_rc"
>  }

[Severity: Medium]
Does this leak the kernel datapath when on_exit() fails? At this point add-dp
has succeeded, but ovs_add_dp() returns the on_exit() error without deleting
the datapath.

The caller then returns 1, and run_test() sources a cleanup file that has no
del-dp entry. The datapath outlives the test, and a later run sees it as
"already exists" with exit status 0.

test_runner_helpers() covers this path with on_exit_rc=9, but only checks the
return code.

There is a related case with the new early return above. If add-dp exits
non-zero after the kernel has created the datapath, for example because
python cannot flush its output to a full debug.log, deletion is no longer
registered. The old code always registered it.

Could deletion be registered before add-dp, or del-dp be called directly when
registration fails?

[ ... ]

> @@ -1429,6 +1451,399 @@ test_netlink_checks () {
>  	return 0
>  }

[ ... ]

> +test_runner_helpers() (

[ ... ]

> +	out=$(run_test fake_fail "fake fail")
> +	rc=$?
> +	[ "$rc" -eq 1 ] && [ ! -e "$tmp/failbox" ] &&
> +		[ -e "$tmp/failbox-ran" ] || return 1

[Severity: Medium]
Will this hang and then fail when openvswitch.sh is run with -p?

test_runner_helpers() doesn't override PAUSE_ON_FAIL, and in the nested
run_test() tname is fake_fail, so the new runner_helpers check does not apply:

    if [ "$tname" != "runner_helpers" ] &&
        [ "${PAUSE_ON_FAIL}" = "yes" ]; then
        echo
        echo "Pausing. Logs in $ovs_dir/. Hit enter to continue"
        read a
    fi

The prompt goes into the command substitution, so nothing is shown while
read waits on stdin.

After enter or end of file, run_test() keeps the directory because
PAUSE_ON_FAIL is yes. The [ ! -e "$tmp/failbox" ] check is then false and
runner_helpers reports [FAIL].

Should test_runner_helpers() set PAUSE_ON_FAIL=no for its nested run_test()
calls?

[ ... ]

> @@ -1602,18 +2017,21 @@ run_test() {

[ ... ]

> -	if ! lsmod | grep openvswitch >/dev/null 2>&1; then
> -		stdbuf -o0 printf "TEST: %-60s  [NOMOD]\n" "${tdesc}"
> -		return $ksft_skip
> +		if ! lsmod | grep openvswitch >/dev/null 2>&1; then
> +			stdbuf -o0 printf "TEST: %-60s  [NOMOD]\n" "${tdesc}"
> +			return $ksft_skip
> +		fi
>  	fi

[Severity: Medium]
This is a pre-existing issue that the patch only re-indents, but does
run_test() skip every kernel-dependent test when CONFIG_OPENVSWITCH=y?

OPENVSWITCH is a tristate in net/openvswitch/Kconfig, and built-in code does
not show up in lsmod, so the grep finds nothing and the test returns
ksft_skip even though the datapath family works.

The suite's own config fragment sets CONFIG_OPENVSWITCH=m, so kernels built
from it are not affected.

Could this check for the datapath family instead of the module?

[ ... ]

> @@ -1625,20 +2043,32 @@ run_test() {
>  
>  	if [ $ret -eq 0 ]; then
>  		printf "TEST: %-60s  [ OK ]\n" "${tdesc}"
> -		ovs_exit_sig
> -		rm -rf "$ovs_dir"
> +		if [ "$tname" != "runner_helpers" ]; then
> +			ovs_exit_sig
> +			rm -rf "$ovs_dir"
> +		fi

[Severity: Medium]
This isn't a bug introduced by this patch, but are cleanup failures lost when
a test passes?

run_test() prints [ OK ] first and then ignores the status of both
ovs_exit_sig and rm -rf. ret stays 0, so resources left behind by a passing
test are not reported and can affect later tests.

The commit message limits the new cleanup status handling to tests that skip.
Would it make sense to check the status in this branch as well?

[ ... ]

>  	elif [ $ret -eq $ksft_skip ]; then
> -		printf "TEST: %-60s  [SKIP]\n" "${tdesc}"
> +		# Capability checks may skip after sbx_add() registered cleanup.
> +		# A non-zero cleanup status is a test failure, not a SKIP.
> +		if ovs_cleanup_sandbox; then
> +			printf "TEST: %-60s  [SKIP]\n" "${tdesc}"
> +		else
> +			printf "TEST: %-60s  [FAIL]\n" "${tdesc}"
> +			ret=1
> +		fi

[Severity: Medium]
Should this new failure path honor -p (pause on failure)?

When a test returns ksft_skip and its cleanup script returns non-zero,
run_test() sets ret=1 here. It is already inside the ksft_skip branch, so the
$ret -eq 1 branch with the prompt and the directory preservation is never
reached.

ovs_cleanup_sandbox() has also removed the sandbox by then:

    ovs_exit_sig || rc=1
    rm -rf -- "$ovs_dir" || rc=1

That leaves no debug.log or cleanup script to inspect when [FAIL] is printed.

Could ovs_cleanup_sandbox() keep the directory when the cleanup script fails
and PAUSE_ON_FAIL is yes?

[ ... ]

> diff --git a/tools/testing/selftests/net/openvswitch/ovs-dpctl.py b/tools/testing/selftests/net/openvswitch/ovs-dpctl.py
> index 1615843c225e4..338bc1c535538 100644
> --- a/tools/testing/selftests/net/openvswitch/ovs-dpctl.py
> +++ b/tools/testing/selftests/net/openvswitch/ovs-dpctl.py
> @@ -2301,6 +2301,25 @@ class OvsDatapath(GenericNetlinkSocket):

[ ... ]

>      def create(
>          self, dpname, shouldUpcall=False, versionStr=None, p=OvsPacket()
>      ):

[Severity: Medium]
This is a pre-existing issue, but does the default path in
OvsDatapath.create() fail on a single-CPU system? The existing code does:

            nproc = multiprocessing.cpu_count()
            procarray = []
            for i in range(1, nproc):
                procarray += [int(p.epid)]
            msg["attrs"].append(["OVS_DP_ATTR_UPCALL_PID", procarray])

With one CPU the range is empty, so a zero-length OVS_DP_ATTR_UPCALL_PID
attribute is sent. datapath_policy declares it as NLA_U32, and validate_nla()
returns -ERANGE for anything shorter than 4 bytes.

The valid [0] attribute appended later doesn't help, because
__nla_validate_parse() validates each attribute as it is encountered.

Both test_dp_features() and test_dp_features_recirc() create their datapath
this way, so they would fail before reaching any of the set checks.

[ ... ]

> @@ -3057,6 +3096,34 @@ def main(argv):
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
> +            try:
> +                pids = [int(x) for x in args.per_cpu_pids.split(",")
> +                        if x != ""]

[Severity: Low]
Should main() reject empty components in a non-empty --per-cpu-pids list?

With set-dp DP --features 8 --per-cpu-pids 1,,3 the filter drops the empty
slot and set() sends [1, 3]. ovs_dp_get_upcall_portid() indexes the array by
cpu_id, so pid 3 moves from slot 2 to slot 1.

The help text only describes a completely empty string as special. The current
tests pass only "1,2" and "", so they are not affected.

Could only the completely empty string map to an empty list, with int()
raising ValueError for the other cases?

> +            except ValueError:
> +                print(f"invalid per-cpu-pids: {args.per_cpu_pids}")
> +                return 1

[ ... ]

> @@ -1602,18 +2017,21 @@ run_test() {
>  	tname="$1"
>  	tdesc="$2"
>  
> -	if python3 ovs-dpctl.py -h 2>&1 | \
> -	     grep -E "Need to (install|upgrade) the python" >/dev/null 2>&1; then
> -		stdbuf -o0 printf "TEST: %-60s  [PYLIB]\n" "${tdesc}"
> -		return $ksft_skip
> -	fi
> +	if [ "$tname" != "runner_helpers" ]; then
> +		if python3 ovs-dpctl.py -h 2>&1 | \
> +		     grep -E "Need to (install|upgrade) the python" \
> +		     >/dev/null 2>&1; then
> +			stdbuf -o0 printf "TEST: %-60s  [PYLIB]\n" "${tdesc}"
> +			return $ksft_skip
> +		fi
>  
> -	python3 ovs-dpctl.py show >/dev/null 2>&1 || \
> -		echo "[DPCTL] show exception."
> +		python3 ovs-dpctl.py show >/dev/null 2>&1 || \
> +			echo "[DPCTL] show exception."
>  
> -	if ! lsmod | grep openvswitch >/dev/null 2>&1; then
> -		stdbuf -o0 printf "TEST: %-60s  [NOMOD]\n" "${tdesc}"
> -		return $ksft_skip
> +		if ! lsmod | grep openvswitch >/dev/null 2>&1; then
> +			stdbuf -o0 printf "TEST: %-60s  [NOMOD]\n" "${tdesc}"
> +			return $ksft_skip
> +		fi
>  	fi
>  
>  	printf "TEST: %-60s  [START]\n" "${tname}"

[Severity: Low]
This isn't a bug, but does test_runner_helpers() belong in the tests list
of openvswitch.sh?

It is a host-only unit test for the script's own shell helpers, and
running it through run_test() takes five separate checks for the name
runner_helpers. They bypass the pyroute2 and lsmod checks, the sandbox
cleanup on success and on failure, the PAUSE_ON_FAIL prompt, and the
exitcode/all_skipped aggregation. Anyone changing run_test() later has to
keep all of those exceptions working.

The test is also tied to implementation details. It stubs on_exit() and
then compares the registered command with an exact string:

    ovs_sbx box python3 $tmp/ovs-dpctl.py del-dp dp;

A harmless cleanup such as quoting $ovs_base in ovs_add_dp() would make
runner_helpers fail even though the datapath is still deleted correctly.

Could the helper test live in its own script, with the shared helpers
moved to a file that both scripts source, so that run_test() needs no
per-test exceptions? And could it check what the registered cleanup
command does when it is run, rather than how it is spelled?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224065246.3615325-1-houminxi%40gmail.com
