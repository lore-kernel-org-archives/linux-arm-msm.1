Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649585;
	b=szfLs3t+8tcS7hbLYlibF3qAKRZXm3o+cLT5bMrI5BxbP8uHXexZukZVUUFUuzzxiREj
	 MQ0YkBiGgK33RByCGSY3qP3B0yV0SgK2z7Jm1NEzv6+D4H77wN+liduh5Z/SfyYpUGSFm
	 +Kx5vJYoRzVQ53XHQtm4JEls7+PBrn/ESeo3sqZFeWFVeILDxvbezeTQZxDXZZKelygKe
	 EyPkxupXHkcpOt+wzavHTEVZ/eIpZNmpHYi6KM3dghLYuUAzaT8pAehukoyXim4YLpRCS
	 JHBFQ0eZw6g2bvDWjqayDPDkIIo+fe2V84K0zBZz1kiQ7so1V0upikXe1vSCb9Nzq9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649585;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ze4aQ4cI5zG0Bg0BC2aWVi18otUNs8LCgNGlmeKbO+k=;
	b=CErnB/XHdPGc+aa5BBomVoZyliLzeDW2S0D3dXev3qb+jvO24dPD8SslqEjSa+dNn5la
	 sXalyvYvYeER24OQJYL5an5p9v2iXA8cXPynBiMZrK2Rfgxo54rRf8d6yCXrpeyJrupXr
	 Rdra39Zm3I0OJTRMzO2WnrcsKxJCAhxllmsWAnXtKKnnHI3zLMcqLA9AOtWG8Pw5p3kI7
	 AekI2qlP37Mbcqzp0nMUGvRpcA8VGHW3pXSjji0W5cvaRZQzLSWe2idD34Dm2881OF+vQ
	 ZGzEC8JG/Xs9eNOyfCDQrb1XyOsRUOHqmxGk1f1b9g+9w1EZ4Mj2ra+/gLYVSouIIEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hQ7H6XJR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNgk1r05;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E17C2606A685
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E17C2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hQ7H6XJR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNgk1r05
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqEeN2676316
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:53:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ze4aQ4cI5zG
	0Bg0BC2aWVi18otUNs8LCgNGlmeKbO+k=; b=hQ7H6XJRKpGPjSX8RyFmfFf9sbq
	gDFRTzov5gTMp6p9dGshIukGj1nDP+FlCrauLtjjUCB2VOnMwNPW5me+Eiu/X0Ey
	5F4eINgdEFVVu9bW7poELl01HCv5PHtHlM+F0UezX6tFD1QNXLNOh4/NLrc4fWso
	zrclDcAASoBPaoh/rqRKvb6U+fotuosx6/B7L/yqUSFrYagNeW9v+hH8U+MLa0I2
	KMCtHsXNSk8EU+M38rqkkNKiE72HNUBCfUgFdGq6pOIlO5OvEgBFahABzKhF+TiP
	XO/R00GdAoSv94LsfjwGZsuagbcsaZS+VN5B7q+FZ/Np+xdKqjnj4W+Vovw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm3esa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:53:03 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f2ea96a96bso677341b3a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 08:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649583; x=1799254383; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ze4aQ4cI5zG0Bg0BC2aWVi18otUNs8LCgNGlmeKbO+k=;
        b=GNgk1r05xzxO4egqHImAAj1NNuFfLFgg7UdTUcjm/hlZ6C0YrXu5aVa1gnZjGfUa+d
         s3KkNr1qUHXspVkeegISx9fJ9Mg1k7vUoFWJ5VLxK+f3KiYXv21xWJjlBVTv64gxzQFk
         HwNfvuQXWHPKeVUP/c1swwFk9AVqAb4OxYVzp+PYGZZqRnlA9ohUBNoIfnuMeHrBB/Mm
         V1lg1tM3brkHgH1A5P3wumpUrgRA4c/cItGwX4hJu6Z5mu+HVcPuHXmFusM1XkSL2Xhx
         IWRb+4R+6PrZGB7rOc6b4ozBYXXzNxw68zBtvXqrHlVfzNPxjHfAv8O1Ez6nTYpeFOww
         M66A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649583; x=1799254383;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ze4aQ4cI5zG0Bg0BC2aWVi18otUNs8LCgNGlmeKbO+k=;
        b=1qaNib5RbR71MJCG3wqofhK8MSyxgkCcTvvZEcdWLIH9DM24tP7HY896Qw9W6947On
         wB0b2UhFzzOky4fD6R2b827Ky8WhCpUHmaigngRXp7lrtnbr8vychNRDUtMUhSB9zJzv
         tVj42xbGoVt1aQXUlNw9ekDM0fQ/sXeHRZGBwUz9LZ6KH9twYnKikNDTzRSRMIj4ox8/
         UXqBZL41i+PWp1EB6PNYhaBYJKAHc45MnMAmFjEb7HP0JCAKleCIhnRVY7PENwC6YgT+
         KOXMLqMelyxsrtkPyHRrZnxwd0y5ZbpKoMHiWCY7D2BkMwoxAVbCVcMgRBhTZkhwxTr1
         UoUA==
X-Forwarded-Encrypted: i=1; AL+hErEQEsBGVw3t88/qOD78rCr+twKeDYecg84L8acvyK2isXsGL+7DVwgpXziFst3BNmRMW+zvj5OfXrsmv8nj@vger.kernel.org
X-Gm-Message-State: AB4q+uGsciv9KaD0HdY1tIm84KZ/imHkpwffvZzIln83PlM9irW7KVgm
	RH758cptfI5RRZuG6jnKXQmmHexXXBCRX5Mx+V1pXTSpm8+5nI4FvxJU22CmgRbxL5nXNdrQNUE
	xiQ1+cCLCWRYlmKw8kGTst4bNymoGzI25GBfOsiO2AECl0n/1nzBWp+CQGQwwfO315LiK
X-Gm-Gg: AZFdTZfN7b8cTd7NSadkKyeEZYzI2eIV8aK6W3a38HCiuTRcdrRKnq1aYg/fBgKm7te
	TTeo+Zep2LUIgCYUlpfwYf5rOHWeIB+0tmVJ8ZZTnnUo2Rze9GHDDjjZmOs96d4snlsBW5CLQ6X
	xH6Ftwcu8IPvGbMqF6qdWTGsm0hwwTBZY6cEQV1be1XOZRWtZTrYWezqiBtSjf+MUg5Mx7lYExr
	B0UkQcizI4XZEhwRSLXorS4ocUwGQzJoEMog5523Ys6mglvHkXiQqvWaZOgW9uXSacZ2swRbe9/
	yldsO5BvMmQnHcgJ5PklaNOwQYSannfMsf2YzvVC5A7NiLQ+MCbXZlJTAimUy7XWwEHe0R8aDXa
	PIOeis/WOxOyiBo3FQEGVnYAu7mmExBWfqzkm6TZWD6wofx2Y/86Iomo4mclWiIBYb2FLe586K/
	n5cbxxg5col+gjSzKq058Cg3BLdCfizCAwgbBD7fwbx1OuLXYTr6VVgYMufdX2naVY2vcqy9Yjd
	Q0=
X-Received: by 2002:a05:6a00:2d0e:b0:8e1:b5d8:26eb with SMTP id d2e1a72fcca58-8f26fc1f68bmr16141551b3a.20.1798649582875;
        Wed, 30 Dec 2026 08:53:02 -0800 (PST)
X-Received: by 2002:a05:6a00:2d0e:b0:8e1:b5d8:26eb with SMTP id d2e1a72fcca58-8f26fc1f68bmr16141530b3a.20.1798649582400;
        Wed, 30 Dec 2026 08:53:02 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:02 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 3/8] arm64: dts: qcom: lemans: Add ipcc1-ipcc4 mailbox instances
Date: Wed, 30 Dec 2026 22:22:34 +0530
Message-Id: <20261230165239.3626774-4-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX6/5vwwYuSveH
 fN6CvPrzoBvBy6AbSm6iGdvtlHVDH9aqanjYQrX9VcgfBDcC6jVt2QdBu3Nuficf/6idPai0ZEs
 zu4XfQAKCEvGffJPx55OVZEiO6s/vAY=
X-Proofpoint-ORIG-GUID: CPFIjm3afJJQGDsyPaZ-LY93LNTZvFqP
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b3536ef cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=XHSuieiFdQju2A9pwCEA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: CPFIjm3afJJQGDsyPaZ-LY93LNTZvFqP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX+rvaGsH/FnxB
 aOTXj7gStV2qnTrhsgkGOKbfl7GEItx+WBmvvpbnraFScevI280C8WM2cwaWoCoM9QOpn5dKqOC
 L7qZ619TZK3YRUG7GvXQ6Rj1hB3y4SyZZltfE0h6rpQYqAk2IaLJzxX7FqfybrLNFTLxnSOFVAh
 hvuJvf6k/CKLFHqEQBYjXsXi0JFgZDvdNPa07KhOnYNfCrjdkgQREAnP0FxrI9BAV5dKfDBIiHV
 ISA/xNb1ANXhhEyLE36Y3H/bUXibvWjHUhg2fYp5tmSRY1xi34lFHWsq5K4mbj5taXzAA3H7mD8
 4mRFGGb9DIyZIn+Aht0Qf1vBvp7HEnOg4rdflldv89HsVZ+0zewRHrZPO/Nprf7G+rCECUNKbur
 nqpv1zkXDmyGMiBKgDouzb26QDqlLR+BHugKRt/n8DDLgOzzSsJMyDeObAHcHojDD8+8zDkmMWg
 EiGFoZ0UynnMHP/ziXw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

The lemans SoC provides subsystem-specific IPCC hardware
instances for inter-processor communication.

Describe the IPCC instances (ipcc1-ipcc4) associated
with the RTSS IPCC interface.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..88db1863e306 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -740,6 +740,42 @@ ipcc: mailbox@408000 {
 			#mbox-cells = <2>;
 		};
 
+		ipcc1: mailbox@488000 {
+			compatible = "qcom,sa8775p-ipcc", "qcom,ipcc";
+			reg = <0x0 0x00488000 0x0 0x1000>;
+			interrupts = <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc2: mailbox@4a1000 {
+			compatible = "qcom,sa8775p-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a1000 0x0 0x1000>;
+			interrupts = <GIC_SPI 553 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc3: mailbox@4a2000 {
+			compatible = "qcom,sa8775p-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a2000 0x0 0x1000>;
+			interrupts = <GIC_SPI 554 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc4: mailbox@4a3000 {
+			compatible = "qcom,sa8775p-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a3000 0x0 0x1000>;
+			interrupts = <GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
 		qfprom: efuse@784000 {
 			compatible = "qcom,sa8775p-qfprom", "qcom,qfprom";
 			reg = <0x0 0x00784000 0x0 0x3000>;
-- 
2.34.1

