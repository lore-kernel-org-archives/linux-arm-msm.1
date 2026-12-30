Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611447;
	b=5jo645J/JJTid0HHQyohTq6VdShG5G/YceQFRw/oqsUUAUpvCUCZa3f8jTtuZR4WsAWF
	 ChzKQfRcM+T0LzDvmg3pzzWkeutJ5jSVzI2Jt+sIAasCCgAXUE4dszADIVRK5Nb22y0P5
	 yEinUUZQQIMI6vSpzcYHE1sqZSo9NJi8udSGs9WDmdF+Nj+elxHDqOfTdIBsJ/gecjelS
	 z128jC4EK2Miyp+5lXFykrb/BfGTFU/GyCmYmx2QxOCbUcooasYZIywSregYjlJ5sUdm7
	 fdwBDEIME9VsxnIR9oYFCPCDbY83ioCyQ0puo2w/tlqo4HIHnLz4O/SiSY6GheV/e7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611447;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kOvdMhQdjW6iLr8XO+vPlkK8uAeMqm1mZa4RwTfQCY0=;
	b=PUofvGATCk8eoK+RroIfAyv4xTFkl9ZIFezzbqs/76o4mMCRAf3YV3T7UbL+bU+UI/Yj
	 cg+cWcelxW7lSJBFDxDzNJ7nKIzceM7UFENbNqCqfypuXPBNSkkzqwRwfMoKloGFs+Lyi
	 tnWH1CnxRTEHBdvdNRzlYxsqsUSTzXdCm9BNGxXSV9iG56vNd9/KdSaARyhYXCmZ9f9tJ
	 5OytaqlDpoBm0p38N9y0sXxSFE6i6BsuekHQzMYONwrTMWyLbCHuTwgDlKaoDH6ZobFXL
	 zB0ZoYPrSv9II2Nt4MOT2kfeQXCJvNsQ1cgzClpWu0/Ln6csJHS7aJx20pP6uh173Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LJEjqVGs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L1OQaxD8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7AB606A683
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7AB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LJEjqVGs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L1OQaxD8
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNcJko3610595
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:17:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kOvdMhQdjW6iLr8XO+vPlkK8uAeMqm1mZa4RwTfQCY0=; b=LJEjqVGs9GctZwDZ
	VNrUef7g2oqW2WFEEofaF2Qp1FCwoJxb5hREqGSzoO7iV03QfZxSHbhiopAbXADT
	AZF1oKnh5pDEea/r1/QRvRsM7W+2x9nbfwc3oiTSouqB0fygqMvWiL0s2mzpcaGK
	1+5lsJ1Bm6fihGss2STD4WGW7EH9LnTpSCzXq6n6fso11/dEzQWd8JZoMFEXnNc2
	bvrGVVv1XEUUNYa2hnHrZBb3zGBT51J38EOWTGGtqkHAhPJTiTQralcrt7HD8OLI
	jK9k2Ec7SG4XfPyQBA6UKYNK7nCsk0pESFzJJmkuzPxricDpMFSrvF7vutqAUQ44
	hUgzsQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnp9n9p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:17:26 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso5662247a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 22:17:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611446; x=1799216246; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOvdMhQdjW6iLr8XO+vPlkK8uAeMqm1mZa4RwTfQCY0=;
        b=L1OQaxD8uBkjag2w0ATaDFHNOvEf4pfMKEs8HtzhT1V2Bj0YcTnZgxxkIPzOOyceQF
         l+zjPcjrw6mTNJf3/9Z8qkVDapk5OJDzNZIIHn3OhC5kqZkKC26H/L9ZUQkySRRhPEqc
         3iFPDBpqmXTrIE+wISY8JPm69KRTxDHy5QMhuYpYyPwMeFkeJhd9ebCU8BpNk/BDQvMC
         X/fV5YLxwr1o5QXYSYKOaAauqSIos90sivEOMMTALj39TmmZHXG9y6PUAcFt4oe4NOnE
         jnhMZKYIbjvBSt8Q2nBwn4yZAxedlVR56qEXr8k0rVV2uImO/8QNNvrWAtgufCBXrfE1
         Zqxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611446; x=1799216246;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kOvdMhQdjW6iLr8XO+vPlkK8uAeMqm1mZa4RwTfQCY0=;
        b=ZF0uUDg22mtddtWS7/XtuJlIL81sqhOKCKpTvpyo9KrpB537NHNRfeiE8n+I5r6LOu
         +8iVPYVMFtRKUFiTo2vUuXIas+wayJMhT1y2LbFvx5vMYDfps2U8cdLrYY3MmQAlsI5+
         ARe5leCj7xW6n58SMwHDzu2uDrBT473wt/Oto8En+0zYgaQI6NhT3WHmjYY3hL7gtU5e
         9NZqCtOTbQa9lkqSvYkXHID8HbDbN05YAx4EUekHqkjON4xC8AZY9TYwjVNCqoMcUlNI
         JpoECgKGr7vDn2ctY0zxi14jweDsgza3HN/l+iY1e1lDb6EeTZBBAcOMf0JgEStU8sNV
         5EqQ==
X-Forwarded-Encrypted: i=1; AL+hErFs1CQi/Lz1unZC7diM8xx/GvdiAiPZqKfIxG6csl4I3dx7lIo5FFbhwyQOOCiDVxj8xd8HXDH/JGoDWB72@vger.kernel.org
X-Gm-Message-State: AB4q+uH0sP9OfD+oaDXK1itxoMg34JBl7tHg5S+5XG57VrB6IWA+mTE+
	PJ6aDH4/vkG1WKCt4e+h19MaGIazJL8Iol79a1ykd0/pZcwfxYOZkzefBhzwGvjb5dDAZOlKsQb
	1AdBCONKaPnuu+d5i7C+CA1zOPw9BLUsM5SlgCiSWuuGbxPWCilQ81Srl7nHs8IVFLPy0
X-Gm-Gg: AZFdTZdtctCWa/8Q/p1P3YAEaQ+rUaICn/iO7SG+zJ90tIwBWYtPUtBac5pJ5pVGToJ
	EAvKywc38P9Akf1kWrBfM+SdxikqkMPz7BbboP0HDCpNBMRezNtzvpWN/Nzl26IySEbRAx4d+f5
	7MvaqG6CBLvtbKnOVzvTEZUoQUzJhFHqIfsYHq+ShlzBOid8xM0RhG1BrRIql2Vf0EQWDyl3gsu
	fK+uxOA9gNK89rSjFQ5924AgIR2G1c4K5DaWBwow1rfix4LqYOq5OJjBEgISx8CFCHYz8YgQe3Q
	piqEkfOi4UfbyMQrB9LhUmFAIqiN6Xatf1gVC+qq9k+cO7M1R/YnaBTIWJSZiINubiPYp5K5l92
	/6KBtxNUbq1n2f7ybnA798x2xNOIY842gHoJEFQGPi9cIVvfnVNLTne81lG7A+QWSDin0T9e4pw
	VwM3zzbLw+TfxOZXgM6aI=
X-Received: by 2002:a17:90b:3811:b0:3bb:72b1:2444 with SMTP id 98e67ed59e1d1-3bbbbbce227mr17324744a91.62.1798611445486;
        Tue, 29 Dec 2026 22:17:25 -0800 (PST)
X-Received: by 2002:a17:90b:3811:b0:3bb:72b1:2444 with SMTP id 98e67ed59e1d1-3bbbbbce227mr17324699a91.62.1798611444913;
        Tue, 29 Dec 2026 22:17:24 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:17:24 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:59 +0530
Subject: [PATCH v5 25/25] arm64: dts: qcom: hawi: Add DCP support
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-25-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=5296;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=bxX2LyCkrju7hO2kEXAi/KJWjdup1kEpeBq4i4b9yNU=;
 b=98IwEEnNAS8LTxoA6ykmJ2Y5A+eNP1vgN1gIwVNtShN4DtnCQR4DjgYtf8aNf20XDjgCuQPbq
 piHATAz2PmIA/fsB4RoNcQCb1aZBhIM55bKc17ha8IarOZAWnvy53MO
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX87iwNAIAA7n9
 AUFmxUfSjSirlT2dKIpQcRGu6o0XmoXrleq103FI5jcOKdRdstEq63bm1zxfmbIqmSPGTryWtMc
 dqMDSzDunvqloRav1KxNAySdy1wyeZg=
X-Proofpoint-ORIG-GUID: sKLGGUe6ojhSVXvJteJ4GMAv34-scpFs
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b34a1f6 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=cp69EZODLtjo7xmYzNYA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX9EVebdif53md
 CpTGAMerWxOuZeTI1sLUPIl1rDRY3/J7XBZysHnZ9VDOlTDbcke+9poLg6MD67KxW1lMr0fsv6M
 CLz67YqbKw+GYTnMJ4cJYrRT0yKR0AAJVQFRys4YIlmEJoxoIxl9mpK5BIONOpgIYqqF5zEw3k3
 v0CFVQvjVDZOt3K70//xJJuDL6h8d/5eyEEdtZjY+3zob4i1BSz+VjBBCy3L00PRBsilL1XN6qx
 ZKaHnaTERpfwHmv2lzJRDI1axxLkd6wTMDnETx7e7dkv8TMHiyY5wMbenpzBVqYfsnZi4A130yx
 11+f3nc+inH6/PR/fHQ0I8/e8XLO7sZF3V+yXqBVGH/MLmAtd7CzwLSii14JWnXFsMuh2pVW2xM
 MjCEM85dx6i4Mgz2CfDuGE1irXqByUCJCZkxwZBa6QRzsuldkgAt39XwHewjTpTC2OzIHUt8dsB
 lQeBVZVNaJrxjFuX++g==
X-Proofpoint-GUID: sKLGGUe6ojhSVXvJteJ4GMAv34-scpFs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

Hawi display hardware is owned by DCP firmware, so the platform device tree
must describe the Qualcomm transport wrapper, firmware display subsystem,
power-notify channel, IOMMU contexts, and display graph used by the MSM DRM
driver.

Describe the Qualcomm DCP transport and its VirtIO-MMIO child,
the IPCC power-notify channel, IOMMU assignments, firmware-visible IOVA
range, and DSI display endpoints on Hawi. Enable the DCP display device on
the Hawi MTP platform.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi-mtp.dts | 108 ++++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/hawi.dtsi    |  52 ++++++++++++++++
 2 files changed, 160 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi-mtp.dts b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
index c38e5fab7a2c..50484d006db6 100644
--- a/arch/arm64/boot/dts/qcom/hawi-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
@@ -34,6 +34,18 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	display_panel_vdd: regulator-display-panel-vdd {
+		compatible = "regulator-fixed";
+		regulator-name = "display-panel-vdd";
+		regulator-min-microvolt = <1100000>;
+		regulator-max-microvolt = <1100000>;
+		gpio = <&pmd8028_e1_gpios 2 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-boot-on;
+		pinctrl-0 = <&sde_disp0_vdd_active>;
+		pinctrl-names = "default";
+	};
+
 	clocks {
 		bi_tcxo_ao_div2: bi-tcxo-ao-div2-clk {
 			compatible = "fixed-factor-clock";
@@ -995,3 +1007,99 @@ &usb_dp_qmpphy {
 &usb_dp_qmpphy_out {
 	remote-endpoint = <&pmic_glink_ss_in>;
 };
+
+&dcp_dsi0 {
+	panel@0 {
+		compatible = "novatek,nt37801";
+		reg = <0>;
+
+		pinctrl-0 = <&sde_te_active &sde_esync0_suspend
+			     &sde_mdp_vsync_p_1p2_active &sde_mdp_vsync_p_1p8_active
+			     &sde_disp0_rst_1p2_active &sde_disp0_rst_1p8_active>;
+		pinctrl-1 = <&sde_te_active &sde_esync0_suspend
+			     &sde_mdp_vsync_p_1p2_active &sde_mdp_vsync_p_1p8_active
+			     &sde_disp0_rst_1p2_active &sde_disp0_rst_1p8_active>;
+		pinctrl-names = "default", "sleep";
+
+		vddio-supply = <&vreg_l12b_1p8>;
+		vci-supply = <&vreg_l13b_3p0>;
+		vdd-supply = <&display_panel_vdd>;
+
+		reset-gpios = <&tlmm 210 GPIO_ACTIVE_LOW>;
+
+		port {
+			panel_dcp_in: endpoint {
+				remote-endpoint = <&dcp_intf1_out>;
+			};
+		};
+	};
+};
+
+&dcp_intf1_out {
+	remote-endpoint = <&panel_dcp_in>;
+};
+
+&pmd8028_e1_gpios {
+	sde_disp0_vdd_active: sde_disp0_vdd_active {
+		pins = "gpio2";
+		function = "normal";
+		input-disable;
+		output-enable;
+		bias-disable;
+		power-source = <2>;
+		qcom,drive-strength = <2>;
+	};
+};
+
+&pmh0110_d_e0_gpios {
+	sde_mdp_vsync_p_1p2_active: sde-mdp-vsync-p-1p2-active-state {
+		pins = "gpio9";
+		function = "paired";
+		input-disable;
+		output-enable;
+		power-source = <2>; /* 1.2v */
+	};
+
+	sde_mdp_vsync_p_1p8_active: sde-mdp-vsync-p-1p8-active-state {
+		pins = "gpio10";
+		function = "paired";
+		input-enable;
+		output-disable;
+		power-source = <1>; /* 1.8v */
+	};
+};
+
+&pmh0110_f_e0_gpios {
+	sde_disp0_rst_1p2_active: sde-disp0-rst-1p2-active-state {
+		pins = "gpio9";
+		function = "paired";
+		input-enable;
+		output-disable;
+		power-source = <2>; /* 1.2v */
+	};
+
+	sde_disp0_rst_1p8_active: sde-disp0-rst-1p8-active-state {
+		pins = "gpio10";
+		function = "paired";
+		input-disable;
+		output-enable;
+		power-source = <1>; /* 1.8v */
+	};
+};
+
+&tlmm {
+	sde_te_active: sde-te-active-state {
+		pins = "gpio86";
+		function = "mdp_vsync";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+	sde_esync0_suspend: sde-esync0-suspend-state {
+		pins = "gpio88";
+		function = "mdp_esync0";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+};
diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf7..523355c60546 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -6854,4 +6854,56 @@ timer {
 			     <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW>,
 			     <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW>;
 	};
+
+	dcp-power {
+		compatible = "qcom,dcp-power";
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		mboxes = <&ipcc 13 5>;
+		interrupt-parent = <&ipcc>;
+		interrupts = <13 5 IRQ_TYPE_EDGE_RISING>;
+
+		dcp_virtio: virtio@9be8000 {
+			compatible = "virtio,mmio";
+			reg = <0x0 0x09be8000 0x0 0x1000>;
+			interrupt-parent = <&intc>;
+			interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
+			iommus = <&apps_smmu 0x15a3 0x0>;
+			iommu-ranges = <0x0 0x84000000 0x0 0x04000000>;
+			dma-coherent;
+
+			display-subsystem {
+				compatible = "virtio,device34";
+				iommus = <&apps_smmu 0x400 0x2>;
+
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@1 {
+						reg = <1>;
+						dcp_intf1_out: endpoint {
+						};
+					};
+				};
+
+				interface@1 {
+					reg = <1>;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					dcp_dsi0: dsi@0 {
+						reg = <0>;
+						#address-cells = <1>;
+						#size-cells = <0>;
+					};
+				};
+			};
+		};
+	};
 };

-- 
2.43.0

