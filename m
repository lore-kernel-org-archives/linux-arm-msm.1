Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585002;
	b=K9x3XMb/ZaHeo1Thqnd7tulTzZ9kgKM92JmfCu2BayGAlB7ksie+HYPph81txDmZ9NCC
	 ud6M/0J3oLLFyhnH8Y+zkK215jvwfX/6+8JEJAvOaILcXKt8b2QdN1f92P3UAlZf0P7Fq
	 VgyRsUzvF7EzOJwUYv4BCxE/9vQFW+yItoGgxI5LZCX4N269UrsZH9Qv/yBZZC9oKBc4A
	 5eIOLeklYa9/Pfwig8FiVxbP1o8pIuhFKuwl7jW2sgwCSvdBr186zfX7C6JUwBOImGU3a
	 pdcSFeRs7eIYlhMRzrkJxMYBihNMW0S6itEsH0zN9/m1Rr623zXuwHm+EaGwIIYn9/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nv8SV8e79cyBbEEKQHjRVwd4zj661fkKC/EEfbc9NJE=;
	b=V1auMPaaACxpaT3v8Z7Hfm3zT0Ss81lu5V1F5I6maW/1yc9hFjIVlxiP1RUe/HFZvKbO
	 VO0ipZBLDCvs+8HB7Vq4HEgVRD4S+ruzjb7Pfbwfi9OpYxn4aGFpW+XCJHIMmJ3kUkR7o
	 N/5GBst+/hYtIjrnyVJ1fxczBLdmZ/syt1+20hUpRw0i14dBjsIRjkeKiZydSIpT76TKj
	 eQrqjotXWdYynYPKgdu8yn193ObBqqDUefkGdths3YxhkQtrhiJrZIzqOY555rhKD7PNo
	 fRW72xO6YFgypsmWrMhf35WxzEHXYFsImZgAsPWECZBsqlD+NpU27A5pnVi4cQs7aCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtV9fCQA;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A213A606A683
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 22:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A213A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtV9fCQA
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94caa6bc4d1so899243685a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 14:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798585001; x=1799189801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nv8SV8e79cyBbEEKQHjRVwd4zj661fkKC/EEfbc9NJE=;
        b=LtV9fCQAzDLp8ellDSL3w7bBW/tMUgEUnIn4KbQQxCu52s3ptde2fumSdwVLqERzHJ
         f88H3fYlVVpD2YuZ4zMv2gmDc1wfamQ4KD4fzvRhe2QKSFMP1a5HXlXy+kS/YCD+cmm2
         QlI/5ugafqoSvTHK7IfzvvDgicQiFyuAYy7ZfYYephbEOND+7pcpAbcBrDUhwNopXHnM
         spqe521Zz1N9UN5kV23cZNW5QCOsusne9GqU9wpiIN7p7z0sw+80Ip0q16LV1T4UVUOp
         bopfjIwj2auQiAQmfsqdXubLyRdghb4PWTP/3iUWaCdAGrWQh5vG4EC2TQ+fKRk7cds4
         Fqlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798585001; x=1799189801;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nv8SV8e79cyBbEEKQHjRVwd4zj661fkKC/EEfbc9NJE=;
        b=Z/mdKBCHSI2ohPw1K9NaTc+iud7RKtaKP+3LU7cFKUKM30eAa3jlVie6s5zOC9Dzba
         S+ZkT2keNZghFLGPqVZKcMmMuubl8u3SRwlD8+abf6k8AbFQZGR3ZhJUjp48sqCQVXgk
         bhJ/Xqx2in24d9gZGcIpklBaxD3tuozTceDVXkfEc0XMcGj8sPqxxmtJzgE7z7XZQ9s/
         49DsDy5WN64IPwnmymaniBACrAl3E58/D+lZZAMAU8TRTCdNf/3bPf6HdTeFPyn1AkYU
         OjsN5D1+nbT9/ORDioocXDxPIc6M+PtkVLi8NbaxowidKHNVqBgp6797KfXQIowUAlyC
         kQ9g==
X-Forwarded-Encrypted: i=1; AL+hErEhllE7UNvXrVqR5tX3saMSMA8J8fms8ULVNvvB4ke/j6XfG2CvSRP5TpuMuvblRfviCmswqMERGmfJP+Q1@vger.kernel.org
X-Gm-Message-State: AB4q+uFgY+Haznwyp8Y2mPKPU4da9CfYGXS/OHKlodu7+Z7Hyg67qEXR
	9qQ9aJ/RZeG8ccm8NQ/Mxo+EczqHewIxrhQxeNybieR9EVMUt4h4cfk=
X-Gm-Gg: AZFdTZegRzPZ+C0Ip90uT8B2QypO0s+fHARpEjhTd3xezYXR+Y9/hRg2P+qgZoJIana
	d/XrZgP+drVT9hRU5orcOC4a61iciNPJGoLybKwvEsyoFPjgU0LQ1R7FJpi/2rZK3Q5fH4bHQCM
	bvRuH5ylrlNHzsEOAyz4/sNs8HsEoOdks3uQIpYf3F8jMh95mYWcSNYg7ovTMK/7VnGfPupddhY
	iGPvauBXXx6DjPC3LGIkiXC9hnFRWnWpPwlyU3YmAL/eMdCRkmq/Ye6/ta5LwFytiOmXM1Gs0DP
	l8sxOrbdOnCn/Ka95I6OpFzZ3I6xStOG8LB+DEz8ceZ8Kgfb94qU1czfA/avI0R6GFvDXLhEpa2
	4P3Qg9mExwOQF71Stk+7f9mVrcpVn3TrD/rUdhOyZDyOH1pQMcxrf4EG+VTHoX4+sJ1kxxLeplr
	TbTtGDgk6MmyXieY7GHzrIE9mjBqNDX28BtnpPLPXp8/1TY0T6hh3OP/f5+kLr/BlWVUd7S6pR4
	aMHhkwSp+2srTac1aaxA9nzDXsgUcz1Wn2CoTNHEtr4TUHCx+tuD1aB63YZfXknMyijpUPji5x/
	f5O49rIA5tjeqgzF4BZbsKtl6CtPYl/bGaKYHe7OLRo8z20qRuln9P2iFDVW5OOcMYFZwkTs4rr
	HYkkvwWVLhTK/Rayy+2A=
X-Received: by 2002:a05:620a:c41:b0:94d:4dcf:4e71 with SMTP id af79cd13be357-9562926311fmr3963125185a.2.1798585000544;
        Tue, 29 Dec 2026 14:56:40 -0800 (PST)
Received: from earl.dab-ling.ts.net ([2601:46:900:b332:15c3:6348:9e4c:d2b6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfafaadbsm2485024785a.30.2026.12.29.14.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:56:39 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: andersson@kernel.org,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: glymur-asus-zenbook-a16: Protect the OOB QUP clocks
Date: Tue, 29 Dec 2026 17:55:24 -0500
Message-ID: <20261229225524.52753-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

TrustZone needs GCC_QUPV3_OOB_M_AHB_CLK and GCC_QUPV3_OOB_S0_CLK to write
non-volatile EFI variables. The firmware leaves both running, but nothing
in the device tree uses them, so clk_disable_unused() gates them during
boot. After that, every non-volatile SetVariable call through uefisecapp
stalls for about 3.4 seconds and fails with EFI_DEVICE_ERROR, which
efivarfs reports as -EIO.

List the two clocks in protected-clocks, so that Linux doesn't register
them and leaves them running. Writes then take about 0.6 seconds and the
variables persist across a reboot.

The firmware TPM needs the same two clocks.

Fixes: e8fbbca94db7 ("arm64: dts: qcom: glymur: Add Asus Zenbook A16 (UX3607OA)")
Cc: stable@vger.kernel.org
Signed-off-by: Burke Cates <burke.cates@gmail.com>
---

Notes:
    Tested on the A16 (BIOS 314) on mainline a79543c10b20 with no patches
    except this one. Same kernel image, with and without the property:
     - without (1 boot): 3 of 3 non-volatile writes fail with -EIO after 3.4 s
     - with (2 boots): 6 of 6 writes work and read back, in about 0.6 s
    
    Tested earlier on 7.4-rc3 with out-of-tree Glymur patches and BIOS 312:
    the same result, and a variable was read back after a reboot. With an
    out-of-tree TPM driver, the firmware TPM's first command fails and the TPM
    stays in failure mode in 5 of 5 boots without the two clocks.
    
    Another A16 owner reports the same EFI write failure, fixed by TPM patches
    that include this change:
    https://github.com/FixItFoundry/zenbook-a16-linux/pull/45
    
    I don't know what TrustZone has on this serial engine. The other Glymur
    boards reserve the same "OOB UART" pins, so they may need this too, but I
    can only test the A16. Would you rather have it in glymur.dtsi?
    
    The cause was found and this patch drafted with an AI coding assistant
    (Claude Code), including the tests, which ran on my laptop.

 .../boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts      | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
index 39d6706276b2..c65e80144522 100644
--- a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
@@ -500,6 +500,12 @@ vreg_s8f0: smps8 {
 	};
 };
 
+&gcc {
+	/* Used by TrustZone, e.g. to write EFI variables */
+	protected-clocks = <GCC_QUPV3_OOB_M_AHB_CLK>,
+			   <GCC_QUPV3_OOB_S0_CLK>;
+};
+
 &gpu {
 	status = "okay";
 };

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

