Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007701;
	b=WUeqIrH58ZxbuAQIp7R0x1u5GBkCVm6hfXBpfqmORGReW+N5RDfwtvN/gL07SwHq4c/z
	 YbdbqiCDC5XOeefdGAOyzDqQa6qvTmLW5+naxXij6dQxAMYy8aXJZHqHMICRkALaz91vE
	 cHs1i8lZaNaikkGnn7DaBsmwlZNfet7nlb2G2J8kHwPbI7GV3DRe6hf/pkbZfveM5nS/I
	 JwN0BD7F+7JxH7F0sQpuhJy9y0XBL0fX1OWR1gXeyz9FYlxaVLZvWKTmKnJVBlLJ0hM+4
	 Laxy1s7xYoBV7r4NJtB9vmn//aZvxg1PAgaqrM0m41k1YsMh5tnJFAng1JHFrntM5Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Q627pVAKGzEVDF8vlY/ReDGtooDw3IbUMSWggFW7AHY=;
	b=mnxebyrcJldPppzWR54Mbg9VWZy/GyjJ3qI/ZYRYNMRrMxMPz6NGUI3tAsRfGrzyYsa3
	 3GVW+6BMG1yE8oP0sPvCWs4jMSNokmrVnxrdZH7unP2Ngi4Jm6pBaBnJYCoJIKFk729tY
	 uRoflsLWSk/g0WQAxjWC4NuPShO3SY0N8CYeYC3jiByezPR/tyDGSixOTjw5uwweKldPp
	 xW4vlHniM45phgtBCGmyLdpDPAi1P3gXVQbq/ZPP9uN3b98I5Hd/DOIsAgZMNHtOn0r6/
	 GnXfRWhUy08M9VLB4vneJIiukWa80qvGYBPD+iugQlRfoJDERcXZCcuNQPlEdQCHZOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEtMhQ8s;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD07606A336
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD07606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEtMhQ8s
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so1482424a12.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:48:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007699; x=1797612499; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q627pVAKGzEVDF8vlY/ReDGtooDw3IbUMSWggFW7AHY=;
        b=nEtMhQ8ssXfRC2LJQ3FtJfzSIejjW2CpVhZ+1gwOTLQyyfyE5JztRS6WgA50PIg4vL
         AODJ9HiyPnM4+WXB/85oC2utJ8Qt8fUWHgcoaTQJsokz0bjcxpy7Sr4FF4Wa9xm1bVGy
         kctKoq7zMQC2PhSknNKrqAf+3Z4kx4+oIJDwNTBJM9UcFQMYkxFJ0IAL2C2FVAib5mVu
         oSLWi3C624eGl2P6blVjTzZQPgTvd3ApCSza/Tq6csCO3jhubsc8lTIA5LGRBUwTfHbq
         Wzfx30TiGcRkAenRuTREkpGNiWidVKNa5BO+jw32au8o5zhTKLHlyzTQ7JjyC0r0aa1+
         kclw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007699; x=1797612499;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q627pVAKGzEVDF8vlY/ReDGtooDw3IbUMSWggFW7AHY=;
        b=XIvKcYz3tvVvL/1T75edireHSWPMGTosBlG9muRrjAL2B2w/UpT5e5EKPKnn8Kflmr
         R6TfercIc8kXZbvLRLZYam7pIbHoNoMmvrO/LDEPc5FBJQp5KNLrbu6wUyF2+SsTNBiy
         ODDTYgeNEhUj4trLv+P2h8GO+1ryzLLu07QaLP2jbYZ7C1nfy7xqg5K8jaaPFnLJWILl
         LZhDBZ3ilAwFV2uWra7j2KUrVX2BzsfgZZIb2+NqNzYVTS1bZvGJOYlAd7cXGXHH/ayz
         NAMWy5Y9u0eB2QvqFjqo0dRK3fujNBRCQN2KGTvl7GnDhkbS4AAHv1tlnM/2L3ItEjre
         mZXA==
X-Gm-Message-State: AB4q+uE8IYAdLQxAnA2MK9IRxElJgsnWs0mqpgH1VCF7uRVhht5OJsr8
	6BeEW0WKuvtZWBg8pc84PcBeuE9/seP7nByEWUJg28aO1nz2ke5yed8+
X-Gm-Gg: AZFdTZeaJ1iG1SnfsaX8ePeceaGgmNy1aag/oiYmP7juTogJA/MsXclYc5h46sKl3RP
	ANVSh2itOYPFYA5pB0yMGCW9R498tchtOPjVLEA1o/gUy86H/97wNVQ9dTUAVBCnHhYWkOapeZC
	h8i+raWCr7dp8V855KYCwtA2rJRCXvx0xkOzl0r07KmV0uluc4WVwEVcJCIoMdc4cKwpg4GxZ8Y
	/MyUft7qSKv7xVlwRIFzR5e1170HdjmQI1jL4qNNk2lh5VWH9TqRo7caLWUWCGhKwscTUh0NM8q
	xsEQaZHui2yRJXRqWLUUTv0EgGdibajZEcEgIN2yof8ExaTkXOyS+4itFr7zFs2r6wLLWD9cKmF
	8GSh0EYERdTNQRXLrfCaJbsLRu7MCL3ZruIJow//HYwz+IHXm+EJwGYAHuLujF7Bqh4z4OSsvA8
	7vTvV/pOnZ+OjRyYZT6kPF3Wc9jq2rI1A2jRHGddrKR1f/B6fvMwtqaEdfdModggKcqxuZQgOth
	UWEWOzzEiMUTbKE9YSNIbVqK41weZrz+AmNdEDyz2WTZt9G/6MzNcBQUq8Q9nSYYhmnxmh7YKlA
	TttWHcHGPvF8A1K8dCoxcJ6KaAu7Lihx+Hr/kr+2ofA=
X-Received: by 2002:a05:6402:a245:20b0:6ba:12e2:46f2 with SMTP id 4fb4d7f45d1cf-6c16b361229mr1761713a12.8.1797007699243;
        Fri, 11 Dec 2026 08:48:19 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:18 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:03 +0200
Subject: [PATCH v4 6/7] arm64: dts: qcom: sc7180: Add CDSP remoteproc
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-6-6373edc3cf60@gmail.com>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org, Erikas Bitovtas <erikas99876@gmail.com>, 
 linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroks@mainlining.org>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroks@mainlining.org>

Add SC7180 CDSP peripheral authentication service. It is fully
compatible with the one found in SM6350.

Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc7180.dtsi | 93 ++++++++++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/qcom/sc7180.dtsi
index 81aa0edf9dd2..59e32575708c 100644
--- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
@@ -2829,6 +2829,99 @@ apss_merge_funnel_in: endpoint {
 			};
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
+						iommus = <&apps_smmu 0x1421 0x20>;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x1422 0x20>;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x1423 0x20>;
+					};
+
+					compute-cb@4 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <4>;
+						iommus = <&apps_smmu 0x1424 0x20>;
+					};
+
+					compute-cb@5 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <5>;
+						iommus = <&apps_smmu 0x1425 0x20>;
+					};
+
+					compute-cb@6 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <6>;
+						iommus = <&apps_smmu 0x1426 0x20>;
+					};
+
+					compute-cb@7 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <7>;
+						iommus = <&apps_smmu 0x1427 0x20>;
+					};
+
+					compute-cb@8 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <8>;
+						iommus = <&apps_smmu 0x1428 0x20>;
+					};
+
+					/* note: secure cb9 in downstream */
+				};
+			};
+		};
+
 		sdhc_2: mmc@8804000 {
 			compatible = "qcom,sc7180-sdhci", "qcom,sdhci-msm-v5";
 			reg = <0 0x08804000 0 0x1000>;

-- 
2.56.1

