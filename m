Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278800;
	b=Nv/CvwG71lFA+a5qd3ZBxIaaTvv4zE/as6PU4Wet3m2xM6oWHcGCRA+n4XdJ98QECnC+
	 kApQz9XWszm/5vIRHzbSw3fVzLa58ATTaNHwAps3vqjlZ1l+wQuwibYXNEsCC0q7pmkGG
	 7184MY2aZs6odNJzg3tbys6FF26ZkRkzV088m+O/X86U6ObqhebUZdNkermZNF0RcYQeE
	 hCLeWrwcFN0B74b/ESFAVwrt8srJk+Sb/N5olTsQSvxJ900fGtFH6gEGmZEy+5HjrJKsL
	 CODg8QTQZjsw0r7Z0lcaDFqbOY9yC8iJOwjbGEbdDFU45l5ME46wKKT9qnKsiFKUDHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278800;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=u3ShWZAz5hsj+6RZBu01Gj2Q/KWENwAxSh/RfnCfVbo=;
	b=Nc+/eMsTWP7Xp+/5YsM0QhjTwj3tWIFte3tclpeVihM6JDOtNmwhZT09KozLrb3qwRSp
	 TA1Pe3qRBvUf+IWTXuu6Euhk2ZVxWVOxAgC7quHuvi8Pi0s2wQjvIcJVQxBxEuxBfsNo9
	 0NGmFbDayJmBZlVz+3W/QfuP8IeBsZlzWqcVCvImvOuuNhp5wgGubHbKtj0/rsuvy+Z0b
	 LXznodREZfiHeBB70KVJ6nZZler+I1YKP3Y3p6puPk/MI9Jmv18qAbDstisa0FiEb7eaL
	 DrGQLxNSd246ZXpkU9gxUTH853zKETB74+UYXpRMOyq+g7nI7rF4ckbYgUqhSA9POFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjXgeotg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 787D9606A32C;
	Sat, 26 Dec 2026 09:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjXgeotg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F59A1F000DB;
	Sat, 26 Dec 2026 09:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798278800;
	bh=u3ShWZAz5hsj+6RZBu01Gj2Q/KWENwAxSh/RfnCfVbo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TjXgeotgAwtFKSw/ISwvhq3BxaNlkYEbDR2vJDMu3eIa2742YWVxqTvvsAin8VqDP
	 T6C6MbMpEvOCNID58iqETnGDzT3Ll0Ex9xxr+dIzK2CoZgkfIXiPG0AuqycKkn3Snh
	 OZZYhqjRdWrGuZlGrRoAwJ4fLXsxaaFGhiFu+STGt6zkRbTLxNiVKNOb54PTJr+Mct
	 LDQ4e+W9eSHmLKUCbHvUITlkqSgo8Vifm/+8pkUyWtGXt+AriCjcdwlFYgrOuG6BwB
	 WQzpFlzRN7XdGpMGY1ko6Pv1daMrKWTLOGmdjdw8IHwk9q0lrkD8b0XvWn1/xYmb0m
	 2rOnj5r0aUVyQ==
Subject:
 Re: [PATCH can v2 2/2] selftests: can: add a test for vxcan with can-gw
From: netdev-bot+sashiko@kernel.org
To: benjamin.aregger@kognetwork.ch
Cc: mkl@pengutronix.de, mailhol@kernel.org, socketcan@hartkopp.net,
 shuah@kernel.org, luca.niederhauser@joluna.ch, linux-kernel@vger.kernel.org,
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Sat, 26 Dec 2026 09:53:19 +0000
Message-ID: <179827879919.3130.5584712871376578748@kernel.org>
In-Reply-To: <20261224205231.1118914-3-benjamin.aregger@kognetwork.ch>
References: <20261224205231.1118914-3-benjamin.aregger@kognetwork.ch>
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

Critical: 0 · High: 0 · Medium: 3 · Low: 8

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Running test_vxcan_gw.sh can permanently delete can-gw jobs
  that have nothing to do with the test.
- [Medium] no_jobs_anywhere() in test_vxcan_gw.sh succeeds when 'ip netns
  list' fails.
- [Medium] test_vxcan_gw.sh checks for can-gw jobs and then removes the
  global can-gw module, with nothing serializing the two steps.
- [Low] cleanup() in test_vxcan_gw.sh does not reliably put can-gw back
  as it was, although the commit message says the test 'leaves the…
- [Low] The header of test_vxcan_gw.sh says that when both ends of a
  vxcan pair are in one namespace, the interface index and the hop…
- [Low] test_fresh_hops_in_other_netns() does not verify what its comment
  says.
- [Low] no_jobs_anywhere() in test_vxcan_gw.sh treats a namespace that
  disappears during the loop as one that has jobs.
- [Low] test_vxcan_gw.sh can take ownership of a can-gw module that
  another process loaded.
- [Low] test_no_return_to_sender() in test_vxcan_gw.sh can pass although
  frames return to their sender, if packet processing is delayed.
- [Low] selftests: can: count_received() ignores negative poll() return
- [Low] selftests: can: add_job() ignores recv() length and reads
  err->error

--

selftests: can: add a test for vxcan with can-gw

This commit adds test_vxcan_gw.sh and a C helper that send CAN frames over a
vxcan pair and let can-gw jobs route them. The test checks forwarding, that no
frame returns to its sender, the hop counter reset across namespaces, and the
hop limit within one namespace. It reloads can-gw with max_hops=2 when it
finds no jobs in the namespaces it can see.

Link: https://lore.kernel.org/linux-can/c589afaf-7ace-4055-b2c8-2dac4bc6bae7@hartkopp.net/

> diff --git a/tools/testing/selftests/net/can/test_vxcan_gw.sh b/tools/testing/selftests/net/can/test_vxcan_gw.sh
> new file mode 100755
> index 0000000000000..87809e988cbfa
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_vxcan_gw.sh
> @@ -0,0 +1,326 @@

[ ... ]

> +# namespace, and each namespace has its own jobs. When a frame enters another
> +# namespace over a vxcan pair, the index has to become the one of the peer and
> +# the hops have to start from zero. When both ends of the pair are in one
> +# namespace, both have to stay as they are:

[Severity: Low]
Is the interface index half of this same-namespace rule covered by any of the
tests?

The only single-namespace test is test_hop_limit_in_one_netns(), which sends
on bus0 and uses these jobs:

	gw add-job bus0 enda && gw add-job endb enda

can_can_gw_rcv() compares can_iif with the destination device, enda. If
vxcan_xmit() preserves can_iif, it is the index of bus0. If vxcan_xmit()
overwrote it with the peer's index, it would be the index of endb.

Neither equals enda, so the handled and deleted counters come out the same.
If this assignment in vxcan_xmit() moved out of the !net_eq() block, wouldn't
all five tests still pass?

	csx->can_iif = READ_ONCE(peer->ifindex);

Would it make sense to add a case that sends on enda with only an endb to enda
job, and expects both handled and deleted to be 0?

[ ... ]

> +test_no_return_to_sender()
> +{

[ ... ]

> +	returned=$(box send-count-rx can0 "$FRAMES" "$QUIET_MS")
> +	all_handled gw pair0 bus0
> +	check_err $? "$(gw handled pair0 bus0) of $FRAMES frames forwarded"
> +	[ "$returned" = 0 ]
> +	check_err $? "$returned of $FRAMES frames returned to their sender"

[Severity: Low]
Can a failing poll() make test_no_return_to_sender() pass by mistake?

The loop in count_received() ends on any poll() result that is not
positive, so an error (-1) is treated like the timeout (0). The function
then returns the count so far, usually 0, and send-count-rx prints it
and exits with status 0.

test_no_return_to_sender() takes that 0 as proof that no frame came back
during QUIET_MS, although the quiet period was cut short. If the gateway
has handled all frames by the time all_handled runs, both checks pass
and any returned frames are never counted.

The helper installs no signal handlers, so this is unlikely in a normal
run. But the other socket calls in this file, including the recvmsg() in
this loop, report an error with perror() and exit(1).

Could a negative return from poll() be handled the same way? The script
would then see an empty $returned, and the check against 0 would fail
as it should.

[Severity: Low]
Can test_no_return_to_sender() pass although frames do return, if packet
processing is delayed?

count_received() in test_vxcan_gw.c starts its quiet timeout right after the
frames are sent, without waiting for the gateway to handle them:

	while (poll(&pfd, 1, timeout_ms) > 0) {

If the netif_rx() backlog only runs after QUIET_MS on a stalled system, the
helper prints 0 and closes its receive socket. If forwarding then completes
before all_handled reads the counter, both checks pass and the returned frames
are never seen.

If the frames are still unhandled at that point, the test fails instead, since
all_handled is called once here and not through busywait.

Could the helper keep the receive socket open until the handled counter
reaches the expected value, and only then observe the quiet period?

[ ... ]

> +# As many jobs in a row as a frame has hops, so that it enters the pair with
> +# all of them used: the job in the other namespace only routes it when the hops
> +# start from zero there.
> +test_fresh_hops_in_other_netns()
> +{

[ ... ]

> +	gw add-job "$src" pair0 && box add-job can0 bus1
> +	check_err $? "cannot add the gateway jobs"

[Severity: Low]
Does test_fresh_hops_in_other_netns() verify that the hops start from zero, as
the comment above it says?

can_can_gw_rcv() only rejects frames that have reached the limit:

	if (csx->can_gw_hops >= max_hops) {

There is a single job, can0 to bus1, in the receiving namespace. With
max_hops=2, the value this script loads, a frame arriving with a counter of 1
would be routed as well and the test would pass.

A missing reset is still caught, but a partial one is not. Could the receiving
namespace use a chain of max_hops jobs, with the check on the last one? If
not, could the comment be relaxed to match what is tested?

[ ... ]

> +# Removing can-gw removes the jobs of every namespace. From here only the
> +# current namespace and the named ones can be looked at.
> +no_jobs_anywhere()
> +{
> +	local ns
> +
> +	"$test_dir/test_vxcan_gw" no-jobs || return 1
> +	while IFS= read -r ns; do
> +		ns=${ns% (id: *)}
> +		ip netns exec "$ns" "$test_dir/test_vxcan_gw" no-jobs \
> +			</dev/null || return 1

[Severity: Low]
What happens in no_jobs_anywhere() when a namespace is deleted after
ip netns list has printed it?

In that case ip netns exec fails and the function returns 1, the same result
as for a namespace that has jobs. With run_kselftest.sh -n this can occur when
run_in_netns() in kselftest/runner.sh runs ip netns del for a parallel test
that has finished.

In cleanup() the restore is then skipped without a message. can-gw stays
loaded with max_hops=2, or stays loaded although it was not loaded before the
test. At startup the reload is skipped, and with it the no-return check.

Could the function check whether the namespace still exists after a failed
exec?

> +	done < <(ip netns list)

[Severity: Medium]
Can this lead to the test deleting can-gw jobs that are unrelated to it?

no_jobs_anywhere() looks at the current namespace and at those printed by
ip netns list. Jobs in an unnamed namespace, such as a container's, are not
seen, so the function succeeds. If can_gw was already loaded with max_hops=1,
the setup code then removes it:

modprobe -q -r can-gw
  cgw_module_exit()
    unregister_pernet_subsys()
      cangw_pernet_exit_batch()
        cgw_remove_all_jobs(net), for every namespace

Jobs hold no module reference, so the removal is not refused. Neither the
reload nor cleanup() restores the jobs. No race is needed for this, a static
configuration is enough.

The commit message says:

    Jobs in a namespace without a name are not seen.

but it does not say that they are destroyed. Should the test leave a module it
did not load alone, and skip the check that needs two hops?

[Severity: Medium]
Does no_jobs_anywhere() also succeed when ip netns list itself fails?

The exit status of a process substitution is discarded. If the command fails
without output, read hits end of file at once and the loop returns 0. After
partial output, the function succeeds based on only the namespaces it read.

Both the startup reload and cleanup() treat that as permission to run
modprobe -q -r can-gw, which deletes the jobs in the unchecked namespaces. The
other failures in this function return 1.

Could the list be read into a variable first, with return 1 if the command
fails?

> +}
> +
> +# Leave can-gw as it was found. A job holds no reference to the module: jobs
> +# that another process adds between the check and the removal are lost.
> +cleanup()
> +{
> +	cleanup_all_ns
> +	case "$GW_MODULE" in
> +	loaded)
> +		no_jobs_anywhere && modprobe -q -r can-gw
> +		;;
> +	reloaded)
> +		if [ ! -d /sys/module/can_gw ] ||
> +		   { no_jobs_anywhere && modprobe -q -r can-gw; }; then
> +			modprobe -q can-gw
> +		fi
> +		;;
> +	esac
> +}

[Severity: Low]
Does cleanup() reliably restore the original module state? The commit message
says the test:

    leaves the module as it found it: not loaded, or loaded
    with the default.

In the reloaded case, modprobe -q can-gw is run without a value, so a max_hops
option in modprobe.d is applied instead of the value that was in use.

The reload branch is only taken when max_hops is below 2, and
cgw_module_init() clamps the minimum to 1. The original value is therefore
always 1. Could max_hops=1 be passed explicitly here?

Also, if no_jobs_anywhere or modprobe -q -r fails, the module stays loaded
with max_hops=2. If the final modprobe fails, can-gw is left unloaded. Nothing
is printed in either case, and the exit status was already chosen by
exit "$EXIT_STATUS" before the trap runs.

Could cleanup() at least print a warning when the restore fails?

[ ... ]

> +GW_MODULE=kept
> +trap cleanup EXIT
> +
> +if [ ! -d /sys/module/can_gw ]; then
> +	GW_MODULE=loaded
> +	modprobe -q can-gw max_hops=2 2>/dev/null || GW_MODULE=kept

[Severity: Low]
Can GW_MODULE end up as loaded for a module that another process inserted?

If can-gw is loaded by someone else between the /sys/module/can_gw test and
this modprobe, modprobe still returns success because the module is already
present, and max_hops=2 is not applied. With run_kselftest.sh -n, the
modprobe -q can-gw in setup() of j1939_lib.sh could do that.

The no-return check is then skipped because max_hops stays at 1. At exit,
cleanup() removes the other process's module if no jobs are visible at that
moment, for example when a J1939 test has loaded can-gw but has not added its
jobs yet.

Would modprobe --first-time help here, so that success means this script
inserted the module?

> +elif [ "$(cat "$MAX_HOPS")" -lt 2 ] && no_jobs_anywhere; then
> +	GW_MODULE=reloaded
> +	if modprobe -q -r can-gw 2>/dev/null; then

[Severity: Medium]
Can jobs that are added between no_jobs_anywhere and this modprobe -r be
silently deleted?

Nothing serializes the two steps, and the in-tree runner can start the tests
of this directory in parallel: with run_kselftest.sh -n, run_many() in
kselftest/runner.sh runs each test as run_in_netns &.

test_vxcan_gw.sh                 J1939 test
                                 modprobe -q can-gw
no_jobs_anywhere succeeds
                                 j1939_gw adds its jobs
modprobe -q -r can-gw
  cangw_pernet_exit_batch()
    cgw_remove_all_jobs(net)

The J1939 test then loses its jobs in the middle of a run. If the removal
lands between its modprobe and its j1939_gw call, that call fails and the test
is skipped.

The same window exists in both branches of cleanup(). The comment above
cleanup() mentions that such jobs are lost, but nothing prevents it.

Could the test avoid removing a shared module, or could the can-gw users in
this directory be serialized, for example with a common lock file?

> +		modprobe -q can-gw max_hops=2
> +	else
> +		GW_MODULE=kept
> +	fi
> +fi

[ ... ]

> diff --git a/tools/testing/selftests/net/can/test_vxcan_gw.c b/tools/testing/selftests/net/can/test_vxcan_gw.c
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_vxcan_gw.c
> @@ -0,0 +1,322 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Helper of test_vxcan_gw.sh: the CAN gateway's netlink interface and raw CAN
> + * sockets, so that the test needs nothing but ip(8).
> + *
> + *   test_vxcan_gw check-raw
> + *	exit with 0 when raw CAN sockets are available and with the skip
> + *	status of the selftests when the kernel has none
> + *   test_vxcan_gw add-job SRC DST [echo]
> + *	add a can-gw job that routes frames from SRC to DST
> + *   test_vxcan_gw handled SRC DST
> + *	print the number of frames that job has handled
> + *   test_vxcan_gw deleted SRC DST
> + *	print the number of frames that job has deleted at the hop limit
> + *   test_vxcan_gw no-jobs
> + *	exit with 0 when this namespace has no can-gw jobs
> + *   test_vxcan_gw send IF COUNT
> + *	send COUNT frames on IF
> + *   test_vxcan_gw send-count-rx IF COUNT TIMEOUT_MS
> + *	send COUNT frames on IF and print how many frames come in over IF
> + *	until it has been quiet for TIMEOUT_MS milliseconds
> + */
> +
> +#include <errno.h>
> +#include <poll.h>
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <unistd.h>
> +
> +#include <sys/socket.h>
> +#include <sys/uio.h>
> +#include <net/if.h>
> +
> +#include <linux/can.h>
> +#include <linux/can/gw.h>
> +#include <linux/can/raw.h>
> +#include <linux/netlink.h>
> +#include <linux/rtnetlink.h>
> +
> +#include "kselftest.h"
> +
> +#define TEST_CAN_ID 0x123
> +
> +struct gw_request {
> +	struct nlmsghdr nh;
> +	struct rtcanmsg rtcan;
> +	char attributes[64];
> +};
> +
> +/* A receive buffer with the alignment of the netlink headers read from it. */
> +union gw_reply {
> +	struct nlmsghdr nh;
> +	char bytes[8192];
> +};
> +
> +static unsigned int ifindex_of(const char *ifname)
> +{
> +	unsigned int ifindex = if_nametoindex(ifname);
> +
> +	if (!ifindex) {
> +		fprintf(stderr, "%s: no such interface\n", ifname);
> +		exit(1);
> +	}
> +
> +	return ifindex;
> +}
> +
> +static int check_raw(void)
> +{
> +	int sock = socket(PF_CAN, SOCK_RAW, CAN_RAW);
> +
> +	if (sock >= 0) {
> +		close(sock);
> +		return 0;
> +	}
> +	if (errno == EAFNOSUPPORT || errno == EPROTONOSUPPORT) {
> +		printf("SKIP: no raw CAN sockets (CONFIG_CAN_RAW)\n");
> +		return KSFT_SKIP;
> +	}
> +	perror("CAN socket");
> +
> +	return 1;
> +}
> +
> +static int open_can_socket(const char *ifname)
> +{
> +	struct sockaddr_can addr = {
> +		.can_family = AF_CAN,
> +		.can_ifindex = ifindex_of(ifname),
> +	};
> +	int sock;
> +
> +	sock = socket(PF_CAN, SOCK_RAW, CAN_RAW);
> +	if (sock < 0 ||
> +	    bind(sock, (struct sockaddr *)&addr, sizeof(addr)) < 0) {
> +		perror("CAN socket");
> +		exit(1);
> +	}
> +
> +	return sock;
> +}
> +
> +static int open_netlink_socket(void)
> +{
> +	int sock;
> +
> +	sock = socket(AF_NETLINK, SOCK_RAW, NETLINK_ROUTE);
> +	if (sock < 0) {
> +		perror("netlink socket");
> +		exit(1);
> +	}
> +
> +	return sock;
> +}
> +
> +static void send_frames(int sock, int count)
> +{
> +	struct can_frame frame = {
> +		.can_id = TEST_CAN_ID,
> +		.len = 1,
> +	};
> +	int i;
> +
> +	for (i = 0; i < count; i++) {
> +		frame.data[0] = i;
> +		if (write(sock, &frame, sizeof(frame)) != sizeof(frame)) {
> +			perror("write");
> +			exit(1);
> +		}
> +	}
> +}
> +
> +/*
> + * Count the frames that come in over the interface. A frame that another
> + * local socket sent on it is delivered as well and carries MSG_DONTROUTE.
> + */
> +static int count_received(int sock, int timeout_ms)
> +{
> +	struct pollfd pfd = {
> +		.fd = sock,
> +		.events = POLLIN,
> +	};
> +	struct can_frame frame;
> +	int received = 0;
> +
> +	while (poll(&pfd, 1, timeout_ms) > 0) {
> +		struct iovec iov = {
> +			.iov_base = &frame,
> +			.iov_len = sizeof(frame),
> +		};
> +		struct msghdr msg = {
> +			.msg_iov = &iov,
> +			.msg_iovlen = 1,
> +		};
> +
> +		if (recvmsg(sock, &msg, 0) < 0) {
> +			perror("recvmsg");
> +			exit(1);
> +		}
> +		if (!(msg.msg_flags & MSG_DONTROUTE))
> +			received++;
> +	}
> +
> +	return received;
> +}
> +
> +static void add_attribute(struct nlmsghdr *nh, unsigned short type, __u32 value)
> +{
> +	struct rtattr *rta;
> +
> +	rta = (struct rtattr *)((char *)nh + NLMSG_ALIGN(nh->nlmsg_len));
> +	rta->rta_type = type;
> +	rta->rta_len = RTA_LENGTH(sizeof(value));
> +	memcpy(RTA_DATA(rta), &value, sizeof(value));
> +	nh->nlmsg_len = NLMSG_ALIGN(nh->nlmsg_len) + RTA_ALIGN(rta->rta_len);
> +}
> +
> +static void add_job(const char *src, const char *dst, int echo)
> +{
> +	struct gw_request req = {
> +		.nh.nlmsg_len = NLMSG_LENGTH(sizeof(struct rtcanmsg)),
> +		.nh.nlmsg_type = RTM_NEWROUTE,
> +		.nh.nlmsg_flags = NLM_F_REQUEST | NLM_F_ACK,
> +		.rtcan.can_family = AF_CAN,
> +		.rtcan.gwtype = CGW_TYPE_CAN_CAN,
> +		.rtcan.flags = echo ? CGW_FLAGS_CAN_ECHO : 0,
> +	};
> +	int sock = open_netlink_socket();
> +	struct nlmsgerr *err;
> +	union gw_reply reply;
> +
> +	add_attribute(&req.nh, CGW_SRC_IF, ifindex_of(src));
> +	add_attribute(&req.nh, CGW_DST_IF, ifindex_of(dst));
> +
> +	if (send(sock, &req, req.nh.nlmsg_len, 0) < 0 ||
> +	    recv(sock, &reply, sizeof(reply), 0) < 0) {
> +		perror("netlink");
> +		exit(1);
> +	}
> +	err = NLMSG_DATA(&reply.nh);
> +	if (reply.nh.nlmsg_type != NLMSG_ERROR || err->error) {
> +		fprintf(stderr, "adding the job from %s to %s failed: %s\n",
> +			src, dst, strerror(-err->error));
> +		exit(1);
> +	}
> +
> +	close(sock);
> +}
> +
> +/*
> + * Go through a dump of all jobs of this namespace. Return the number of jobs
> + * and put one counter of the job from src to dst into *value, which is left
> + * alone when there is no such job. The counter is CGW_HANDLED or CGW_DELETED.
> + */
> +static int dump_jobs(__u32 src, __u32 dst, unsigned short counter, long *value)
> +{
> +	struct gw_request req = {
> +		.nh.nlmsg_len = NLMSG_LENGTH(sizeof(struct rtcanmsg)),
> +		.nh.nlmsg_type = RTM_GETROUTE,
> +		.nh.nlmsg_flags = NLM_F_REQUEST | NLM_F_DUMP,
> +		.rtcan.can_family = AF_CAN,
> +	};
> +	int sock = open_netlink_socket();
> +	union gw_reply reply;
> +	int jobs = 0;
> +
> +	if (send(sock, &req, req.nh.nlmsg_len, 0) < 0) {
> +		perror("netlink");
> +		exit(1);
> +	}
> +
> +	for (;;) {
> +		int len = recv(sock, &reply, sizeof(reply), 0);
> +		struct nlmsghdr *nh = &reply.nh;
> +
> +		if (len <= 0) {
> +			perror("netlink");
> +			exit(1);
> +		}
> +
> +		for (; NLMSG_OK(nh, len); nh = NLMSG_NEXT(nh, len)) {
> +			__u32 job_src = 0, job_dst = 0, job_counter = 0;
> +			struct rtattr *rta;
> +			int rta_len;
> +
> +			if (nh->nlmsg_type == NLMSG_DONE) {
> +				close(sock);
> +				return jobs;
> +			}
> +			if (nh->nlmsg_type != RTM_NEWROUTE) {
> +				fprintf(stderr, "cannot dump the jobs\n");
> +				exit(1);
> +			}
> +
> +			rta = (struct rtattr *)((char *)NLMSG_DATA(nh) +
> +				NLMSG_ALIGN(sizeof(struct rtcanmsg)));
> +			rta_len = NLMSG_PAYLOAD(nh, sizeof(struct rtcanmsg));
> +			for (; RTA_OK(rta, rta_len);
> +			     rta = RTA_NEXT(rta, rta_len)) {
> +				__u32 data;
> +
> +				if (RTA_PAYLOAD(rta) != sizeof(data))
> +					continue;
> +				memcpy(&data, RTA_DATA(rta), sizeof(data));
> +				if (rta->rta_type == CGW_SRC_IF)
> +					job_src = data;
> +				else if (rta->rta_type == CGW_DST_IF)
> +					job_dst = data;
> +				else if (rta->rta_type == counter)
> +					job_counter = data;
> +			}
> +
> +			jobs++;
> +			if (job_src == src && job_dst == dst)
> +				*value = job_counter;
> +		}
> +	}
> +}
> +
> +static void print_counter(const char *src, const char *dst,
> +			  unsigned short counter)
> +{
> +	long value = -1;
> +
> +	dump_jobs(ifindex_of(src), ifindex_of(dst), counter, &value);
> +	if (value < 0) {
> +		fprintf(stderr, "no job from %s to %s\n", src, dst);
> +		exit(1);
> +	}
> +	printf("%ld\n", value);
> +}
> +
> +int main(int argc, char **argv)
> +{
> +	if (argc == 2 && !strcmp(argv[1], "check-raw")) {
> +		return check_raw();
> +	} else if (argc >= 4 && !strcmp(argv[1], "add-job")) {
> +		add_job(argv[2], argv[3], argc > 4 && !strcmp(argv[4], "echo"));
> +	} else if (argc == 4 && !strcmp(argv[1], "handled")) {
> +		print_counter(argv[2], argv[3], CGW_HANDLED);
> +	} else if (argc == 4 && !strcmp(argv[1], "deleted")) {
> +		print_counter(argv[2], argv[3], CGW_DELETED);
> +	} else if (argc == 2 && !strcmp(argv[1], "no-jobs")) {
> +		long unused;
> +
> +		return dump_jobs(0, 0, CGW_HANDLED, &unused) ? 1 : 0;
> +	} else if (argc == 4 && !strcmp(argv[1], "send")) {
> +		send_frames(open_can_socket(argv[2]), atoi(argv[3]));
> +	} else if (argc == 5 && !strcmp(argv[1], "send-count-rx")) {
> +		int rx_sock = open_can_socket(argv[2]);
> +
> +		send_frames(open_can_socket(argv[2]), atoi(argv[3]));
> +		printf("%d\n", count_received(rx_sock, atoi(argv[4])));
> +	} else {
> +		fprintf(stderr, "usage: see the comment at the top of %s.c\n",
> +			argv[0]);
> +		return 1;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Is err->error always valid when add_job() reads it here?

If nlmsg_type is not NLMSG_ERROR, the condition is true without looking
at err->error, but the fprintf() below still passes -err->error to
strerror(). The payload is not a struct nlmsgerr in that case, so the
message shows an unrelated errno text, or one made from uninitialized
stack bytes if the reply was only a header.

The length of the reply is not checked either. add_job() only tests
recv() for a negative value and drops the byte count, and reply is not
initialized. After an empty or short read, even nlmsg_type and
err->error can be stack contents. dump_jobs() in the same file checks
len <= 0 and uses NLMSG_OK().

The kernel normally answers this request with a complete NLMSG_ERROR
message, so this mostly matters when something unexpected happens, which
is when the error text should be reliable.

Could add_job() keep the length, check that it covers a full struct
nlmsgerr, and report an unexpected message type separately without
reading err->error?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224205231.1118914-1-benjamin.aregger%40kognetwork.ch
