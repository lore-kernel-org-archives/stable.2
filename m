Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355635;
	b=1UGilXvamjfl+IFJCPobYljPIgdo1fO7N8y8MZWjsWptePDjlLrjRlnusDbSbjVnvJtZ
	 2X+Ql0a/0oPzUoVjECZ14AHlL5zEQrhPuS/vEdjqx79bcWl24uZhkA2RKrehZ2N/lHfhq
	 OHp7MM3YIfkRqsT2w5PObHJPNcp7/a+s3bw9Vw1pf9cYrto1QEEN8miBvjaYhlfCkIsvO
	 dWL5gVFbMdHDiBoHFRCpBsFFDEOfGebDY9kFTaT/c9ABitNC9TRhOKd4LEXrOqai2+snr
	 6vi0v7dmQ3qb//ks9qItrYECxHz9NtXxJMcknUpm75Ts98KLvA6KBd2z2JWNxBj98WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355635;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AbtgvgJkDNB+S8BRmeJPZSMymb8R6azpfwupcW6s6sk=;
	b=cu8I7g7NhMP/U7im/9flFZ13xwxY3M+7JU4ouy8RSzSolB8ODjlgac1Y+Otcmo/KC54J
	 t6KaeMF5M9obxBt1dOuVRRalG6cQg5kZem/7Oiw50gyA6PthMSjP0spguPDIg317LJUXU
	 DZWc10tFdprZYx/h+tX25KBBE6OVjluD5tBgsLB9Ya+6+CemmqhuYgpg+3lgdbhnPG6t3
	 CL0s5fUhfOKz2tf++CbqSl2oOiQEt/VmwHhAX+p5UgMliP9n/JfS9kr+Rlj+MLW73iDzb
	 tMn/vYEGUqgZymdDXp+OHsn3BJBqLgVouenaKhMZvYpuHEq7FyiXmKEkrJ+jyzMi9LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y8NKKT1d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E05606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y8NKKT1d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED1A21F00936;
	Tue, 15 Dec 2026 17:27:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797355634;
	bh=AbtgvgJkDNB+S8BRmeJPZSMymb8R6azpfwupcW6s6sk=;
	h=Subject:To:Cc:From:Date;
	b=y8NKKT1dCs44Tc5yb6u7rrIAg+4/8uEBxIl2gbDuXvKpNEofxrQdoP6/KsHtmqkAX
	 X/YjwgnoE1CMkAGLvej8qYen3lR2RTmbv+WC/gnF4xpm4FAhSSV7rP4TYlhb4jk4LE
	 nLowJgkjLPB+BWbRF+NIv79gXCxktNJ2yexNIqPg=
Subject: FAILED: patch "[PATCH] power: supply: core: fix use-after-free of supplier names" failed to apply to 6.6-stable tree
To: andre.draszik@linaro.org,sebastian.reichel@collabora.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 18:17:31 +0100
Message-ID: <2026121531-negative-chafe-e659@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x ae66bd41b86fd8f69950054d5de8c721550161da
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121531-negative-chafe-e659@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From ae66bd41b86fd8f69950054d5de8c721550161da Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>
Date: Thu, 26 Nov 2026 12:07:52 +0000
Subject: [PATCH] power: supply: core: fix use-after-free of supplier names
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A consumer's psy->supplied_from[] array keeps pointing at the supplier's
desc->name after the supplier is unregistered. That pointer dangles once
the name is freed or when the name lives in the supplier's module
.rodata and the module is unloaded.

Every subsequent power_supply_changed() passes that freed pointer to
strcmp() in __power_supply_is_supplied_by(), triggering a
use-after-free. If the freed memory is poisoned or reused, consumers
also fail to match the supplier when it is bound again:

    BUG: KASAN: slab-use-after-free in strcmp+0x40/0x80
    Read of size 1 at addr ffff0008039e8840 by task kworker/4:2/173
    Workqueue: events power_supply_changed_work
    Call trace:
     kasan_report+0xb0/0x108
     __asan_load1+0x98/0xa0
     strcmp+0x40/0x80
     __power_supply_is_supplied_by+0x98/0x160
     __power_supply_changed_work+0x2c/0x68
     psy_for_each_psy_cb+0x44/0x60
     class_for_each_device+0x178/0x1c0
     power_supply_changed_work+0x100/0x238
     process_one_work+0x4a0/0x960

    Allocated by task 60:
     devm_kmalloc+0x6c/0x180
     tcpm_register_port+0x840/0xd30 [tcpm]
     tcpci_register_port+0x2a8/0x400 [tcpci]
     max_tcpci_probe+0x224/0x430 [tcpci_maxim]
     i2c_device_probe+0x254/0x4c0

    Freed by task 238:
     kfree+0x228/0x5f0
     dr_node_free+0x18/0x38
     release_nodes+0xb4/0xe8
     devres_release_group+0x1ec/0x248
     i2c_device_remove+0x70/0x138
     device_remove+0x74/0xc0
     device_release_driver_internal+0x2b0/0x330
     driver_detach+0x78/0x100
     bus_remove_driver+0xa4/0x160
     driver_unregister+0x4c/0x88
     i2c_del_driver+0x5c/0xb0
     max_tcpci_i2c_driver_exit+0x18/0x5a8 [tcpci_maxim]

__power_supply_populate_supplied_from() stores epsy->desc->name directly
in psy->supplied_from[] without duplicating the string, so the consumer
borrows memory tied to the supplier's device or module lifetime.

Make psy->supplied_from const char ** (removing the now-redundant cast
in power_supply_check_supplies_by_name()), duplicate the supplier name
with devm_kstrdup_const() on the consumer device, and return -ENOMEM
(releasing the fwnode reference) on allocation failure.

Fixes: f6e0b081fb30 ("power_supply: Populate supplied_from hierarchy from the device tree")
Cc: stable@vger.kernel.org # 6.18+
Signed-off-by: André Draszik <andre.draszik@linaro.org>
Link: https://patch.msgid.link/20261126-psy-core-supplier-fixes-v1-1-33de6aa53cd8@linaro.org
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 390968368886..e90d75abbd1d 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -209,8 +209,7 @@ static int power_supply_check_supplies_by_name(struct power_supply *psy)
 		return -ENOMEM;
 
 	ret = device_property_read_string_array(parent, "supplied-from",
-						(const char **)psy->supplied_from,
-						nval);
+						psy->supplied_from, nval);
 	if (ret < 0)
 		return ret;
 
@@ -224,6 +223,7 @@ static int __power_supply_populate_supplied_from(struct power_supply *epsy,
 {
 	struct power_supply *psy = data;
 	struct fwnode_handle *np;
+	const char *name;
 	int i = 0;
 
 	do {
@@ -232,9 +232,15 @@ static int __power_supply_populate_supplied_from(struct power_supply *epsy,
 			break;
 
 		if (np == epsy->dev.fwnode) {
+			name = devm_kstrdup_const(&psy->dev, epsy->desc->name,
+						  GFP_KERNEL);
+			if (!name) {
+				fwnode_handle_put(np);
+				return -ENOMEM;
+			}
 			dev_dbg(&psy->dev, "%s: Found supply : %s\n",
 				psy->desc->name, epsy->desc->name);
-			psy->supplied_from[i-1] = (char *)epsy->desc->name;
+			psy->supplied_from[i - 1] = name;
 			psy->num_supplies++;
 			fwnode_handle_put(np);
 			break;
diff --git a/include/linux/power_supply.h b/include/linux/power_supply.h
index 3cfe2520862e..e93099fe590c 100644
--- a/include/linux/power_supply.h
+++ b/include/linux/power_supply.h
@@ -346,7 +346,7 @@ struct power_supply {
 	char **supplied_to;
 	size_t num_supplicants;
 
-	char **supplied_from;
+	const char **supplied_from;
 	size_t num_supplies;
 
 	/* Driver private data */

