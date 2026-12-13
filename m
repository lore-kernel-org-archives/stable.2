Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175961;
	b=g2pxAXHysob8pwbCg1uGUgwGZ0vHb4OY7g27gjG/gjPCoCf4zm1qfU+6wpFrvAcNlh3P
	 J7rQLmARbneOOvb/c2cYxVminOO/SZMbf/5bSLRN0vNwXanEA7CjXgMhyfarT3TqCGg51
	 1lpo8RiVCf7DTzu3heo3K3DQBRymJya/RNaEZFzLSo4zO/ke9iYG0TcitkQrdz5X+zOY4
	 2x6SPjvggsZPVu16fzY3QhZFzVpHbnvZn24AzfSD+nwYyqws/cLRDeycdbLfZEe00tTmf
	 hSJE2ESNtxGOpEJq2DWcNHBsofXG67k8hFAXuyTzltY9E3RJVgXDsodlZ4t6MT6f89A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175961;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BLwckqBUlJp/GCa3uGat5eVSyFesTN0EaSp/0WS8itk=;
	b=PndPycYXlRs2j68Ba6+gnvWnqNSOwd7yX0bL2HDO13Jx4RvytUyWHC8j+HVzYMpeo/47
	 n3gqwDWewW/Mlr9G8afllaHJKUHt+/OuEMQdmlRGmY7c4HtW2ybgpz5OhaBIAei2crmGS
	 OY1sxuAD5eT3tQArxwSylv76za7ZWcAwBoKveswoQCl4jhUCDx0KZnMKjmhMSGJQOEpYV
	 4fSVSJS8XzJMCqDTN8unrI+b9isUq5NmnreRWcWPBOvHAAgY/4OOIh1bMc/0TCUJB5XnK
	 0H107Ut+pSEPcNEUtfLFpRvGB6c6N0uJn2OipxgtaXpN02SUgkeZ7PSKQvr+eHqYhug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SWi5CR3D;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9253A606A32C;
	Sun, 13 Dec 2026 15:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9253A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SWi5CR3D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797175960; x=1828711960;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=BLwckqBUlJp/GCa3uGat5eVSyFesTN0EaSp/0WS8itk=;
  b=SWi5CR3DC/8w2A4wb01426MmocZ0TR7e5T5IE65f92an2C10IkXAhBQx
   Et9rRzF+sBCFjdDPLU5k+YDQ94ECuZxr3UNoy7VXVzz/aY82f7AkoMQWj
   EVpQy4ZQVO8ZyP3nGMLhSGzRh3MavVT4K+/8A3GLMzrt5W4yrgslxyxs/
   YhQwJvXiA9UBdmtpppGOuy5Q0CJsAcpdqjRUphWIrgABP0/pWtoA+Ctyu
   WT7Kxf/qoTSj1393LngRS36yViX+AXG3Am3FlJzdPv/9YUCrgYHHqQzO8
   zcXY9jVEoPGXcTs0PS4jKsmDKKwHdDjSreZKdspSjkitKdt0ubrXIYBLf
   g==;
X-CSE-ConnectionGUID: 9hwMAHfrTuGSus2axzPIXA==
X-CSE-MsgGUID: YLSRzpUuQLGEg4a48vFcyw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6156999"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6156999"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 07:32:39 -0800
X-CSE-ConnectionGUID: rD/5Wo6MQ3qX1mtQoY2KDw==
X-CSE-MsgGUID: 4BbsAVSdRsWE1cdPFlopuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="7884110"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa010.jf.intel.com with ESMTP; 13 Dec 2026 07:32:36 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xclYw-00000000EvD-1iEl;
	Sun, 13 Dec 2026 15:32:34 +0000
Date: Sun, 13 Dec 2026 23:32:05 +0800
From: kernel test robot <lkp@intel.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Scott Branden <scott.branden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] misc: bcm-vk: create tty workqueue before requesting its
 IRQ
Message-ID: <20261213232407.xnawpc78-lkp@intel.com>
References: <20261212150537.3853350-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212150537.3853350-1-yuanfuxie@stu.pku.edu.cn>

Hi Yuanfu,

kernel test robot noticed the following build errors:

[auto build test ERROR on char-misc/char-misc-testing]
[also build test ERROR on char-misc/char-misc-next char-misc/char-misc-linus linus/master v7.4-rc6 next-20261211]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Yuanfu-Xie/misc-bcm-vk-create-tty-workqueue-before-requesting-its-IRQ/20261212-230537
base:   char-misc/char-misc-testing
patch link:    https://lore.kernel.org/r/20261212150537.3853350-1-yuanfuxie%40stu.pku.edu.cn
patch subject: [PATCH] misc: bcm-vk: create tty workqueue before requesting its IRQ
config: i386-buildonly-randconfig-1003-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213232407.xnawpc78-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213232407.xnawpc78-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213232407.xnawpc78-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/misc/bcm-vk/bcm_vk_dev.c:1500:10: error: no member named 'tty_wq_thread' in 'struct bcm_vk'
    1500 |         if (vk->tty_wq_thread)
         |             ~~  ^
   1 error generated.


vim +1500 drivers/misc/bcm-vk/bcm_vk_dev.c

  1278	
  1279	static int bcm_vk_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
  1280	{
  1281		int err;
  1282		int i;
  1283		int id;
  1284		int irq;
  1285		char name[20];
  1286		struct bcm_vk *vk;
  1287		struct device *dev = &pdev->dev;
  1288		struct miscdevice *misc_device;
  1289		u32 boot_status;
  1290	
  1291		/* allocate vk structure which is tied to kref for freeing */
  1292		vk = kzalloc_obj(*vk);
  1293		if (!vk)
  1294			return -ENOMEM;
  1295	
  1296		kref_init(&vk->kref);
  1297		if (nr_ib_sgl_blk > BCM_VK_IB_SGL_BLK_MAX) {
  1298			dev_warn(dev, "Inband SGL blk %d limited to max %d\n",
  1299				 nr_ib_sgl_blk, BCM_VK_IB_SGL_BLK_MAX);
  1300			nr_ib_sgl_blk = BCM_VK_IB_SGL_BLK_MAX;
  1301		}
  1302		vk->ib_sgl_size = nr_ib_sgl_blk * VK_MSGQ_BLK_SIZE;
  1303		mutex_init(&vk->mutex);
  1304	
  1305		err = pci_enable_device(pdev);
  1306		if (err) {
  1307			dev_err(dev, "Cannot enable PCI device\n");
  1308			goto err_free_exit;
  1309		}
  1310		vk->pdev = pci_dev_get(pdev);
  1311	
  1312		err = pci_request_regions(pdev, DRV_MODULE_NAME);
  1313		if (err) {
  1314			dev_err(dev, "Cannot obtain PCI resources\n");
  1315			goto err_disable_pdev;
  1316		}
  1317	
  1318		/* make sure DMA is good */
  1319		err = dma_set_mask_and_coherent(&pdev->dev,
  1320						DMA_BIT_MASK(BCM_VK_DMA_BITS));
  1321		if (err) {
  1322			dev_err(dev, "failed to set DMA mask\n");
  1323			goto err_disable_pdev;
  1324		}
  1325	
  1326		/* The tdma is a scratch area for some DMA testings. */
  1327		if (nr_scratch_pages) {
  1328			vk->tdma_vaddr = dma_alloc_coherent
  1329						(dev,
  1330						 nr_scratch_pages * PAGE_SIZE,
  1331						 &vk->tdma_addr, GFP_KERNEL);
  1332			if (!vk->tdma_vaddr) {
  1333				err = -ENOMEM;
  1334				goto err_disable_pdev;
  1335			}
  1336		}
  1337	
  1338		pci_set_master(pdev);
  1339		pci_set_drvdata(pdev, vk);
  1340	
  1341		irq = pci_alloc_irq_vectors(pdev,
  1342					    VK_MSIX_IRQ_MIN_REQ,
  1343					    VK_MSIX_IRQ_MAX,
  1344					    PCI_IRQ_MSI | PCI_IRQ_MSIX);
  1345	
  1346		if (irq < VK_MSIX_IRQ_MIN_REQ) {
  1347			dev_err(dev, "failed to get min %d MSIX interrupts, irq(%d)\n",
  1348				VK_MSIX_IRQ_MIN_REQ, irq);
  1349			err = (irq >= 0) ? -EINVAL : irq;
  1350			goto err_disable_pdev;
  1351		}
  1352	
  1353		if (irq != VK_MSIX_IRQ_MAX)
  1354			dev_warn(dev, "Number of IRQs %d allocated - requested(%d).\n",
  1355				 irq, VK_MSIX_IRQ_MAX);
  1356	
  1357		for (i = 0; i < MAX_BAR; i++) {
  1358			/* multiple by 2 for 64 bit BAR mapping */
  1359			vk->bar[i] = pci_ioremap_bar(pdev, i * 2);
  1360			if (!vk->bar[i]) {
  1361				dev_err(dev, "failed to remap BAR%d\n", i);
  1362				err = -ENOMEM;
  1363				goto err_iounmap;
  1364			}
  1365		}
  1366	
  1367		id = ida_alloc(&bcm_vk_ida, GFP_KERNEL);
  1368		if (id < 0) {
  1369			err = id;
  1370			dev_err(dev, "unable to get id\n");
  1371			goto err_irq;
  1372		}
  1373	
  1374		vk->devid = id;
  1375		snprintf(name, sizeof(name), DRV_MODULE_NAME ".%d", id);
  1376		misc_device = &vk->miscdev;
  1377		misc_device->minor = MISC_DYNAMIC_MINOR;
  1378		misc_device->name = kstrdup(name, GFP_KERNEL);
  1379		if (!misc_device->name) {
  1380			err = -ENOMEM;
  1381			goto err_ida_remove;
  1382		}
  1383		misc_device->fops = &bcm_vk_fops;
  1384	
  1385		INIT_WORK(&vk->wq_work, bcm_vk_wq_handler);
  1386	
  1387		/* create dedicated workqueue */
  1388		vk->wq_thread = create_singlethread_workqueue(name);
  1389		if (!vk->wq_thread) {
  1390			dev_err(dev, "Fail to create workqueue thread\n");
  1391			err = -ENOMEM;
  1392			goto err_kfree_name;
  1393		}
  1394	
  1395		err = bcm_vk_msg_init(vk);
  1396		if (err) {
  1397			dev_err(dev, "failed to init msg queue info\n");
  1398			goto err_destroy_workqueue;
  1399		}
  1400	
  1401		/* sync other info */
  1402		bcm_vk_sync_card_info(vk);
  1403	
  1404		/* register for panic notifier */
  1405		vk->panic_nb.notifier_call = bcm_vk_on_panic;
  1406		err = atomic_notifier_chain_register(&panic_notifier_list,
  1407						     &vk->panic_nb);
  1408		if (err) {
  1409			dev_err(dev, "Fail to register panic notifier\n");
  1410			goto err_destroy_workqueue;
  1411		}
  1412	
  1413		snprintf(name, sizeof(name), KBUILD_MODNAME ".%d_ttyVK", id);
  1414		err = bcm_vk_tty_init(vk, name);
  1415		if (err)
  1416			goto err_unregister_panic_notifier;
  1417	
  1418		for (vk->num_irqs = 0;
  1419		     vk->num_irqs < VK_MSIX_MSGQ_MAX;
  1420		     vk->num_irqs++) {
  1421			err = devm_request_irq(dev, pci_irq_vector(pdev, vk->num_irqs),
  1422					       bcm_vk_msgq_irqhandler,
  1423					       IRQF_SHARED, DRV_MODULE_NAME, vk);
  1424			if (err)
  1425				goto err_bcm_vk_tty_exit;
  1426		}
  1427		/* one irq for notification from VK */
  1428		err = devm_request_irq(dev, pci_irq_vector(pdev, vk->num_irqs),
  1429				       bcm_vk_notf_irqhandler,
  1430				       IRQF_SHARED, DRV_MODULE_NAME, vk);
  1431		if (err)
  1432			goto err_bcm_vk_tty_exit;
  1433		vk->num_irqs++;
  1434	
  1435		for (i = 0;
  1436		     (i < VK_MSIX_TTY_MAX) && (vk->num_irqs < irq);
  1437		     i++, vk->num_irqs++) {
  1438			err = devm_request_irq(dev, pci_irq_vector(pdev, vk->num_irqs),
  1439					       bcm_vk_tty_irqhandler,
  1440					       IRQF_SHARED, DRV_MODULE_NAME, vk);
  1441			if (err)
  1442				goto err_bcm_vk_tty_exit;
  1443			bcm_vk_tty_set_irq_enabled(vk, i);
  1444		}
  1445	
  1446		err = misc_register(misc_device);
  1447		if (err) {
  1448			dev_err(dev, "failed to register device\n");
  1449			goto err_bcm_vk_tty_exit;
  1450		}
  1451	
  1452		/*
  1453		 * lets trigger an auto download.  We don't want to do it serially here
  1454		 * because at probing time, it is not supposed to block for a long time.
  1455		 */
  1456		boot_status = vkread32(vk, BAR_0, BAR_BOOT_STATUS);
  1457		if (auto_load) {
  1458			if ((boot_status & BOOT_STATE_MASK) == BROM_RUNNING) {
  1459				err = bcm_vk_trigger_autoload(vk);
  1460				if (err)
  1461					goto err_misc_deregister;
  1462			} else {
  1463				dev_err(dev,
  1464					"Auto-load skipped - BROM not in proper state (0x%x)\n",
  1465					boot_status);
  1466			}
  1467		}
  1468	
  1469		/* enable hb */
  1470		bcm_vk_hb_init(vk);
  1471	
  1472		dev_dbg(dev, "BCM-VK:%u created\n", id);
  1473	
  1474		return 0;
  1475	
  1476	err_misc_deregister:
  1477		misc_deregister(misc_device);
  1478	
  1479	err_bcm_vk_tty_exit:
  1480		bcm_vk_tty_exit(vk);
  1481	
  1482	err_unregister_panic_notifier:
  1483		atomic_notifier_chain_unregister(&panic_notifier_list,
  1484						 &vk->panic_nb);
  1485	
  1486	err_destroy_workqueue:
  1487		destroy_workqueue(vk->wq_thread);
  1488	
  1489	err_kfree_name:
  1490		kfree(misc_device->name);
  1491		misc_device->name = NULL;
  1492	
  1493	err_ida_remove:
  1494		ida_free(&bcm_vk_ida, id);
  1495	
  1496	err_irq:
  1497		for (i = 0; i < vk->num_irqs; i++)
  1498			devm_free_irq(dev, pci_irq_vector(pdev, i), vk);
  1499	
> 1500		if (vk->tty_wq_thread)
  1501			bcm_vk_tty_wq_exit(vk);
  1502	
  1503		pci_disable_msix(pdev);
  1504		pci_disable_msi(pdev);
  1505	
  1506	err_iounmap:
  1507		for (i = 0; i < MAX_BAR; i++) {
  1508			if (vk->bar[i])
  1509				pci_iounmap(pdev, vk->bar[i]);
  1510		}
  1511		pci_release_regions(pdev);
  1512	
  1513	err_disable_pdev:
  1514		if (vk->tdma_vaddr)
  1515			dma_free_coherent(&pdev->dev, nr_scratch_pages * PAGE_SIZE,
  1516					  vk->tdma_vaddr, vk->tdma_addr);
  1517	
  1518		pci_free_irq_vectors(pdev);
  1519		pci_disable_device(pdev);
  1520		pci_dev_put(pdev);
  1521	
  1522	err_free_exit:
  1523		kfree(vk);
  1524	
  1525		return err;
  1526	}
  1527	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
