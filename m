Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660660;
	b=MGxT3nJxSDRQW9IKBQOHKSwggevVQhOeTZcn71cGKxD+3KjxEcoQXDnlKWrRdYX5niIe
	 cgGpT0wRK1ATtxI4W2CJp0+U0KoJf0Ayi50SID6BKBirlB9h88H6Zuq1qn4pe+CPGNABp
	 KHTQdwpEleKcBNzH8sakOobfSLERS51A/mMZ/bICqFNYDw5o71YkQPFAi+hCJ4r6su5n1
	 xAUEQ0p2PQcG6cnfZijRsPtcayzSaaGO87EwxtqRTR8w0BkP9JHr5R0ApI0NpcDOssz0P
	 M8CxiO00k5FILUIdk1HhB2ZIeweIE11hGBq8GZxxKnzO8Pux0AIhXdOh47n025JAS0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=YIyikMJtWIbv1uDdm6sem+VTJEXyoRxxPUznRKBJBBU=;
	b=yz35josfeOrZnp2biaTPARMKHjFE2s/cKFeca8h1//uAlQfw42qZR/6Bd6VZR+rjArrR
	 UKmPFNDrOqPGy0Zgad4tm+c4V31bae4EGxUyyEBcSiO0GCoNpX6oKZaq1dM9gRvLOxkbK
	 j356BvZnOyu1VsiIticyA8Y4iEuMaWUguYuS7Ty80mofLE9RmZ+XD9d1fzrgKE2sd3moh
	 VXu/YSL5aZoOxV3TH7O5NGpPu5tvTIOmkXUmHl5ShJjbx3LtzDLFPGFiZpJAoklsHXwPo
	 LQSfds33GlpmN08STHXklzwTkjhuDhQXpdxFfborBryOFTPIzEnwccV5u+bga3xGlKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KlB46VU3;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F7D9606A321
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 16:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F7D9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KlB46VU3
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5235be7be9so516998766b.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 08:24:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660659; x=1797265459; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YIyikMJtWIbv1uDdm6sem+VTJEXyoRxxPUznRKBJBBU=;
        b=KlB46VU3itZ4Hr+aj2inlT0I40mOgZczPMm4c0noFj5Tfmmb7XzEjL3GTajxb76CRn
         SPtd1NsMMhXM/mTi4x6weyl0i0SIDjivbTxNcb4gmDJNRqh0Y84WBGSEaI+sPnBbyk1L
         soui+8axlKna4RwWB4EcITS5lQnDsD85n4COIOEhZC/KHHXcXKYginxHKR0jhM51P4nb
         zyg2+db1cHuvVVf2SaT0ri/hBNVIXCFJNcWdiWYtjcidl8qZsN61molBECNAkRv3G2/U
         /cLC7Xu7Vz/gHCa7pkzN0YepFX0X3SSFDIhYtgIGva8UkacGV2k+HTA5sMO8g2hHXyJu
         uGbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660659; x=1797265459;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YIyikMJtWIbv1uDdm6sem+VTJEXyoRxxPUznRKBJBBU=;
        b=EQHwh+DYWJCFrU409b41H8H2ST35VSWOpKh+JD8kExYwpmx7Pqh9HmfTOk9viuIFeI
         X5iCpar1OvWm5+jAkbjS/z0FQbjkITIGI/rPVKWz8BBoJ0hVyzXcAHpX7f3d01qqFZ+n
         8bxntNuuEl1omUz+LE+KIBwyGQ2XfkX6dn62Zhzrxyht2/C64TdHBd7JVhTIeJOdME8A
         6J75/Bx/NZxRLpX2JZu+WxzkTI/7Xa46KOUFh+xu3BxuYBQuTWCodRS3q1VrDebihvyW
         naflFLkeAYfN1GsONeCw+gaRDOgDLOmkwGarhHKtWd6cPXegSVQpMjxJ6LgIFRQOkx0k
         luhw==
X-Gm-Message-State: APuU4Z+Lo9mvTkdXZzzi9NAQ5lP/BrIsR34RTdYTSMcskWXPejAT/uRr
	/AnhfnnkfoXQ4tz8LjhM3jZs5kvFRWs76wUYsZ+05N4NQ914+xdnOTYt
X-Gm-Gg: AZFdTZc4sAL3i9IkAy1kQK6bKeaPykigKvNR792VI/MUFkAesdYN0MBQGAEeIlQQdl+
	UTRmci/89kTgOlYe9wFzJ0WN7oB/P82QPVgeaoGI0LMu863V4QW0dwMPUgUZG1mauIRk08KNE6X
	GF3WhlayLYCfWRLZYcJ+6JG7oaeDP1UCJ60JJXoTS7T+sCzSgwqy1QMWoKN02gSCSYJA+W6Tzff
	ZC/8PkeCIdmHRwsKGyqY0MsTxf2mKdRg51EPDqw6Q92VyGjkJHxE/UVJQY3zU6ZSbCg6NQVB53S
	q9xvK1l8ZAcT48mymexOIJcwAw/cHA8jvryRYJFrrd7+kX2S9iRqeOkSkhkcx8+5Nx9kMQrEEc8
	X6FpfHhhPw+kXEy+PLZYEmwEU1hOEHmFpQkCmQWuhUlkjMpuXcg2M3vJQelo2ADX17dxkofCKaC
	BCbj6ABbC9slv48JAiceAXrP9w/todXMM3lQO1UD0hsUozeENt6WfPTLO/B0APS+fMYE8IPqkzz
	SdcwZ//WXV6d4kqAivHM255qgjHdycSVfR4UHkhYn6IlUMxHbdtSkRNzq+gUif/4rzNAHuBED10
	KAxNuBZHt1aZUDVFBZKnXDmXR9S7
X-Received: by 2002:a17:907:3c8d:b0:c55:73fa:c750 with SMTP id a640c23a62f3a-c5573fac7f2mr15327066b.8.1796660658539;
        Mon, 07 Dec 2026 08:24:18 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ffe1bsm433255866b.50.2026.12.07.08.24.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:24:18 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Mon, 07 Dec 2026 18:24:17 +0200
Subject: [PATCH v2] arm64: dts: qcom: sm7125-samsung: enable remoteprocs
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
Message-Id: <20261207-sm7125-samsung-remoteprocs-v2-1-ee67548c1880@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NwQ6CMBAFf4Xs2Zq2QEFP/ofhUMsKNbYlXSAaw
 r9bMF49vUzyMrMAYbRIcM4WiDhbssEnkIcMTK99h8y2iUFyqYTkJSNXCZlGO5p8xyK6MOIQgyE
 mNK9OypQcVQFJMES829cuvzZfpun2QDNuxu3RWxpDfO/1WWy/X0j9C82CCcbzusayqHM07aVz2
 j6PJjho1nX9AEF6sBjWAAAA
X-Change-ID: 20261205-sm7125-samsung-remoteprocs-1a0796c50e64
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>
X-Mailer: b4 0.15.2

Enable ADSP, IPA, MPSS remoteproc and Venus video codec nodes for
Samsung Galaxy A52 and A72, and list firmwares needed for them.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
List firmware files needed for ADSP, MPSS, IPA firmwares, as well as
reserved memory in the common tree, and enable remoteprocs and Venus
video decoder in Samsung Galaxy A52 and A72.

These devices also include a compute DSP, however, it is not yet
supported in SC7180 (and therefore SM7125) upstream. Once support is
added, CDSP can be enabled.

Hexagonrpcd functionality requires "qcom,non-secure-domain" property
defined for ADSP fastrpc channel, it is currently missing in SC7180.
Other than that, all remoteprocs launch successfully.
---
Changes in v2:
- Mentioned enabling Venus in the commit message (sashiko)
- Added "qcom,gsi-loader" to IPA node (sashiko)
- Converted the vendor name in firmware paths to lowercase
- Link to v1: https://patch.msgid.link/20261206-sm7125-samsung-remoteprocs-v1-1-0388e5483ecd@gmail.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
---
 arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   | 22 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   | 22 ++++++++++++++++++++++
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi | 10 ++++++++++
 3 files changed, 54 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
index ecba5be8164e..48c3065a6b1e 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
@@ -15,6 +15,28 @@ / {
 	qcom,board-id = <0x22 0x6>;
 };
 
+&ipa {
+	firmware-name = "qcom/sm7125/samsung/a52q/ipa_fws.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/sm7125/samsung/a52q/adsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_mpss {
+	firmware-name = "qcom/sm7125/samsung/a52q/modem.mbn";
+
+	status = "okay";
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf4f00000 0x0 0x202000>;
 };
+
+&venus {
+	firmware-name = "qcom/sm7125/samsung/a52q/venus.mbn";
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
index f18d03de1585..3e23f8005aab 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
@@ -15,6 +15,28 @@ / {
 	qcom,board-id = <0x22 0x5>;
 };
 
+&ipa {
+	firmware-name = "qcom/sm7125/samsung/a72q/ipa_fws.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/sm7125/samsung/a72q/adsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_mpss {
+	firmware-name = "qcom/sm7125/samsung/a72q/modem.mbn";
+
+	status = "okay";
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf3700000 0x0 0x202000>;
 };
+
+&venus {
+	firmware-name = "qcom/sm7125/samsung/a72q/venus.mbn";
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
index 59ef4921f31e..7daaf9903695 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
@@ -379,6 +379,12 @@ &dispcc {
 	status = "disabled";
 };
 
+&ipa {
+	memory-region = <&ipa_fw_mem>;
+
+	qcom,gsi-loader = "self";
+};
+
 &pm6150l_gpios {
 	key_vol_up_default: key-vol-up-default-state {
 		pins = "gpio8";
@@ -421,6 +427,10 @@ &qfprom {
 	vcc-supply = <&vreg_l11a_1p8>;
 };
 
+&remoteproc_adsp {
+	memory-region = <&adsp_mem>;
+};
+
 &sdhc_2 {
 	vmmc-supply = <&vreg_l9c_2p95>;
 	vqmmc-supply = <&vreg_l6c_3p0>;

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261205-sm7125-samsung-remoteprocs-1a0796c50e64

Best regards,
--  
Erikas Bitovtas <erikas99876@gmail.com>

