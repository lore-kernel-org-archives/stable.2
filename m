Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900025;
	b=zzradH8pQch5l0IvVSgoOC7lgW4k2AIlQlmiNMtFxAPCX/y4Ypnb9JhJmn291qhXRuJw
	 6Mf/v8AoGy7SKZfNkbHLTvDUCnd7BYs4b+RGTD06nfiDZeAAZJnElIzs5fmvMBtevSNrx
	 XZ78TYeFw//2wktDB+uIIjLuYQWgtaW2P7U14EYLFK2t3NWgsrS5m5MUyU1+TqsTD/SyS
	 gVZi9nRD2Xn8taDQlnnZTbeiK70UWHYB5KHSKl2iT1p078cjI5kdA1bBs4wnLwSQJBPr9
	 zMcUpTE+7HFdZyTcZo7PMnX4RuontPKgDX+dqv5Dl5XBUkc2FU7PUumjuX85HF1j4nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900025;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ad5hOQfcIGZWUBPmxLQ7DaNlTQ5epV5+I7tt8PZvvsg=;
	b=CMqBXSyQ6uZf8/hNc8kyDPbJ4g8tK1T4rdFPb5ubzGAxP31pY0MbxL9mA30Pb7M29lwQ
	 O7YIidsKz4KVY1Qv/qsy2mWM1P7QjQXV79tv0/GvyB+ZoSCfAraKaH2LL/tq1QCV+bM79
	 dPJV7VzNY2tCd0jfQC9W+5K8wNxuKq6KWbakdLp9jTIyesSMeV8r3nzmVHgLDjwJmSAaG
	 jocwm1Q9aNlelzdekWXK/BN6j/tdhEciXikVuscZLJ55oW1IMvclEmiVyy326EdYV1Sei
	 kOJZHK6q64R2KQQmZf7uUoiZwIZSxwiwrV7LkfWRmn2AgzsS8IoOSJL/K+evFuRDzKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YOAK90TP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B25606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YOAK90TP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA6361F000D0;
	Sat,  2 Jan 2027 14:27:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798900025;
	bh=ad5hOQfcIGZWUBPmxLQ7DaNlTQ5epV5+I7tt8PZvvsg=;
	h=Subject:To:Cc:From:Date;
	b=YOAK90TPPcSDIvqLjZ+h518fq31qdrg5XyP9kIRaPevJpQ7t3KupD90gKWTFOY1Ho
	 /WPo7HTZcTVJoV7mwVc7RByBiDL+LPo+I+2xHmTw5zZMuuUk47d4gTae62XQ67AahC
	 VMavLdxV/MutITx7oC0H0uKV2lURjGs77NsaLqHg=
Subject: FAILED: patch "[PATCH] net: pktgen: let go of a renamed device when it is" failed to apply to 6.1-stable tree
To: brauner@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 02 Jan 2027 15:27:25 +0100
Message-ID: <2027010225-uncrown-sandstone-1526@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x e56830768743f8cf60f883df2ba6753c48b00c1c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2027010225-uncrown-sandstone-1526@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From e56830768743f8cf60f883df2ba6753c48b00c1c Mon Sep 17 00:00:00 2001
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 5 Nov 2026 21:20:43 +0100
Subject: [PATCH] net: pktgen: let go of a renamed device when it is
 unregistered

pktgen marks the devices it has for removal from the netdev notifier
when one is unregistered, and it finds them by name: the name the
device was added under, in ->odevname, against the name it is
unregistered under. A rename in between makes that miss, ->odevname
keeps the old name. So after

  echo "add_device veth0" > /proc/net/pktgen/kpktgend_0
  ip link set veth0 name veth9
  ip link del veth9

nothing is marked, pktgen keeps its reference to the device and
unregister_netdevice() waits for it forever:

  unregister_netdevice: waiting for veth9 to become free. Usage count = 2

Any user can do that in a network namespace of its own, and that
namespace can't go away afterwards.

Mark the devices by their pointer instead, every one on any thread
that uses the net_device being unregistered. That leaves the lookup
by name to "add_device", which only ever wanted an exact match, so the
prefix matching goes with the removal mode.

Fixes: 39df232f1a9b ("[PKTGEN]: fix device name handling")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261104-work-procfs-bugfixes-v2-0-021c84d852e0@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

diff --git a/net/core/pktgen.c b/net/core/pktgen.c
index 4dd5920d5769..97fab1fc5628 100644
--- a/net/core/pktgen.c
+++ b/net/core/pktgen.c
@@ -476,16 +476,13 @@ struct pktgen_thread {
 	struct pktgen_net *net;
 };
 
-#define REMOVE 1
-#define FIND   0
-
 static const char version[] =
 	"Packet Generator for packet performance testing. Version: " VERSION "\n";
 
 static int pktgen_remove_device(struct pktgen_thread *t, struct pktgen_dev *i);
 static int pktgen_add_device(struct pktgen_thread *t, const char *ifname);
 static struct pktgen_dev *pktgen_find_dev(struct pktgen_thread *t,
-					  const char *ifname, bool exact);
+					  const char *ifname);
 static int pktgen_device_event(struct notifier_block *, unsigned long, void *);
 static void pktgen_run_all_threads(struct pktgen_net *pn);
 static void pktgen_reset_all_threads(struct pktgen_net *pn);
@@ -2026,24 +2023,37 @@ static const struct proc_ops pktgen_thread_proc_ops = {
 };
 
 /* Think find or remove for NN */
-static bool __pktgen_NN_threads(const struct pktgen_net *pn,
-				const char *ifname, int remove)
+/* a device added under this name, on any thread */
+static bool pktgen_name_in_use(const struct pktgen_net *pn, const char *ifname)
+{
+	struct pktgen_thread *t;
+
+	list_for_each_entry(t, &pn->pktgen_threads, th_list)
+		if (pktgen_find_dev(t, ifname))
+			return true;
+	return false;
+}
+
+/* mark every use of @dev for removal, on any thread */
+static bool pktgen_mark_dev(const struct pktgen_net *pn,
+			    const struct net_device *dev)
 {
 	struct pktgen_thread *t;
 	struct pktgen_dev *pkt_dev;
-	bool exact = (remove == FIND);
+	bool marked = false;
 
 	list_for_each_entry(t, &pn->pktgen_threads, th_list) {
-		pkt_dev = pktgen_find_dev(t, ifname, exact);
-		if (pkt_dev) {
-			if (remove) {
-				pkt_dev->removal_mark = 1;
-				t->control |= T_REMDEV;
-			}
-			return true;
+		rcu_read_lock();
+		list_for_each_entry_rcu(pkt_dev, &t->if_list, list) {
+			if (pkt_dev->odev != dev)
+				continue;
+			pkt_dev->removal_mark = 1;
+			t->control |= T_REMDEV;
+			marked = true;
 		}
+		rcu_read_unlock();
 	}
-	return false;
+	return marked;
 }
 
 /*
@@ -2077,28 +2087,29 @@ static bool pktgen_proc_name_taken(const struct pktgen_net *pn,
 /*
  * mark a device for removal
  */
-static void pktgen_mark_device(const struct pktgen_net *pn, const char *ifname)
+static void pktgen_mark_device(const struct pktgen_net *pn,
+			       const struct net_device *dev)
 {
 	const int max_tries = 10, msec_per_try = 125;
 	int i = 0;
 
 	mutex_lock(&pktgen_thread_lock);
-	pr_debug("%s: marking %s for removal\n", __func__, ifname);
+	pr_debug("%s: marking %s for removal\n", __func__, dev->name);
 
 	while (1) {
 
-		if (!__pktgen_NN_threads(pn, ifname, REMOVE))
+		if (!pktgen_mark_dev(pn, dev))
 			break;	/* success */
 
 		mutex_unlock(&pktgen_thread_lock);
 		pr_debug("%s: waiting for %s to disappear....\n",
-			 __func__, ifname);
+			 __func__, dev->name);
 		schedule_timeout_interruptible(msecs_to_jiffies(msec_per_try));
 		mutex_lock(&pktgen_thread_lock);
 
 		if (++i >= max_tries) {
 			pr_err("%s: timed out after waiting %d msec for device %s to be removed\n",
-			       __func__, msec_per_try * i, ifname);
+			       __func__, msec_per_try * i, dev->name);
 			break;
 		}
 
@@ -2165,7 +2176,7 @@ static int pktgen_device_event(struct notifier_block *unused,
 		break;
 
 	case NETDEV_UNREGISTER:
-		pktgen_mark_device(pn, dev->name);
+		pktgen_mark_device(pn, dev);
 		break;
 	}
 
@@ -3808,18 +3819,13 @@ static int pktgen_thread_worker(void *arg)
 }
 
 static struct pktgen_dev *pktgen_find_dev(struct pktgen_thread *t,
-					  const char *ifname, bool exact)
+					  const char *ifname)
 {
 	struct pktgen_dev *p, *pkt_dev = NULL;
-	size_t len = strlen(ifname);
 
 	rcu_read_lock();
 	list_for_each_entry_rcu(p, &t->if_list, list)
-		if (strncmp(p->odevname, ifname, len) == 0) {
-			if (p->odevname[len]) {
-				if (exact || p->odevname[len] != '@')
-					continue;
-			}
+		if (!strcmp(p->odevname, ifname)) {
 			pkt_dev = p;
 			break;
 		}
@@ -3876,7 +3882,7 @@ static int pktgen_add_device(struct pktgen_thread *t, const char *ifname)
 
 	/* We don't allow a device to be on several threads */
 
-	if (__pktgen_NN_threads(t->net, ifname, FIND)) {
+	if (pktgen_name_in_use(t->net, ifname)) {
 		pr_err("ERROR: interface already used\n");
 		return -EBUSY;
 	}

