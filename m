Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499041;
	b=FsNmWeK6gE6e+TBJwhQt2n/1sFaAB6Uc7GCRavl0m6wKfHsxOnUSESqmeNuI0plMYLrS
	 15CD1ekvTpRc+we8lxwAMlbBn5FOPOdjta18/Bv/GSnPedG+lc5BXOuqpF+FUe7l7N++m
	 KR8EzxMzAPgfKW/9U1H6i7OSjsLGS3h+Wb9FTqJfhRVMyY28lnAAxDCvRLZlAfnQLYZpi
	 NSA1UCV3SLuGrDbNzOYk5W8veXEaCY4V+teWog5Y7Yhg5PHfTnrbSL9XO2dkEwqpMZSZP
	 v2AkcBZ5jiBWnyy69f6hahX65KFc1mhWqvPyod0zn+q/dxIq3vzsRdKbQwqAIb+23jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4oKyI7PXXuGSTTskTz4FFDqtaBu94s+qMDKNiV/mi30=;
	b=r1fh3I1TqKbnvM4kSfgVoGv2Q/iiy0w6PbVNcRcyDZj7yUSmh4bVNFECcFK/Jgfh00IB
	 hIlFMWrTfyBaIcP/zm/XW1MpsBfgolDBOI1eCmGDcJITEW+JSaXlvMv/mNXXoQtOsba3d
	 Zf5On5BO+Fz474q/vObPbkiT3HJDut5EZMKLBs0nF+JmwOPG3gm0StMuVACFIjcL7MXX6
	 B3kxVRvXlrNDzid/Gzo10+zRKHSPkj3kPuH646X8P+x7B21Jolr8axv4laVLUNn5OSSzW
	 eZNOwFdmMvabb8fl7pwJ5sbSdxbSu08IE3bHklgmbSFgCdBmXguRxysJOyq4+A2lgWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AMtraaNi;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 620A6606A690
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 620A6606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AMtraaNi
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso211116f8f.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499040; x=1798103840; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4oKyI7PXXuGSTTskTz4FFDqtaBu94s+qMDKNiV/mi30=;
        b=AMtraaNin0/rnuxxskbVKGJWbL8VbRJFrffl4Ic8xLobXP1LmFJ9yUhTrxIbQ5wpEa
         xaGyoaSxZYyjEkhZvYS7TcRFO8PuKdjLLZdv5TZfLB1nRZVsME/P1qO3T4kyt9xOpMLp
         5PI/cdtL3wBgPUh1nRD4LNTosV6Hz/NqYbl/dG2TcpmcVAdq+xl2Gk3A1niNrlJbAfJP
         ZadJZe2m8c0I3UcL2fUetzJoS32XXeR/uKfn0nr77k1LlOEk73YhAxfeZDqGbx3rJ5tK
         MrFfDgysB5+igD0MMi0jGW+txeQuLqnKNbWVXbdfxrrOJAX4NCj+CSIf1GoBxplEiUon
         avVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499040; x=1798103840;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4oKyI7PXXuGSTTskTz4FFDqtaBu94s+qMDKNiV/mi30=;
        b=2HNkMMIDb3Z4S51zxI0nOSxpCuSZcVMCdDlCM6iYrRv4c0Y0GvuTTctA6EYJZWtyYP
         5nq1EDGmRn+flzc6hMC3Fnyc3HcSB82VhqWwhrSPmajYFr3vpNSJjBrC401dmPHB7J5/
         1i/0mPZsR0Agx+LE4DqEb93TjX76SjZ8kIvv+bsf0d8Ho189CYE1vX8/SeEvZGrSjffb
         dcswRf4vBvyZJjs6NG9+SKaeyWntgRJXz//oXUBKt9cULxJeZy1KdFNvoXLdsVALot9r
         OsBXFgs4w5Lj0NbSr1jQb8obIM2w7YLL69NVSg14MlLRlQONHF+24dnZFEaB/PRz00mC
         b3qA==
X-Forwarded-Encrypted: i=1; AL+hErFt/ePzcS8Jlh1w0Z5GXzBKIDPo3/thc6ouQ/z1FVQhigBwaArZY50mZ7hXcw98wIykSaGn6NsPYJLG8DcI@vger.kernel.org
X-Gm-Message-State: AB4q+uHXEjTR5DBlrG1kAIbIOcpDdiC2KbqUJLXpXOlJ6IrmNtuIw2XS
	2xKevYHPdGLdQgGxe4do+h9iqU9iB6l/S1GWNAtS+62qBezwp3XjeuMUQRLUD2PLKOD+abgjrWB
	nUz4cuzQ=
X-Gm-Gg: AZFdTZe072xeoLYSa2viCTHypJzkIMCTnCka+uV0IO03FQpgw+ICgcXm30momr5c/mY
	A7XBuLiYBa4QWhrDRDzwlqIWR0o4FuvS0StDEnPwqlx9Fhljp+CQ6AVcDpCZJ6XuxcqaRIKaYK7
	9t+44I9IMNbkSob7biQmnoPTlloSA3wuE38/6gAX4fNb5bkUXouhoHkmG2iZ+KE9g+NsdR1uTwD
	zoBNc0aeVok25zKXF3LWSYHQdDzsTtAwD7/GhJ91DFIpHuSgtK0GD0+c/bNnVywhjcIGB6cggjl
	bvOz+3zC9j/wEtiM5j/E6x/5sjqGuPAzF4AMclXP5UA5wm9DIsprqfI1G0X/k+9oUdSkuCaCW9X
	FjnSFQ7Qv9IWtabSKWswniVlB/37nocURGDchqjt4Aq6y3Oa8psHbcFwYP0P55Bx9zQSdF7dSjC
	lJQFU2DbugyCiPnrx8ZT/Q4HwMkdG9v9VfDi/tAfIIZftQB7FMLO2tfyLimXIXipdWlLZMyWkxL
	ivrGXoME1QHP2rHvW8Noj/PeHTMbHxF/+TN4hANORz5XOtdCo712mjzYL97Z7pmQ0siiPEndg/h
	gYNt3X+FBDpSioi+o6lH55kagr0JH9kN7xyD1WW/j4NBIfvjy36zufqXXIO42eY=
X-Received: by 2002:a05:6000:1869:b0:4e6:ec77:668c with SMTP id ffacd0b85a97d-4ec1e8fb166mr2259236f8f.48.1797499039797;
        Thu, 17 Dec 2026 01:17:19 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:43a9:ca72:f45c:1602])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm11072681f8f.48.2026.12.17.01.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:17:18 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Thu, 17 Dec 2026 10:16:22 +0100
Subject: [PATCH v2 1/3] clocksource/drivers/arm_arch_timer_mmio: Register
 driver earlier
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
Message-Id: <20261217-arm-arch-timer-mmio-early-v2-1-2e3365a99012@linaro.org>
References: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
In-Reply-To: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
To: Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Jack Matthews <jack@jackmatthe.ws>
X-Mailer: b4 0.15.2

On Qualcomm MDM9607 the CP15 counter can measure elapsed time, but due to a
hardware limitation the memory-mapped architected timer must be used for
timer interrupts to advance the jiffies counter and wake timed waits.

With the current setup, registering the MMIO driver at device_initcall()
can cause earlier initcalls and built-in drivers to run before a timer is
available. For example, on MDM9607 this causes the USB driver to hang in
ci_hdrc_msm_probe() -> usleep_range() between asserting and releasing
reset. The same setup boots with registration at core_initcall().

Register the platform driver at core_initcall() so the MMIO timer can probe
early before most other drivers.

This also helps for MDM9625, which has only the MMIO timer available (and
no CP15 counter), although booting with lpj= on the kernel command line is
required in this case.

Link: https://lore.kernel.org/r/akKN8EKAOT7GTzdV@linaro.org/
Link: https://lore.kernel.org/r/46A20F89-E208-4091-8B6E-B5C38BF82B42@jackmatthe.ws/
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 drivers/clocksource/arm_arch_timer_mmio.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/arm_arch_timer_mmio.c b/drivers/clocksource/arm_arch_timer_mmio.c
index 975c31ff5cfd..cf5f1c861a45 100644
--- a/drivers/clocksource/arm_arch_timer_mmio.c
+++ b/drivers/clocksource/arm_arch_timer_mmio.c
@@ -428,7 +428,12 @@ static struct platform_driver arch_timer_mmio_drv = {
 	},
 	.probe	= arch_timer_mmio_probe,
 };
-builtin_platform_driver(arch_timer_mmio_drv);
+
+static int __init arch_timer_mmio_init(void)
+{
+	return platform_driver_register(&arch_timer_mmio_drv);
+}
+core_initcall(arch_timer_mmio_init);
 
 static struct platform_driver arch_timer_mmio_acpi_drv = {
 	.driver	= {

-- 
2.54.0

