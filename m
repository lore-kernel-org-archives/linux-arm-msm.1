Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125108;
	b=R1VxBExfkEFHqFL4h5Eyjm44p17znxeeW94b7aTr3FXK+3plSQE6xAFHoHn2g8WysnVr
	 gvygsFj8zg9dbgM3v/lPlTFXKnWvbzGzk0mghUVGypG6zR9kL+MhyzErZxUGXHz6Uyr0U
	 m3Zw4/n4YiJlDRklDG2KeQigxV1voi3tjpx6nATue+VGvD+pRR3rFshniyLSorTp0DF26
	 x4w6YKSqNyKNZK4yBo08A9SNVdnV0lbKI9Ox2eFudMLe5h1joOyCUuZJpTzSqouYJ5p9K
	 q7eiKL6NuodR3cuO/LlCqEO7SgQMmJjF6nxXW9OA2pGZXiwQffMxKejOdYj7Jsg5vUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EjYkY5SV6dnMpQiHz5R7RIq7zh86Gm+lCI+SeLIeZ3M=;
	b=cgv2XXSQehIojvcroyGDIO+rcDkCFYuSTq+9Alxfj2LLKtxmK6Pwr55uPe9hHW8i52TI
	 +zJOFQfF0I7ruZbiTXOWtA0F5K+V7PeBHpIxeUj+YtcPbNjsJT2q53Gh0EtYaiTFqRLMK
	 ibaukt8Tp+lOizlyxb3pn/tFf5aOPCgG+kE1uriGoafkGzNWUs3kngOI5kcAGVi5JdWyx
	 AwD7f/jT3CZArYqG6ha3SayLkOB1DkYNtpMzkpExRIynfiK93YbPvTB4qxLsM7qY/bPHr
	 TeDXDM4xTaARVMWqoJNbIZFG8YRVfcVkhNg8U4rDkx6FzMLsxZuwL8I/znOu1d921CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgU8crIs;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D0D606A689
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 15:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D0D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgU8crIs
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38adbe81e8dso3682757eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798125104; x=1798729904; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EjYkY5SV6dnMpQiHz5R7RIq7zh86Gm+lCI+SeLIeZ3M=;
        b=rgU8crIs2ICln3ytJtN1WpfLV9hX7kNv2ziVH/BwzziByQpb0PK1xAZ9rshe3FBa9a
         I27gn0x/hXX/QdjPkh8k5pXiXMpvsub6unFY/0hZBJJCznXw8vbOZg5folEW/IAtiymr
         JIrjmErHiQeJQ8UlpfN4rlU2x91+AzR1mJ9ZPQpoGyFP9dSV0L9QXk7bSxgC8wNTgCG3
         AluTtUiASLiMAcxYCvyUYUZgHtFbsPFQgvnQ/JKxOd4TLO5zUGrm2ka9+r/ffdUHWknn
         9ZHZfJllKBo4lYmLAZXpkvIqpFjck/V4iYbmCbpKeep19o13uG4p1GvSK7tkLg1FCvc7
         fOXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125104; x=1798729904;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EjYkY5SV6dnMpQiHz5R7RIq7zh86Gm+lCI+SeLIeZ3M=;
        b=dXlE5D2MMD0HMkx/9Ou1CpNbWuGy1A3nlWinGlSH8qlg/ycgV8JWyzUw3VqZDWbCQx
         ATj2UmkKyP+2SE8mZWxxdaYBOJ2P1BNyH9sZ7hTJAKh198DuziqN12nes43XOe7ubYmC
         KKqAt1RVaPfOCByHsuFEeoPrFMlCFZARkobX2wx4KIAL7iT2rncHfXROT0Puo7tQcTr7
         TOCS/nxdCNB0y79vF+EeOemrXIYlqX365xysTNe+E2OdrpDfRyKF7NjARrfLva4bydQ4
         YHvTOQ2IqguVtX7t+xIrv9UEbH4I/1MmSW6JxbWQHHQbvuSqyN0dWJfR0y+M16VU9SyT
         zmgQ==
X-Forwarded-Encrypted: i=1; AL+hErG5WgD0GftlABushuIZ9bP70+IGyFex1Wcdmcxo3u/3GqfoPZwsQ0Uzh1GPiEZNBuMjxk/BYT5VYfaf0Bhe@vger.kernel.org
X-Gm-Message-State: AB4q+uERoARmjW53oL2AQk7lPBvq2M98cXcArXLcb6mpIl3rUK9xTEho
	5py/uJ6ZHRUMZsjpVKV/TGksH5cQm2v340tZ4yVgs+JtnMt11BWn6T9j
X-Gm-Gg: AZFdTZcZo6zSY5B5GaGIPwETAm2oVOSTxKkxJzb5poZS9T/LA+1NQXYkLHufsnDysrN
	MJyXu76x5xXr6c5+ek8iiBIdauquXE5GW0vUHPUBzKce0G1WdpknhNT5+iZs5OY9+6QLPPnKFTY
	p9Ijehj82DvwhmF/FGXC8ddSuBNeq4rRfxUgBEn2LvZTd3AGhG0u4Jhkr9V6mIfGnIk5CyAWLPw
	GFR20mp/1ie+vpqy/cSe8GJMqdbsCzksCpbTzm3e+ckUcZQrSSo+MZ8KApdOsGurGh4r4Il+KER
	/rTfqSlpRZ2Pfi5W8fgKX9p2843NMZWx+iAeAJchZPQJBGNaCSpQdh03dz2JVGCQ3rAk64sCv/5
	RHNdaUI9hJ+ZctcpUb1w/UzEWaRX65LdQ7YkVN864PxZkwsCFTdSYVa9MEkwYPAULmKehHAo5KD
	mcs4S8IocfQ1xZKZdkY1K03b82vuzyvDGKvspjuHIc+ZpG/DFv7OE59BxVvSD2rcwtqPlTI1str
	u5FbByeKEVelaW/V72cCy7MYogleQqC/Pj57dfiJ4v5ry8q/KnSxVxcc0F3GbgBaaR4EHK4zyQc
	4cyF4Nu7aGGRZdFbmUiEO6yKYu0e2iE0BnaxeXek2SJNYe369yR5v39+1fKi
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38b180cde9amr13052164eec.1.1798125103888;
        Thu, 24 Dec 2026 07:11:43 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm52429379eec.18.2026.12.24.07.11.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:11:43 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Subject: [PATCH 0/2] arm64: dts: qcom: sdm630: Stop the MDP OPP table
 voting for bandwidth
Date: Thu, 24 Dec 2026 12:11:36 -0300
Message-Id: <20261224-sdm630-mdp-opp-bandwidth-v1-0-1784b7bd0b46@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTsJtLUxXsW4oJ1RxoTSdEBJC
 Hen6vIt/t9AuQgrXJsNCr9FZUoV3amBOPTpyShUDaY1vjPGodLobYsjZZxyxtAn+gjNA7rorL9
 QPFsKUPNc+CHrb327/61LeHGcvz/Y9wPrKtU0fAAAAA==
X-Change-ID: 20261224-sdm630-mdp-opp-bandwidth-4c4368dc53db
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, 
 Dang Huynh <dang.huynh@mainlining.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798125099; l=1888;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=AB+LxaFO3uQOSkZwQaeVWhMVNHc6VSbWw3q3OVOI/+Y=;
 b=sxVbBvnNtSkfIhrL17P0u4VvMPc2HwjHsRhWyATZjq2ja6eAYWvZU4asaP+Pa52/BxJ7f8gI/
 HROdQ6wvcBMAN/xOi7UMJesfkbNpQjOrRDdt2S4hV71ypDAXZjdkins
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

mdp_opp_table ties a bandwidth on the MDP's three paths to each core
clock rate. Since commit 811c38907eab ("drm/msm/dpu: Drop sneaky
dev_pm_opp_set_rate(0)") these votes are not dropped when the display is
off.

The DPU driver votes on the two memory paths itself, and drops those
votes. It does not vote on the third, which the MDP node names
rotator-mem but which goes from the CPU to the display's registers. The
vendor kernel votes on that path from its display driver [1].

Patch 1 adds this path to the MDSS node as cpu-cfg, with mdp0-mem, so
that the MDSS driver votes on it, as on msm8953. Patch 2 drops the
bandwidth from the table.

Tested on a Motorola Moto X4 (SDM630), whose board file is not in
mainline yet, on sdm660-mainline's 7.3 kernel. The highest peak the
display's devices request, in kBps, from interconnect_summary:

                        mas_mdp_p0   slv_display_cfg
  before, display on    6400000      160000
  before, blanked       6400000      160000
  after, display on     800000       153600
  after, blanked        0            0

The nodes' totals do not change yet: the SDM660 interconnect driver has
no sync_state, so the boot-time floor stays.

[1] https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/arch/arm/boot/dts/qcom/sdm630-mdss.dtsi#L184-L195

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
Fabricio Akio (2):
      arm64: dts: qcom: sdm630: Add interconnects to the MDSS node
      arm64: dts: qcom: sdm630: Drop the bandwidth from the MDP OPP table

 arch/arm64/boot/dts/qcom/sdm630.dtsi | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-sdm630-mdp-opp-bandwidth-4c4368dc53db

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>

