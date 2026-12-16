Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380824;
	b=WHO2bFFLbjsgb4vgVkXmLPSmXprTWGEdkf1l/0ocC/LE7fmCrvjS/WolN857uQTfZqVn
	 UH2gWZMssDO8TDAIIqfMPJROi/4lKCIkuDJ0FjZ0q5W+xH78nmdLUDvPam6CmxUqa65Ii
	 7eo58o0kMneWitvi5rzeDL5dH/toc6pH7g8ZsB5o+k3qVF7iVsQ98/w7fPUKCIC/Q08Qv
	 V7Fh9PsTsvi3x3zT9WM6wWA7UD4nOIDzjWoxm62LbWGkIPN9Q6qC8rlIgX/zW8yME2vxf
	 Rvl9Hkg3o/aaTJVNqJWgub1n78N4pMTPEzMN+rKxz56fXlzA5eU3LFaxO6wuackJ3sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZHPed4C9y0jY7qBOcsm+e+kjcujK0pyTqz5Lk6y7V7o=;
	b=CKf+C6zkbE4cnkkh/v9Zd5WA/vsIaVcIl30Bc2UjI+K2x9/e2UCRlRwukE6AecRhOGGG
	 x2Gv10yvT7ti3bl+G8mWhx3V6NBK9pXWCzfmdJMVrxCcR/4QMRo8GFWUZxTXxULoT5jFT
	 xOLSRl1ACzv6Z0ZOKCnRj0pXw9+78UqeKmpTqc/Dr7a9cG6DAuXXIV3itnuZRGFQG8Dbt
	 ua1MrR5Y12ZTfrEcPLJNSgfltn7Q6drYTPewEIu0JOJ/pMh95YqmWWQvXb7YQlVpxFFvF
	 miTkVC3dcdc3e/aHoyCB9svabYLAScgHDIo6FmTLL5nFeI42cafHf3W+L+fiG9SBG7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="P/aOAGIU";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ghqqPwVk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A960606A322
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A960606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P/aOAGIU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ghqqPwVk
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLH9Iw109430
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:27:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZHPed4C9y0jY7qBOcsm+e+kjcujK0pyTqz5Lk6y7V7o=; b=P/aOAGIU3zEZYDJd
	R2FwGtBnC1NtzA/8OzXAeXtkazGMuwFXAPWJ3ov6MR3864YgzGpSttPBgtII1dT7
	lw7SVccKz0ELF23ZTVWz/hnEqg11m7ws4yGCOnHcV5locnvqhUkdMX/v1v/YNj3q
	kyoTeqJ8StU17VnhOZguEHdPvUj4A3nABGgGrz5+lQLmRn0p4AD41eWkPEOZAwPR
	0Pig+KQf3tE7zLjnJTXv95wVPfVk9J5vo9eLw3HeQ+MOFOklHJ26wf7GzCHbJ6BF
	ag5Lx1dLzFwL+7eJeOuGVgBTrZHQstOiaSfhOIHF0aXPOgmjpM49+/PdJrqeKrEi
	vZNLfw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e3y3p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:27:02 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55fc89a25dcso32665071cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380821; x=1797985621; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZHPed4C9y0jY7qBOcsm+e+kjcujK0pyTqz5Lk6y7V7o=;
        b=ghqqPwVkbVoI17GqOOa739BX26obqeiCxOyCKX/a1u2PuPQJcgi9ccPO0I9OZh16fX
         Pg/0a1r7CiFnYHO2znNOiNuGX7WaggkNx/m+G4crUFYyCkOUlcmbNZFcBJHCu8BMqq8E
         GYC1/6M7q4sIHfu9dCkvWKBXNbtH3ZBPIASd5efaGC8eZrnybmLAYPdWsoxk0ElgdIdr
         OdtekK7faRWXgs5zWujNF5tJppPJv+2lYmKzcp5q1OU9Y2ji41/QJYE9xrtFNCzp/gK9
         CnYdbTdAEMCf6K8hxmEfG788TLTO364ylhGmuJ64/I9qp+XR9dFK6qNFuvCrcoQQCO9o
         MgaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380821; x=1797985621;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZHPed4C9y0jY7qBOcsm+e+kjcujK0pyTqz5Lk6y7V7o=;
        b=lWFetn53KoNRozu3R0SolZCdIEr9WTw668fCK4n4wBp1pFRdLAUDo72uoYo7Dq0hSh
         hkaLovEwyUgb0DTgYFf5R4WZY/R6QFpW1SvUeZzP/mbPktAIATCW6UgzT1a/HLywSpoW
         JcI0D7AalCNuE+8rXJVAJaTwQkS7Li5mEcU+psDV17kTJXltuf7884hcPuUWMOrKn9A5
         kwJ+pAzL1FQYLf6SO102wkdB0+N1FiG/pioaoLRMPiWCcKTttOdRhbA1Uysu8Khml0LS
         XY8wILoXkCQJqnZ96zidy0RvJVwqwAMAvhwmgwiIVPW0leIKwb+s847uOPN9VWRQcZVu
         C+ag==
X-Gm-Message-State: AB4q+uFgQnnGJ8N/Ix0PfGTdBZaqt7se1PLeC1IHnbrJX3xv99ncAT3p
	cyr+ta5awcAdWblntLUdgbdmRPELBfYof7rdV8wX6r5BNUAOIcbdcnP22ZKEGySf7hFuEWiooBA
	jlGE1jHslBrzOllyZbxw5vZ0PE2wFgbCmLWwHHCQiixgMuQ6JhMdWLMnrXooZ5cjdzDtG
X-Gm-Gg: AZFdTZdM9puzAZ1mN+rDUyzwvZwovF4KrnChbnkihHxMl/zskvXzReA9jqWS4efRRrk
	r4h0EhVw6VWv8RYEz8//vjNPD3tisJGw2MFHXLizaf13v/7eM0mpgk7xj1yT7bjf8bihGBwbHHQ
	DE2YlXW6n2USpYhRQYpwQZ8efEXgcDjmHVmBy9NufqE4cGPTOz6LcjWQs3UJS8ih/t8wELYgqUj
	bgbCJxX6xvVA5qfpLCgvOY67P15I5ZrE0EB6SETlgi8bNuLCuQNQqIF733EvynRa6EoUfMdiB+B
	Ojf/pWVMA4zqmCyQtXCkGC5fQzAmQvLPjjy3ruRhtonTiR3g2boJIseHk5w19hJE+RDqJxvZsdf
	NYrGY6A1uccKbIVkHRTP2y085Ij50rj7CYXpAK+HmWdbN0KbCXagf1pCwGC1hHMfeIy3Cq4QALc
	dsU0CxIamsjNv9M9u0Zn+zQe/vDqfKbvC77wBl+vDz4u4eyiudcuKcEB+Dkka/uhPmLd2kJFk+
X-Received: by 2002:a05:622a:1a8f:b0:55e:2ea8:7d9a with SMTP id d75a77b69052e-5603fddd50bmr7238051cf.17.1797380821341;
        Tue, 15 Dec 2026 16:27:01 -0800 (PST)
X-Received: by 2002:a05:622a:1a8f:b0:55e:2ea8:7d9a with SMTP id d75a77b69052e-5603fddd50bmr7237721cf.17.1797380820733;
        Tue, 15 Dec 2026 16:27:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:58 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:25 +0200
Subject: [PATCH v3 18/18] ARM: dts: qcom: apq8074-dragonboard: enable the
 USB3 host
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
Message-Id: <20261216-msm8974-usb3-v3-18-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4971;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2GWC5/RQnQSXRZCW0xkBkL3WIc50vqdRmoK1chHz8z8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdquLWjxQQLJCC5XnPcPKQlon8gUipFNAyYUC
 9fPlVU9ZLWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHargAKCRCLPIo+Aiko
 1Yh8B/4kZrc57ercrWE6ldwOND0YuEbR83PPYvIXvyJ96Sk/hdvIkjAxRJQ/1cKa5O61ejVhUfy
 VoePBOc3mJeRvTyshrfRGkkH9vi9YUXTE3bxJP+UwMlnoNZfFWT0FHyDsPIzrMfrmHiNv7kVRPj
 ++b9G49VYsm/KrpK/jC1C0aFhwdR6yTMThY19Gh5JGUEnSqDQZ+pc2U3R/oPp1AoBmKac1bJgHP
 M8XBgS4c1k65dCS3ZUsvzB6kEPclf5lJMa3iNZTGeTT86dT2KErACbkdyGoqKqZWTWJJTy5ibSP
 0KtjGM4Nitk2kCNXoAUyr2+j/emROM2zGzDb4JRwEC/5oCwJ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX4DvwVCtg/6wA
 VwDmk1qjjNVd0y4Atq90dTc9FGVlD215T3fLv2PBp2tsz8S+Xa28kv1UeeVuHewq1XVtkNshuf2
 Bp8Qfaso09nU5opDVpugmxigkq2TPGQ=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21dad6 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=LsSa0ZnYZ5vObuzexS0A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: Q2q6AYX4X6GyPg7dbZiWf9h8dlfkvWRl
X-Proofpoint-GUID: Q2q6AYX4X6GyPg7dbZiWf9h8dlfkvWRl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX1Q4/1WqwGTyc
 ZzrPfu0ZoQjROqFzJYIUB5DwgM5tJ+1JqLJ/A7tz7eqz5vm0Opr09lgNRnjK05VgOZIr09qu6yG
 ANmRA3tIaYWhgJvJFbm7yEwzBLMZR75xdVI4jZEfM0MWAVgrY48JIXuwHfvF3rxWiD3ApK+XoBf
 of120u7iB+MXnSYSk4yJbxaZNrZA84LK3cDi0CSV0v2gwlB01Zla75cyFVdc2w8c6cuzhcmXzJc
 ay0gcw09hWyTE548Ry1YlPMdfS1MV2eZshURV2y9klVvz01ip4y5gqqaPkBAHeR32875wPC9I67
 nrTL1oxzclJy6YFWE6IasOmrA+aMea0j/3CS9jf5Jl69XAU16CKLQ1GNncuxlqBUQm+SPzWnqOV
 V346KSjgEFsFlZGjj5wVTugc3a/cFQ2cZL9YGgcnwQeE/C2wGMSgrKDiGRHIB0xHWLfnUa2Y+em
 lK2bAurjLqGkxp4HOVg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The USB3 port of the dragonboard drives the onboard TUSB8040A hub with
the AX88179 GbE controller and the PL2775 USB-SATA bridge behind it,
but the controller is disabled and nothing describes the devices, so
their reset lines float and their supplies are unmanaged.

Enable the DWC3 controller in host mode together with both of its
PHYs, powered from the PM8941 L6 and L24 rails, and describe the
onboard chain as device nodes under the controller: the TUSB8040A hub
pair (with the EEPROM-programmed 0451:8041/0451:8043 IDs this board
reports), the AX88179 on the DN2 port and the PL2775 on the DN0 port,
each with its PM8941 reset GPIO, all powered from the always-on 3.3V
carrier board rail, modeled as a fixed regulator. Both devices are
SuperSpeed ones, so they are placed under the SuperSpeed half of the
hub, where they enumerate. The remaining DN1 and DN3 ports go to the
two Type-A receptacles of the USB3.0/RJ45 combo connector, describe
them, so that the USB core does not treat them as unused.

The SuperSpeed PHY is required even for the hub's USB 2.0 half to
respond: with the SS PHY left uninitialized the hub connects but never
answers enumeration at any speed.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 158 +++++++++++++++++++++
 1 file changed, 158 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
index d3ae6c6a6f83..d272dbfc85c7 100644
--- a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
+++ b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
@@ -23,6 +23,56 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	connector-0 {
+		compatible = "usb-a-connector";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				usb3_p1_con_hs: endpoint {
+					remote-endpoint = <&hub_2_0_port2>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				usb3_p1_con_ss: endpoint {
+					remote-endpoint = <&hub_3_0_port2>;
+				};
+			};
+		};
+	};
+
+	connector-1 {
+		compatible = "usb-a-connector";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				usb3_p2_con_hs: endpoint {
+					remote-endpoint = <&hub_2_0_port4>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				usb3_p2_con_ss: endpoint {
+					remote-endpoint = <&hub_3_0_port4>;
+				};
+			};
+		};
+	};
+
 	gpio-keys {
 		compatible = "gpio-keys";
 		autorepeat;
@@ -50,6 +100,15 @@ mpss_region: mpss@ac00000 {
 		};
 	};
 
+	pwr_c_3p3: regulator-pwr-c-3p3 {
+		compatible = "regulator-fixed";
+		regulator-name = "pwr_c_3p3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
 	vreg_boost: vreg-boost {
 		compatible = "regulator-fixed";
 
@@ -477,3 +536,102 @@ &usb_hs2_phy {
 	extcon = <&smbb>;
 	qcom,init-seq = /bits/ 8 <0x1 0x63>;
 };
+
+&usb3 {
+	dr_mode = "host";
+
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	status = "okay";
+
+	/* TI TUSB8040A four port hub */
+	hub_2_0: hub@1 {
+		compatible = "usb451,8043";
+		reg = <1>;
+		peer-hub = <&hub_3_0>;
+		reset-gpios = <&pm8941_gpios 6 GPIO_ACTIVE_LOW>;
+		vdd-supply = <&pwr_c_3p3>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@2 {
+				reg = <2>;
+
+				hub_2_0_port2: endpoint {
+					remote-endpoint = <&usb3_p1_con_hs>;
+				};
+			};
+
+			port@4 {
+				reg = <4>;
+
+				hub_2_0_port4: endpoint {
+					remote-endpoint = <&usb3_p2_con_hs>;
+				};
+			};
+		};
+	};
+
+	hub_3_0: hub@2 {
+		compatible = "usb451,8041";
+		reg = <2>;
+		peer-hub = <&hub_2_0>;
+		reset-gpios = <&pm8941_gpios 6 GPIO_ACTIVE_LOW>;
+		vdd-supply = <&pwr_c_3p3>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		/* Prolific PL2775 USB-SATA bridge on the DN0 port */
+		device@1 {
+			compatible = "usb67b,2775";
+			reg = <1>;
+			reset-gpios = <&pm8941_gpios 10 GPIO_ACTIVE_LOW>;
+			vdd-supply = <&pwr_c_3p3>;
+		};
+
+		/* ASIX AX88179 USB-GbE controller on the DN2 port */
+		ethernet@3 {
+			compatible = "usbb95,1790";
+			reg = <3>;
+			reset-gpios = <&pm8941_gpios 9 GPIO_ACTIVE_LOW>;
+			vdd-supply = <&pwr_c_3p3>;
+		};
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@2 {
+				reg = <2>;
+
+				hub_3_0_port2: endpoint {
+					remote-endpoint = <&usb3_p1_con_ss>;
+				};
+			};
+
+			port@4 {
+				reg = <4>;
+
+				hub_3_0_port4: endpoint {
+					remote-endpoint = <&usb3_p2_con_ss>;
+				};
+			};
+		};
+	};
+};
+
+&usb3_hs_phy {
+	vdda1p8-supply = <&pm8941_l6>;
+	vdda3p3-supply = <&pm8941_l24>;
+
+	status = "okay";
+};
+
+&usb3_ss_phy {
+	vdda1p8-supply = <&pm8941_l6>;
+
+	status = "okay";
+};

-- 
2.47.3

