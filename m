Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499039;
	b=lkDpJ+NNTtbuPYVH9Dk3jgdY/C3xA5Q3ZknIWEeqlRM5zzCF2HbvD5IhC1PpXzFnvrwv
	 k/v70YwONqA3ytO6uMCLHxrfmj904UEr/WMZLrEEhrwr33MlYJN2t9PNCPOEPWo70weyo
	 XQ6c0MmyDLqosiaLKRMrjbLIpoAQjjcKMQC2k0YFeNXPNBjwjtiLeS8nPjd4gCG3gV0uS
	 IOvf8nUdIjQVroQ3Zm6D4s2wU4bdKTbqhzZX82HfQ9f0kFEuITME9InhGxxI8Yy7AQCQk
	 53wkvGHh051SjbzRTHHyOpJGmpdEpVpBZAD7sx26yBfIztyjHEqIljTyUvaetaoon9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=yIY3mXoEoygql4LKU9Lmp4Uf9aHOjUS107RAq3kH9KI=;
	b=N45BBOMtsk4gfITZL8BPwahujOftyMUdMq1dD+naa4jO/BdiNf0bx+61pFadWys5QhBZ
	 +C9wXfSYPtOP4UW36L2ouMgnE+gBXMUgStCwrx4TkwZgAExKtIycC0X5j9xzZ/IjMhvoF
	 8jDN8zIIAeMbiDXoYoqg9/F6g6UQxEovnCiOWDyhxVf2oJwfjbaoHuJLl8c74N9OqOPxP
	 TlRZjb0cPFqZRw9X/6F5AB3/GNq13ZKdmXYHS5wj/++mm+75g21P18E3z9c56ZNC4uZDx
	 HBy/x/P54nrGu0gpCv8rROsurLDPnmsSlWAkIR82s/QsP3rgOZX51Jcv2WIjtZ8v2HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cinFmKlD;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A969606A689
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A969606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cinFmKlD
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so352957f8f.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499038; x=1798103838; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yIY3mXoEoygql4LKU9Lmp4Uf9aHOjUS107RAq3kH9KI=;
        b=cinFmKlDLUmbjWLMSxIXm9Tkui+zwzbK2j+u4iYMFD8VKWtX2nhF61u4zjPjlxv+/s
         BO4q5aOKhs9+7z6ZyPBgJ7Qp+5ZRYspKDADH947sc5md7oWcAW/GhS6YPULIMZJPtduU
         EM7Iu8N6Acmzo8SBJ4BF8cTn4D3ZBrqFKg3KgvAi9IksaejZLOQirWRsm8Qvi3qvo9gH
         EB3zgMt6qHOpSCIvS73yvishYO/wlxSWw+aA/iMb68Hz0bZLm0C57iXp3nBwDuAGXz+I
         GL2nmtyt1WRV/Or0fAa2OQnfJVw8DHf6Wxefviu3Z9RMYhclLGKbx79XJzwxcXs2rLt4
         z5vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499038; x=1798103838;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yIY3mXoEoygql4LKU9Lmp4Uf9aHOjUS107RAq3kH9KI=;
        b=UOcXFbuhnng7NtKMqfes2HBcMfSmSoh9Xk1oh9AxoMkPwHLoQgzpScah0JTReni6+a
         9xJLwjEAYlPdSG8vb9XWifXmPU0ExhsU0506sD26P4iKp1WAmi0QaUK0TCXVnmlZMcZI
         b8f2T8teLdP91EKxfwKZzo74VfCuG+xzBFWlXKQnpMAfjrhO3o2iuEXCbBbqdupVC15P
         6Mf5fhYf3UeL0e4v5ve2KcJsgeYzO9ztPQ1FtBpUB7Tq3o4HVsZKcOMj0XA0Q8yj983x
         JzOpod6k7JyEqT3J6RI9yvkG/RW9INXKXvn5ejkaCzdF7IJ/V/+PmlNIILibMhiqOADT
         mF+g==
X-Forwarded-Encrypted: i=1; AL+hErG+JTcU8UF4/ebMdMTmN6+XLWxfcxZZd3NXQjjbnx/wHG1KQRapxWaR/FbtiOxw+wxY1IErZXiBr90pqBKJ@vger.kernel.org
X-Gm-Message-State: AB4q+uFJmjS1AuppKkzclWP61ANaNMd2/sdUxCayE4AV7US6Ewik1Ai9
	9EwpRV6F29/v1oFoJ5bUSc6jHZkpgcsrGptK2bP8oBVgJjtkEmUxWlVA/0dno1z01DR1/vZZuT6
	08UYpGmo=
X-Gm-Gg: AZFdTZeqz+a9sAW+PymQJ5xefsBJNFc5Ruo/I/+m2BfxmTCjU3kDwAdQ4VxdMaRai9b
	V/WcKpFj8/eEKPViOSCKQOfTFrezdwv4cowl/PBaqdIcamhkTWg8ZZkhU6AZpPxJkLYitDh7gbG
	67kaMu1GZ14MwMgXH/A6DI0n/IVQ1f99s0kZ/UZiz+QZp9e3JMDRkYtjiQiMVushdyzSc2uExpY
	g6kz115ZPxWrYU2TJjUKDxLh3VHQP/wurYJYAm52pFgzI+3qIX4gLIeUhXTYGjDiEhx2VIGRTKU
	x0n8ZYrh2GNwIYcl0mdX1VUdQwLA4ZZnW0gLgoDdD4Xub+M8tkpyqN4ZnBb28lAlEXzA2VakhB7
	Ai9tPk3BTeHTEOpaxs/Z9k9XC5RIP4i8SMI/ffECZeF3luhM/99Mrj56UjQuFYVaaLgUF31jSTC
	0tJ+7rlCo1ODbC4X7MYg7mvGgoe1SRVIsE5kPUsx7tZ3OAz8kGjY/ueMMK3DqJXl9p/aXjMJa1t
	//i/3/+xTcyTk2xDIWq2b9eTxEa+fLp0ZJ3CeK4FYL2PPR28cEK7c07/tYu6HtCSJmDCNYrXWqS
	xcysIFAJlBauPgpCjBtWlrAMQ89TuT17ynz1ol92yoNNMChdFWh/ysgKavpbyII=
X-Received: by 2002:a5d:5946:0:b0:48e:5550:c64c with SMTP id ffacd0b85a97d-4ec1f58441dmr1433329f8f.14.1797499037773;
        Thu, 17 Dec 2026 01:17:17 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:43a9:ca72:f45c:1602])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm11072681f8f.48.2026.12.17.01.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:17:17 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Subject: [PATCH v2 0/3] clocksource/arm_arch_timer(_mmio): Make timer work
 on Qualcomm MDM9607
Date: Thu, 17 Dec 2026 10:16:21 +0100
Message-Id: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGaoI2sC/32Nyw6CMBBFf8XM2pq28nTlfxgWpYwwhlIzRSIh/
 LsFXbuYxcnce88CAZkwwOWwAONEgfwQQR8PYDsztCioiQxa6kxmshSGXTzbiZEcsnCOvEDD/Sw
 aLHOVpuW5wARi/8l4p/e+fau+HF71A+24DW6JjsLoed7lk9pyP4+SfzyTEvFtVa5Vgbaok2tPg
 2F/8txCta7rBxn9MGTVAAAA
X-Change-ID: 20260609-arm-arch-timer-mmio-early-de97155938e4
To: Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Jack Matthews <jack@jackmatthe.ws>
X-Mailer: b4 0.15.2

While working on adding support for Qualcomm's MDM9625 modem platform, Jack
reported that MDM9625 stopped booting, bisected to commit 0f67b56d84b4
("clocksource/drivers/arm_arch_timer_mmio: Switch over to standalone
driver"). The same problem exists on MDM9607. These platforms rely on an
obscure timer setup where the global memory-mapped architected timer
(arm,armv7-timer-mem) provides the CPU timer interrupts. This setup used to
work fine before TIMER_OF_DECLARE() was removed when moving to the
standalone MMIO driver. Without a timer, calibrating the delay loop never
completes. These platforms are not fully upstream yet, so this is not a
regression.

Per discussion on v1, the goal is to avoid restoring the TIMER_OF_DECLARE()
code path in the MMIO driver. The delay loop calibration can be bypassed
using the "lpj=" parameter on the kernel command line. However, with the
MMIO driver registered at device_initcall(), MDM9607 still hangs in
ci_hdrc_msm_probe() -> usleep_range() between asserting and releasing
reset. Patch 1 addresses this by moving the arm_arch_timer_mmio
registration to core_initcall(), while leaving the actual probe code as-is.

In addition, MDM9607 has a working architected timer (arm,armv7-timer) in
the Cortex-A7 core. Unfortunately, I was not able to identify any
interrupts for it in the GIC. I suspect it is not wired from CPU to GIC:

 1. The downstream/vendor device tree does not describe an arm,armv7-timer.
    Only the MMIO architected timer is used.

 2. The CP15 counter advances and CNTV_CTL.ISTATUS is asserted when the
    virtual timer expires, but none of the typical PPI assignments deliver
    a timer interrupt. Scanning all GIC pending bits via GICD_ISPENDR shows
    no corresponding pending interrupt either. I repeated this experiment
    multiple times, in different configurations, always with the same
    result. The same setup always finds the timer PPIs on other platforms.

 3. The little available hardware documentation does not list any obvious
    match either.

Patches 2 and 3 add a counter-only / no interrupts fallback to the
dt-bindings and arm_arch_timer driver. Enabling this on MDM9607 lets Linux
skip delay calibration without specifying "lpj=" and enables vDSO counter
access and the event stream generation.

[1]: https://lore.kernel.org/r/46A20F89-E208-4091-8B6E-B5C38BF82B42@jackmatthe.ws/

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
Changes in v2:
- Register the MMIO platform driver in core_initcall() to enable the timer
  early for built-in drivers that need timer interrupts during probe.
- Add counter-only support for the architected per-core timer, to allow
  using it without interrupts on MDM9607.
- Link to v1: https://patch.msgid.link/20260610-arm-arch-timer-mmio-early-v1-0-ac17218ec8b4@linaro.org

---
Stephan Gerhold (3):
      clocksource/drivers/arm_arch_timer_mmio: Register driver earlier
      dt-bindings: timer: arm,arch_timer: Allow ARMv7 timer without interrupt
      clocksource/drivers/arm_arch_timer: Allow ARMv7 timer without interrupt

 .../devicetree/bindings/timer/arm,arch_timer.yaml  |  9 +++
 drivers/clocksource/arm_arch_timer.c               | 75 +++++++++++++++-------
 drivers/clocksource/arm_arch_timer_mmio.c          |  7 +-
 3 files changed, 66 insertions(+), 25 deletions(-)
---
base-commit: bd97f3b85fea74b184905bea1b8d8ea683fd691e
change-id: 20260609-arm-arch-timer-mmio-early-de97155938e4

Best regards,
--  
Stephan Gerhold <stephan.gerhold@linaro.org>

