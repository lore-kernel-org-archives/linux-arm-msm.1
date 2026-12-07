Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633289;
	b=OvkALsdhnrgFzcynPHPcBGIL06kjvH+2GjuvQyZSQSRQtgQ0kgjXHBfaKY/Z9b14rWBz
	 h7CubnGcYXxyqbkrapzmc+SPSNjqHoVSblFYIPZ9VYAjTcY2S2a/ckX9Zi9qxygy+3hhT
	 1ty5LEGeBXXs+GRo1VTprKhhhRc54L1idbhWbyvt2DbBU23jGmDN93mknidY38GNiN4We
	 nxy3aVn2YNda7xjIfbSxnpe0D69tLGPdEOo/dAEP7vgt1slrIKRkzJwqZivCoxk5OdmGR
	 HhO1OnBy1wXbSMr5NxRDkgD6aSc7rZOEfx9DcjkFIuaWqmk4A/cV7Tj/gTHz/MBhVMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hoiMpkpAdrWzxwHrTboi/HenTwVwZGF2Y/iCGTrZZ9g=;
	b=uAT9e5l0zbxT3dSBXVep+8Q63LZs3KwI6bLcBCRKJX9/SzZ2bsttQvMoYhbq6j9e4atf
	 4eAqzCugbV83b14oaKkC/V/7lPXCGMQV8urMfmFIDmkSMXOQ5Dpjhsx/DpWM8DsQOS0Gm
	 bGiH8O1MVB+9aLJzBI25jBo6I0UORynAgy9Ml8DKMGvvTw55EBtrQ+fXGKhTYIWaKmCa0
	 UowW6HA7gYeBiqbnwIhcTgKS3VkRl5brGyq0K6Q18dHgejQuKB18THT5SdJ4xcBPyHItn
	 dHeEGiUUyypIlm/C67slh2ehvvFTBLccqaMohNtIy2+4mMqf8NHA/cr59yMWamScGSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=af3EDdSc;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B65ED606A330
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 08:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B65ED606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=af3EDdSc
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so3286338a12.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 00:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796633286; x=1797238086; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hoiMpkpAdrWzxwHrTboi/HenTwVwZGF2Y/iCGTrZZ9g=;
        b=af3EDdScy171PJA+AX7z4xbDR/wK521VqTFxlHBUD9BKTXJ+XaKUGPzERX8fzkkFWv
         ci6Y5oM8kmEVMl7TJnowsGRl3RydILUJ5RGRG9kRzKRgN39Z1qEyz+wM50LAF1sdlDjN
         K0/ZFJoDe/Mqh+gkCPRMkAUb9/EfA0/wPzpI1nzWBcZcV1bTwioBb2qp1FoKyVVA549I
         zxyL09/hVwJWBIvT8t6WSTOdkwC2E+DMhKf5gW0E0Lj5ETCKyFtuZlsnbIexxValUPSR
         C0E6/pD55HpPV0SDa3B91RSTPcMDDHp+MgTzVBEjU8MUQEoVJ/ZHv8al76/F23mI/Ys1
         R+kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633286; x=1797238086;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hoiMpkpAdrWzxwHrTboi/HenTwVwZGF2Y/iCGTrZZ9g=;
        b=jyJbHtf4H15zGByhwA3h3AtwzGqrsTxoiLQ5k37p6iUp61C7rBcYvrQnZEoud3O7PQ
         6FzkV8ePlFhkGuEFPtqAoChkNqLw1vhgGEs/8jbZMNZBtJmtP4nlGH8OWU054Vp+C1/0
         sxhd0JOQLfLF/WtD1UphJZONFGgDhG0Ho3++7M8drYA5evx+ICngVauvJDLy6kW08W7K
         olTTCgk0+/ntU1ukdFW2trRK2TU3O9WdBJsaypXSVVaCvU57mWt+Q8CY5Ho2sAhVJm/L
         //2U9wBNQ38Gw7qoZepIaFK5ENkcPID5YecKw+OfL7AFgLK/czTrEpCEU4auIbiPXDnN
         itEA==
X-Forwarded-Encrypted: i=1; AL+hErFW7WJ0beQbSIPSG2dVJpw0+u7vcEv+sAG/xuagDQX+ZAYWg/qfMfpB1+eDsei8s6mdF1bcvkxJ07MH44DD@vger.kernel.org
X-Gm-Message-State: APuU4Z9MIZd2pIhMfIuT64Uy73o7JKal2567bRRJPK/nM+lN78olEULS
	4d0bQVfspbhxxeHhPgRcXfkYbKouoCVt2EeZYMvHEljEg5CSVnz1Pj67dCFMGE/3M/k=
X-Gm-Gg: AZFdTZfn6lr1008g832ZZuI69FGBRGoxVysscpzZKZB1K9vK0wsqfFGRrI2gYQ/dqb3
	7TmqqCny3aaPfrD2Qx/RC+4NJ+Cc8H8BfvMEOduNVBrLzASOLAiixHPDffcYPNqKYhB7yOo0Qbr
	zP9eB34/XLjWYN5yW1FCMCECmdQsvDY+A4jpG0cWcI3Nu6chQ0v3OTonKOmVx72lsfjsnnL9NbZ
	1ZCK4NABN+Y2Qv7QDiYeAIGcE5Sm64FWr2+8JEB/GG+KPUxeKLeVkubzULcd3ebH3nrd2Bloz4b
	R54sQJUGOHgESyovzjdACOhfybXqGFO+7iCa80UE/yRz8qzWpXvHbweydyF4ShtqUHp9vy49xbZ
	WlmGlrMR1lnxe5slWVgsr8Xrchvy01Y/g5DXkhyVcxFuXQ9MBKUPqiz3xAU0QIPs9LQKlsWPO66
	/BXXSMalVgCW/qCtVA+mOJC4pJfO288+Tn4hzyJUE7ZAoTN+TtZaUjPxvCi/vhveSXGpok32ChF
	1Wu0q1FrAsFuYly2RU35CGzsJzuw7CKoYFi8mIQ0DO0nxsKZPLVkNVe9vPQO+2LOgOp4K+4QywN
	9IZa7i7+lZOXImPB3zp8SKNpbbSLOkzN3UD4dnoR7DKfriBMoXJpDc3q8SfUorjZ1NMXCge8l/4
	+Tm9AssE=
X-Received: by 2002:a17:906:9f87:b0:c49:cdc8:10cf with SMTP id a640c23a62f3a-c52624bf94bmr556351066b.40.1796633286148;
        Mon, 07 Dec 2026 00:48:06 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42fe31sm402940666b.60.2026.12.07.00.48.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:48:05 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Mon, 07 Dec 2026 09:48:02 +0100
Subject: [PATCH v2] arm64: dts: qcom: kodiak: Elite-ify LPASS macros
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
Message-Id: <20261207-kodiak-elite-macros-v2-1-88f61106b11c@fairphone.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32OwQ6CMBBEf4Xs2TVtBTSe/A/joZStrArFthIM4
 d8t6NnjJDPvzQSBPFOAYzaBp4EDuy4FtcnANLq7EnKdMiihSlEohXdXs74jPTgSttp4F9DmVBh
 5KGy505CWvSfL40o9X745vKobmbigfg1Pz1fSxW8NKh0IjWtbjsesozHiopRK5LAgGg7R+ff6c
 5Dr4u+lQaLE/LAvS6mNVHtxspp937iOtskCl3meP3/H8nX9AAAA
X-Change-ID: 20260522-kodiak-elite-macros-f4e5c185f63a
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796633285; l=8020;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=kU01QVW722+eql2W8FKUUW4qomu7YpkS3WCrsC3+pOA=;
 b=GyMJbB0BwDuy+Xf31NJNq5GjnqYK64QX+yJjhMLkzEuMyqX+ARP/OisG1FrKunDPe3ZFTwLY+
 ipwii+ju7uWD6zxE6Y4yDhDOQnIuJle6mcMf0ejKF0i+jXl2fCE1qwv
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Due to initial kodiak/sc7280 bringup being done for Chrome platforms,
some Chrome-specific bits still remain in kodiak.dtsi, like the clocks
and power-domains for the LPASS RX/TX/WSA/VA macros.

Move them to sc7280-chrome-common.dtsi and put Elite (q6afecc)
equivalents in its place. The qcs6490-audioreach.dtsi file can also drop
deletion of power-domains properties then.

This follows previous commits moving Chrome-specific configuration to
the correct file, leaving kodiak.dtsi for Elite and
qcs6490-audioreach.dtsi for AudioReach.

No functional change intended. The clock-output-names property will now
exist for both Chrome and AudioReach devices but this shouldn't have any
relevant effect. And WSA macro clocks weren't added to Chrome because I
don't believe this would've ever worked given it already referenced
q6afecc and the nodes were originally added during AudioReach bringup.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Changes in v2:
- Rebase on linux-next
- Link to v1: https://patch.msgid.link/20260522-kodiak-elite-macros-v1-1-487661ac1270@fairphone.com
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi               | 48 +++++++++++++---------
 arch/arm64/boot/dts/qcom/qcs6490-audioreach.dtsi   |  6 ---
 arch/arm64/boot/dts/qcom/sc7280-chrome-common.dtsi | 38 +++++++++++++++++
 3 files changed, 67 insertions(+), 25 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 10e9a5279ed6..0372e65d3481 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -2712,14 +2712,18 @@ lpass_rx_macro: codec@3200000 {
 			pinctrl-names = "default";
 			pinctrl-0 = <&lpass_rx_swr_clk>, <&lpass_rx_swr_data>;
 
-			clocks = <&lpass_aon LPASS_AON_CC_TX_MCLK_CLK>,
-				 <&lpass_aon LPASS_AON_CC_TX_MCLK_2X_CLK>,
+			clocks = <&q6afecc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_CLK_ID_TX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 				 <&lpass_va_macro>;
-			clock-names = "mclk", "npl", "fsgen";
+			clock-names = "mclk",
+				      "npl",
+				      "macro",
+				      "dcodec",
+				      "fsgen";
 
-			power-domains = <&lpass_hm LPASS_CORE_CC_LPASS_CORE_HM_GDSC>,
-					<&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
-			power-domain-names = "macro", "dcodec";
+			clock-output-names = "mclk";
 
 			#clock-cells = <0>;
 			#sound-dai-cells = <1>;
@@ -2765,14 +2769,18 @@ lpass_tx_macro: codec@3220000 {
 			pinctrl-names = "default";
 			pinctrl-0 = <&lpass_tx_swr_clk>, <&lpass_tx_swr_data>;
 
-			clocks = <&lpass_aon LPASS_AON_CC_TX_MCLK_CLK>,
-				 <&lpass_aon LPASS_AON_CC_TX_MCLK_2X_CLK>,
+			clocks = <&q6afecc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_CLK_ID_TX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 				 <&lpass_va_macro>;
-			clock-names = "mclk", "npl", "fsgen";
+			clock-names = "mclk",
+				      "npl",
+				      "macro",
+				      "dcodec",
+				      "fsgen";
 
-			power-domains = <&lpass_hm LPASS_CORE_CC_LPASS_CORE_HM_GDSC>,
-					<&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
-			power-domain-names = "macro", "dcodec";
+			clock-output-names = "mclk";
 
 			#clock-cells = <0>;
 			#sound-dai-cells = <1>;
@@ -2816,8 +2824,8 @@ lpass_wsa_macro: codec@3240000 {
 			compatible = "qcom,sc7280-lpass-wsa-macro";
 			reg = <0x0 0x03240000 0x0 0x1000>;
 
-			clocks = <&lpass_aon LPASS_AON_CC_TX_MCLK_CLK>,
-				 <&lpass_aon LPASS_AON_CC_TX_MCLK_2X_CLK>,
+			clocks = <&q6afecc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_CLK_ID_TX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 				 <&q6afecc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 				 <&q6afecc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 				 <&lpass_va_macro>;
@@ -2889,12 +2897,14 @@ lpass_va_macro: codec@3370000 {
 			compatible = "qcom,sc7280-lpass-va-macro";
 			reg = <0 0x03370000 0 0x1000>;
 
-			clocks = <&lpass_aon LPASS_AON_CC_TX_MCLK_CLK>;
-			clock-names = "mclk";
+			clocks = <&q6afecc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+			clock-names = "mclk",
+				      "macro",
+				      "dcodec";
 
-			power-domains = <&lpass_hm LPASS_CORE_CC_LPASS_CORE_HM_GDSC>,
-					<&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
-			power-domain-names = "macro", "dcodec";
+			clock-output-names = "fsgen";
 
 			#clock-cells = <0>;
 			#sound-dai-cells = <1>;
diff --git a/arch/arm64/boot/dts/qcom/qcs6490-audioreach.dtsi b/arch/arm64/boot/dts/qcom/qcs6490-audioreach.dtsi
index c1867711298b..037a5f6c030a 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-audioreach.dtsi
+++ b/arch/arm64/boot/dts/qcom/qcs6490-audioreach.dtsi
@@ -11,8 +11,6 @@
 #include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
 
 &lpass_rx_macro {
-	/delete-property/ power-domains;
-	/delete-property/ power-domain-names;
 	clocks = <&q6prmcc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 		 <&q6prmcc LPASS_CLK_ID_TX_CORE_NPL_MCLK  LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 		 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
@@ -33,8 +31,6 @@ &lpass_tlmm {
 };
 
 &lpass_tx_macro {
-	/delete-property/ power-domains;
-	/delete-property/ power-domain-names;
 	clocks = <&q6prmcc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 		 <&q6prmcc LPASS_CLK_ID_TX_CORE_NPL_MCLK  LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 		 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
@@ -48,8 +44,6 @@ &lpass_tx_macro {
 };
 
 &lpass_va_macro {
-	/delete-property/ power-domains;
-	/delete-property/ power-domain-names;
 	clocks = <&q6prmcc LPASS_CLK_ID_VA_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 		 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 		 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
diff --git a/arch/arm64/boot/dts/qcom/sc7280-chrome-common.dtsi b/arch/arm64/boot/dts/qcom/sc7280-chrome-common.dtsi
index debf62baec9b..5b25501484fa 100644
--- a/arch/arm64/boot/dts/qcom/sc7280-chrome-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7280-chrome-common.dtsi
@@ -67,11 +67,49 @@ &lpass_hm {
 	status = "okay";
 };
 
+&lpass_rx_macro {
+	power-domains = <&lpass_hm LPASS_CORE_CC_LPASS_CORE_HM_GDSC>,
+			<&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
+	power-domain-names = "macro",
+			     "dcodec";
+
+	clocks = <&lpass_aon LPASS_AON_CC_TX_MCLK_CLK>,
+		 <&lpass_aon LPASS_AON_CC_TX_MCLK_2X_CLK>,
+		 <&lpass_va_macro>;
+	clock-names = "mclk",
+		      "npl",
+		      "fsgen";
+};
+
 &lpass_tlmm {
 	/delete-property/ clocks;
 	/delete-property/ clock-names;
 };
 
+&lpass_tx_macro {
+	clocks = <&lpass_aon LPASS_AON_CC_TX_MCLK_CLK>,
+		 <&lpass_aon LPASS_AON_CC_TX_MCLK_2X_CLK>,
+		 <&lpass_va_macro>;
+	clock-names = "mclk",
+		      "npl",
+		      "fsgen";
+
+	power-domains = <&lpass_hm LPASS_CORE_CC_LPASS_CORE_HM_GDSC>,
+			<&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
+	power-domain-names = "macro",
+			     "dcodec";
+};
+
+&lpass_va_macro {
+	clocks = <&lpass_aon LPASS_AON_CC_TX_MCLK_CLK>;
+	clock-names = "mclk";
+
+	power-domains = <&lpass_hm LPASS_CORE_CC_LPASS_CORE_HM_GDSC>,
+			<&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
+	power-domain-names = "macro",
+			     "dcodec";
+};
+
 &lpasscc {
 	status = "okay";
 };

---
base-commit: 43e43ba26bd6085bf63c91fb6ea07fb4195b43ce
change-id: 20260522-kodiak-elite-macros-f4e5c185f63a

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

