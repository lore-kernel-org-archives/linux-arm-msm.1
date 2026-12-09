Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854074;
	b=JwaRIUWGu0DKDyBrIj9qmIcW49rhO03qZGOrJ7P7EgLt3W67AaxbYHmd2Jd72BbQKJos
	 E78XBQC7kxGUwX/o/mX3z1Rq05ZQDoqpEuIvj5QdL3QLShgFWjpp64Mb6mH2xdjvOsjbp
	 K61wF66UK9netjYu5+ZKi5g6/7TtQWmHMPCLwM4J4WXsdQncxoWT6sEIJfptDW+UluTvJ
	 6TWULO0Od5IvQ2uqUDTWcEFffWzfpPSxE8GyKO9FhnY06LKNUXU7jonTCtSgsUjb2tQM+
	 VBxEUhtIGwibhy1rq8Xm1WzJ/GzLTbDAO2+1oupH2HxHveSOT5cZRP3h62lPrcPrcIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=xSMRYHCGUslhMOs5ljN0lgLNlawwYfAeDf4yH5rcRDE=;
	b=NWkIotD/P7pMpeJertMxpS5u7N4u33Xtiyw2Qo7j3hAh6uzp2cgyrZU3w4EMT4DxuEw2
	 n9hdrBw1nYrU8h56ixxADIpEB1uHfqEkx9ucvVYfATueYfKiAoL5Jqz7nUBsQuuFReFG+
	 eXxZp5tI+1o6p3R5B2rVN2aZKRvnAibZnNtG1dz7GzHZrQ+ivcS1n1MJOtMGcTAlWgSS6
	 fhRESOZC3tWtGd0dfsFdslv+OgxVxMx+Q84WO6bhGFVoTcER3CSfTWFhuOgXTJ/JUJ097
	 KlPDoFohdaXG98qaxjptTCXxkLpC4LujfShhj73XzZUz5cqbmDh2+4yBP1eRAiB71+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w+hXlgdU;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A376B606A32E
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 22:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A376B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w+hXlgdU
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5336a723adso180414766b.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854072; x=1797458872; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xSMRYHCGUslhMOs5ljN0lgLNlawwYfAeDf4yH5rcRDE=;
        b=w+hXlgdULD0KuFEEI8vVK3z6Q2klMMRm3ZB1NhMG+47YUpJQqKv/vxmNQN4zz+M2Jv
         9DS0CK8xxubUqD98HvvS6vIxZOn34VWE2aBGTxS0IwodN+2JmzcM3iOBWInHQjWH7+R4
         RMB3qabfGquwDBqVkY746MEMDdO5/SPlBLjRxzWKZsOOjh66MfwnQzGp8CVhratsQ1Le
         D2POQ6gq9QZ5fmHSDw1ILkCR3JY+Us98/JMsMrQYG4FbDslmKswGtE8yDnE70EFnTn9t
         FqVSEvIkTTqVYd6ID3ify9dAuznf0ZfCpulM1UduCdni65dJXsBevkwBGxEaF+qd5V7S
         F+9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854072; x=1797458872;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xSMRYHCGUslhMOs5ljN0lgLNlawwYfAeDf4yH5rcRDE=;
        b=zk1ZfweZ0Lj1l3/jThOLCLNC06k0Ew979Wy3EKbSO+XwSV+HWm6VXlEDEAib2YpGGp
         m77tX01IEIxNXSLQ3OtngJJpvsVk/jJNNuSpT+kFKU7uU82R5o6bOfuH9TaBUSyEnOGr
         UBoh0ARG5MHH0zNtmhThb8fVp6WS9rXCf0nsOc8/INm6CrnQIp8SL6Jup607Khq3I9Dg
         gGphedD3oveWGxAtTR38U4cMbnaOv1ynyE7EhUog3fJIEkJ3fXRbyY2XLJBztZdPr0AU
         caJ6g4FemE4kuVKRK8uoPWxOekfuX3adR38Fo6wALZIZVdGanN13pdGpcr2qclNJaXh+
         75NQ==
X-Gm-Message-State: APuU4Z8ncOoFGCmyv7ItiDX8NnpbDOy7w0HgPYylruWJmeMf3UqFydJ0
	9Vcf5x1yfhtB1Kf6cSUyZSZTRuM4doXs9CO9QegLynLn9R0GwyKf7s0+
X-Gm-Gg: AZFdTZf9MKnQumr7h0h/JmtYoa74EcSCqbBGJ3gp3ue7qLOWcfE178c6I/otY3yAdGR
	FHKVvbiIkfwxtcby+8T9w+jE9+TDuhi/Oj3CL9En/VaXRU5Ja3x0qlgrmZqNUbZ00gK0pTN7svO
	ryrrZpHAk62f1sFlYsLQRJ3f1g0lNz/AXg3HsDe47B6KuBATv6k2yxM9V0HIZ7/qcxI2n1fZhGW
	D+nW536KU5ZWRsy72/6guLOnpv4SfYNHyL2Z785aqHjlDFURA/YVsewlnFQYN9mNqvl1iCGfu02
	RnBTAvW33hYlHKHi07lGpE0zb/a2S9+tTVRUhmW1KbshpAqVFTdXIkTrcPn/3wrR/pC0afUPlQl
	IIEx1TlUdRqCwpazgTcjonJ6XlaBxo6aTMNYKJugImdjrqOfrmV9Pep/GXd8BgorhOt0DC/gW3/
	MREwcpFTo3zKEoNDGYZ1y5mPbG7SDW0Y6gBJs0OgsgdAf8z26SFsh2GhSaPmEbaBQXyfnOZExhF
	CBcjDzxEjdi/a2mMF0I0Gn3IycvPup445LxtnVJlf5eOj9odrXjBvht98WAahpltl6p3o8ElK9n
	+5HrKGIbdHFIaH7RCWUkD8Df9UTJL6Cw25Wpke1aM+g=
X-Received: by 2002:a17:906:f186:b0:c55:88f8:755 with SMTP id a640c23a62f3a-c55965f36d8mr244808566b.42.1796854072036;
        Wed, 09 Dec 2026 14:07:52 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:51 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:41 +0200
Subject: [PATCH v3 6/7] arm64: dts: qcom: sc7180: Add CDSP remoteproc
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-6-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org, 
 Vitalii Skorkin <nikroksm@mail.ru>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroksm@mail.ru>

Add SC7180 CDSP peripheral authentication service. It is fully
compatible with the one found in SM6350.

Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc7180.dtsi | 100 +++++++++++++++++++++++++++++++++++
 1 file changed, 100 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/qcom/sc7180.dtsi
index 81aa0edf9dd2..8781db28a203 100644
--- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
@@ -692,6 +692,11 @@ ipa_fw_mem: memory@8b700000 {
 			no-map;
 		};
 
+		cdsp_mem: memory@8f300000 {
+			reg = <0x0 0x8f300000 0x0 0x1e00000>;
+			no-map;
+		};
+
 		rmtfs_mem: memory@94600000 {
 			compatible = "qcom,rmtfs-mem";
 			reg = <0x0 0x94600000 0x0 0x200000>;
@@ -3067,6 +3072,101 @@ npu_noc: interconnect@9990000 {
 			qcom,bcm-voters = <&apps_bcm_voter>;
 		};
 
+		remoteproc_cdsp: remoteproc@8300000 {
+			compatible = "qcom,sc7180-cdsp-pas", "qcom,sm6350-cdsp-pas";
+			reg = <0x0 0x08300000 0x0 0x10000>;
+
+			interrupts-extended = <&intc GIC_SPI 578 IRQ_TYPE_EDGE_RISING>,
+					      <&cdsp_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&cdsp_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&cdsp_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&cdsp_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog", "fatal", "ready",
+					  "handover", "stop-ack";
+
+			clocks = <&rpmhcc RPMH_CXO_CLK>;
+			clock-names = "xo";
+
+			power-domains = <&rpmhpd SC7180_CX>,
+					<&rpmhpd SC7180_MX>;
+			power-domain-names = "cx", "mx";
+
+			memory-region = <&cdsp_mem>;
+
+			qcom,qmp = <&aoss_qmp>;
+
+			qcom,smem-states = <&cdsp_smp2p_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			glink-edge {
+				interrupts = <GIC_SPI 574 IRQ_TYPE_EDGE_RISING>;
+				label = "cdsp";
+				qcom,remote-pid = <5>;
+				mboxes = <&apss_shared 4>;
+
+				fastrpc {
+					compatible = "qcom,fastrpc";
+					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					label = "cdsp";
+					qcom,non-secure-domain;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					compute-cb@1 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <1>;
+						iommus = <&apps_smmu 0x1401 0x20>;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x1402 0x20>;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x1403 0x20>;
+					};
+
+					compute-cb@4 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <4>;
+						iommus = <&apps_smmu 0x1404 0x20>;
+					};
+
+					compute-cb@5 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <5>;
+						iommus = <&apps_smmu 0x1405 0x20>;
+					};
+
+					compute-cb@6 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <6>;
+						iommus = <&apps_smmu 0x1406 0x20>;
+					};
+
+					compute-cb@7 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <7>;
+						iommus = <&apps_smmu 0x1407 0x20>;
+					};
+
+					compute-cb@8 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <8>;
+						iommus = <&apps_smmu 0x1408 0x20>;
+					};
+
+					/* note: secure cb9 in downstream */
+				};
+			};
+		};
+
 		usb_1: usb@a6f8800 {
 			compatible = "qcom,sc7180-dwc3", "qcom,dwc3";
 			reg = <0 0x0a6f8800 0 0x400>;

-- 
2.56.1

