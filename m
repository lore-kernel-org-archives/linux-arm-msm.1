Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900098;
	b=U0nier1T/3D0twkg62L1asqrGMArS/LR/tlmmq0+/3K+d0njh7FGfDqZ7zsGh2gtagbb
	 jxbFHJi9U0MklhEgqjps8Qve6hB0AgCKJ3c+yb/ZyGbsvk0iwK6rSyicPm2wFXq8KwLZG
	 9Wv04OBIVyPuB6ZC2N8YqIANay9nqhKvaZpygsPMptWJsLuoLuFnDH/V7f1rWmNCmaQrC
	 1pE03BQGfWLKp9TeCVgffiCYMuPlNZGojQ7+9SU8BBNaVRf/x525cgRuAS2sbfAORxwcL
	 NYlQ7o1lA0YiTqS3Eh7EZoyh2KV6NPtmeEiRpDJx2s3Lm8Xan1yGTE9thYqmvFhjzsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900098;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KAI5mZjTVRROlswF9lVRbonwIL/+IJHLhVnqcL3m07Q=;
	b=PDIinUTQOxv+G2QebxkBKVV+3LaI5uBbyt7mQJ+HWFKhHAynNmtDQV4sAU/yXz/MPJ6N
	 2hLQ8YmqxrEVStcm1XPLYHtJdq3VIGJElE9yDjJA2R4hFgYkLMCJea3SgrJTgLuh77u9b
	 uXpeW6Llbu5s4Y/PSXxgc0ocWvPXV57uUThZxh3Wuex4JlIZUKn+jCYDirIPyNVIZC3lS
	 yWX5n6AtTphn+ulYu94lqOXhaNva+n4nBNASUOBxFlpQmMwJeohITbRS5WV0oh8TEPorE
	 3sHBAa6+2qtJrZ/9DFAg+PUZtlUbQ+WO5HnXzAtzT4RskfM4PIrkQMPJDudvBPOKRZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bGkwAjIm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ho4k/2cC";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFBD606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AFBD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bGkwAjIm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ho4k/2cC
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7NmGx097734
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:54:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KAI5mZjTVRR
	OlswF9lVRbonwIL/+IJHLhVnqcL3m07Q=; b=bGkwAjImLQhUjwVB8xETCOFFS/C
	9DCyh91rgfncZyg5TtaE9ZeR18En80G2k4eHpHYPmwzNIg+DyWQapU6SzlPHgBTZ
	cqSp6tA0JfOaimkk5ouhni/J1tFUKRKc2ABJWQGiS7jo37w8yQhWOHLUF57eWjEf
	dUptyfJdba50pffyvmhxeanHfhgjBwE9jVLhZlVcz9E3NRpV4QkXLwN5n04lJLfC
	ib8wDktjU6RS2+/Lepy3grnC6ZubWbDgSAK5g9WJ6X2KnliREhgkmNc4cWc+3u8x
	HtTw+DKbFP7cHF7B9VFueKxkZPj7NtxsA1yXAjjU6GI4kPJxAuLDn/BmrgQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnggtv4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:54:56 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce138b2a7c7so1313951a12.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:54:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900095; x=1797504895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KAI5mZjTVRROlswF9lVRbonwIL/+IJHLhVnqcL3m07Q=;
        b=ho4k/2cCOTScjFF+Q2uI7dIsu1rWe4tYI1HMARAMnShGwA6JlznaVFg4bqek8+OeNm
         KgsLIIGcIO+1sATB5YySA47D0AxbKtJS6GsYryAHVUpHLifcGHzGarIRQhjIva5IgMpS
         H7YL6GxMju42LtM7TXi60YYRZZENX6mFqXUmPL1Z3N14fzHIcBwV5rUtf+53d/BnXWMs
         DJSHJffM1XcSmH1j8pCDkiHoXnMPi7RaFI/UOdupnyXDjm83vSZmprKlKV6xiPU5/zxM
         htVBHWRfSzQOQFfwB3DUo92lA5Usoum3FwSCKv5y9pUgCY6eMuAJJW9T1SE96XweZ+GH
         4ShQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900095; x=1797504895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KAI5mZjTVRROlswF9lVRbonwIL/+IJHLhVnqcL3m07Q=;
        b=WIb9qQl1oj1TJkJOwSCUPoTbAns8vdRfshllMJ0FlINxSA46PmZOZadvaTlJWftqWO
         NjftP7x5+/58QBgYxBgH1rRunFrsCBzsNsQh9AxMweLtG0NFkxmCOWxRfgCEbsHI9tPy
         xoBFbfTQY4AS66ECnzwXSp1EmCtw8AxB72cx2arWn9RJzRR7bjC268wHKUGsUd54sjO8
         FLRZDaVq6EaDqAo+33npIlvjI/jEfRwc4PPdI/7dIV7smLdWRLrJukxDWq8CWgIJaD+h
         JxcNCROgLz+ycyoeG3YKofSzR8+pdAAllmaNw/taQNW2A+LrRpV8BRoZhLSNZ0l5ktKJ
         lNQA==
X-Gm-Message-State: APuU4Z+GY0hYLrU+nIKjSOXTE4XNYee0Me/+SE4DPHLDUNDhOq4j9/48
	ZqH5/wn1e9LEkOmKs7XANNPezsgYvWNixPI2zsXHuZz0GP1TLTJD8QkXR68tsuQGGqVMdASEPyF
	LJM1pHr7uBexosbxpBm0wBJqFlNVL0EQXa+hEdVam2fJYadN4LR68IBr2gqJYIhP0p3zf
X-Gm-Gg: AZFdTZf1JDn+zJhZhDrKRSIZ1Os9ohMCzIlvrUT4KuAao0uzCX3U6PbYF8FRgjVU3mB
	moN7XDYTKQvk3jlMb0QvUEDSAU7jHBROLA+kAPGxJiGwzidOx6jpD71PHRCGwech8j6OPc78sXj
	VhD00SvmkZ0DscEP8CMaRlN57ASZkw42pWeKG87oSobyJxpikCVutrH6oG8gxmTaNeuEm8EoEXZ
	UMkiL0Hkgcsz/pyoHgMZGnksMzBF5qU8YUG6r7uC3CtUP1EHy8CWw/uQz2Xdth7A2zS90AbbSlb
	BD52DxezkEFcpLjYsH5Zq8gJGg51iI+z/62ixqFtuPyijBLTGTTO9BTeenj2pedrSKwiM+5Fq4d
	p0uXcZJBS5KzNlI1iFXf0HPVGBniLNIc0Fw1/sjU3cFr5BIzjSnk6Er2LPw5KsWmiBejIlx29gL
	DKuYH5IuLC
X-Received: by 2002:a05:6372:4590:b0:3e1:bfb9:55f1 with SMTP id adf61e73a8af0-41c5c7b688bmr6229832637.53.1796900095512;
        Thu, 10 Dec 2026 02:54:55 -0800 (PST)
X-Received: by 2002:a05:6372:4590:b0:3e1:bfb9:55f1 with SMTP id adf61e73a8af0-41c5c7b688bmr6229795637.53.1796900095046;
        Thu, 10 Dec 2026 02:54:55 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm3334365a12.24.2026.12.10.02.54.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:54:54 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
To: andersson@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, mani@kernel.org, tingwei@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com, monish.chunara@oss.qualcomm.com,
        ppareek@qti.qualcomm.com
Subject: [PATCH V3 2/3] arm64: dts: qcom: lemans: Add missing SDHC resources
Date: Thu, 10 Dec 2026 16:24:27 +0530
Message-Id: <20261210105428.1539374-3-monish.chunara@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210105428.1539374-1-monish.chunara@oss.qualcomm.com>
References: <20261210105428.1539374-1-monish.chunara@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: OfkNg412YcEtn4u4B8qit-WGUXZXkjQJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX/W6WSd2gD/cp
 wQwpZiE9qeC18lVIOOWhliiBD/TOqiTDtkYKs76YbukKYzM651SjzKizSlKpc8SYNXb4ICG1Tge
 NGyxA7pjbc/G7dI5WO6Detld7zPUGGYtUraQGkFx45mDfNRU87X5yDhNsAvAPc9mCGq/yAOn/+l
 tjpw5pSNZUSeHx4OeF6GE9a4UVJdx5pzu4Y6FI1PxABhOJl8sPz5XG2RbegF7r5Y0ty3oMkKpVZ
 Ri+p1Vz+t4FlVxItkeW89lY33UnQVMyMZr14CuFDb/vFMgUelKQra/FB7d8ZbsXUCiqyE8yzp03
 eB5NvE+q4XxUe+j1Lku3ImcXvTg9XYNbvUg6u0YrUaxP941G7xJZ8/N4rNKYKh1xE3sC0Lh0F3v
 +e52aKHAHBO/a+hU8Sr6XqdA/2o+l0kitI3h5Oo8Rw0Jk7Sl+7gcCk6ugm79CYVGjQjqXuqq1SF
 aieT7Ov6F9amN3IuLLw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX9CHgn0WHg504
 rmytudNPLyPd2YcB4Wi1DQ6eJ0220lKUXYYfXygt8WRZZDnnYmLryy1NJ6/yINIqYuNyXvgO5th
 ubBNUppjZc0O8fSec7FyXvZCN/gK8T8=
X-Proofpoint-GUID: OfkNg412YcEtn4u4B8qit-WGUXZXkjQJ
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1a8500 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=cLkUB6twTbeO1ZdPm1UA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

The SDHC node on LeMans is missing resources needed for eMMC operation:

- The Command Queue Engine (CQE) registers sit in a separate region
  right after the host controller registers. Describe this region,
  along with matching reg-names, so that sdhci-msm can map it and
  enable command queuing.

- The controller uses the XO clock as the reference for its DLL
  programming. Add RPMH_CXO_CLK as the "xo" clock.

Fixes: dfdbe4bf6ff3 ("arm64: dts: qcom: lemans: Add SDHC controller and SDC pin configuration")
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 6 ++++--
 arch/arm64/boot/dts/qcom/lemans.dtsi          | 4 +++-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e..2ae492455fae 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -1636,9 +1636,11 @@ &remoteproc_gpdsp1 {
 
 &sdhc {
 	clocks = <&gcc GCC_SDCC1_AHB_CLK>,
-		 <&gcc GCC_SDCC1_APPS_CLK>;
+		 <&gcc GCC_SDCC1_APPS_CLK>,
+		 <&rpmhcc RPMH_CXO_CLK>;
 	clock-names = "iface",
-		      "core";
+		      "core",
+		      "xo";
 
 	interconnects = <&aggre1_noc MASTER_SDC QCOM_ICC_TAG_ALWAYS
 			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..c0071e29159a 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -2937,7 +2937,9 @@ apss_tpdm2_out: endpoint {
 
 		sdhc: mmc@87c4000 {
 			compatible = "qcom,sa8775p-sdhci", "qcom,sdhci-msm-v5";
-			reg = <0x0 0x087c4000 0x0 0x1000>;
+			reg = <0x0 0x087c4000 0x0 0x1000>,
+			      <0x0 0x087c5000 0x0 0x1000>;
+			reg-names = "hc", "cqhci";
 
 			interrupts = <GIC_SPI 383 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 521 IRQ_TYPE_LEVEL_HIGH>;
-- 
2.34.1

