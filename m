Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070435;
	b=RugVF4tfSnp2nUjWBmV3d3sCj2aaPZJr93CeMyvTPh66ux0yJEecN7asKKZwhe5Xgk82
	 uckRtsEwBPXjzQ53qWenc8CpydgH6L9Gko8z20N4o5BnxQUQ7DKAdYINJl0zdKxbzeYkk
	 hwlKjqbuHtYnBTt77REt0NPf2z0clZ94sIpD2q5YPsj0/cJhjLoGvQdml15uL1L1mFdP1
	 txfC/zlpvFw/MOLOYvf6pzZPQWTx82ht4KKjYGh9EseBOvk2kuGuj6ow3NEG8NqufIBNb
	 qO0GZMb8/fPzrlXCikJYHzKMRczrBxLcuUKfuElVNAaVDtJ4Uf4UZ8l9u/E0kuyv+qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070435;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o3Fl+P0QS95hk2xA5WljBvgWmOUqb2X5phBQDzzbKgQ=;
	b=5Nrn5s1jqMg3uOUIi+57kZZ+0Mhqu8gQleyTaUaGjBIG2OmTAZDiDcBqIltGbmjUb/GM
	 nrcCF4XIaEUaQqBWd/dD6vzLz0tcJ8QrdMIqGCavFE+EQ1Kuh+TvHphs1sJpNLvpBD6Gm
	 Uyq/B3uI8ZHd3H5f4f0LhCool6plJHChJApm/B77CJAtsWdPOSqg/hldkNhqwtybq/QCT
	 orE1dIo8U7rKXwMbvhtDsFQJ8jQqe3KtmBnBnnatQOQbbrar/lNisfeRQYQC9qihRqztc
	 faToF3PBXKh9PMnSW4Q4EfRh3pNcFC+ncxisXpPvLCwBdbFhSb7Wyn6Cpuem0KJ6thA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G4LYA36o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=huX3x03f;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3D1606A31D
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E3D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G4LYA36o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=huX3x03f
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58T5n1069335
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:13:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o3Fl+P0QS95hk2xA5WljBvgWmOUqb2X5phBQDzzbKgQ=; b=G4LYA36o3maUgU6A
	VAHeeVHs2XNGc3Zag6OVV5nbSre74yxCYRyi6tK5LZvIiK1I7T1RapeLKqnmh9OE
	/nX8hQcO+7QJZanrPQkHcgbuJ8fhkG8PcAMxktHW7Nt33gbeRJB3ZDKbso9+Mudb
	inrgbCnxdW3rU/4rUUCNcguVll6IyxyYGZ3/2QJqD1X69+BWDicx+vcovudRrKAS
	WN317ivlOZQH4+9v9mKkGr1eWAQ4VXTI2skzX9a7MTL3xaMAAcVhmCWuUv1OVEMi
	HcayXUrGrUlPSxJZHw0jK0hNtiTGhYvNLiCyRDmh7o//NnoYO24xnwmX1IkSGQyn
	fGEkAQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnrg1m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:13:53 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b45655b428so2066992a91.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 02:13:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797070433; x=1797675233; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o3Fl+P0QS95hk2xA5WljBvgWmOUqb2X5phBQDzzbKgQ=;
        b=huX3x03fKbgAt8bbmWEkiKvU7j6KCu6T7RP4gb2288h4JxLMPUKFbcguoBIMYViIfA
         1jRPlamoCIDi5BE2s2gHLgrHnsMNvITMoP6ME2TsGK3fzs3HE2o7p5hj/8m3teTHEXML
         fkj56nX7HVB+JaZoh6H/IKOSnjIm4vlw+NEanjXZhZyjR7JgiNl+ORCvELSBV872iHp/
         N28fw5QCL6G2QOdZPXHVUcOto10hzikHv2ii/nYz77YRhNuqlmR50BwmNn7oxeu/v1aV
         nc1sHNAOOYmUiHOfa1gVuOJPhONeqmA/UzzS4Y85W0/97uZO1qGKDpKkeZtLSAqnVGNR
         GdrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070433; x=1797675233;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o3Fl+P0QS95hk2xA5WljBvgWmOUqb2X5phBQDzzbKgQ=;
        b=N6Omq/nT3dq5Dtvwq4TGB7oU65+dIiMvUXCKv+kVsLMcITSWPT6fV1VrHHRsMGWWun
         Wqmdz+XCMqhvmrEeKS1fnmYZIQHV+4WVRBg/xVe8Nz9Y1Yjo4d9v8EJzWBdujL2mROFN
         x+o+JJ7xxm0XxLeh6v0Prhi78h9iSBuF28dEgofAokD6rHfqm7LWCRMfd/PL6tmGcrCS
         w6opQ5Z1ACyw1zOxy8tHcM3UBnrCC8CwLcIhw5lDPxL14yj4Sd3+UURsbGdiLLExH3n2
         CGNZjRJjLO6wziMd2RUO79nMFiF+VclCHu9+jRS9dR7kdnRyjaI7SSpe/6g9Cqu06N5Q
         m8TA==
X-Forwarded-Encrypted: i=1; AL+hErEgVeVqFiXCzT1u50LnZdapWETDSAbfbe17ZkCLCjUwh7Xz9yhO6rDv7qecUSqGa3Aie6pZSvz1/2f6+pIC@vger.kernel.org
X-Gm-Message-State: AB4q+uFKunqvFtY0WNf9GuXrt5ABLZjDBAok19d/BpP8vyaaeEj2cL4t
	IIC1Z82lYn1aVePp/P1Vlyv0lel3LKYZ1Wd6Wb/ww4h4DI7J7e509q5qNqH2PqNXQwUfyhlkLbW
	Zrx7LtUejexKO/CWNEyiWkXsrOoAtN4tzaKguOKhu3xsxLaX2gZzDQeIcgrxICDPBbu3/KoheVR
	+2
X-Gm-Gg: AZFdTZexU/Dlvfel4+WsiyFPNUAfwhLevPGX9C5QpgfN7wLP+01lojyLMunTy1GrGE7
	40MfpVqJErb1wnobdD8A1dWawbe8ZmGGoVYoqs89/7Jm6WgfGJwy7mOO9VqVzEmr/s3cIkMVtlc
	kTceLeXVPb/zAvlc+eNbLJnxURkI+osFaCcrZ2Jbb44yXYP2heFvGEN04uA04zZXelSTJCDJsV2
	FVsJAVbltD2fOQzsogAR3V7dGUlgyVYu538NoymLTzQfg4GfGQVR+UB8clEmmhrE/68WhaXXJkZ
	e9dqopLDU8iPgsUlv4wkaBoC6bFe6NL5LXTQ/hRM1R+XTYTIMJEAF7jAr00rWr27uSltx5MdKUF
	ZYywjD0+1syK2/KWbvqMLcJ3h/imjsQ0sleHorwXVCTyxsDVDbG7ZtWcb1mwhSvg8nDKbBi+wzU
	bYyIChSsqN2+YRkaXEXsh+
X-Received: by 2002:a17:90b:2604:b0:3b5:9a2:c8ab with SMTP id 98e67ed59e1d1-3b8ea032813mr304880a91.67.1797070433185;
        Sat, 12 Dec 2026 02:13:53 -0800 (PST)
X-Received: by 2002:a17:90b:2604:b0:3b5:9a2:c8ab with SMTP id 98e67ed59e1d1-3b8ea032813mr304864a91.67.1797070432685;
        Sat, 12 Dec 2026 02:13:52 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm6415564a91.2.2026.12.12.02.13.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:13:52 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 15:43:21 +0530
Subject: [PATCH v5 4/5] arm64: dts: qcom: shikra-iqs-evk: Enable sound card
 support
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
Message-Id: <20261212-shikra_audio_dts-v5-4-169069ec1cd7@oss.qualcomm.com>
References: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
In-Reply-To: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797070410; l=4535;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=mQ66L4ie9rEHIh+rxd2DyMRK9AOE2f/qekEsxN0n9Ro=;
 b=+ZlVmHLbfEVvBCHaKlEO54Cd7tX7cj2/348H5R6Awa7T0oq//fnY2ISXHmXcGhsbtF5TPjbyT
 gC632T/QDzuAzXd8hS7WZECfg/dOWumVNbv3AQA7ZGWn+btlMpXlQuw
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfX2wDWt1OJGVLW
 JQ/fBpGS2D96qVJBTbugmyI+9gUqFRlLXd0nLgoZQ5JBC/4k5FfuVC4a2OAd7s2HQxiXhdo5Ke8
 mfDmwKA0tJIFAP93MMTxq3izbeCQGBf3qsl0ERlf8OMgJZTXEj2uYop9ySHbzhG22opCICUEAKy
 m3g8se+ddwp9p2MmoLJl2inqpPC2jw8UNj/m+XNhhtYoX9u6ZmgGliRq4NsbfxFBA6s+4OM2d/C
 bnw+yIaWHVcjgv6NuxOhR5HW364LzvPLwV0d/6ouStt1/UOZdlpc+3TzcgCZpmSUmVBP2yeg51D
 CbGdUa+7zgNpnf6mIq7GHve//gn9P7as4YFvfwy/7jGQxNYdQNLr1QhyV9vIGxV9J2pV/5D4ur0
 drAfvDyyA/YhssCoHgxpO1+LkieMtREJnC6cmLLJ+tStxlnni0MNUHu9cPccBZ4K7CC+K1SSPU2
 pEM24IT5am8i74p+zjw==
X-Proofpoint-GUID: Qhc-baWhorYp9x9Xiti9wvezLShJvqDe
X-Proofpoint-ORIG-GUID: Qhc-baWhorYp9x9Xiti9wvezLShJvqDe
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1d1e61 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=gAFAZ2oFMDLOpEcE9BkA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfX7zemt2+YqJFU
 vxTUzZ47yFd0LzHcl6lO3/2fwpqAt6kkdHapn05XvxXYWtu5wFTvn/eDd4FlOP6RinVSPbRbw5E
 v5cfFrfvF/NZjQQthxGpq55raJfueiA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120040

Enable the IQS EVK audio card using MAX98091 on I2S0 for primary
playback/capture and VA DMIC capture through q6apm backend links.

Add board clock and pinctrl states required for codec IRQ, external
mclk and digital mic routing.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Co-developed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts | 163 ++++++++++++++++++++++++++++
 1 file changed, 163 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts b/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
index 5df30ad8211f..a993ff7687fb 100644
--- a/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
@@ -23,6 +23,124 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	sound {
+		compatible = "qcom,shikra-iqs-sndcard";
+		model = "shikra-iqs-evk";
+
+		pinctrl-0 = <&i2s0_default>, <&ext_mclk2_active>;
+		pinctrl-names = "default";
+
+		audio-routing = "IN12", "Headset Mic12",
+				"Headset Mic12", "MICBIAS",
+				"IN34", "Headset Mic34",
+				"Headset Mic34", "MICBIAS",
+				"IN56", "Headset Mic56",
+				"Headset Mic56", "MICBIAS",
+				"DMICL", "Int Mic",
+				"Int Mic", "MICBIAS",
+				"Headphone", "HPL",
+				"Headphone", "HPR",
+				"Speaker", "SPKL",
+				"Speaker", "SPKR",
+				"VA DMIC0", "vdd-micb",
+				"VA DMIC1", "vdd-micb",
+				"VA DMIC2", "vdd-micb",
+				"VA DMIC3", "vdd-micb";
+
+		pri-i2s-playback-dai-link {
+			link-name = "Analog Playback";
+
+			codec {
+				sound-dai = <&max98091>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai AIF_MI2S_RX_0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		pri-i2s-capture-dai-link {
+			link-name = "Analog Capture";
+
+			codec {
+				sound-dai = <&max98091>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai AIF_MI2S_TX_0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		va-dmic-dai-link {
+			link-name = "VA DMIC Capture";
+
+			codec {
+				sound-dai = <&vamacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai VA_CODEC_DMA_TX_0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+	};
+};
+
+&gpr {
+	status = "okay";
+};
+
+&i2c3 {
+	status = "okay";
+
+	max98091: audio-codec@10 {
+		compatible = "maxim,max98091";
+		reg = <0x10>;
+
+		pinctrl-0 = <&max98091_default>;
+		pinctrl-names = "default";
+
+		interrupts-extended = <&tlmm 28 IRQ_TYPE_LEVEL_HIGH>;
+		clocks = <&q6prmcc LPASS_CLK_ID_MCLK_2 LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+		clock-names = "mclk";
+		assigned-clocks = <&q6prmcc LPASS_CLK_ID_MCLK_2 LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+		assigned-clock-rates = <12288000>;
+		#sound-dai-cells = <0>;
+	};
+};
+
+&q6apmbedai {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	dai@153 {
+		reg = <AIF_MI2S_RX_0>;
+		clocks = <&q6prmcc LPASS_CLK_ID_QAIF_IF0_IBIT LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+		clock-names = "bclk";
+	};
+};
+
+&q6apmbedai {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	dai@154 {
+		reg = <AIF_MI2S_TX_0>;
+		clocks = <&q6prmcc LPASS_CLK_ID_QAIF_IF0_IBIT LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+		clock-names = "bclk";
+	};
 };
 
 &remoteproc_cdsp {
@@ -89,3 +207,48 @@ &usb_2_hsphy {
 
 	status = "okay";
 };
+
+&tlmm {
+	dmic_eldo_en_default: dmic-eldo-default-active-state {
+		pins = "gpio71";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+		output-high;
+	};
+
+	ext_mclk2_active: ext-mclk2-state {
+		pins = "gpio110";
+		function = "ext_mclk";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	i2s0_default: i2s0-default-active-state {
+		pins = "gpio105", "gpio106", "gpio107", "gpio108", "gpio109";
+		function = "i2s0";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	max98091_default: max98091-default-state {
+		pins = "gpio28";
+		function = "gpio";
+		bias-pull-up;
+	};
+};
+
+&vamacro {
+	clocks = <&q6prmcc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&q6prmcc LPASS_CLK_ID_TX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+	clock-names = "mclk",
+		      "npl";
+
+	pinctrl-0 = <&dmic01_default>, <&dmic23_default>, <&dmic_eldo_en_default>;
+	pinctrl-names = "default";
+
+	qcom,dmic-sample-rate = <4800000>;
+
+	status = "okay";
+};
+

-- 
2.34.1

