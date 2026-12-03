Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309623;
	b=Rfk2wTIfgoRop8cCCjat6UMns3PNPAS0t3Wc6ygv8cFXWuUJniqna/85O5saP/C1zMOt
	 U7lO/EkoKdTgBbru47C5pQJrsoX8SNrKEDZpSgvzFZrRPGSufAWETDd+NnBtWDr/jseP1
	 QwzgZQ8MMGXl7ki4gWud1xr5Tc2rm/zD9zBFVxOr82Y4n1+bsCdU/T3p7IAZpRPga+MBy
	 gp5g7442VvxoRM1qobG5+4ntnA+d3iV9pnVJFbcnwAAKEfbRf9QrJrAquc1iqf+fgo3sr
	 yXpEIU1HW60YBzztbr10JOmSZBYwLnxo+uMR+njKFFmvVmX0L7N9+RDQKX8Q8kOLkUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309623;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=P/Dii0nezy/6ukDEHGgnQ31MKxbnF+W7T+Qj1GRBcfM=;
	b=Zvts1B6IVA4q6eZ0vYK6L3uwde4BMUjKCWfa5iKsd9ES8vkKGm5MZrehGkdbzwlmLt1Y
	 ORbgj0AOKUr8onRuGBhAqENEWhReTIWJKKVobbJMRLdbIyW9aA5PwWeaVJ1Cpvk5fYIoH
	 coJXBnWlQa3vE7tG1AqLEkTzGIkEtBZqkPqmygPQbjCrkI6iC3WDFN7xVT2cTOpgkOMck
	 2+vcTgxMlr2sZ3HuCxXd/4nHJpIkBN9+SG5505hFfOPqB1jLftmWB90xHwEAXs+Izqeyt
	 33w/zkdZg7fdig2UuRO3Yl1lAis9Lg2qMjmdxjpTQVKgOr+zJSypQstGye2GXeQgZwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R93vYlHL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VUUgUl1e;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804C5606A335
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 804C5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R93vYlHL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VUUgUl1e
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EYRTS2460732
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 14:53:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P/Dii0nezy/6ukDEHGgnQ31MKxbnF+W7T+Qj1GRBcfM=; b=R93vYlHLQfijDJ/n
	F6vBWCgSOgWCjG7em5yPuuiIZxRx0Kn7YKB+USaenmzoTJBDFIJm3ijsujEraly1
	bAzNx1i4BUiEkGasxOY8kcE/CTNGymyV0XuqRml1o9o31IHMzDXkkFbBn6EZQzy7
	zoDg0O8llstfq/K9fUMU0nkNGHrf0+ukuDnc6aA1QfSHuWmo0sY2XAO2VIYsMAdR
	xe6X+s7ylWJI4ob60BIDJEDSSWY+GqEagPJPcNqN5RY7nPS12fuhGhcL1i2QeseC
	ixZpRjYzKow2gtaiQAmwUFVu8h7NEnskuAMniUa/nrOVfYe5dBMYhxoatl0Tixd5
	P8vLPA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f2a0hw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 14:53:41 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f053f9631cso190514575ad.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796309621; x=1796914421; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/Dii0nezy/6ukDEHGgnQ31MKxbnF+W7T+Qj1GRBcfM=;
        b=VUUgUl1exI7W4SJgdiQUIy/xnHIkaNF2f2Su7PaTdySSXyJMiACpvA3wEYxeBz38fI
         nvIjUBphH1G47Bydls8eQXmI0vQfNe1DM+TtrJFhW3DZBoZ9EtbaM21aedh6IXiOR8tF
         1NgRb/r3p2PI+sjigp1dflg7o+NYh+u3goPi5I2NWgp15F5x1WIfvlvqUbGEsZ7Mjewg
         1eRDhiyMKZaz3vGGjzdjk6LGtLAlGRgGcnhzzkcine+8aRB1DsdB/mxtzhD3NPlfs5UT
         JJIVA34WcWoi+b8yNv7rxIipju5XLLnVkI2rRXGimGLIyXjBPZKy3U9d7eDtpf3mYtVi
         RE9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309621; x=1796914421;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P/Dii0nezy/6ukDEHGgnQ31MKxbnF+W7T+Qj1GRBcfM=;
        b=Kv6ZoPosvL8d9WhSjkZPkEXAD+4sP7UUytX9vL8U6fERMFZZT+BXi5bqkA/oJy0iMu
         I8pWfKqBM5XM9MuQS9fQ9Ss7kALu4YP6Pi24zGvFsqUfSIX6dU9gNh4HtADjuNxCjfJI
         OM/YH5eodWUnALS+oZJpyAsYG2aB/n8trLXEPNY657K0ZtUAKJs+yWOH2ppxgt4I3q/u
         ZmRQY2YC49hb8FPTtDOXhPd6r/7/AWMfBUvXxRS3IDbPXvXz4ss8TJwWWvYe0wogCbrR
         DUdlxpoIUZRDxHsvWAcXv/H/mbO4WLP94e6mlGswYSqJmsKnIC7v/ux8qIPwmeAE7R+W
         f2Bg==
X-Gm-Message-State: APuU4Z/x9mUKMa6JFzH62NXvmibS6YUY9JiwaJohktSrG60y+PVSRHx6
	1PpT5DdbmBbYv6cWWM6D6igldUbmHuP/t4fzSXN+1R8WcrE/QVhByEY9HLx1QlJrKjGzQi9KCbs
	O7NB3Ujwk4bzDPG5KtFY3ZoCAIwxf8DgxtA9Q05oPkR9zQBwObM6luKZczA3h4bgcOHmM
X-Gm-Gg: AZFdTZf0w64HJqQFcIWZhO/KibaASq7NnrL42C2slJpqgsjWHQSUh4TJuTjH/Ug4afe
	ZKHFgiMs5dsy2HD9TPZrbkz6n2HMGy/f6LkBEPshTeXsYtRrnqMlAHQo8uvHp1XNUEj4qaOfKW/
	AqRtc5rZ3Cnrz9jtX7dI2CUbJ1/jOFYD4q/Lc/GdhwYp911wa9tTV6trzGVi4LtY5w4k9ynd6uP
	DAD9lT4bOBpVtUTMYgJVaLwTAFvmh4VwKRhKKONHI7kcr4Wf51cgwciRr/4v6CD3S06+NQpi8DT
	KdZH5/bTMNCrTXnZDQR/qvdpShAU3UqHCc4qOlYCESQciqNU8kjwpnTG+ajrp1awSRD8AroWrPu
	owDtpmJn1jvG4xN0rt8bFiVx87Iib0eXMeyyLDwnPhjy2KUs86RbM49U/vs+K7N6tU4kwS5uSTs
	Jc5UjLOceHhg==
X-Received: by 2002:a17:903:1b4d:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f03f212c77mr490642715ad.37.1796309620972;
        Thu, 03 Dec 2026 06:53:40 -0800 (PST)
X-Received: by 2002:a17:903:1b4d:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f03f212c77mr490642435ad.37.1796309620436;
        Thu, 03 Dec 2026 06:53:40 -0800 (PST)
Received: from hu-apateriy-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b5647b94sm172307395ad.14.2026.12.03.06.53.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:53:40 -0800 (PST)
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 20:23:24 +0530
Subject: [PATCH v2 1/2] arm64: dts: qcom: nord: Add EL2 overlay for
 remoteproc SMMU mappings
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
Message-Id: <20261203-nord_soccp_el2_dt_change-v2-1-93a7dfcae3e0@oss.qualcomm.com>
References: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
In-Reply-To: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfXxHllXrAnXepi
 RAm08Ukn3IDdsIlxz4Z3rp7HthjMn7S8eh+uRQ34y53PPHlReDOmAo5JkLpL6njU5wb8JA5XBgE
 uP20gp92Ioc9G8gUOXTKGDn7gvzLJbLMbX8ZLIQTVOhucVCNdm24WuLUagNdB+UW6lWuHZ5WSFu
 ZMATNpSBPqMn+VFa6NV65AuaPw4Unh0hPn+xeSSGAoirOH/m4wtA8OnJbAeHIcVR7z2N+Crd8/C
 8vzvx0caoYwSZd+k4dVn8lRfopnXUx7fzhSCb5o76X9xRVDXlCH+MCqJyiXlEM9PMjwKageDifC
 ljl9jFLmWfwRGrqmHsScToXf5Z7oE+ZF6xNTjTeFc48eh1JByrVzzbs6JzUgu7W1z+A/uvOGXhj
 C+zkgrAa8lMAcNVh+1AK0IbaUTaf1O2AzW3PZt57tFFbdsDcB1FKBm9sEDeXFF6NkblMR7tzT10
 hkDuLWN0oAyIz+1Sdzg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfXzABr1JqUz4Jy
 pJ9HRF1DLSnziVbmhtYUqv/qrM4rENOMmTFrrIEUJI76GnIDmXkuD/PGICduGdCTCLvw0MUHOFo
 5bm7w4jonBRg2X1iZjj2UFiLZfEWMPo=
X-Proofpoint-ORIG-GUID: 8poQuJh4Q3MPd3Hp8-RJIx_fHCNBiEki
X-Proofpoint-GUID: 8poQuJh4Q3MPd3Hp8-RJIx_fHCNBiEki
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b118275 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Z1WY6L4yYhw8-TYN-yMA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030059

Nord boards currently boot Linux under a hypervisor that manages the
IOMMU streams of the remote processor firmware. When Linux boots
directly at EL2 without the hypervisor, it owns the SMMU and must
describe the remoteproc firmware streams itself.

Add nord-embedded-el2.dtso carrying the iommus of the ADSP, CDSPs
and SoCCP, and apply it to nord-ride-embedded and nord-rrd to build
the -el2.dtb variants.

The base DTBs are unchanged, so the existing hypervisor boot flow
is unaffected.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile               |  8 +++++++
 arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso | 32 +++++++++++++++++++++++++
 2 files changed, 40 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 19310879349d..efd25483adcf 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -197,7 +197,15 @@ dtb-$(CONFIG_ARCH_QCOM)	+= msm8998-sony-xperia-yoshino-poplar.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8998-xiaomi-sagit.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride-embedded.dtb
+
+nord-ride-embedded-el2-dtbs	:= nord-ride-embedded.dtb nord-embedded-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride-embedded-el2.dtb
+
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-rrd.dtb
+
+nord-rrd-el2-dtbs	:= nord-rrd.dtb nord-embedded-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-rrd-el2.dtb
+
 dtb-$(CONFIG_ARCH_QCOM)	+= purwa-iot-evk.dtb
 
 purwa-iot-evk-edp-dtbs	:= purwa-iot-evk.dtb purwa-iot-evk-edp.dtbo
diff --git a/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso b/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
new file mode 100644
index 000000000000..50c5057f6683
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
@@ -0,0 +1,32 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+&remoteproc_adsp {
+	iommus = <&apps_smmu_0 0x09e0 0x0>;
+};
+
+&remoteproc_cdsp0 {
+	iommus = <&apps_smmu_2 0x0360 0x0>;
+};
+
+&remoteproc_cdsp1 {
+	iommus = <&apps_smmu_2 0x0760 0x0>;
+};
+
+&remoteproc_cdsp2 {
+	iommus = <&apps_smmu_2 0x0b60 0x0>;
+};
+
+&remoteproc_cdsp3 {
+	iommus = <&apps_smmu_2 0x0f60 0x0>;
+};
+
+&remoteproc_soccp {
+	iommus = <&apps_smmu_0 0x1960 0x5>,
+		 <&apps_smmu_0 0x1966 0x0>;
+};

-- 
2.43.0

