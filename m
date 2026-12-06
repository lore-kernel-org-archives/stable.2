Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796560329;
	b=U20DBV7Lo6M3e74RCHg0gIm6YlbLOz5GqhS7whilZcDFZwSJHwTlXiUCjmYY644GARWa
	 HrwfbnZGAPzi3hHHFG2up5y58kwwGNqbrvWPfSUyqUYqw2l41cXuFGTm0TFQ0Bqc8JgiV
	 iiku3KI+rap2fFI0Zq63u+VV64SG8oqDlf6CoD3m3+QbO3RvkYsJ5CxMkE2v9Ov7RFjvE
	 bPpvZa5IW6Jmpvuf9fxfz44Mgjz1EBFudw7aqmHX1Yxejib7fY5qxi1uRJnxpUpFXQnj7
	 kQmM9+puCsRvfb4n5vcbAjhM6pOYZFCmB1kvGPFjo78qm8GRq6kJV551lY6itNSWlDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560329;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=t3La1uLWsiQMO664H+bgUBUzNHI9U27cWUJ2Jegudac=;
	b=h9eRHE/Ut5usTXFJj5IbjCYAZZ91OKUWlfPaw5QlxTyCrbeTXDNPc9V4KCDnJaVn1S6R
	 qKxnuqcy/B/opnQZ8nevgH74XLBtTr27TjOIdrIFkquQ14YYPvx5yZWZwg+SoKtXXp9ow
	 x0SwPi6je8kcF+uNptDfVo9WRqbhC4jBo/7KPBDu8kjg0Zy0U6mjLWi8yPOtm+uZWaBRF
	 i3+d1djsImtIjh98/L4T6KWpLLOMnHqoEV+DCStWmvPDHSGgVRIwMbjaPvdBHy6WT12XN
	 HrD/0wBwDwmxPDoEiH92hQFgWjRauA4OEjmMpPQ8QV2k7QPy8dMgC9LCeMwU6MVLc0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qWf+PW5Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29262606A69E;
	Sun,  6 Dec 2026 12:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qWf+PW5Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFFA51F0092B;
	Sun,  6 Dec 2026 12:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796560328;
	bh=t3La1uLWsiQMO664H+bgUBUzNHI9U27cWUJ2Jegudac=;
	h=From:To:Cc:Subject:Date;
	b=qWf+PW5YawpcSGDnKu1z5q1gaxAK5ACgkrf35V8ouZ7YXoNpgWczxIsHbAhjZF5My
	 Tuz5sLxqMCv8+XvIr+El2sXqXQwK6rQiADpY+TGYpXcS8y7sK/qZsmGyMQnAZ4L3A2
	 0SxLzRJVzsmGQ3XCauEVq76Ei5FEBOlDvEDY/4o0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 7.3.8
Date: Sun,  6 Dec 2026 21:31:52 +0900
Message-ID: <2026120653-flavorful-silt-4e8d@gregkh>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm announcing the release of the 7.3.8 kernel.

All users of the 7.3 kernel series must upgrade.

The updated 7.3.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-7.3.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 .clang-format                                                                           |    1 
 Documentation/admin-guide/mm/kho.rst                                                    |    4 
 Documentation/arch/arm64/silicon-errata.rst                                             |    6 
 Documentation/bpf/signing.rst                                                           |    3 
 Documentation/networking/tls.rst                                                        |    7 
 Documentation/trace/boottime-trace.rst                                                  |    8 
 Makefile                                                                                |    6 
 arch/arc/include/asm/io.h                                                               |   13 
 arch/arm/boot/dts/st/Makefile                                                           |    4 
 arch/arm64/boot/dts/arm/corstone1000-a320.dtsi                                          |    2 
 arch/arm64/boot/dts/st/stm32mp231.dtsi                                                  |   16 
 arch/arm64/boot/dts/st/stm32mp233.dtsi                                                  |    1 
 arch/arm64/boot/dts/st/stm32mp251.dtsi                                                  |   14 
 arch/arm64/boot/dts/st/stm32mp253.dtsi                                                  |    1 
 arch/arm64/include/asm/kexec.h                                                          |    2 
 arch/arm64/include/asm/neon-intrinsics.h                                                |   24 
 arch/arm64/kernel/cpufeature.c                                                          |    3 
 arch/arm64/kernel/machine_kexec.c                                                       |    7 
 arch/arm64/kernel/probes/uprobes.c                                                      |    6 
 arch/arm64/kernel/relocate_kernel.S                                                     |   11 
 arch/arm64/kernel/vmlinux.lds.S                                                         |    5 
 arch/arm64/mm/mmu.c                                                                     |    3 
 arch/arm64/net/bpf_jit_comp.c                                                           |    7 
 arch/parisc/kernel/entry.S                                                              |    4 
 arch/parisc/kernel/ftrace.c                                                             |    2 
 arch/parisc/kernel/irq.c                                                                |    4 
 arch/powerpc/include/asm/hw_irq.h                                                       |    2 
 arch/powerpc/kernel/eeh.c                                                               |    6 
 arch/powerpc/kernel/module_32.c                                                         |    3 
 arch/powerpc/kvm/book3s_64_mmu_hv.c                                                     |   33 
 arch/powerpc/kvm/book3s_hv.c                                                            |    4 
 arch/powerpc/kvm/book3s_hv_nested.c                                                     |   34 
 arch/powerpc/kvm/book3s_xive.c                                                          |    5 
 arch/powerpc/xmon/xmon.c                                                                |    3 
 arch/riscv/include/asm/pgalloc.h                                                        |   14 
 arch/riscv/include/asm/pgtable-32.h                                                     |    4 
 arch/riscv/include/asm/pgtable-64.h                                                     |   50 
 arch/riscv/include/asm/pgtable.h                                                        |    4 
 arch/riscv/include/asm/switch_to.h                                                      |   30 
 arch/riscv/include/asm/vector.h                                                         |    2 
 arch/riscv/include/asm/vmalloc.h                                                        |    5 
 arch/riscv/kernel/cpu.c                                                                 |    4 
 arch/riscv/kernel/efi.c                                                                 |    2 
 arch/riscv/kernel/entry.S                                                               |    6 
 arch/riscv/kernel/kernel_mode_fpu.c                                                     |    4 
 arch/riscv/kernel/probes/uprobes.c                                                      |    6 
 arch/riscv/kernel/signal.c                                                              |    2 
 arch/riscv/kernel/unaligned_access_speed.c                                              |    4 
 arch/riscv/mm/init.c                                                                    |  105 -
 arch/riscv/mm/kasan_init.c                                                              |   20 
 arch/riscv/mm/pgtable.c                                                                 |    4 
 arch/riscv/mm/ptdump.c                                                                  |    4 
 arch/s390/appldata/appldata_base.c                                                      |   12 
 arch/s390/kernel/cert_store.c                                                           |  139 -
 arch/x86/Kconfig                                                                        |    2 
 arch/x86/Makefile                                                                       |    1 
 arch/x86/kernel/apic/msi.c                                                              |    2 
 arch/x86/kernel/cpu/mce/core.c                                                          |   18 
 arch/x86/kernel/cpu/resctrl/monitor.c                                                   |    1 
 arch/x86/kernel/uprobes.c                                                               |   15 
 arch/x86/net/bpf_jit_comp.c                                                             |   11 
 arch/x86/platform/efi/efi.c                                                             |   34 
 arch/x86/platform/efi/quirks.c                                                          |    4 
 block/blk-iocost.c                                                                      |    3 
 block/blk-pm.c                                                                          |   13 
 block/ioctl.c                                                                           |   13 
 drivers/accel/rocket/rocket_core.h                                                      |    4 
 drivers/accel/rocket/rocket_drv.c                                                       |   96 -
 drivers/accel/rocket/rocket_drv.h                                                       |   13 
 drivers/accel/rocket/rocket_gem.c                                                       |   33 
 drivers/accel/rocket/rocket_gem.h                                                       |    4 
 drivers/accel/rocket/rocket_job.c                                                       |    6 
 drivers/accel/rocket/rocket_job.h                                                       |    2 
 drivers/acpi/cppc_acpi.c                                                                |    9 
 drivers/acpi/device_pm.c                                                                |   15 
 drivers/acpi/glue.c                                                                     |    8 
 drivers/android/binder/error.rs                                                         |    1 
 drivers/android/binder/thread.rs                                                        |   68 
 drivers/ata/libata-core.c                                                               |    3 
 drivers/ata/libata-scsi.c                                                               |    2 
 drivers/block/ublk_drv.c                                                                |   25 
 drivers/bluetooth/btintel_pcie.c                                                        |   31 
 drivers/bluetooth/hci_qca.c                                                             |    1 
 drivers/char/tpm/tpm-chip.c                                                             |   24 
 drivers/char/tpm/tpm-interface.c                                                        |   22 
 drivers/comedi/drivers/comedi_bond.c                                                    |   24 
 drivers/cpufreq/cppc_cpufreq.c                                                          |   14 
 drivers/cpufreq/cpufreq.c                                                               |    8 
 drivers/cpufreq/intel_pstate.c                                                          |   52 
 drivers/dma/idxd/cdev.c                                                                 |    1 
 drivers/dma/sh/rcar-dmac.c                                                              |    4 
 drivers/dma/stm32/stm32-mdma.c                                                          |    1 
 drivers/edac/i5000_edac.c                                                               |    4 
 drivers/firmware/arm_ffa/driver.c                                                       |   11 
 drivers/firmware/arm_scmi/notify.c                                                      |    4 
 drivers/firmware/arm_scmi/transports/Kconfig                                            |    2 
 drivers/firmware/arm_scmi/transports/mailbox.c                                          |    7 
 drivers/firmware/arm_scmi/vendors/imx/imx-sm-misc.c                                     |   18 
 drivers/firmware/efi/libstub/Makefile                                                   |    7 
 drivers/firmware/efi/libstub/tpm.c                                                      |    2 
 drivers/gpio/gpio-davinci.c                                                             |    4 
 drivers/gpio/gpio-ljca.c                                                                |   11 
 drivers/gpio/gpio-mlxbf2.c                                                              |   29 
 drivers/gpio/gpio-mvebu.c                                                               |   24 
 drivers/gpio/gpio-virtio.c                                                              |   13 
 drivers/gpio/gpiolib-cdev.c                                                             |   95 
 drivers/gpio/gpiolib-shared.c                                                           |    5 
 drivers/gpio/gpiolib.c                                                                  |   51 
 drivers/gpu/drm/amd/amdgpu/amdgpu_atpx_handler.c                                        |   13 
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c                                                 |   14 
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c                                                 |   39 
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c                                                 |   52 
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.h                                                 |    4 
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c                                                 |    4 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c                                                 |   33 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c                                                  |   39 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h                                                  |   13 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_tlb_fence.c                                        |   22 
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c                                                  |    1 
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c                                                  |    1 
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c                                                  |    1 
 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c                                                   |    7 
 drivers/gpu/drm/amd/amdgpu/gmc_v9_0.c                                                   |   13 
 drivers/gpu/drm/amd/amdgpu/soc21.c                                                      |    3 
 drivers/gpu/drm/amd/amdgpu/vce_v1_0.c                                                   |   25 
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c                                                |    6 
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c                                                |   20 
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h                                                   |    9 
 drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c                                  |   44 
 drivers/gpu/drm/amd/amdkfd/kfd_queue.c                                                  |   17 
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c                                                    |   74 
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c                                       |  137 +
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c                             |    9 
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c                             |   19 
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.h                             |    3 
 drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_test.c                  |   14 
 drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c                  |   90 
 drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42/dcn42_clk_mgr.c                            |    3 
 drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42b/dcn42b_clk_mgr.c                          |    4 
 drivers/gpu/drm/amd/display/dc/clk_mgr/dcn60/dalsmc.h                                   |    3 
 drivers/gpu/drm/amd/display/dc/clk_mgr/dcn60/dcn60_clk_mgr.c                            |    3 
 drivers/gpu/drm/amd/display/dc/core/dc.c                                                |   18 
 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/inc/bounding_boxes/dcn42b_soc_bb.h          |    4 
 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/inc/bounding_boxes/utm_qos_model_dchub_v2.h |   32 
 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/inc/bounding_boxes/utm_qos_model_dchub_v3.h |    2 
 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_calcs_dchub.c  |    8 
 drivers/gpu/drm/amd/display/dc/link/link_dpms.c                                         |    2 
 drivers/gpu/drm/amd/display/modules/freesync/freesync.c                                 |   12 
 drivers/gpu/drm/amd/display/modules/power/power_psr.c                                   |    9 
 drivers/gpu/drm/amd/include/asic_reg/vce/vce_1_0_sh_mask.h                              |    2 
 drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c                                     |   14 
 drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c                                          |    2 
 drivers/gpu/drm/drm_syncobj.c                                                           |   44 
 drivers/gpu/drm/drm_vblank.c                                                            |   34 
 drivers/gpu/drm/gud/gud_drv.c                                                           |   13 
 drivers/gpu/drm/i915/display/intel_cdclk.c                                              |   13 
 drivers/gpu/drm/i915/display/intel_ddi.c                                                |    6 
 drivers/gpu/drm/i915/display/intel_display.c                                            |   11 
 drivers/gpu/drm/i915/display/intel_dp_aux.c                                             |   39 
 drivers/gpu/drm/i915/display/intel_dpll_mgr.c                                           |    3 
 drivers/gpu/drm/i915/display/intel_dsb.c                                                |   16 
 drivers/gpu/drm/i915/display/intel_fbdev.c                                              |   13 
 drivers/gpu/drm/i915/display/intel_pps.c                                                |   14 
 drivers/gpu/drm/i915/display/intel_psr.c                                                |   41 
 drivers/gpu/drm/i915/display/intel_tc.c                                                 |    9 
 drivers/gpu/drm/i915/i915_vma.c                                                         |    2 
 drivers/gpu/drm/i915/i915_vma_types.h                                                   |    3 
 drivers/gpu/drm/meson/meson_encoder_dsi.c                                               |    2 
 drivers/gpu/drm/msm/adreno/adreno_gpu.c                                                 |    4 
 drivers/gpu/drm/msm/msm_drv.c                                                           |    3 
 drivers/gpu/drm/msm/msm_gem_submit.c                                                    |    5 
 drivers/gpu/drm/msm/msm_gem_vma.c                                                       |   11 
 drivers/gpu/drm/nouveau/include/nvkm/engine/falcon.h                                    |    1 
 drivers/gpu/drm/nouveau/nouveau_display.c                                               |   11 
 drivers/gpu/drm/nouveau/nouveau_sched.c                                                 |    6 
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.c                                         |    6 
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h                                          |    1 
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/ga100.c                                         |    1 
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/ga102.c                                         |    1 
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c                                   |   32 
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c                                   |    4 
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/tu102.c                                         |    1 
 drivers/gpu/drm/nouveau/nvkm/subdev/instmem/nv50.c                                      |   19 
 drivers/gpu/drm/nouveau/nvkm/subdev/instmem/priv.h                                      |    3 
 drivers/gpu/drm/radeon/radeon_atombios.c                                                |   22 
 drivers/gpu/drm/radeon/radeon_atpx_handler.c                                            |   13 
 drivers/gpu/drm/scheduler/sched_rq.c                                                    |    7 
 drivers/gpu/drm/tilcdc/tilcdc_drv.c                                                     |    6 
 drivers/gpu/drm/ttm/tests/ttm_pool_test.c                                               |    2 
 drivers/gpu/drm/ttm/ttm_pool.c                                                          |    1 
 drivers/gpu/drm/vc4/vc4_bo.c                                                            |   43 
 drivers/gpu/drm/vc4/vc4_crtc.c                                                          |  126 -
 drivers/gpu/drm/vc4/vc4_drv.h                                                           |   21 
 drivers/gpu/drm/vc4/vc4_gem.c                                                           |   20 
 drivers/gpu/drm/vc4/vc4_hvs.c                                                           |   18 
 drivers/gpu/drm/vc4/vc4_irq.c                                                           |   41 
 drivers/gpu/drm/vc4/vc4_v3d.c                                                           |    7 
 drivers/gpu/drm/vc4/vc4_validate.c                                                      |   15 
 drivers/gpu/drm/vc4/vc4_validate_shaders.c                                              |    7 
 drivers/gpu/drm/vmwgfx/vmwgfx_bo.c                                                      |    3 
 drivers/gpu/drm/vmwgfx/vmwgfx_cursor_plane.c                                            |  166 +
 drivers/gpu/drm/vmwgfx/vmwgfx_cursor_plane.h                                            |    4 
 drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c                                                 |  208 ++
 drivers/gpu/drm/vmwgfx/vmwgfx_gem.c                                                     |   11 
 drivers/gpu/drm/vmwgfx/vmwgfx_gmrid_manager.c                                           |   55 
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c                                                     |    6 
 drivers/gpu/drm/vmwgfx/vmwgfx_msg.c                                                     |   21 
 drivers/gpu/drm/vmwgfx/vmwgfx_resource.c                                                |    1 
 drivers/gpu/drm/vmwgfx/vmwgfx_shader.c                                                  |    2 
 drivers/gpu/drm/vmwgfx/vmwgfx_streamoutput.c                                            |    2 
 drivers/gpu/drm/vmwgfx/vmwgfx_surface.c                                                 |   22 
 drivers/gpu/drm/vmwgfx/vmwgfx_validation.h                                              |   13 
 drivers/gpu/drm/xe/xe_device.c                                                          |   11 
 drivers/gpu/drm/xe/xe_dma_buf.c                                                         |   76 
 drivers/gpu/drm/xe/xe_exec_queue.c                                                      |    1 
 drivers/gpu/drm/xe/xe_ggtt.c                                                            |    2 
 drivers/gpu/drm/xe/xe_guc.c                                                             |    1 
 drivers/gpu/drm/xe/xe_guc_ads.c                                                         |    2 
 drivers/gpu/drm/xe/xe_guc_ct.c                                                          |    2 
 drivers/gpu/drm/xe/xe_guc_log.c                                                         |    2 
 drivers/gpu/drm/xe/xe_guc_relay.c                                                       |    2 
 drivers/gpu/drm/xe/xe_guc_tlb_inval.c                                                   |   14 
 drivers/gpu/drm/xe/xe_hw_engine_class_sysfs.c                                           |    1 
 drivers/gpu/drm/xe/xe_hw_engine_group.c                                                 |    2 
 drivers/gpu/drm/xe/xe_hwmon.c                                                           |   22 
 drivers/gpu/drm/xe/xe_hwmon.h                                                           |    2 
 drivers/gpu/drm/xe/xe_mmio.c                                                            |    1 
 drivers/gpu/drm/xe/xe_oa.c                                                              |    1 
 drivers/gpu/drm/xe/xe_pm.c                                                              |    2 
 drivers/gpu/drm/xe/xe_pt.c                                                              |    2 
 drivers/gpu/drm/xe/xe_pxp.c                                                             |    2 
 drivers/gpu/drm/xe/xe_query.c                                                           |    6 
 drivers/gpu/drm/xe/xe_shrinker.c                                                        |    3 
 drivers/gpu/drm/xe/xe_sriov.c                                                           |    2 
 drivers/gpu/drm/xe/xe_sync.c                                                            |   34 
 drivers/gpu/drm/xe/xe_tile.c                                                            |    2 
 drivers/gpu/drm/xe/xe_tuning.c                                                          |    2 
 drivers/gpu/drm/xe/xe_uc_fw.c                                                           |    2 
 drivers/gpu/drm/xe/xe_vm.c                                                              |    1 
 drivers/gpu/drm/xe/xe_vm_madvise.c                                                      |    5 
 drivers/gpu/drm/xe/xe_wa.c                                                              |    2 
 drivers/gpu/drm/xe/xe_wopcm.c                                                           |    2 
 drivers/hid/hid-corsair.c                                                               |    6 
 drivers/hid/hid-letsketch.c                                                             |   21 
 drivers/hid/hid-magicmouse.c                                                            |    2 
 drivers/hid/hid-nintendo.c                                                              |    2 
 drivers/hid/hid-sensor-custom.c                                                         |  119 -
 drivers/hid/hid-sensor-hub.c                                                            |   27 
 drivers/hid/hid-vivaldi-common.c                                                        |   87 
 drivers/hid/intel-thc-hid/Kconfig                                                       |    1 
 drivers/hwmon/ads7871.c                                                                 |    4 
 drivers/hwmon/dell-smm-hwmon.c                                                          |    9 
 drivers/hwmon/hwmon.c                                                                   |    7 
 drivers/hwmon/nct6775-core.c                                                            |   22 
 drivers/hwmon/sht3x.c                                                                   |    4 
 drivers/hwmon/w83791d.c                                                                 |    4 
 drivers/hwmon/w83792d.c                                                                 |    4 
 drivers/infiniband/hw/ionic/ionic_lif_cfg.c                                             |    2 
 drivers/infiniband/hw/ionic/ionic_res.h                                                 |   23 
 drivers/infiniband/hw/mlx5/devx.c                                                       |    6 
 drivers/infiniband/hw/mlx5/main.c                                                       |    3 
 drivers/infiniband/sw/siw/siw.h                                                         |    1 
 drivers/infiniband/sw/siw/siw_mem.c                                                     |    2 
 drivers/infiniband/ulp/rtrs/rtrs-clt.c                                                  |    8 
 drivers/infiniband/ulp/srpt/ib_srpt.c                                                   |   21 
 drivers/infiniband/ulp/srpt/ib_srpt.h                                                   |    4 
 drivers/input/joystick/xpad.c                                                           |    5 
 drivers/input/misc/da7280.c                                                             |    1 
 drivers/input/mouse/cyapa.c                                                             |    4 
 drivers/input/mouse/trackpoint.c                                                        |    2 
 drivers/input/mouse/trackpoint.h                                                        |    1 
 drivers/input/touchscreen/goodix_fwupload.c                                             |    4 
 drivers/iommu/iommufd/pages.c                                                           |   15 
 drivers/iommu/vsi-iommu.c                                                               |   17 
 drivers/irqchip/Kconfig                                                                 |    2 
 drivers/irqchip/irq-gic-v4.c                                                            |   39 
 drivers/memory/tegra/tegra186.c                                                         |    1 
 drivers/memory/tegra/tegra210-emc-core.c                                                |   16 
 drivers/net/dsa/b53/b53_common.c                                                        |  209 +-
 drivers/net/dsa/b53/b53_priv.h                                                          |    4 
 drivers/net/dsa/b53/b53_regs.h                                                          |    1 
 drivers/net/dsa/b53/b53_srab.c                                                          |    2 
 drivers/net/dsa/bcm_sf2.c                                                               |    4 
 drivers/net/dsa/ocelot/felix.c                                                          |   13 
 drivers/net/ethernet/broadcom/asp2/bcmasp.c                                             |    2 
 drivers/net/ethernet/broadcom/bcm4908_enet.c                                            |  143 +
 drivers/net/ethernet/broadcom/bcmsysport.c                                              |   20 
 drivers/net/ethernet/broadcom/bnxt/bnxt.c                                               |   47 
 drivers/net/ethernet/broadcom/genet/bcmgenet.c                                          |   19 
 drivers/net/ethernet/broadcom/tg3.c                                                     |   43 
 drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c                                      |    4 
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c                                        |   28 
 drivers/net/ethernet/freescale/gianfar.c                                                |    1 
 drivers/net/ethernet/google/gve/gve.h                                                   |   14 
 drivers/net/ethernet/google/gve/gve_adminq.c                                            |    4 
 drivers/net/ethernet/google/gve/gve_buffer_mgmt_dqo.c                                   |    4 
 drivers/net/ethernet/google/gve/gve_main.c                                              |  172 +
 drivers/net/ethernet/google/gve/gve_rx.c                                                |    8 
 drivers/net/ethernet/google/gve/gve_utils.c                                             |   12 
 drivers/net/ethernet/google/gve/gve_utils.h                                             |    2 
 drivers/net/ethernet/intel/e1000/e1000_main.c                                           |    3 
 drivers/net/ethernet/intel/i40e/i40e_ethtool.c                                          |    9 
 drivers/net/ethernet/intel/iavf/iavf_adminq.c                                           |    1 
 drivers/net/ethernet/intel/iavf/iavf_main.c                                             |    1 
 drivers/net/ethernet/intel/iavf/iavf_ptp.c                                              |   12 
 drivers/net/ethernet/intel/ice/devlink/devlink.c                                        |    2 
 drivers/net/ethernet/intel/ice/ice_tc_lib.c                                             |    3 
 drivers/net/ethernet/marvell/prestera/prestera_main.c                                   |   17 
 drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_encap.c                               |    2 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h                             |    5 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_txrx.h                            |   21 
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c                                         |    2 
 drivers/net/ethernet/mellanox/mlx5/core/eswitch.c                                       |    3 
 drivers/net/ethernet/mellanox/mlx5/core/steering/hws/fs_hws.c                           |    2 
 drivers/net/ethernet/mellanox/mlx5/core/steering/sws/dr_icm_pool.c                      |   32 
 drivers/net/ethernet/meta/fbnic/fbnic_csr.h                                             |    3 
 drivers/net/ethernet/meta/fbnic/fbnic_debugfs.c                                         |    3 
 drivers/net/ethernet/meta/fbnic/fbnic_ethtool.c                                         |   11 
 drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.c                                        |   24 
 drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.h                                        |    1 
 drivers/net/ethernet/meta/fbnic/fbnic_pci.c                                             |   16 
 drivers/net/ethernet/meta/fbnic/fbnic_txrx.c                                            |   93 
 drivers/net/ethernet/microchip/encx24j600.c                                             |    3 
 drivers/net/ethernet/qualcomm/qca_spi.c                                                 |    4 
 drivers/net/ethernet/stmicro/stmmac/dwmac1000.h                                         |    2 
 drivers/net/ethernet/stmicro/stmmac/dwmac1000_dma.c                                     |    8 
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c                                     |    6 
 drivers/net/ethernet/stmicro/stmmac/enh_desc.c                                          |    8 
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c                                       |   18 
 drivers/net/phy/realtek/realtek_main.c                                                  |    2 
 drivers/net/tun.c                                                                       |   70 
 drivers/net/usb/smsc75xx.c                                                              |    8 
 drivers/net/wireless/ath/ath10k/core.c                                                  |    1 
 drivers/net/wireless/ath/ath10k/thermal.c                                               |    9 
 drivers/net/wireless/ath/ath10k/thermal.h                                               |    2 
 drivers/net/wireless/ath/ath9k/wmi.c                                                    |    5 
 drivers/net/wireless/intel/iwlwifi/mvm/ops.c                                            |   12 
 drivers/net/wireless/realtek/rtw89/core.c                                               |   12 
 drivers/nvme/common/auth.c                                                              |    6 
 drivers/nvme/host/core.c                                                                |   11 
 drivers/nvme/host/multipath.c                                                           |    7 
 drivers/nvme/host/nvme.h                                                                |   13 
 drivers/nvme/host/sysfs.c                                                               |    3 
 drivers/nvme/host/tcp.c                                                                 |  172 +
 drivers/nvme/target/admin-cmd.c                                                         |   51 
 drivers/nvme/target/fabrics-cmd.c                                                       |    3 
 drivers/nvme/target/fc.c                                                                |   13 
 drivers/nvme/target/fcloop.c                                                            |    2 
 drivers/nvme/target/io-cmd-file.c                                                       |   47 
 drivers/nvme/target/loop.c                                                              |    1 
 drivers/nvme/target/pr.c                                                                |   10 
 drivers/nvme/target/tcp.c                                                               |   42 
 drivers/nvme/target/zns.c                                                               |    3 
 drivers/phy/Kconfig                                                                     |    1 
 drivers/phy/ingenic/phy-ingenic-usb.c                                                   |    1 
 drivers/phy/qualcomm/phy-qcom-qmp-pcie.c                                                |   31 
 drivers/phy/rockchip/phy-rockchip-naneng-combphy.c                                      |    3 
 drivers/phy/rockchip/phy-rockchip-snps-pcie3.c                                          |    9 
 drivers/phy/ti/phy-ti-pipe3.c                                                           |   63 
 drivers/reset/core.c                                                                    |   69 
 drivers/reset/reset-scmi.c                                                              |    1 
 drivers/reset/spacemit/reset-spacemit-k1.c                                              |   18 
 drivers/s390/block/dasd.c                                                               |    5 
 drivers/s390/block/dasd_alias.c                                                         |    2 
 drivers/s390/block/dasd_eckd.c                                                          |   66 
 drivers/s390/block/dasd_int.h                                                           |   17 
 drivers/s390/block/dcssblk.c                                                            |    3 
 drivers/scsi/ch.c                                                                       |    6 
 drivers/scsi/device_handler/scsi_dh_rdac.c                                              |    6 
 drivers/scsi/lpfc/lpfc_els.c                                                            |   29 
 drivers/scsi/lpfc/lpfc_hbadisc.c                                                        |   11 
 drivers/scsi/mpi3mr/mpi3mr.h                                                            |    1 
 drivers/scsi/mpi3mr/mpi3mr_fw.c                                                         |   18 
 drivers/scsi/pm8001/pm8001_defs.h                                                       |    1 
 drivers/scsi/pm8001/pm8001_init.c                                                       |   15 
 drivers/scsi/pm8001/pm80xx_hwi.c                                                        |   13 
 drivers/scsi/sd_zbc.c                                                                   |    9 
 drivers/soundwire/qcom.c                                                                |    2 
 drivers/spi/spi.c                                                                       |    4 
 drivers/target/iscsi/iscsi_target_nego.c                                                |    6 
 drivers/target/target_core_alua.c                                                       |    7 
 drivers/target/target_core_configfs.c                                                   |   16 
 drivers/thermal/intel/int340x_thermal/processor_thermal_device.h                        |    3 
 drivers/thermal/intel/int340x_thermal/processor_thermal_device_pci.c                    |    7 
 drivers/thermal/intel/int340x_thermal/processor_thermal_rfim.c                          |    3 
 drivers/ufs/core/ufs-debugfs.c                                                          |    8 
 drivers/ufs/core/ufs-hwmon.c                                                            |   12 
 drivers/ufs/core/ufs-sysfs.c                                                            |   67 
 drivers/ufs/core/ufs_bsg.c                                                              |    4 
 drivers/ufs/core/ufshcd-priv.h                                                          |    5 
 drivers/ufs/core/ufshcd.c                                                               |   19 
 drivers/ufs/host/ufs-mediatek.c                                                         |   21 
 drivers/usb/cdns3/cdns3-gadget.c                                                        |    6 
 drivers/usb/gadget/function/f_hid.c                                                     |   41 
 drivers/usb/gadget/function/f_uac1_legacy.c                                             |    8 
 drivers/usb/gadget/function/u_uac1_legacy.c                                             |   17 
 drivers/usb/host/xhci-hub.c                                                             |    6 
 drivers/usb/host/xhci-ring.c                                                            |   85 
 drivers/usb/host/xhci.c                                                                 |   27 
 drivers/vhost/net.c                                                                     |    2 
 drivers/vhost/vhost.c                                                                   |   12 
 drivers/video/console/vgacon.c                                                          |    2 
 drivers/video/fbdev/atafb.c                                                             |   18 
 drivers/video/fbdev/aty/radeon_base.c                                                   |    3 
 drivers/video/fbdev/cobalt_lcdfb.c                                                      |    3 
 drivers/video/fbdev/core/fbcon.c                                                        |   41 
 drivers/video/fbdev/core/fbcon.h                                                        |    1 
 drivers/video/fbdev/fm2fb.c                                                             |    2 
 drivers/video/fbdev/macmodes.c                                                          |    2 
 drivers/video/fbdev/smscufx.c                                                           |   26 
 drivers/video/fbdev/sstfb.c                                                             |    3 
 drivers/video/fbdev/valkyriefb.c                                                        |    3 
 drivers/video/fbdev/vfb.c                                                               |   18 
 drivers/w1/slaves/w1_therm.c                                                            |    8 
 drivers/watchdog/npcm_wdt.c                                                             |   19 
 drivers/watchdog/stm32_iwdg.c                                                           |   29 
 fs/btrfs/btrfs_inode.h                                                                  |    6 
 fs/btrfs/delayed-inode.c                                                                |    3 
 fs/btrfs/direct-io.c                                                                    |   22 
 fs/btrfs/extent_io.c                                                                    |    7 
 fs/btrfs/extent_io.h                                                                    |    3 
 fs/btrfs/fiemap.c                                                                       |    2 
 fs/btrfs/file.c                                                                         |    7 
 fs/btrfs/inode.c                                                                        |   48 
 fs/btrfs/ioctl.c                                                                        |    3 
 fs/btrfs/reflink.c                                                                      |   60 
 fs/btrfs/send.c                                                                         |   98 -
 fs/btrfs/volumes.c                                                                      |    9 
 fs/btrfs/zstd.c                                                                         |    8 
 fs/buffer.c                                                                             |   20 
 fs/crypto/keysetup.c                                                                    |   14 
 fs/ext4/ext4_jbd2.c                                                                     |   14 
 fs/ext4/extents-test.c                                                                  |    2 
 fs/ext4/inline.c                                                                        |    6 
 fs/ext4/xattr.c                                                                         |   12 
 fs/fuse/dev.c                                                                           |   12 
 fs/fuse/dir.c                                                                           |   12 
 fs/fuse/file.c                                                                          |    5 
 fs/fuse/fuse_dev_i.h                                                                    |    3 
 fs/fuse/readdir.c                                                                       |   27 
 fs/fuse/req.c                                                                           |   14 
 fs/fuse/virtio_fs.c                                                                     |    9 
 fs/fuse/xattr.c                                                                         |    2 
 fs/hugetlbfs/inode.c                                                                    |    2 
 fs/jbd2/journal.c                                                                       |    3 
 fs/nfs/blocklayout/blocklayout.c                                                        |    6 
 fs/nfs/callback_proc.c                                                                  |    2 
 fs/nfs/filelayout/filelayout.c                                                          |    4 
 fs/nfs/flexfilelayout/flexfilelayout.c                                                  |   41 
 fs/nfs/flexfilelayout/flexfilelayout.h                                                  |    3 
 fs/nfs/flexfilelayout/flexfilelayoutdev.c                                               |   16 
 fs/nfs/nfs4proc.c                                                                       |   19 
 fs/nfs/pnfs.c                                                                           |   32 
 fs/nfs/pnfs.h                                                                           |   14 
 fs/ocfs2/dlmfs/userdlm.c                                                                |   12 
 fs/ocfs2/dlmglue.c                                                                      |   19 
 fs/ocfs2/inode.c                                                                        |   17 
 fs/ocfs2/journal.c                                                                      |   30 
 fs/ocfs2/journal.h                                                                      |   17 
 fs/ocfs2/mmap.c                                                                         |   12 
 fs/ocfs2/ocfs2.h                                                                        |    1 
 fs/ocfs2/super.c                                                                        |    1 
 fs/smb/client/cifsfs.c                                                                  |  127 -
 fs/smb/client/cifsglob.h                                                                |   18 
 fs/smb/client/cifsproto.h                                                               |    4 
 fs/smb/client/cifssmb.c                                                                 |   15 
 fs/smb/client/connect.c                                                                 |   69 
 fs/smb/client/dfs.c                                                                     |   77 
 fs/smb/client/file.c                                                                    |  328 ++-
 fs/smb/client/misc.c                                                                    |   22 
 fs/smb/client/netmisc.c                                                                 |    3 
 fs/smb/client/readdir.c                                                                 |    3 
 fs/smb/client/smb2file.c                                                                |   18 
 fs/smb/client/smb2pdu.c                                                                 |   76 
 fs/smb/client/smb2transport.c                                                           |    7 
 fs/smb/client/trace.h                                                                   |    1 
 fs/smb/client/transport.c                                                               |    5 
 fs/smb/server/smb2pdu.c                                                                 |   84 
 fs/smb/server/smb_common.c                                                              |   34 
 fs/smb/server/smb_common.h                                                              |    5 
 fs/smb/server/smbacl.c                                                                  |  108 -
 fs/smb/server/vfs.c                                                                     |    4 
 fs/smb/server/vfs_cache.c                                                               |    7 
 fs/smb/server/vfs_cache.h                                                               |    2 
 fs/xfs/xfs_bmap_util.c                                                                  |   11 
 fs/xfs/xfs_rtalloc.c                                                                    |    6 
 fs/xfs/xfs_super.c                                                                      |    2 
 fs/zonefs/file.c                                                                        |    9 
 include/asm-generic/tlb.h                                                               |    4 
 include/linux/arm-smccc.h                                                               |    7 
 include/linux/bit_spinlock.h                                                            |    2 
 include/linux/bpf.h                                                                     |   23 
 include/linux/btf.h                                                                     |    1 
 include/linux/efi.h                                                                     |    3 
 include/linux/filter.h                                                                  |   14 
 include/linux/firmware/imx/sm.h                                                         |    6 
 include/linux/ftrace.h                                                                  |    2 
 include/linux/jbd2.h                                                                    |    1 
 include/linux/kasan.h                                                                   |   15 
 include/linux/maple_tree.h                                                              |   48 
 include/linux/mm.h                                                                      |  126 -
 include/linux/net.h                                                                     |    2 
 include/linux/nsc_gpio.h                                                                |    2 
 include/linux/perf_event.h                                                              |    1 
 include/linux/pgtable.h                                                                 |   24 
 include/linux/sched/isolation.h                                                         |    2 
 include/linux/skbuff.h                                                                  |    2 
 include/linux/srcu.h                                                                    |   13 
 include/linux/uprobes.h                                                                 |    5 
 include/linux/userfaultfd_k.h                                                           |    5 
 include/net/bluetooth/hci_core.h                                                        |    7 
 include/net/bluetooth/l2cap.h                                                           |    6 
 include/net/dropreason-core.h                                                           |    6 
 include/net/inet_hashtables.h                                                           |    2 
 include/net/ip_vs.h                                                                     |    7 
 include/scsi/scsi_proto.h                                                               |    3 
 include/trace/events/hugetlbfs.h                                                        |    2 
 include/trace/events/landlock.h                                                         |    6 
 include/vdso/math64.h                                                                   |   13 
 kernel/bpf/arena.c                                                                      |   33 
 kernel/bpf/bpf_struct_ops.c                                                             |   20 
 kernel/bpf/btf.c                                                                        |   40 
 kernel/bpf/cgroup.c                                                                     |   25 
 kernel/bpf/core.c                                                                       |   41 
 kernel/bpf/fixups.c                                                                     |   18 
 kernel/bpf/helpers.c                                                                    |   43 
 kernel/bpf/inode.c                                                                      |   10 
 kernel/bpf/syscall.c                                                                    |   32 
 kernel/bpf/verifier.c                                                                   |   79 
 kernel/cgroup/rstat.c                                                                   |    1 
 kernel/dma/coherent.c                                                                   |   11 
 kernel/dma/pool.c                                                                       |    3 
 kernel/dma/swiotlb.c                                                                    |   35 
 kernel/events/core.c                                                                    |   46 
 kernel/events/uprobes.c                                                                 |    9 
 kernel/kprobes.c                                                                        |   55 
 kernel/liveupdate/kexec_handover_debugfs.c                                              |   47 
 kernel/rcu/tree_nocb.h                                                                  |    6 
 kernel/sched/core.c                                                                     |   51 
 kernel/sched/debug.c                                                                    |    1 
 kernel/sched/ext/ext.c                                                                  |  122 -
 kernel/sched/ext/inlines.h                                                              |    2 
 kernel/sched/ext/internal.h                                                             |    5 
 kernel/sched/ext/sub.c                                                                  |    9 
 kernel/sched/fair.c                                                                     |  102 -
 kernel/sched/isolation.c                                                                |   11 
 kernel/sched/sched.h                                                                    |   10 
 kernel/sched/topology.c                                                                 |    8 
 kernel/time/tick-sched.c                                                                |    6 
 kernel/trace/bpf_trace.c                                                                |   14 
 kernel/trace/fgraph.c                                                                   |   45 
 kernel/trace/ring_buffer.c                                                              |   56 
 kernel/trace/simple_ring_buffer.c                                                       |   26 
 kernel/trace/trace.c                                                                    |   27 
 kernel/trace/trace.h                                                                    |    2 
 kernel/trace/trace_events.c                                                             |    6 
 kernel/trace/trace_events_filter.c                                                      |   98 -
 kernel/trace/trace_events_hist.c                                                        |   25 
 kernel/trace/trace_events_trigger.c                                                     |    2 
 kernel/trace/trace_events_user.c                                                        |   12 
 kernel/trace/trace_osnoise.c                                                            |    8 
 kernel/trace/trace_recursion_record.c                                                   |   17 
 kernel/vhost_task.c                                                                     |    9 
 kernel/workqueue.c                                                                      |    9 
 lib/crc/crc64-neon.c                                                                    |   10 
 lib/fault-inject.c                                                                      |    8 
 lib/maple_tree.c                                                                        |  120 -
 lib/raid/xor/arm/xor-neon-glue.c                                                        |    3 
 lib/raid/xor/arm/xor-neon.h                                                             |   16 
 lib/raid/xor/arm64/xor-eor3.c                                                           |   15 
 lib/raid/xor/arm64/xor-neon-glue.c                                                      |    5 
 lib/raid/xor/arm64/xor-neon.h                                                           |   31 
 lib/raid/xor/xor-neon.c                                                                 |   16 
 lib/test_xarray.c                                                                       |   70 
 lib/xarray.c                                                                            |    8 
 mm/damon/core.c                                                                         |    5 
 mm/damon/tests/sysfs-kunit.h                                                            |    9 
 mm/filemap.c                                                                            |   35 
 mm/folio.c                                                                              |   26 
 mm/gup.c                                                                                |   32 
 mm/huge_memory.c                                                                        |   68 
 mm/hugetlb.c                                                                            |   13 
 mm/internal.h                                                                           |    6 
 mm/kasan/common.c                                                                       |   13 
 mm/kasan/generic.c                                                                      |   17 
 mm/kasan/kasan.h                                                                        |   34 
 mm/kasan/kasan_test_c.c                                                                 |  139 +
 mm/khugepaged.c                                                                         |    6 
 mm/memfd.c                                                                              |    7 
 mm/memory-failure.c                                                                     |   63 
 mm/memory.c                                                                             |   48 
 mm/mempolicy.c                                                                          |   13 
 mm/migrate.c                                                                            |   21 
 mm/mmu_gather.c                                                                         |   10 
 mm/page_alloc.c                                                                         |   56 
 mm/page_alloc.h                                                                         |   19 
 mm/rmap.c                                                                               |    4 
 mm/shmem.c                                                                              |   25 
 mm/slub.c                                                                               |   13 
 mm/swapfile.c                                                                           |    5 
 mm/userfaultfd.c                                                                        |   96 -
 mm/vma.c                                                                                |   28 
 net/bluetooth/hci_core.c                                                                |   81 
 net/bluetooth/hci_debugfs.c                                                             |   32 
 net/bluetooth/hci_event.c                                                               |    9 
 net/bluetooth/hci_sync.c                                                                |  344 ++-
 net/bluetooth/l2cap_core.c                                                              |  108 -
 net/bluetooth/l2cap_sock.c                                                              |    8 
 net/bluetooth/mgmt.c                                                                    |  358 ++-
 net/bluetooth/mgmt_config.c                                                             |   10 
 net/bluetooth/mgmt_util.c                                                               |   23 
 net/bluetooth/msft.c                                                                    |  118 -
 net/bluetooth/smp.c                                                                     |   58 
 net/bpf/bpf_dummy_struct_ops.c                                                          |    2 
 net/bridge/br_input.c                                                                   |   18 
 net/core/bpf_sk_storage.c                                                               |    4 
 net/core/dev.c                                                                          |    4 
 net/core/filter.c                                                                       |   23 
 net/core/skbuff.c                                                                       |   34 
 net/core/skmsg.c                                                                        |   16 
 net/core/sock.c                                                                         |    4 
 net/core/sock_map.c                                                                     |   25 
 net/core/sock_reuseport.c                                                               |   16 
 net/dsa/tag_brcm.c                                                                      |    7 
 net/ieee802154/socket.c                                                                 |    4 
 net/ipv4/af_inet.c                                                                      |    5 
 net/ipv4/inet_connection_sock.c                                                         |   15 
 net/ipv4/ip_fragment.c                                                                  |    2 
 net/ipv4/ip_input.c                                                                     |    6 
 net/ipv4/syncookies.c                                                                   |    7 
 net/ipv4/tcp.c                                                                          |    2 
 net/ipv6/af_inet6.c                                                                     |    8 
 net/ipv6/calipso.c                                                                      |    5 
 net/ipv6/fib6_rules.c                                                                   |    6 
 net/ipv6/ip6_fib.c                                                                      |   14 
 net/ipv6/ip6_input.c                                                                    |    4 
 net/ipv6/ip6_offload.c                                                                  |    8 
 net/ipv6/ip6mr.c                                                                        |    2 
 net/ipv6/ipv6_sockglue.c                                                                |   87 
 net/ipv6/mcast.c                                                                        |   10 
 net/ipv6/mcast_snoop.c                                                                  |    3 
 net/ipv6/route.c                                                                        |   51 
 net/ipv6/syncookies.c                                                                   |    6 
 net/ipv6/udp.c                                                                          |    7 
 net/mac802154/llsec.c                                                                   |    2 
 net/mptcp/protocol.c                                                                    |    3 
 net/netfilter/ipvs/ip_vs_conn.c                                                         |  131 -
 net/netfilter/ipvs/ip_vs_ctl.c                                                          |  140 +
 net/netfilter/ipvs/ip_vs_ftp.c                                                          |   20 
 net/netfilter/ipvs/ip_vs_lblc.c                                                         |    8 
 net/netfilter/ipvs/ip_vs_lblcr.c                                                        |   13 
 net/netfilter/ipvs/ip_vs_sync.c                                                         |   44 
 net/openvswitch/flow.c                                                                  |    3 
 net/packet/af_packet.c                                                                  |   40 
 net/qrtr/ns.c                                                                           |   21 
 net/sched/bpf_qdisc.c                                                                   |   27 
 net/sctp/ipv6.c                                                                         |    5 
 net/sctp/socket.c                                                                       |   12 
 net/tls/tls_device.c                                                                    |   10 
 net/tls/tls_main.c                                                                      |    6 
 net/xdp/xsk.c                                                                           |    3 
 net/xfrm/xfrm_interface_core.c                                                          |    8 
 rust/Makefile                                                                           |    2 
 rust/kernel/iov.rs                                                                      |    2 
 rust/kernel/str.rs                                                                      |    4 
 security/keys/big_key.c                                                                 |   16 
 security/keys/key.c                                                                     |    4 
 security/keys/keyctl_pkey.c                                                             |   21 
 security/keys/trusted-keys/trusted_caam.c                                               |    4 
 security/keys/trusted-keys/trusted_core.c                                               |   15 
 security/keys/trusted-keys/trusted_tee.c                                                |   86 
 security/landlock/access.h                                                              |   32 
 security/landlock/cred.h                                                                |    2 
 security/landlock/domain.c                                                              |   10 
 security/landlock/domain.h                                                              |   40 
 security/landlock/errata/abi-4.h                                                        |   21 
 security/landlock/fs.c                                                                  |    2 
 security/landlock/net.c                                                                 |    2 
 security/landlock/ruleset.c                                                             |    6 
 security/landlock/ruleset.h                                                             |    5 
 security/landlock/syscalls.c                                                            |    4 
 security/selinux/hooks.c                                                                |    5 
 sound/core/oss/pcm_oss.c                                                                |    7 
 sound/core/pcm_native.c                                                                 |   63 
 sound/core/sound_oss.c                                                                  |   35 
 sound/core/timer.c                                                                      |   50 
 sound/firewire/fcp.c                                                                    |    5 
 sound/firewire/fireworks/fireworks_transaction.c                                        |    4 
 sound/hda/codecs/realtek/alc269.c                                                       |   10 
 sound/hda/codecs/side-codecs/tas2781_hda_spi.c                                          |    1 
 sound/hda/controllers/intel.c                                                           |    5 
 sound/soc/amd/acp/acp-legacy-common.c                                                   |    5 
 sound/soc/codecs/aw88166.c                                                              |    2 
 sound/soc/codecs/aw88399-lib.c                                                          |    2 
 sound/soc/codecs/wm8962.c                                                               |    2 
 sound/soc/fsl/fsl_asrc.c                                                                |   24 
 sound/soc/fsl/fsl_asrc_dma.c                                                            |   46 
 sound/soc/fsl/fsl_asrc_m2m.c                                                            |   45 
 sound/soc/fsl/fsl_easrc.c                                                               |   12 
 sound/soc/qcom/qdsp6/audioreach.c                                                       |   10 
 sound/soc/qcom/qdsp6/q6apm-dai.c                                                        |    3 
 sound/soc/qcom/qdsp6/q6asm-dai.c                                                        |    3 
 sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c                                               |   14 
 sound/soc/qcom/qdsp6/topology.c                                                         |    4 
 sound/soc/sof/control.c                                                                 |    5 
 sound/usb/endpoint.c                                                                    |    3 
 sound/usb/quirks.c                                                                      |    6 
 tools/bootconfig/scripts/bconf2ftrace.sh                                                |   21 
 tools/bootconfig/scripts/ftrace2bconf.sh                                                |    5 
 tools/gpio/gpio-event-mon.c                                                             |    4 
 tools/gpio/gpio-hammer.c                                                                |    4 
 tools/gpio/lsgpio.c                                                                     |    3 
 tools/lib/bpf/libbpf.c                                                                  |   19 
 tools/objtool/check.c                                                                   |    4 
 tools/perf/builtin-record.c                                                             |    4 
 tools/testing/radix-tree/maple.c                                                        |   13 
 tools/testing/selftests/bpf/test_kmods/bpf_testmod.c                                    |    6 
 tools/testing/selftests/damon/sysfs_memcg_path_leak.sh                                  |    3 
 tools/testing/selftests/drivers/s390x/uvdevice/Makefile                                 |   19 
 tools/testing/selftests/landlock/fs_test.c                                              |   54 
 tools/testing/selftests/ublk/.gitignore                                                 |    1 
 tools/testing/selftests/ublk/Makefile                                                   |   10 
 tools/testing/selftests/ublk/batch.c                                                    |    6 
 tools/testing/selftests/ublk/ctrl.c                                                     |  268 ++
 tools/testing/selftests/ublk/kublk.c                                                    |  273 --
 tools/testing/selftests/ublk/kublk.h                                                    |   32 
 tools/testing/selftests/ublk/test_generic_18.sh                                         |   69 
 tools/testing/selftests/ublk/ublk_cancel_ready.c                                        |  957 ++++++++++
 tools/testing/shared/maple-shared.h                                                     |   33 
 tools/testing/vma/include/stubs.h                                                       |    4 
 730 files changed, 11636 insertions(+), 4183 deletions(-)

Aamir Ahmed (1):
      vhost: Run TIF_NOTIFY_RESUME work in the vhost_task loop

Abdulla Bubshait (1):
      drm/amd/display: Abort DPMS ON when enabling the link fails

Abhijit Gangurde (1):
      RDMA/ionic: Use a linear QID space when udma_shift is zero

Abhiraj Dutta (2):
      ALSA: hda/realtek: Add quirk for HP Spectre x360 2-in-1 Laptop 16-f2xxx
      ALSA: hda/realtek: Fix duplicate LEDs on HP Spectre x360 16-f2xxx

Adrian Ambrozewicz (2):
      gpiolib: wait for pending label frees before cleaning up desc_srcu
      gpiolib: free the label of lines released after their chip was removed

Adrian Betschart (1):
      drm/amd/display: Apply the HDMI RGB range default only to HDMI signals

Adrian Schlegel (1):
      x86/mce: Do not treat cache hierarchy errors as memory errors

Akhil Arul (1):
      ALSA: hda/tas2781-spi: Set tas_hda->dev in probe

Aldo Ariel Panzardo (3):
      drm/vmwgfx: do not hand the embedded sg_table to the PRIME core
      drm/vmwgfx: return an error when a shared GB surface has no backup buffer
      drm/vmwgfx: close TOCTOU on guest_memory_bo in surface reference ioctl

Aleksandr Loktionov (1):
      i40e: avoid resetting BQL state when freeing temporary Tx rings in set_ringparam

Alex Kazinsky (1):
      blk-iocost: Fix overflow in donation weight calculation

Alexander Duyck (3):
      fbnic: Wait for in-flight PTP timestamps before treating Tx as idle
      fbnic: Cover all of the HW stats with the stats lock
      fbnic: Initialize and reset the HW stats before they can be read

Alexandre Becholey (1):
      gpio: ljca: Validate the pin index of interrupt events

Alexei Starovoitov (43):
      bpf: Let the bpf_fastcall boundary cover the longest pattern
      bpf: net_sched: Defer bpf_kfree_skb() to irq_work with irqs off
      bpf: Save irq flags on the stack when freeing a list head or rb root
      bpf: Do not allow bpf_d_path() by an id of another BTF
      bpf: Check that an extension fits the hook of its target
      bpf: Take the attach type of the target for tail calls of an extension
      bpf: Compare what a hook tells next to its prototype at tail calls
      bpf: Reserve cookie and ip in the trampoline for tail calls
      bpf: Check that a program and a struct_ops map are for the same struct
      bpf: Keep the names in front of a number in delegate options
      bpf: Do not trust the neighbour of tp_btf/neigh_create
      bpf: Leave nothing behind in the frame of bpf_throw()
      bpf: Add the symbol of a prog before its id
      bpf: Do not fill jited line info for a hidden subprog
      bpf: Fix NULL dereference in XDP redirect from async callbacks
      bpf: Check the attach type when a cgroup link gets another program
      bpf: Refuse metadata maps of signed programs that can be mapped writable
      bpf: Take bpf_lock with interrupts disabled
      bpf: Refuse mmap() of a part of an arena
      bpf: Flush TLB when a page of arena replaces the scratch page
      bpf: Fix reads past an enum in prints of BTF data
      bpf: Give syscall programs without CAP_PERFMON the base helpers only
      bpf: Limit reads of variables of the kernel
      bpf: Require CAP_PERFMON for dumps of xlated insns
      bpf: Zero bpf_list_head in copies of map values
      bpf: Require CAP_PERFMON to read pinned maps with special fields
      bpf: Require CAP_PERFMON to pass values of insn_array as memory
      bpf: Require CAP_PERFMON for the dump of all storages of sockets
      bpf, x86: Fix the range of BPF code that has a frame pointer
      bpf, arm64: Restore the shadow call stack pointer after an exception
      bpf: Clear the data that bpf_msg_push_data() adds
      bpf: Fail loads from a network header that was not set
      bpf: Fix slices behind the end of an XDP packet
      bpf: Clear family and port of a short address for cgroup sockaddr hooks
      bpf: Take a neighbour of the L3 master in bpf_redirect_neigh()
      bpf: Keep the MAC header in bpf_skb_change_tail()
      bpf, sockmap: Keep the parser and sk_data_ready in sync
      bpf, sockmap: Hold the psock of the work in sk_psock_backlog()
      libbpf: Fix struct_ops members 59-61 and optional struct_ops maps
      bpf: Check the type of R0 at the exit of a struct_ops program
      bpf: Undo insn aux changes of a failed speculative path
      bpf: Treat NOT_INIT as a pointer in __is_pointer_value()
      bpf: Emit nospec after calls and atomics that write to the stack

Alice Ryhl (2):
      rust_binder: push BR_TRANSACTION_COMPLETE before BR_FAILED_REPLY
      kbuild: rust: disable function merging unconditionally

Allen Pan (1):
      drm/amd/display: Update DCN42B stutter latency to match DCN42

Amaan Cheval (2):
      gve: fix RX page refcount overflow from INT_MAX pagecnt_bias
      gve: refuse XDP on queue formats without XDP support

Amit Machhiwal (2):
      KVM: PPC: Book3S HV: Disable preemption around host-side HPT lock users
      ring-buffer: Do not check si_mem_available() before deferred init completes

Amit Patole (1):
      jbd2: document the h_invalid handle flag

Anastasia Eskova (2):
      s390/cert_store: Allocate keyring with link restriction
      s390/cert_store: Only allow the kernel to create cert_store_key keys

Andrea Parri (1):
      ftrace: Fix lost recursion records in ftrace_record_recursion()

Andrei Krautsou (1):
      drm/amdgpu: enable MGCG/FGCG/PERF_CLK for GC 11.0.2

Andrew Morton (1):
      mm/mempolicy: use one node set for interleave weights

Andrey Misiurov (1):
      drm/radeon: Bound GPIO I2C table entry count from VBIOS

Andy Shevchenko (1):
      ASoC: fsl_asrc: Replace dma_request_slave_channel() by dma_request_chan()

Anthony Pighin (1):
      net: gianfar: clear the pending Rx skb when freeing the Rx ring

Anton Lundin (1):
      hwmon: (nct6775) Handle dual use registers

Antonio Borneo (2):
      watchdog: stm32_iwdg: serialize accesses to EWCR register
      watchdog: stm32_iwdg: set driver data before requesting interrupt

Antonio Quartulli (2):
      tun: complete the zerocopy buffer of packets consumed by XDP
      tun: bound the NAPI receive queue

Apurv Mishra (1):
      drm/amdkfd: Don't reuse a VRAM page that is still referenced

Ard Biesheuvel (6):
      x86/efi: Disregard the INITRD and MEMATTR config tables after kexec
      efi/tpm: Allocate the event log from EFI loader data again
      efi/libstub: loongarch: Provide 64-bit integer shift helpers for 32-bit
      lib/crc: Don't include <linux/types.h> in NEON intrinsics code
      xor: arm/arm64: Move NEON xor_gen() dispatch into the glue code
      arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h

Aristeu Rozanski (1):
      EDAC/i5000: Fix slot number passed to determine_mtr()

Aristo Chen (1):
      net: dsa: felix: fix NULL pointer dereference in felix_port_enable()

Arnav Kapoor (1):
      ASoC: SOF: control: reject out-of-range enum values

Artemii Mashanov (1):
      cxgb4: allocate the full ethtool filter location array

Arun Iyengar (4):
      iommu/vsi: Don't leak a runtime PM reference in the TLB flush
      iommu/vsi: Don't resume the IOMMU in its interrupt handler
      iommu/vsi: Unprepare the clocks when getting the IRQ fails
      net: stmmac: drop the rest of the frame when napi_build_skb() fails

Austin Zheng (1):
      drm/amd/display: Flip dml2_core_utils_get_segment_horizontal_contiguous() Inputs

Aveline Noir (1):
      mm/damon/core: reset watermark wait state on each iteration

Axel Mierczuk (2):
      ipvs: skip cport 0 connections in ip_vs_conn_out_get()
      ipvs: validate cport in received sync records

Baek Kyu, Kim (1):
      tracing: Free tracer resources on instance creation failure

Bart Van Assche (3):
      drm/msm: Fix a lock leak in msm_ioctl_gem_info_set_metadata()
      bit_spinlock: Fix the __bitlock() macro definition
      srcu: Make the srcu_dereference_check() reader lock check conditional

Bartosz Golaszewski (7):
      gpio: mvebu: fix sleeping-while-atomic in mvebu_gpio_level_irq_mask()
      gpio: cdev: don't overwrite the whole flags field when configuring lines
      gpio: shared: use atomic set_bit() for descriptor flags
      gpiolib: keep the line state workqueue alive until device release
      gpiolib: don't overwrite the entire flags field in gpiod_get_direction()
      gpiolib: clear debounce period before the "requested" flag
      gpiolib: don't overwrite the entire flags field in gpiod_free_commit()

Ben Cressey (1):
      arm64: kexec: use a typed entry to fix kCFI oops

Benjamin Cheng (1):
      drm/amdgpu: wait for tlb flush before freeing BO

Benjamin Coddington (2):
      NFSv4/flexfiles: report the intended opnum when DS connection setup fails
      pNFS: allow layout drivers to cancel I/O to a single device

Binbin Deng (1):
      btrfs: wait for a grace period before freeing a new device

Boris Burkov (2):
      btrfs: pre-flush reflink source before taking inode locks
      btrfs: downgrade the reflink source inode lock for tree walking

Boyan Liu (1):
      scsi: sd_zbc: Cap zone report count by buffer size

Bradley Morgan (1):
      powerpc32/modules: Reserve a PLT entry for ftrace_regs_caller

Breno Leitao (2):
      sched/topology: Don't claim sched_domain_shared twice on the same domain
      fgraph: Do not mark index 0 in every shadow stack frame

Cen Zhang (5):
      Bluetooth: hci_sync: Fix remaining advertising instance UAFs
      Bluetooth: hci_sync: Use controller handles for periodic advertising
      ocfs2/dlmfs: keep the superblock alive during lock work
      ocfs2: advance locking_state through the live cursor
      ocfs2: serialize inode journal access with shutdown

Changyul Lee (1):
      scsi: ch: Remove the minor from ch_index_idr after device_destroy()

Chaosheng Qu (1):
      tracing/osnoise: Don't start a kthread in timerlat user-space mode

Chen Yuxi (1):
      ASoC: wm8962: Fix broken headset button caused by wrong guard constant

Chen, Junjia (1):
      drm/xe: Unwrap sync fences before adding them as job dependencies

Cheng Yongkang (1):
      btrfs: remove devid kobject when deleting a missing device

Chris J Arges (1):
      net: prevent receive header offset overflow during decapsulation

Christian Brauner (1):
      fs: set I_METADATA_WRITEBACK in mmb_mark_buffer_dirty()

Christian Göttsche (1):
      jbd2: set JBD2_LOADED under j_state_lock

Christian König (1):
      drm/amdgpu: fix TLB invalidation fence handling v4

Christian Loehle (1):
      ACPI: CPPC: Reject EPP registers narrower than 8 bits

Christian Schmidbauer (3):
      net: stmmac: dwmac1000: don't discard frames with only a checksum error
      net: stmmac: dwmac1000: stop hardware from dropping checksum-error packets
      net: stmmac: honour Rx checksum errors in the AF_XDP zero-copy path

Ciro Iriarte (1):
      scsi: target: core: Parse APTPL res_type and res_scope as hex

Colton Lewis (1):
      irqchip/gic-v4: Use a separate lockdep class for vPE doorbell IRQs

Connor Abbott (1):
      drm/msm: Fix GMEM_BASE on a8xx

Cooper Morgan (1):
      drm/amd/display: Saturate refresh rates in v1/v2 FreeSync infopackets

Daejun Park (2):
      xfs: break layouts before swapping extents
      xfs: wait for direct I/O before swapping extents

Daniel Golle (1):
      iommu/vsi: keep the runtime PM callbacks without PM_SLEEP

Daniel Wade (1):
      net: bridge: fix skb leak of reinjected link-local frames

Danish Khateeb (1):
      HID: corsair: use disable_work_sync() to tear down the LED workers

Darong Lu (1):
      ipvs: wait grace period before reusing destinations

Dave Airlie (2):
      drm/nouveau/disp: Set drm_mode_config_funcs.atomic_(check|commit) (attempt 2)
      i915/vma: use kfree_rcu to make sure vma are freed after a rcu grace period

Davey Hughes (1):
      drm/amd/display: Keep FreeSync flip timing across plane resets

David Carlier (3):
      tracing/user_events: Don't free an event that a dynamic event still references
      tracing: Drop the synthetic event ref when clearing hist triggers
      tracing: Ignore .function on the function trace event

David Cemin (1):
      firmware: arm_ffa: Compare notify_id when looking up notifier callbacks

David Francis (2):
      drm/amdkfd: Acquire buffers in CRIU queue restore (again)
      drm/amdkfd: Acquire cwsr buffer during CRIU resume

David Hildenbrand (Arm) (11):
      iommufd: fix cleanup when adding memfd folio pins fails
      mm/khugepaged: don't map folios that are not uptodate in MADV_COLLAPSE
      mm/memfd: handle GUP pins more reliably when write-sealing
      mm/memory-failure: fix folio refcount leak and min_order_for_split() locking
      mm/rmap: fix PTE table overruns during batched reference checks
      mm/rmap: fix PTE table overruns during batched unmap
      mm/userfaultfd: fix PTE table overruns in UFFDIO_MOVE
      mm: limit pagecache folio refcount when mapping pages
      mm: limit pagecache folio refcount when splicing into pipes
      mm/gup: limit pagecache folio refcount when grabbing references
      mm/mmu_gather: flush pending references early before the folio limit

David Rosca (1):
      drm/amdgpu: Fix VCE buffer size check for DPB and input surface

David Thompson (1):
      gpio: mlxbf2: Disable interrupts around the chip lock in direction ops

Debarghya Kundu (1):
      gve: Fix backward stats when interface goes down or configuration is adjusted

Deep Shah (1):
      RDMA/siw: Fix use-after-free in siw_mem_id2obj()

Dezhen Lu (1):
      RDMA/mlx5: Fix DevX umem page size truncation for pages >= 4G

Dimitri Daskalakis (3):
      eth: fbnic: wait on the correct queues in fbnic_queue_stop()
      eth: fbnic: skip disabled Tx rings when setting the queue NAPI
      eth: fbnic: skip freed Tx rings in fbnic_get_ts_stats()

Ding Feng (1):
      zonefs: ignore RLIMIT_FSIZE above LLONG_MAX in zonefs_write_check_limits()

Donggeun Yoo (1):
      userfaultfd: clear the inherited uffd bit in move_swap_pte()

Eduardo Mucelli Rezende Oliveira (1):
      tools/bootconfig: Use the registered global tracing parameter names

Egor Perevoshchikov (1):
      drm/amd/display: Restore PSR-SU guard in power module

Eren Çakar (1):
      HID: letsketch: skip string descriptors the firmware does not implement

Erhan Bilgili (1):
      drm/amdgpu: Fix UserQ slot availability checks

Eric Biggers (1):
      fscrypt: Initialize ->ci_master_key before publication

Eric Dumazet (8):
      net: clear skb->mac_len in skb_unset_mac_header()
      tun: flush uc and mc addresses in TUNSETLINK
      ipv6: mcast: do not pass uninitialized bytes to dev_mc_add()
      ipv6: gro: limit the number of extension headers
      ipv6: mcast: use skb_set_transport_header_careful() in ipv6_mc_check_exthdrs()
      sctp: use skb_set_transport_header_careful() in sctp_v6_err()
      udp: use skb_set_transport_header_careful() in __udp6_lib_err_encap()
      net: openvswitch: use skb_set_transport_header_careful() in parse_ipv6hdr()

Fei Yu (1):
      drm/syncobj: Limit the number of handles and use kvmalloc for user-sized arrays

Felipe Pereira Stival (1):
      tls: don't hide a queued KeyUpdate from poll()

Felix Gu (1):
      phy: ingenic: fix unbalanced regulator disable in exit

Fernand Sieber (1):
      sched/core: Rank DL server picks as deadline in the core-wide pick

Filip Balluch (1):
      i40e: fix freeing of TX rings on RX allocation failure

Filipe Manana (10):
      btrfs: send: fix missing hole punching during incremental send
      btrfs: send: fix invalid access to inline extents in clone_range()
      btrfs: fix race between concurrent sync direct IO writes
      btrfs: zstd: fix UAF due to race between putting workspace and reclaim
      btrfs: fiemap: deal with inline extent in fiemap_find_last_extent_offset()
      btrfs: fix double release of space when cloning compressed inline extent
      btrfs: abort transaction on failure to update inode after hole punching
      btrfs: fix blocking allocation for nowait encoded reads of inline extents
      btrfs: fix incorrect task accounting on error during io_uring read
      btrfs: fix delayed inode count leak after failure to delete inode ref

Florian Fainelli (7):
      net: dsa: b53: initialize the jumbo frame size register offset
      net: dsa: b53: fix the SRAB grant timeout check
      net: dsa: b53: clear stale state when creating an ARL entry
      net: dsa: b53: use the correct override register 2 Gbps bit
      net: dsa: b53: fix mirror port encoding on BCM5325 and BCM5365
      net: dsa: b53: fix mirror destination and source state tracking
      net: dsa: tag_brcm: fix link-local detection with a prepended tag

Fredric Cover (1):
      smb: client: convert path_consumed to mount charset units

Fuad Tabba (2):
      irqchip/gic-v4: Clear the domain and fwnode pointers after freeing them
      irqchip/gic-v4: Unwind what its_alloc_vcpu_irqs() allocated on failure

Gal Pressman (1):
      net/mlx5e: Release FIB event work flows before dropping RTNL

Gautam Menghani (5):
      KVM: PPC: Book3S HV: Avoid spurious interrupts caused by LPCR_MER bit
      KVM: PPC: Book3S HV: Ensure that calls to idr_alloc are synchronized
      KVM: PPC: Book3S HV: Take SRCU read lock around kvmppc_h_page_init() call
      KVM: PPC: Book3S HV: XICS: Avoid NULL ptr deref in kvmppc_xive_cleanup_vcpu()
      KVM: PPC: Book3S HV: XICS: Update irq_type for cleanup to work

Geert Uytterhoeven (2):
      firmware: arm_scmi: Update ARM_SCMI_HAVE_TRANSPORT rationale
      phy: PHY_GOOGLE_USB should depend on ARCH_GOOGLE

Geoffrey D. Bennett (1):
      ALSA: usb-audio: Add always_set_rate quirk for Yamaha MODX M

Gerald Schaefer (1):
      s390/appldata: Fix error handling in appldata_generic_handler()

Greg Kroah-Hartman (1):
      Linux 7.3.8

Gregory Price (Meta) (2):
      mm/page_alloc: retry allocations that raced with a zonelist rebuild
      mm/hugetlb: retry the pool walk when the zonelist is rebuilt

Guangshuo Li (1):
      accel/rocket: put IOMMU domain on BO creation failure

Guenter Roeck (4):
      hwmon: Use per-device lockdep keys
      hwmon: (nct6775) Fix swapped temperature tolerance register writes
      hwmon: (nct6775) Fix tolerance bitmask when reading REG_FAN_MODE
      hwmon: (nct6775) Fix target temp and tolerance for NCT6106/6116/6126

Guicai Ma (2):
      KEYS: Fix userspace buffer overflow in keyctl_pkey_e_d_s()
      KEYS: Use kfree_sensitive() in keyctl_pkey_e_d_s()

Guixin Liu (1):
      nvmet: use GFP_KERNEL for PR allocations

Guobin Zhang (1):
      riscv: signal: protect regs->status RMW from concurrent preemption

Gyeyoung Baek (1):
      accel/rocket: Fix drm_mm UAF on close vs in-flight job

Günther Noack (2):
      selftests/landlock: Test that layering does not break refer
      landlock: Fix layer composition of LANDLOCK_ACCESS_FS_REFER

Haishuang Yan (1):
      net: do not run out of frags in alloc_skb_with_frags()

Han Gao (1):
      riscv: efi: Map runtime MMIO with device attributes

Hanson Wang (1):
      drm/i915/dsb: Realign GOSUB only for QW slots 6 and 7

Heiko Carstens (14):
      s390/cert_store: Fix return code handling in invalidate_keyring_keys()
      s390/cert_store: Fix potential use-after-free in invalidate_keyring_keys()
      s390/cert_store: Check key_lookup() return code in invalidate_keyring_keys()
      s390/cert_store: Unlink before invalidate in invalidate_keyring_keys()
      s390/cert_store: Fix cs_keyring reference leak in fill_cs_keyring()
      s390/cert_store: Fix potential use-after-free caused by find_cs_keyring()
      s390/cert_store: Remove unnecessary static specifier in create_cs_keyring()
      s390/cert_store: Fix error handling of get_user_session_keyring()
      s390/cert_store: Fix keyring refcount handling in get_user_session_keyring()
      s390/cert_store: Do not search the process keyrings for the cert_store keyring
      s390/cert_store: Validate hash length in check_certificate_valid()
      s390/cert_store: Fix max_vcxe_length output in pr_dbf_vcssb()
      s390/cert_store: Fix out-of-bounds read in pr_dbf_vce()
      s390/cert_store: Initialize ism array in query_diag320_subcodes()

Hengyu Liang (3):
      xfs: fix f_bfree underflow in statfs()
      ALSA: pcm: oss: Refine slave hw_params after setting format
      fuse: preserve ENOTCONN after failed initialization and disconnect

Henry Martin (2):
      ip6mr: prevent info-leak in ip6mr_cache_report()
      KEYS: Fix crash on big_key read

Hongling Zeng (4):
      phy: ti-pipe3: Fix ignored clock enable return value in init
      phy: ti: pipe3: Fix clock resource leak on probe errors
      phy: ti-pipe3: Fix EPROBE_DEFER handling for clock resources
      phy: ti-pipe3: Fix clock leaks in init/exit error paths

Hugo Sales (3):
      cpufreq: intel_pstate: Refresh cpuinfo.max_freq when a CPU goes online
      drm/amd/display: Add the AUX backlight minimum once on the custom curve
      drm/amd/display: Take every stream out of self-refresh before a modeset

Hung-Chun Tseng (1):
      reset: spacemit: Fix the RCPU2 PWM reset registers

Hungyu Lin (1):
      fuse: clear the old EOF tail before writeback-cache writes

Ian Abbott (1):
      comedi: comedi_bond: Fix leak of opened device references

Ian Bridges (3):
      ksmbd: let the parent's DACL grant DELETE and FILE_READ_ATTRIBUTES
      ksmbd: skip metadata-only opens in sharing checks
      ksmbd: skip metadata-only stream opens in the delete check

Ian Forbes (1):
      ttm/pool: Don't leak LRU list on shutdown

Igor Opaniuk (1):
      net: qrtr: ns: keep notifying local servers after a failed send

Igor Paunovic (1):
      accel/rocket: number the cores by devicetree position, not bind order

Imre Deak (6):
      drm/i915/dp_aux: Take the TypeC port lock after the PPS lock
      drm/i915/mtl+: Use PHY type to identify TypeC ports in PLL ID lookup
      drm/i915/pps: Hold a TypeC link reference for PPS VDD
      drm/i915/pps: Reset PPS state after TypeC port init on resume
      drm/i915/ptl+: Add TypeC HPD pin selection for port B
      drm/i915/ptl+: Fix TypeC detection for eDP on port B

Imre Kaloz (1):
      net: marvell: prestera: disable port before changing its MAC mode

Ivan Lipski (1):
      drm/amd/display: Fix __udivdi3 link error in DCN6 DML2

Ivan Verbovoy (1):
      Input: da7280 - do not advertise FF_GAIN

Jackie Liu (1):
      drm/amd/display: Fix logger leak on perf trace allocation failure

Jaewon Jung (1):
      tracing: Avoid undefined shifts for zero histogram map size

Jaeyeong Lee (3):
      drm/vmwgfx: Erase the detached resource entry on resource release
      net/tls: serialize context removal in tls_device_down()
      RDMA/rtrs: Register client event handler after capability check

Jakub Kicinski (2):
      eth: bnxt_en: restore Rx coalescing after re-allocating the completion ring
      eth: bnxt_en: restore Tx coalescing after re-allocating the completion ring

Jakub Sitnicki (1):
      bpf, sockmap: Fix psock update-side data races on sk->sk_prot and progs

Jan Schär (1):
      gpiolib: fix inverted trace values in gpiod_get_array_value()

Jarkko Sakkinen (4):
      s390/cert_store: Hold keyring->sem while reading the keyring
      KEYS: Fix asym key overflow in keyctl_pkey_verify()
      KEYS: trusted: TEE: Synchronize session lifetime
      KEYS: trusted: Update static calls before init

Jeff Johnson (1):
      Revert "wifi: ath10k: Stop unanswered temperature reads"

Jesse Zhang (3):
      drm/amdgpu: release the IMU firmware with the other GFX microcode
      drm/amdkfd: don't check the HMM range when getting its pages failed
      drm/amdkfd: keep the DMA addresses of a range intact if splitting fails

Jiale Yao (3):
      usb: cdns3: report endpoint reset timeout
      powerpc/eeh: NUL-terminate force recovery input
      s390/dcssblk: Initialize device semaphore before sysfs registration

Jiaming Fan (3):
      drm/radeon: only unregister the ATPX handler if we registered it
      drm/amdgpu: only unregister the ATPX handler if we registered it
      drm/amdgpu: unwind module init on failure

Jianqiang Zou (1):
      fbdev: radeonfb: reject a zero pixclock in radeonfb_check_var()

Jiayuan Chen (3):
      ipv6, calipso: fix data-race in calipso_cache_add() bucketsize check
      ipv4: fix conntrack defrag forwarding after ip_frag_reinit()
      tcp: fix negative sk_forward_alloc after MSG_ZEROCOPY append

Jing Zhou (1):
      drm/amd/display: Seed boot clocks to avoid lowering pre-OS display clocks

Jingxuan Xie (1):
      af_packet: avoid waiting for TPACKET_V3 copies at retirement

Jiri Olsa (1):
      bpf: Restrict uprobe ctx writes to the registers ptrace can set

Jisheng Zhang (1):
      riscv: convert pgtable_l4|l5_enabled to inline function

Jiwoo Kim (1):
      ksmbd: pin parent dentries in SMB2 CREATE ACL path

Joas Antonio dos Santos (4):
      Bluetooth: hci_qca: clear qca_memdump when discarding dump packets
      hugetlbfs: move hugetlbfs_free_inode tracepoint to ->destroy_inode()
      mac802154: llsec: reject secured frames with security level 0
      net: usb: smsc75xx: reject frames without a full header and FCS

Joe Finzel (1):
      drm/nouveau/gsp: only handle GSP interrupts routed to the host

Jose Fernandez (Anthropic) (1):
      mm/filemap: stop fault-around when the walk steps back

Josef Bacik (1):
      w1: w1_therm: lock the list of slaves for the bulk read

Joshua Horne (1):
      drm/amd/pm: send smu8 sclk level indices, not the level mask

Jouni Högander (3):
      drm/i915/display: Flush the fbdev frontbuffer
      drm/i915/psr: Re-arm PSR after flush
      drm/i915/psr: Clear CFF state on flip flush

Juan Agustin Niccolini (1):
      tcp: Fix the SO_REUSEPORT bind cache admitting a conflicting socket

Juan Parrado (2):
      Input: xpad - add support to Hori Real Arcade Pro 4
      Input: xpad.c - add support for Hyperkin Xenon, Hori Taiko Controller DX, and 8BitDo M30

Julian Anastasov (3):
      ipvs: read flags and seqs in master atomically
      ipvs: honor the overload state and do not enter it forever
      ipvs: fix problems during connection deletion

Julian Braha (2):
      firmware: smccc: Provide stubs for HAVE_ARM_SMCCC_DISCOVERY=n
      irqchip/gic-v3: Select HAVE_ARM_SMCCC_DISCOVERY only on arm64

Julius Bairaktaris (2):
      ASoC: qcom: q6apm-dai: reject compress rings larger than the DMA buffer
      ASoC: qcom: q6asm-dai: reject compress rings larger than the DMA buffer

Junyoung Jang (1):
      fuse: skip dcache instantiation for readdirplus names with embedded NUL

Justinien Bouron (1):
      ata: libata-core: Add max sector quirk to INTEL SSDSCKKB240G8

Kai Vehmanen (1):
      ALSA: hda: intel: Release i915 power also when delayed probe fails

Kanala Ramalingeswara Reddy (1):
      drm/amdgpu: use supported SMU clock messages on SMU 15.0.0

Kang Chen (1):
      sched_ext: make DSQ iterator stay drained after NULL

Karl Mehltretter (3):
      cgroup/rstat: disable preemption in css_rstat_updated()
      parisc: Fix register corruption in 32-bit dynamic ftrace
      parisc: irq: Trace hardirq state in do_cpu_irq_mask()

Keisuke Tsukuda (1):
      KEYS: trusted: caam: propagate protected key option parsing errors

Kiran K (2):
      Bluetooth: btintel_pcie: Set only MAC_INIT in btintel_pcie_mac_init()
      Bluetooth: btintel_pcie: Fold MAC_INIT into btintel_pcie_get_mac_access()

Koichiro Den (1):
      dmaengine: rcar-dmac: Add missing dma_descriptor_unmap()

Kordian Chmielewski (7):
      net: bcm4908_enet: fix the TX ring wrap
      net: bcm4908_enet: drop a TX frame whose DMA mapping failed
      net: bcm4908_enet: release the TX ring on stop
      net: bcm4908_enet: unmap the buffer of a dropped RX frame
      net: bcm4908_enet: unmap RX buffers on stop with their mapped size
      net: bcm4908_enet: publish the buffer address before OWN
      net: bcm4908_enet: order the TX ring index accesses

Krystian Kaniewski (1):
      xarray: fix index jumping backwards in xas_find()

Kunihiko Hayashi (1):
      reset: scmi: Set the device for the reset controller

Kuniyuki Iwashima (6):
      ipv6: Remove IPV6_ADDRFORM.
      tcp: Don't clear saddr before ->put_port().
      mm/kasan/kunit: add double-free tests involving kfree_rcu_sheaf()
      mm/kasan: detect double-free involving kfree_rcu_sheaf()
      ipv6: Remove FIB6_EXCEPTION_BUCKET_FLUSHED.
      ipv6: Flush exception route while replacing nexthop.

Kyle Mahlkuch (1):
      scsi: lpfc: Fix race conditions in ELS retry handling

Kyle Zeng (2):
      tracing/filters: Treat zero-length dynamic strings as empty
      tracing: Validate user addresses in faultable buffer copies

Leon Ming (1):
      fuse: set dentry epoch before making the dentry visible

Leonard Lausen (1):
      ipv6: Honor suppress_prefixlength in fib6_lookup()

Liam R. Howlett (Google) (2):
      maple_tree: fix rcu reader NULL dereference after the tree is emptied
      maple_tree: update internal warning and bug_on code

Lianjie Wang (2):
      gpio: virtio: bound the line names block by its configured size
      gpio: virtio: compute the line names size in a size_t

Lijo Lazar (1):
      drm/amdgpu: Allow cancelling a requested NPS mode

Linus Torvalds (1):
      net: dpaa2-eth: fix objtool warning and logic bug

Liu Chao (1):
      Input: goodix - reject a bak_ref length that cannot hold the checksum

Long Wei (1):
      kho: do not expose incoming sub-blob contents in debugfs

Luiz Augusto von Dentz (17):
      Bluetooth: mgmt: Fix read_index_list() buffer overflow
      Bluetooth: hci_core: Take req_sync lock in hci_power_on()
      Bluetooth: hci_sync: Lock the lookup in hci_disable_ext_adv_instance_sync()
      Bluetooth: hci_sync: Hold hdev->lock in hci_schedule_adv_instance_sync()
      Bluetooth: SMP: Serialize link key updates from smp_notify_keys()
      Bluetooth: SMP: Check smp_data before using SMP_DEV()
      Bluetooth: SMP: Don't create the BR/EDR channel while unregistered
      Bluetooth: hci_event: Validate sent command length in LE Set Ext Adv Enable
      Bluetooth: mgmt: Reject zero multi advertising rotation duration
      Bluetooth: L2CAP: Don't use uninitialized EFS in l2cap_parse_conf_rsp()
      Bluetooth: mgmt: Fix mesh transmission locking and lifetime
      Bluetooth: MGMT: Fix use-after-free in mgmt_powering_down()
      Bluetooth: MSFT: Protect the event prefix with hdev->lock
      Bluetooth: hci_debugfs: Fix racy toggling of debugfs controlled flags
      Bluetooth: hci_core: Hold hdev->lock when removing advertisement monitors
      Bluetooth: MSFT: Free the response of the monitor commands
      Bluetooth: hci_core: Don't fail removing a monitor unknown to the controller

Mani Tofigh (3):
      mm, swap: stop cluster list scans once swapoff clears SWP_WRITEOK
      mm/shmem: fix swapin livelock on a mismatched large swap cache folio
      mm/shmem: don't drop a folio whose swap write failed

Marc Herrero (2):
      ASoC: qcom: audioreach: only disconnect the route a mixer control owns
      ASoC: qcom: audioreach: use a 32-bit container for S24_LE PCM

Marco Giunta (2):
      ASoC: aw88166: fix backup restoring the RE value instead of saving it
      ASoC: aw88399: fix register used to disable I2S TX

Marek Szyprowski (6):
      dma-coherent: serialize reserved memory pool initialization
      dma-pool: release CMA pages on atomic_pool_expand() error path
      dma: swiotlb: Properly tear down the default pool on exit
      dma: swiotlb: Round restricted DMA pool size down to IO_TLB_SEGSIZE
      dma: swiotlb: Serialize restricted DMA pool initialization
      riscv: mm: reserve the DTB before scanning reserved memory

Marek Vasut (1):
      ARM: dts: stm32: Fix STM32MP15xx DHCOM SoM PicoITX overlay application

Mario Limonciello (1):
      tpm: Call cmd_ready/go_idle for each command transmission

Markus Schneider-Pargmann (TI) (1):
      drm/tilcdc: Fix suspend/resume drvdata

Martin Belanger (3):
      nvme-tcp: use an aligned buffer for the TLS record type
      nvme-tcp: move the TLS record read loop into a helper
      nvme-tcp: consume TLS records without application data

Marwan Mohamed Zein (1):
      rust: iov: fix return lifetime of `copy_from_iter_raw()`

Masami Hiramatsu (Google) (5):
      kprobes: Switch ftrace ops when adding probe with post_handler
      tracing/filters: Check for missing operand after operator in parse_pred()
      tracing/filters: Fix false success return in process_system_preds()
      tracing/filters: Fix MATCH_END_ONLY regex matching for fixed-size strings
      tracing/filters: Handle out-of-range CPU for OP_NE in cpumask comparison

Mateusz Jończyk (1):
      net: phy: realtek: fix listing of sysfs directory tree

Mathias Krause (1):
      HID: Intel-thc-hid: Fix REGMAP dependency

Mathias Nyman (1):
      xhci: keep port link_inactive and connected flags in sync when polled

Matt Turner (1):
      vgacon: Fall back to the dummy console if mapping VGA memory fails

Matthew Auld (1):
      drm/xe/madvise: use already clamped pat_index

Matthew Wilcox (Oracle) (1):
      buffer: Document mmb_mark_buffer_dirty()

Maíra Canal (9):
      drm/vc4: Hold a runtime PM reference while allocating the binner BO
      drm/vc4: Check for a validated shader before reading its thread mode
      drm/vc4: Clear the slice caches before resetting a stalled GPU
      drm/vc4: Drop BO usecnt before releasing the old FB
      drm/vc4: Fix off-by-one in the shader record BO handle check
      drm/vc4: Start shader code at varying offsets in its BO
      drm/vc4: Complete async page flips from an ordered workqueue
      drm/vc4: Look up the async page flip fence before committing the flip
      drm/vc4: Rebuild the V3D interrupt mask on every power transition

Michael Burch (1):
      Revert "phy: qcom: qmp-pcie: Skip PHY reset if already up"

Michael S. Tsirkin (3):
      vhost: split out-of-order used ring batches at every wrap
      Revert "vhost: split out-of-order used ring batches at every wrap"
      vhost: reject used ring batches larger than the ring

Michail Andreas Michalopoulos (1):
      ksmbd: sign the last response of a compound that ends early

Michal Swiatkowski (1):
      ice: use global queue index in TC to-queue offload

Michał Grzelak (1):
      drm/ttm/tests: do not count pages after pool's teardown

Mickaël Salaün (2):
      clang-format: Fix formatting of guard()
      landlock: Wrap per-layer access masks in struct layer_config

Miguel Ojeda (2):
      objtool/rust: add more `noreturn` Rust functions for Rust 1.101.0
      x86/rust: use `-Zindirect-branch-cs-prefix` for RETPOLINE builds

Mike Rapoport (Microsoft) (2):
      mm/vma: undo userfaultfd unmap preparation when unmapping fails
      userfaultfd: clear uffd state in child PTEs if uffd is released during fork

Miklos Szeredi (3):
      fuse: fix possible UAF in fuse_direntplus_link()
      fuse: limit name size in listxattr
      virtiofs: fix use-after-free of fs->tag on device removal

Milan P. Gandhi (1):
      scsi: mpi3mr: Validate reply frame size bounds

Ming Lei (2):
      selftests: ublk: move the control command helpers into ctrl.c
      selftests: ublk: add test for going live over canceled io commands

Miri Korenblit (1):
      wifi: iwlwifi: mvm: correctly check the API version

Miro Kropacek (1):
      fbdev: atafb: Restrict SuperVidel handling to the Falcon

Mohamed Ahmed (3):
      drm/nouveau/bar: take the GSP-RM flush pointer from the BAR2 io_mapping
      drm/nouveau/instmem: map only the part of BAR2 that is used
      drm/nouveau: do not return early from a synchronous VM_BIND

Moshe Shemesh (1):
      RDMA/mlx5: Skip vport context query on FW without ib_virt support

Muchun Song (3):
      arm64/mm: fix destructor for unconstructed hotplug page tables
      mm: fix missing page-table destructor in pagetable_free()
      riscv/mm: fix hotplug page-table destructor handling

Myeonghun Pak (2):
      memory: tegra: Shut down Tegra210 EMC timers before teardown
      HID: magicmouse: disable the multitouch work on removal

Nathan Chancellor (5):
      mptcp: Avoid unsequenced accesses to jiffies in mptcp_reset_tout_timer()
      qca_spi: Avoid unsequenced accesses to jiffies in qcaspi_netdev_tx_timeout()
      rcu/nocb: Avoid unsequenced accesses to jiffies in show_rcu_nocb_state()
      powerpc/xmon: Avoid unsequenced accesses to tsk in show_task()
      net: microchip: encx24j600: Avoid unsequenced accesses to jiffies in encx24j600_tx()

Nguyen Ngoc Thang (2):
      Bluetooth: L2CAP: return LE credits from recvmsg under the conn lock
      Bluetooth: L2CAP: Use a reserved ident for L2CAP_LE_CREDITS

Nicholas E. Andrade (1):
      ASoC: amd: acp: fix PDM ring buffer address on ACP7.x resume

Nicolai Buchwitz (5):
      net: bcmgenet: keep DIM from getting stuck after close or suspend
      net: bcmgenet: accumulate the DIM packet and byte counters
      net: bcmgenet: reset the Rx discard count with the ring
      net: systemport: restart DIM from the default profile on start
      net: systemport: accumulate the DIM packet and byte counters

Niklas Cassel (1):
      ata: libata-scsi: fix the INC_512 bit test for SECURITY PROTOCOL IN/OUT

Ojaswin Mujoo (1):
      ext4: Fix sparse warning in extents kunit test when EXT4_KUNIT_TESTS=m

Oleg Antonyan (1):
      ALSA: hda/realtek: Fix headset mic on ASUS Zenbook S 13 UX5304MA

Oleg Keri (1):
      soundwire: qcom: disable the interrupt before gating the clock

Olga Kornievskaia (1):
      NFSv4: wake blocking lock waiters when a delegated lock is released

Parmjot Singh (1):
      ALSA: hda/realtek: Enable mute LEDs on HP Envy x360 15-ew0xxx

Patrick Delaunay (3):
      arm64: dts: st: add PSCI idle state to STM32MP25 CPU domains
      arm64: dts: st: add PSCI idle state to STM32MP23 CPU domains
      arm64: dts: st: mark STM32MP23 timer as stopping in suspend

Paul Menzel (1):
      drm/amd/display: Don't warn about vendor infoframe for non-infoframe sinks

Paul Moses (1):
      perf record: Reject CPU indices equal to the mask size

Paulo Alcantara (5):
      smb: client: remove commented-out cancel_*_requests() calls
      smb: client: don't fail writeback preparation if the task is dying
      smb: client: retry writeback after losing the connection, share or handle
      smb: client: let umount -f stop waiting for reconnects on hard mounts
      smb: client: don't replay handle reopens inside SMB2_open()

Pavan Chebbi (2):
      tg3: Don't fail probe if 31-bit coherent DMA mask is unsupported
      tg3: Skip management FW version when APE firmware is not ready

Peder Bergan (1):
      rust: str: tie Formatter to its backing buffer

Perry Yuan (1):
      drm/amdkfd: check CRIU SVM priv data bounds before allocating

Peter Zijlstra (4):
      sched/fair: Use guard in sched_group_set_idle()
      sched/fair: Make cfs_rq::idle the sum of ancestor tg::idle
      perf: Fix sigtrap for software events
      perf: Fix sigtrap vs fast-switch

Petr Oros (1):
      ice: allow reading the last byte of the NVM and Shadow RAM regions

Petr Pavlu (1):
      drm/xe: Include error-injection.h for ALLOW_ERROR_INJECTION()

Pin-yen Lin (2):
      gve: Fix race between stats query and queue reconfig
      gve: Block invalid ring sizes when device options are 0

Po-Hao Huang (1):
      wifi: rtw89: modify active scan rule for 6GHz band

Praneeth Balasubramanian (1):
      scsi: target: iscsi: Check for existing sessions only after authentication

Qiang Han (1):
      drm/amdkfd: wait for the queue quiesce in concurrent SVM evictions

Qiqi Liu (1):
      mm/page_alloc: apply per-task GFP context in bulk allocator

Qu Wenruo (2):
      btrfs: fix the fsverity callback where unexpected range is verified
      btrfs: fix a race between reflink and compressed writes

Rafael J. Wysocki (2):
      ACPI: PM: Avoid initializing power management for absent devices
      cpufreq: intel_pstate: Use dedicated lock in set_power_ctl_ee_state()

Rahad Bhuiya (1):
      sched_ext: Reset task fields on exit of an SCX_TASK_READY task

Randy Dunlap (1):
      chardev: GPIO common access methods: repair non-kernel-doc comment

Richard Weinberger (1):
      x86/Kconfig: Enable ROX also when STRICT_KERNEL_RWX is present

Ridong Chen (2):
      mm/migrate: move NR_FILE_THPS on cross-node migration
      mm/migrate: move NR_KERNEL_FILE_PAGES on cross-node migration

Rik van Riel (1):
      xfs: keep successful near rt allocations

Rob Clark (4):
      drm/msm/gem: Fix VM_BIND range check
      drm/msm/gem: Disallow nr_bos for VM_BIND contexts
      drm/msm/gem: Decrement loop idx if handle lookup fails
      drm/msm/gem: Clear nr_ops in lookup_ops() failure path

Rob Herring (Arm) (1):
      arm64: dts: arm: corstone1000-a320: Fix GIC redistributor region size

Rodrigo Vivi (1):
      drm/xe/hwmon: Unregister hwmon before the device is unplugged

Rongen Wang (1):
      ALSA: timer: Protect the slave instance flags with the timer lock

Rosen Penev (4):
      gpio: mvebu: name regmaps to fix debugfs collisions
      gpio: mvebu: validate ngpios before use
      hwmon: (dell-smm) Reject a fan_max that the BIOS cannot take
      hwmon: (dell-smm) Reject out-of-range pwm values

Ruben Wauters (1):
      drm/gud: fix potential divide error due to optimisation

Ryan Roberts (2):
      arm64: cpufeature: Remove Neoverse-V3/AE from the BBML3 allow list
      arm64: cpufeature: Remove Cortex-X4 from the BBML3 allow list

SJ Park (1):
      selftests/damon/sysfs_memcg_path_leak: define ksft_skip

Sahaj Chaudhari (1):
      gpio: davinci: use controller-specific MMIO for BINTEN

Sang-Heon Jeon (1):
      fault-inject: fix boot failure with fault injection boot parameters

Sang-Hoon Choi (1):
      HID: nintendo: release the player ID when LED setup fails

Sanjay Yadav (1):
      drm/xe/query: Use ordered clock reads for engine cycles cpu_delta

Sankara Tankala (1):
      thermal: int340x: processor_thermal: Fix Nova Lake-S PCI device ID

Sasha Levin (3):
      selftests: drivers/s390x: Select uvdevice tests using the target architecture
      selftests: ublk: fix the build and file offsets on 32-bit
      selftests/ublk: use the configured kernel UAPI headers

Saurabh Sengar (1):
      workqueue: Skip redundant unbound updates during CPU bringup

Sebastian Reichel (1):
      spi: Fix runtime PM imbalance on pump transfer message error

Sechang Lim (2):
      bpf: Reject kernel threads in bpf_task_work_schedule()
      bpf, sockmap: Clear the redirect target after the stream parser runs

Selby Mashiki (1):
      memory: tegra: fix device_node leak in tegra186_mc_probe_device()

Sergei Kuznetsov (1):
      Input: xpad - add GameSir G7 Pro support

SeungUk Nam (1):
      dmaengine: idxd: Free the minor number when cdev setup fails

Shao Mingyin (16):
      scsi: rdac: Keep the error status when controller lookup fails
      ublk: dispatch the next fetch after a batch failure
      nvme-auth: use the parsed offset for the DH-CHAP key
      nvme-loop: release the target request when SG setup fails
      nvme-tcp: require the R2T offset to match the data sent
      nvme: reject invalid reconnect_delay sysfs values
      nvmet-fc: reject duplicate queue IDs on Create Connection
      nvmet-fcloop: free the LS request when delivery fails
      nvmet-tcp: only wait for in-capsule data for inline SGLs
      nvmet: handle short reads and writes in the file backend
      nvmet: roll back queue bindings on connection failure
      nvmet: use overflow-safe range checks in the file backend
      nvmet: zero the entire Get Log Page transfer buffer
      nvmet: zns: return the namespace lookup error for Identify
      scsi: target: Fix NULL pointer dereference in core_alua_do_port_transition()
      scsi: target: Fix NULL pointer dereference in target_dev_alua_lu_gp_store()

Shashikirana H K (1):
      HID: vivaldi: Extract feature report value directly in vivaldi_feature_mapping()

Shawn Lin (2):
      phy: rockchip: naneng-combphy: Fix overwritten PLL SSC control bit
      phy: rockchip: snps-pcie3: Raise the SRAM init timeout

Shigeaki Asai (1):
      drm/meson: encoder_dsi: load ENCL gamma table while ENCL is disabled

Shihuang Liu (1):
      net: sock_reuseport: Check program type on the migration path

Shravya KN (1):
      tg3: Fix heap overflow in unbuffered NVRAM write path

Shrikanth Hegde (1):
      PPC32: Fix hard_irq_disable to follow tracing and lockdep state

Shuai Liu (1):
      xfrm: interface: drop non-IP packets before pskb_inet_may_pull()

Shunbo Shi (3):
      usb: gadget: f_hid: fix report_list entries leak
      usb: gadget: f_hid: fix race between userspace report update and GET_REPORT response
      usb: gadget: f_hid: fix get_req leak when usb_gstrings_attach() fails

Siddharth Chintamaneni (2):
      smb: client: fix busy dentry and inode on unmount from late oplock break
      smb: client: fix busy dentry on unmount from persistent handle reopen

Sinan Turunc (1):
      KEYS: serialise key instantiation against keyctl_chown_key()

Srinivas Pandruvada (7):
      HID: sensor-hub: Synchronize callback removal with raw events
      HID: sensor: custom: Set owner for misc device
      HID: sensor: custom: Disable sensor before hub close on removal
      HID: sensor: custom: Fix state lifetime during removal
      HID: sensor: custom: Serialize misc device reads
      HID: sensor: custom: Register enable attribute after misc device
      HID: sensor-hub: Remove clients before stopping hardware

Stanley Jhu (7):
      block: Keep RPM_ACTIVE in blk_pre_runtime_resume() when already active
      scsi: ufs: bsg: Abort ufs_bsg_request() when runtime resume fails
      scsi: ufs: core: Introduce ufshcd_rpm_resume_and_get() helper
      scsi: ufs: core: Keep clock-gating hold on failed W-LUN runtime resume
      scsi: ufs: core: Restore jiffies conversion of device management timeouts
      scsi: ufs: hwmon, debugfs: Propagate runtime PM resume errors
      scsi: ufs: sysfs: Propagate runtime PM resume errors

Stefan Ghetu (5):
      ASoC: fsl_asrc_m2m: fix out-of-bounds write when draining the output FIFO
      ASoC: fsl_asrc: fix pair ownership on repeated or failed hw_params
      ASoC: fsl_asrc_dma: release DMA channels on repeated hw_params
      ASoC: fsl_easrc: fix context ownership on repeated hw_params
      ASoC: fsl_asrc_m2m: allow only one task at a time per stream

Stefan Haberland (2):
      s390/dasd: Fix typo 'immediatly' -> 'immediately'
      s390/dasd: Re-initialize RCD buffer with "V1.0" before every start

Steffen A. Mork (1):
      fbdev: fm2fb: Fix iomem access

Stephen Smalley (1):
      selinux: check MAP_SHARED_VALIDATE mappings as shared

Steven Rostedt (2):
      tracing: Add notrace to event functions that hook to ftrace
      tracing: Do not allow user events to add a system name

Sudeep Holla (4):
      firmware: arm_scmi: imx: Track copied syslog words
      firmware: arm_scmi: imx: Validate MISC control response size
      firmware: arm_scmi: Unregister notifier on enable failure
      firmware: arm_scmi: Free mailbox state on mapping failure

Sumit Gupta (1):
      cpufreq: CPPC: Set CPPC Enable register in cpu_init()

Sung Byeongchan (1):
      ieee802154: require CAP_NET_ADMIN for SIOCSIFADDR

Suyuan Wang (5):
      fbdev: cobalt_lcdfb: Don't read info after framebuffer_release()
      smb: client: don't use read data that failed signature verification
      smb: client: fail SMB2 responses with a bad signature
      ALSA: firewire-lib: Abort the FCP transaction on a bus reset
      ALSA: fireworks: Abort the transaction on a bus reset

Svyatoslav Nikolenko (1):
      net: e1000: fix warning in iounmap on probe failure

Takashi Iwai (6):
      Revert "ALSA: hda/realtek: Fix silent speaker on Higole F9B"
      ALSA: pcm: Fix potential ABBA deadlock at snd_pcm_action_nonatomic()
      ALSA: hda/realtek: Fix regression on Lenovo Legion 16IRX9H
      ALSA: hda/realtek: Fix regression on another Lenovo Legion 16IRX9H model
      ALSA: oss: Fix deadlock at unregistering (again)
      ALSA: usb-audio: Don't queue playback URBs after stop

Tariq Toukan (1):
      net/mlx5e: SHAMPO: Do not merge packets with different kTLS RX state

Tejun Heo (1):
      sched_ext: Fix ops.enqueue/dispatch() calls before ops.cpu_online()

Tengda Wu (1):
      perf: Prevent duplicate sigtrap task work enqueue

Terrence Adams (1):
      scsi: pm8001: Offset hardware queue index for MSI-X pre-vector

Thaison Phan (2):
      tcp: initialize ir_rmt_addr and ir_loc_addr in cookie_v6_check()
      tcp: accecn: initialize AccECN fields in syncookie path

Theodor Arsenij Larionov Trichkine (1):
      ipvs: ftp: skip conntrack templates in ip_vs_ftp_out

Theodore Ts'o (1):
      ext4: don't track metadata buffers on an inode during fast commit replay

Thomas Hellström (2):
      drm/xe/dma-buf: Validate BOs on export to charge the exporter
      drm/xe: Don't abort the shrinker walk on -EBUSY

Thomas Zimmermann (1):
      drm/vblank: timer: Do not block within critical section

Thomas de Gruijter (2):
      Bluetooth: MSFT: Record the filter state on Command Disallowed
      Bluetooth: MSFT: Only enable the advertisement filter with monitors

Tianyi Gao (1):
      xsk: reject TX checksum requests that overflow skb->csum_start

Tim Douglas (2):
      fbdev: macmodes: compare the pixel clock of each candidate mode
      fbdev: valkyriefb: keep the framebuffer mapping size fixed

Tim Menninger (1):
      pNFS: avoid repeatedly cancelling I/O for the same lseg

Timur Kristóf (1):
      drm/amdgpu/vce1: Fix checking whether VCE1 is idle

Toke Høiland-Jørgensen (1):
      wifi: ath9k: make sure we stop the wmi tasklet on init fail

Tomas M (1):
      drm/vmwgfx: include legacy hotspots in GB-only cursor images

Tony Luck (1):
      x86/resctrl: Add SNC support for Granite Rapids "D" CPU

Tvrtko Ursulin (1):
      drm/sched: Ensure stopped entity cannot be re-added to the run-queue

Tzung-Bi Shih (2):
      reset: Fix reset_control leak when put after controller unregister
      reset: Fix circular locking dependency in reset_controller_unregister()

Umang Pokhriyal (1):
      userfaultfd: validate the whole range before changing write protection

Uri Dar (1):
      net/mlx5: E-Switch, skip vport change work for disabled vports

Vasileios Almpanis (1):
      usb: gadget: f_uac1_legacy: fix double close of the ALSA devices

Ville Syrjälä (1):
      drm/i915/cdclk: Ignore SWF18 in SKL CDCLK sanitization

Vincent Donnefort (4):
      ring-buffer: Check remote reader page commit before meta entries
      ring-buffer: Order remote page commit with data and timestamp
      ring-buffer: Skip remote reader page swap when on tail
      tracing: Take trace_access_lock() in tracing_buffers_ioctl()

Vineet Gupta (2):
      ARC: io: work around GCC PR127718 in __raw_write{w,l}()
      fgraph: Allocate shadow stacks inline with GFP_NOWAIT

Vladimir Kondratiev (1):
      riscv: unaligned: fix __setup handlers

Vladimir Popov (1):
      drm/vmwgfx: fix NULL pointer dereference in vmw_validation_bo_fence()

Vítor Hugo Silva (1):
      hwmon: (ads7871) Add error handle from spi_setup()

Wahid Khan (1):
      ksmbd: refuse to read a handle that is not open for reading

Waiman Long (1):
      tick/sched: Make tick_nohz_full_mask and HK_TYPE_KERNEL_NOISE cpumask consistent

Wang Haoran (1):
      net: bcmasp: avoid refcount drain on probe

Wang Jiang (1):
      drm/amdgpu/gfx_v9_0: Add gfxoff quirk for Lenovo Picasso 318F

Wang Xiaolei (1):
      mm/damon/tests/sysfs-kunit: fix leaked pid reference in add_targets test

Wayne Ho (1):
      hwmon: (sht3x) Fix overflow when writing alert limits

Weiming Shi (1):
      fbdev: vfb: Validate framebuffer geometry and memory size

WeitaoWang-oc (1):
      x86/apic/msi: Fix MSI interrupt affinity configuration

Wenjing Liu (1):
      drm/amd/display: Read DRAM channel width from SMU init table

Wentao Liang (2):
      drm/vc4: Fix firmware reference leak in vc4_hvs_bind()
      Input: cyapa - fix runtime PM leak in cyapa_update_rt_suspend_scanrate()

Xiangwu Lai (3):
      dmaengine: stm32-mdma: Fix runtime PM reference leak in pm_suspend
      scsi: ufs-mediatek: Use devm_regulator_get() for the va09 regulator
      scsi: ufs-mediatek: Restore the M-PHY power state when va09 disable fails

Xu Rao (2):
      Bluetooth: MGMT: Fix runtime config status opcode
      vhost/net: Fix receive queue test in busy poll

Xuanqiang Luo (3):
      iavf: add missing PTP adjustment callbacks
      iavf: fix ASQ command buffer leak on init failure
      iavf: fix QoS capabilities memory leak

Xue Haolin (1):
      fbdev: sstfb: Error out if pixclock equals zero

Yao Yiqi (1):
      fbcon: Avoid cancel_delayed_work_sync() in atomic context

Yaohan Li (1):
      nvme: stop asynchronous event work before ANA teardown

Ye Weihua (1):
      ALSA: pcm: oss: Restore params flag after failed reconfiguration

Yehyeong Lee (3):
      RDMA/srpt: bound the indirect descriptor table to the IU
      RDMA/srpt: reject zero-length buffer descriptors
      RDMA/srpt: widen the indirect RDMA context counters

Yevgeny Kliteynik (2):
      net/mlx5: HWS, Handle NULL in vport destination action creation
      net/mlx5: DR, Fix out-of-bounds write when sync to HW fails

Yifan Feng (1):
      tracing/fprobe: Do not let KASAN check the $stackN read

Yingjie Wang (1):
      nvme: avoid wrapping admin_timeout and io_timeout

Yiyu Zhou (1):
      xhci: give back TDs and clean up ep0 after disconnect

Yuan Yao (1):
      Input: trackpoint - add new TP JYT_NDT device variant id 7

YuanZhe Liu (4):
      drm/gud: avoid divide error in gud_stats_debugfs
      fbdev: smscufx: allocate the size advertised in smem_len
      fbdev: smscufx: don't free registered framebuffer on probe error
      fbdev: smscufx: keep the usb_device alive while ufx_data is in use

Yunhui Cui (1):
      riscv: Fix SR_SUM leakage across context switches

Yves Bieri (1):
      sctp: do not free a new asoc peeled off while sendmsg slept

Zack Rusin (11):
      drm/vmwgfx: avoid underflow when stripping short GuestInfo replies
      drm/vmwgfx: bound MKSSTAT lengths before rounding to pages
      drm/vmwgfx: keep cursor mappings and pins with each plane state
      drm/vmwgfx: log missing primary planes only once
      drm/vmwgfx: log MOB limits outside the manager spinlock
      drm/vmwgfx: reserve cursor MOBs before unpinning them
      drm/vmwgfx: reserve dumb buffers while detaching their surfaces
      drm/vmwgfx: validate backup buffer size in command buffer processing
      drm/vmwgfx: validate command body sizes before parsing
      drm/vmwgfx: validate GB-only cursor command limits
      drm/vmwgfx: validate the framebuffer selected for cursor updates

Zain Aboobacker (1):
      usb: xhci: fix typos in comments

Zhan Xusheng (1):
      vdso/math64: Use OPTIMIZER_HIDE_VAR() in __iter_div_u64_rem()

Zhang Shurong (1):
      dmaengine: rcar-dmac: Fix PM usage counter imbalance

Zhao Feng (1):
      watchdog: npcm: fix sleeping clock call in restart handler

Zhao Gongyi (1):
      ext4: fix OOB memmove in ext4_xattr_set_entry

Zhao Li (1):
      Bluetooth: L2CAP: Only accept LE responses to outstanding requests

Zhengping Jiang (1):
      HID: vivaldi: avoid redundant feature report reads per usage

Zhiyuan Zhang (1):
      ocfs2: fix kernel BUG in ocfs2_page_mkwrite() when write_end fails

Zhongqiu Han (1):
      cpufreq: Skip inactive policies in cpufreq_driver_target()

Zhu Jun (3):
      tools: gpio-hammer: Accept the maximum number of line offsets
      tools: gpio: Preserve device listing errors in lsgpio
      tools: gpio: Return success after monitoring requested events

Zi Yan (1):
      mm/huge_memory: prevent losing PG_waiters in __split_folio_to_order()

Zihan Xi (2):
      ipvs: reject FTP control ports as data ports
      ipvs: avoid stack overflow from recursive connection expiration

Ziheng Wei (3):
      hwmon: (nct6775) Fix incorrect struct cast in beep callbacks
      hwmon: (w83791d) Fix incorrect struct cast in show_temp1() and store_temp1()
      hwmon: (w83792d) Fix incorrect struct cast in show_temp1() and store_temp1()

Zizhi Wo (1):
      block: fix BLKSECDISCARD zero-length range causing page cache invalidation

Zongyao Bai (1):
      drm/xe/guc: Treat CT-disabled TLB invalidation as cancelled

Zxyan Zhu (1):
      net: stmmac: re-enable on-chip parity checkers for XGMAC ASP 0x2

chris@kode54.net (1):
      ALSA: usb-audio: Ignore trailing whitespace in quirk_flags

koraynilay (2):
      smb: client: fix negative timestamps being read from smb
      smb: client: fix times assignments in cifs_posix_to_fattr()

ozgun kultekin (1):
      smb: client: do not let the server grow a write subrequest

yzddMr6 (1):
      ASoC: qcom: q6dsp-lpass-clocks: Set driver data before registering clocks

