Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655141;
	b=T+5I8cLssrGYTarq1zz81aIjLh2RmYcX6nh/gliGRkWIj/VhvjyRjlqp8qc7AMGe0ziY
	 pv+VLj12FZtAkT4Pn5qSU9/LcsBasR9G6qCBHM6ZW9XLH1+KWoSWV+X1qtV8farBA/MFZ
	 RVnFt+7clMKl7j2sECe0F+o/MR6CuK0+d1HTYaxikEkGfl/atC+lnUm6p9Q4ucnfcJ6RS
	 T9uOkPRLnesagW+7LYa7akEdK7diCOr9AUArjNKkVSQzTHKGNlJ0JwfwONo9+sTAq3aWZ
	 isCU+qY1HfitxhGymmOvVqgRR2ODC/KxN2zW2AkavBjWtgy3HZtWIK4/YHaHzvcrKqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655141;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VajxJScI9PwEl6giA3tNsos0VsrpnJnqSvq9jhf+7Vk=;
	b=H13/8Q69YQlFHH1NqhiLHmFxYzlX5pFX1oi3ODNg9l7WhQ9ynsdU5tejMJN6KS/g8trE
	 fr4a9FJINyo4J5vwqYvnW1irmOTQhxa7CEMPbxGW1TwMU8lcwPNtlyHsy/hOUCNwNZwmN
	 ilyJwW0wE6URfPO3iApCFzXtC5vp9aJE06mAyGGE3Mt/yNpXs03jVfMN/rCYTkDC437Jp
	 aTwyIlUJFvENgyeM6+gmybSG47NIKK7+Y7ogPJ7fZ55ojNqpJtavv/wSe5cNsU+pUni9Z
	 XGEIVuYTCtvdLs9NQ1j/wJCVbwgx0Pk1FT524+M5G7iUTzefBEmYMIeqxVLpFWkBQrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KHnLwYTL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DbDUTgKT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 773EA606A331
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 773EA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KHnLwYTL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DbDUTgKT
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2pjbi1076742
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:39:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VajxJScI9PwEl6giA3tNsos0VsrpnJnqSvq9jhf+7Vk=; b=KHnLwYTLFfVdCz8Q
	eak9OhXWRjynYpGs+/YwChkEZ7MOenYaIhVZmC89TnT9cbxX3mDNps05i4OP3SMi
	ZvsGlCwBuxEwYsMoqAV7E/AyIVc8ArPXq0X1bbzYsRILbMnoeiTQX23Tk5nCd83f
	s74IQ/6EBgii3VXiG5j0VYFmUA4qWYEZePdMnNqgLvACwltZBmGjUsZJAhFRk9cS
	ysLV/uSq4zlcRkFZoEF2tFoDtK1SUk2RVL5hRCg+yF9GQNnTGnWkTnhsW9Zzm7ht
	HKszeNWJkt/PkYUyAM/ahegdTisDvr2Lq/acV88Hmct37x/O4UFmxm1FGyBD0DkT
	njF9jQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgyg702-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:39:00 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so4360778eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 20:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655139; x=1798259939; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VajxJScI9PwEl6giA3tNsos0VsrpnJnqSvq9jhf+7Vk=;
        b=DbDUTgKTQ1mtrZauv01Y3A/eVR4nVlAQE/PPgiuHor2ctPsZRuLvIKUb72N2iiOU3k
         HsUc8IuKLzdutBe/g/gW+P6UsqQO1mzB6skHGUJ3eZy2u19qS4UAcv3vCXebu08jbOBT
         0uMUDiSx6fMQgJMrL5WTkpv+Ok8raq7151IsCLaGUQ3ECplkjjE8ymu7oA2zVpUaL36i
         M67Wzk9TwyybKCxiei17R9cSDqOXy6ETlwJ5daXzPTdQyoHx0d15GaVHRUa0cWRO9GyX
         FsaASzS4O/klkE436dLH5YzP/qutp1Ud79nczAWnLm3m+SaR36y+rFmtLwwvEoJIUBnj
         fGrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655139; x=1798259939;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VajxJScI9PwEl6giA3tNsos0VsrpnJnqSvq9jhf+7Vk=;
        b=DBVlEbD4euvr/aUTvNC0Ns5qQcTcqFw7X8gJjfgicXBf+iRY6arcI5iLCBLdXLGQx7
         c86q/x76X4rxOw2SbwBTsoptgFMLq7+qfqS/Q6yu+9222NOxKGVI4hh4NFzqYDCzQ/0Q
         or370N5OdXcgk3LxGNFhtOhTHVA0qhn/BIKW2m8UAqmoUTck41zRlz0vZB8lUhpuRLUZ
         ychkrlHsh+ckjjLWwELAW1/AhErdm1sFXIvhLcAz0Mesgpg9qj/1AxQ4moI26gA32oji
         pFoaxslcKFW+Ox3C4UFQFe57k7VgwB6T6B4hhEvN2P8m2jPcNI3i2v29wOKM+xQ2ddym
         R/2Q==
X-Gm-Message-State: AB4q+uGENgULt1LSDzd94w3xdH5+M2GQ57P6d+vcW7fHKK1/fPIjmXYm
	JHSCiyIbqLg2RBf3Q59pG8V90jRmQXKgWavhoUgTpeV/pkC/FoSP+aNeA4oY/T1p+7QWtghE5fK
	2RWLCfw2EzMOLLzLPI7URNgDySsGAisU1r8CYU7lxMggHjkT5cSi4mOhOdZQ0/K4f7UDz
X-Gm-Gg: AZFdTZdCANF+LvcyfjH38rliRzfalqY64A34+7X2VupFdRN7VWNPWBza+6Ed4iaaaJK
	Z8cqOzWHUuinmgGgSreQd33E2W8URHkaCN8mQl03/gteCeZUhQkl5YyLZLpGem9KqCpeB+zR3Ch
	WpCRDZlQRzMo+6KAtTFbtcCM9TUbZUIgVgVhTdGczigCZTBiDtDstfOdqd47iYwPu/3GKzwPq2r
	f1VT6wiVKn6vYj2K4yj7l424P8qhkVZ7n/F7FgX3ub8CAqlN9i+b0LNYfUSMMGRMQnFUpKSMDmA
	bYq4RlEzkv2EWp1x8i5V+n/n1CwVr10iiDENxj+Uc0v2g5Px/5Cb9dXBO2oMgUFa7ljigwMACPB
	99/YgdelfSZ8plMQB8tSsBaBsy1HOtVzgFe2BXIm6F8OftuxSAFQkilzYEUMXa/B5H6MqPUETzt
	+Mj9uga8vrKmBaUJETPhwyAzI7U1eTxH4zEaL/zvm31uGI4zDH3lzQ8dUmw6yJKN60hFbUYVrqD
	NJsytzVIvJm5Z+J
X-Received: by 2002:a05:7300:3b21:b0:386:c724:cc68 with SMTP id 5a478bee46e88-38a9ce9fe02mr667973eec.2.1797655139366;
        Fri, 18 Dec 2026 20:38:59 -0800 (PST)
X-Received: by 2002:a05:7300:3b21:b0:386:c724:cc68 with SMTP id 5a478bee46e88-38a9ce9fe02mr667940eec.2.1797655138811;
        Fri, 18 Dec 2026 20:38:58 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:38:58 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:17 +0530
Subject: [PATCH v10 07/12] arm64: dts: qcom: ipq5210: Add ICE support to
 SDHCI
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
Message-Id: <20261219-08-dts-v10-7-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX5DrxpCj/qW22
 gdcxs3nmM0EDObnuholzVWDj8sCHjrE1OFHjz2h1mqLQPcnecxlns8L/cJtphcYFa8a5nArPTCs
 pHmWdajXUi+wUH4MtvVien2OibaEb98=
X-Proofpoint-GUID: L45h3lcuRqWMpRMRdFQLT3jd1IxSA05z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX6T1FMEX8XrM0
 MOW+EUDzkEmtJ+cn0qzTZSsY7RLaCpE5/LWxuZo+fJgNDF1vlOPFsP3P3ejC57TMyCFK1hhUBYA
 5XMQn5r0p4cyoRDpK4hPF1AlFo5Jf4lxt9VQMcFrOjwbYhvc6OEwHH4oJVJZlsVujOW3NJJsMxg
 CK48fs8Rcns0jZX32jFdt/dIs1DgUT4utv3Ck2fhcn71Jvxx98p9FqBursLYFtcuv7bn8DIWLB1
 HX2+HxjLJZLjw5sP7JxKS0LPbwvGmCc/z19/8rm+3qLb8PLo6nLT8UwKJlJTK7xTwwKSqcnsz8f
 JSXa6Zzj7ScTz4Dh19cyEyQMtp5/ALhghwxN3bkjRCPyk0Zb/REpBc1qKs7iA/JEJ4rq3ofahm5
 posg17id/qx7W70Bv8lAqjmkHjl4QYTXIhnWcR9uIM/LAzgYu9OKVY5ZaY7oARKNsagrELzZB/y
 yWYo4zwtBamaWMIhZag==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b260a64 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=oTQqOnWIMzOobJ4mAXcA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: L45h3lcuRqWMpRMRdFQLT3jd1IxSA05z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190018

Describe the SDHCI ICE register region and clock, and enable CQE support
for the IPQ5210 SDHCI controller.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 133a683144fd..1110362baedc 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -457,11 +457,35 @@ sdhc: mmc@7804000 {
 				      "core",
 				      "xo";
 			resets = <&gcc GCC_SDCC_BCR>;
+
+			qcom,ice = <&sdhc_ice>;
 			non-removable;
+			supports-cqe;
 
 			status = "disabled";
 		};
 
+		sdhc_ice: crypto@7808000 {
+			compatible = "qcom,ipq5210-inline-crypto-engine",
+				     "qcom,inline-crypto-engine";
+			reg = <0x0 0x07808000 0x0 0x2000>;
+
+			clocks = <&gcc GCC_SDCC1_ICE_CORE_CLK>,
+				 <&gcc GCC_SDCC1_AHB_CLK>;
+			clock-names = "core",
+				      "iface";
+
+			operating-points-v2 = <&sdhc_ice_opp_table>;
+
+			sdhc_ice_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000>;
+				};
+			};
+		};
+
 		qpic_bam: dma-controller@7984000 {
 			compatible = "qcom,bam-v1.7.0";
 			reg = <0x0 0x07984000 0x0 0x1c000>;

-- 
2.34.1

