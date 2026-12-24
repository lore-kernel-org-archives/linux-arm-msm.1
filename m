Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133918;
	b=aR8SVWQuSCu/FEY/W7rDFyM4niWFMKIO80vhm++stWo95VS5411DWflxrWZ+uFah7w6P
	 3DPmn7iNITYq0kJNvydKxrTkX8hdYOMaRDmbunww8ChyFBzDsPQRh4KezHN/QKUgxsoqn
	 MmwsPT9Ff0jaYLo9Bf/3rzdK4Llf8oZwzkOE0Ih9T/I0H0fNecWjBgkpuQptDDxn/vUWH
	 JE7S98jnFJlnzUtcD5FdOuYdTwu+IU2PhVk/W657sPZO1aJaCCo0eB8Na+46iR/JLkPWe
	 xQMVy/wOlvI0ZY5JrFhaDrE8QmuOOQAw7QTrm1oRj/Y/JY9syV7GVIr4x8Qs05d0l5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=edr3OErzV/YEC1K22n1nG+pD1QRnf/V6Db4sPjZ+0lI=;
	b=B7KqltgEbO8LlPFNK8iJEYACZpG6zKpA4gMSHXR0BSSRJcpMvLfgOFbWSQigdrN2U6WJ
	 uGr4MJuDeAOsP34NxvUX18BRAcNB0+v1cyTQdGkFhH9CvCJsBv1yFLS4ZIu+Q7nTfxtmE
	 kE3QOjPrNLfsOf7pFIK1XtTNQtTQySqS8GEk92p7/xyqx7VYjNHdrS1XMReTfDtSIewz8
	 06CtkSOZt/nii2CF3CHryd92UC8xSl5aGo2CQaWMi8coGIZPisaJEiWWiJCb0/EsT2l+z
	 xZSiVScURAMT+DGFmnlLAyoLDxg0lgjF33ksZp3Pna2fnR0ipPYM28HdkkIutnWyWUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNlzhQrt;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A1F606A321
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 17:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38A1F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNlzhQrt
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa42d64daso4919482eec.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 09:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133917; x=1798738717; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=edr3OErzV/YEC1K22n1nG+pD1QRnf/V6Db4sPjZ+0lI=;
        b=qNlzhQrtrCmOW63ILf6Q32ne3TztULhRzg1OpstMdNov8ZcZdW0/RC7DCULyUSnJyF
         3o1W+OZRjMDS64m/vQiaoh3r8TEqv+u7SCrxYtesG0bGw7p0ysfNZOeT/Ij/cvcpPNNT
         yPPjWwD+g+CIjg349+fFIYrmWkBKfVBPDAKE1ouAs1LQHYX/G9vDZ39qBBaW7WPRWXmF
         59445ybigrtJyQWO2gbNHsoZ8Z09jZlVmLN+p+rcVmQHWQePmbjuymrbSQZ8f/MpmIz7
         zm3RosWKK2U+Jf/kZrFeOhVQyUh8+qh5AM3P5qaCa2dT1Hb4v1zumiJG1KAdmFxXlJqu
         Cklw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133917; x=1798738717;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edr3OErzV/YEC1K22n1nG+pD1QRnf/V6Db4sPjZ+0lI=;
        b=Dl8TO3edNnaOK95LzSAjQzkdNXds25DGPUPiVkh1sWUrxL9B+0cO2ZzRefseLd1H2e
         QBLLEr7rq2N+lBkPzXppRNQcx/LE4KnXwBo+SXcBLRz7BBzn8iUxu6WX+HJNaFqVQC7a
         FrKmladtK7E6oCsKqcJOG+YAjGgc3L8JOTb4qcfv/s6dJJZgBeu7RvNSo+7tiaqLgk9O
         /cTSxMk3iqAFzf8PVN5yBOpOFK+cDAZAZOEHaScSCtzxYIN201oXP16W/6kPtznVmFM0
         Hev4kjH5nBLmyyekFr5ja7QRfh0zKKOEGUuHyBRXbz0phW3OsXnGc6UczquM52y/h5GK
         dTtw==
X-Forwarded-Encrypted: i=1; AL+hErE8g57Ix3aYtuBBlwQrNEdLHfbCJZUepij4baVmxcX5TZX0D4/LmlQR3UFb+WZWktEXUlH8eJADPoqkNX1A@vger.kernel.org
X-Gm-Message-State: AB4q+uF4kBrbtSW8YJWD0yuuqgCwCS6ab/0z4I4pGx2BhSBLiokbCbTX
	kIN4a+xka7WDAzrFvNu3EAkdTlLbxUR8XpJ5R54d2u9c8ZF6pJfR1On7
X-Gm-Gg: AZFdTZeVSjeLs9+unwzDCzGKLvk2SrFrWSfrBd7pGuI9nGVjiRz9bCvikqISPFhqn/l
	NAtKI4Hf6bvu5/EL/BcfXFPlojvfnOp6sU1fNLko3bnRrCd7jTHHvYYbH2yTvbVbNivFeINzYvS
	zhjza0Md60YX2ZRoEWfNZ4vdJ8qkUO0Z7xtCn9Ajn2Q38UFZEpvRHaw09cAGL2sc0M8CY2TOG+0
	P2aglh+l1+7l4FFoMuXhTYYkKKtHsMBOLh24aeQIwJA0ps0S7vahZUCnBaJxOf6mKt/UZeHeBi0
	gMwTwoyjh0t9sgGL5djdLycti/zENfFEfrCVb9yvrBRcjdIyKNIVjrUNKQkypWaZ70vuucwLOWN
	DJbSNJR4ji+PCScDlzPYvNFG5LS4KoCbWkY+Z3GeKWuYzBehdHmqCvekDCch0qFLWNlc3j9pQyC
	balzHNI+6858LbH7CuOxY38MR6ythoWGY5w5xM2mbSm5uvIQk68exuLas3+/fe3yH3BTZXnJ11D
	AsaQ4MdViryP+cF+/N9S7ZQdBR70n2wXb2IONCwP33V/x2t/ms8wBVpwPVrtjZMaWyFPs1q+neR
	UzFtnDHNBIYLafkMe+iVx9eoy8sshe2yqqLGHeVwdT8AKyauj7oZ5kZbYqk0
X-Received: by 2002:a05:701a:699f:10b0:1b5:f642:c9ac with SMTP id a92af1059eb24-1c9b8b31eb3mr8578052c88.19.1798133917366;
        Thu, 24 Dec 2026 09:38:37 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:37 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 14:37:59 -0300
Subject: [PATCH 4/4] arm64: dts: qcom: sdm630: Add the MMSS SMMU's
 interconnect path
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
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-4-59eb5f9fc6d7@gmail.com>
References: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
In-Reply-To: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=978;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=PZ9oOWrMfpUH3pd2tHmqB081QmNluUJy4DU5MLio1eU=;
 b=QVnypLfxzMokcWuFU1AP2cO0GtEuXb430aNp8RJJ91DUPePfG9VaBRDWj6OvNg47xvGQoXdc4
 jGK+YoqvqqRCNBM/tgwonuS5IZvTvQauRtUNIh33r76XMAFWQlkK8gz
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The MMSS SMMU sits behind the multimedia NoC and needs its bus clock:
the vendor kernel lists MMSSNOC_AXI_CLK among that SMMU's clocks. With
no vote on that NoC a Motorola Moto X4 hangs in system resume when the
SMMU's clocks are enabled again.

Add the path from the CPU to the SMMU's registers.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 arch/arm64/boot/dts/qcom/sdm630.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
index 327a8049f707..1f628bf5151b 100644
--- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
@@ -2289,6 +2289,10 @@ mmss_smmu: iommu@cd00000 {
 				 <&mmcc BIMC_SMMU_AXI_CLK>;
 			clock-names = "iface-mm", "iface-smmu",
 				      "bus-smmu";
+
+			interconnects = <&gnoc MASTER_APSS_PROC
+					 &mnoc SLAVE_SMMU_CFG>;
+
 			#global-interrupts = <2>;
 			#iommu-cells = <1>;
 

-- 
2.56.1

