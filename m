Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574218;
	b=nVb8+PVdmv8uUp0efwLzsuWJjdkSmpHH9kk6S57YM4DOsmZixDhUfkjA7225IgQ77u6+
	 KOszjRmhOzQcnRsrUqeuNC9bpNVUqWkx3QRG6DznGsxqvk66LsVNeJB4sNAOBslpFhxz8
	 TwsppvhgPZBG3xGrck4zhjbxVuSOkvTSpf8QsuRlK1JlYflLSnK/w1j/Ar+F9/2jXFJ/F
	 nyRl6xTq0qTD7XLxpjQjeCeIC2s241OPV4EMjBSOk39/eDIOR4antejBHOuyxmUbdo5fg
	 wrWaEruxhjuHHl1M/V7+eQBqzZkaGDg4EkVhUxA3awc3oVjvHdl89TLVLG/1EKOij5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574218;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3AWUT8bHbh4XGDe1sjjoSFIuvITaFWWg+zwuJf70ATA=;
	b=iwRiXNx89CBBMBjOrtHAnSDcvHZaTsByX9+/aqZ7YLySvZzWzS5RTviVkvySc7YEmm0t
	 mFk8ZkxvJPcBvpKiRBTCLrk8ygUOkfKhxmcalkCJS6dYvDw2pcUJz6hb881O8+GYL6xaz
	 iw/nWkkpvUf9CkZjV/AXM7GEdWRIgzv1iCAtD6zP/aRiMGPbMt/+8UOMBihrQ6GBfeFZa
	 iBm02pRrQy8NNVrpwHJkvHLkPaxj2MrHMqIuU8Y3nbGn9xVHsy/zGOWElUwNuPaRWSX6O
	 KQYiAJHyPoAV+5Ojt2TPaZV+St+QMk0oqWaQ26eaqACco4+N9Nz2nCTNj8rw94VwC8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=piEfcq4s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JLYEcvoH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 285BA606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 285BA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=piEfcq4s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JLYEcvoH
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bGwQ392043
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3AWUT8bHbh4XGDe1sjjoSFIuvITaFWWg+zwuJf70ATA=; b=piEfcq4sIc3rjQmI
	HDbjB1905vxFbEuix389JyHNOx1qWVwbtazT1s8fWv5VmiefRmgjYRo+CI38xte4
	FKfe2riJiGDRe22GL9a7+rjzRUITovrXpFrmguX3D4A5oOi6go845lb/FiyMkfq3
	1kJ7lzeOTIMkJvoUdIW455mSxXUB+sbuEHmZzUTHR6JAJLWD1u1fg1d5F1hAig+6
	F28FNV8gcqLI56OX9xNYJHE6NO/1cmWBNn7GhT56OYqKlY+8eHkOdujsYx1l4Ruu
	MxSFrc/Pf/5cxmE4WL7fcottUGAJVmZJwhOZyHgN01Fxg+T1WPKmkaelf060M4YB
	kiQPyQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5ht4xr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:17 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9210bbc04abso31970696d6.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574216; x=1798179016; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3AWUT8bHbh4XGDe1sjjoSFIuvITaFWWg+zwuJf70ATA=;
        b=JLYEcvoHqEphV6MvsjcDsKdoD7TWO9ctNFFmq4hlBbW1+FILI0MbYHdnVdbEuOkPGe
         HIR1VDh1zXcZEPG/oLcXNfDeXZTBc/t6A9SkK8IxwfhiLjpLuQnr1wKt56ZRel+Z1bUE
         0AmVvGosZl/UMY9XMSpRkkMyh4/xAYoXEovwzzhDeR+XDUMosw0Vdpuv0q43iqC1ViVg
         IHIixm7YTJDqNNmFvyX9Hfry4hNlZQVLqCWSb7qyt0S/jt5uSc8EPW9oUjPCfiyUHzWH
         gLIYRJJL5Be9hUAjlPs95b3baeeqX7FHTD1mt2ZBa47+lELZgvaUWZQ+pByHzXbYFzTu
         lTkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574216; x=1798179016;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3AWUT8bHbh4XGDe1sjjoSFIuvITaFWWg+zwuJf70ATA=;
        b=fiRST+Yr/IQDd/96xdjSgaoNYqFB4/sAHKMIA55fmGTidOTtJSwLyOPyTZwgwEAlS3
         m6MqRi9xnkVAC7xY1CwgKpVt0O4aaHWXjdDrpCb6kuT5GtWCiaRCuT3oQTXzE6LbLdJv
         7pGMWhhLCyceOtcBIG1RpbIdlLdnF3B6/RlcSgFE/mxXEQnycRxhuUbHj6XlM3BuAycd
         l1mbI6oChk/6xKUnmqWFtWwsBxb3IEukV7ZfTR7MY107y9tRRLW9GH/3uxDFCj97+LfV
         OwmRHKuxTENHxiUTwwL3M15nMCRJlPvlqbSJa/ZSTQvlQA+JB3Mk/u4VqvYBOV5YOBtf
         2kog==
X-Gm-Message-State: AB4q+uFSSkOE4QgwY5lr+x2sGQ19vpjqUtSTsDe4yCosNXnaRCsILqid
	MqMYs4HPQm3GiEVTF44n2QCpmUsEEUAm2AxEDoXzXOTUmenk829lsbHD01xFjnWi51kaixgxUOX
	PUukNtqXsLoZiVVtYKplYiaNQ5peb7sZCEj40o//B+uZh3Gmt/uyIl+Eau5q9JIt5yEho
X-Gm-Gg: AZFdTZcwJvWEHuu0PJAgixDj/VErzokfWV4/uLhogkvq1Bsmfj1+9Cq0kvmbopv0Cav
	3BjidtcWiQG3aonBwa8tbNz74QZUPBBb1n5NoaZJXwxpDo5lXlSMDaZcVJbyXZmaOZ478rJYKZK
	9DjPBSN3XMOXH6+lFEriG45xGp+vWjGs0QaWVJFBkpPh12ElT31C1LfZUG1PB5U0jqHPJkU5ryl
	3QgSAcAskJpZIEwncI6eF3MfEhgYWBzmovcjx+2F8ABO2CjFLghacDw+/KQTQgoB/+jkR66YlRq
	aFglsNhZ6/tPG4hsb1iQpGo2zn38ITQsHBD01WkQiHZlKQ1oGoln2LOjSw2n7yFizdTYya2mMCN
	nhpxS8/qw+qMvtQDjTfqx+cPcYLY9PRW5VxwmH5HU/ijerQ9E7asEAZs+SiISJA+uIO4K3y5Gva
	Z/2t42IrmAC8eK85oH25kCHqxPfLqZjUNrxPG0OVFW7x8GM257S7BZlS1VeQ1VgeKqZPWT7CNC
X-Received: by 2002:a05:6214:19cf:b0:921:64fb:4b22 with SMTP id 6a1803df08f44-924533d8d85mr81710596d6.28.1797574216184;
        Thu, 17 Dec 2026 22:10:16 -0800 (PST)
X-Received: by 2002:a05:6214:19cf:b0:921:64fb:4b22 with SMTP id 6a1803df08f44-924533d8d85mr81710266d6.28.1797574215594;
        Thu, 17 Dec 2026 22:10:15 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:38 +0200
Subject: [PATCH v4 17/17] ARM: dts: qcom: apq8074-dragonboard: enable the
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
Message-Id: <20261218-msm8974-usb3-v4-17-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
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
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6471;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=SuwtWCqwwybXaG6bD9tieihIDB3q9fbfEJJClBN6yf0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4khcB7TuFpL9rn30+1+h99P9mA145vS6SpS
 Mek+8P9vuiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOJAAKCRCLPIo+Aiko
 1UUAB/4pddZhSYKMlXSRsKMrIKQzTOk/1G8YI9sVWQeh83kYdEjuThrCQq1khOQOr9QXmF4lQpE
 cCxKf5DkQTv1TvXBCwO2c0AwAreJgNlXy4jDXKSDvMfVSBOPm+CU9/GiQ9vL5sO1FFSmM0jketf
 jdHk5Ok/u/Kk8KZEDcYtaWLLSoLGqRl6VS6OgCn2xTtIZ64bbAMA7nMelz0HfM8+5XwB/w7Mlcz
 G9tRrRLru4LlBCquOGyw0mGwDShyLwsAfN2o6Uj/bftjKANp/TqBxpwRJjEKn7yN9PvewQli774
 6x1C9bc0F7XdhcIN3HTEPPx2tP2z3DYBqkabjuWK1f02pUBT
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24ce49 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=hhbnuJnC_PK6PaU8kYYA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: w6fx5G_lPY2TShl7GjCWyYTz3xuF2fuY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX1TI7oK3sm1qv
 KUKME0UVbnQUqzlkbsDJekftP574wpRxpJ1/k8NF3CuBv+ej6rYhKjCSJMh1XNpP6D0WN6/yQjT
 PSZeKRgYUlLIF7o9Lt1Al7Y69eZaesPZE7V4+mALsnh1c+XEpyAVdb0O7N0b/6okYZtXD/rO/ws
 6LnWoTtIRaPVM2ly5YK1+B93ZEWVcLtx2vyRpcnK07I1v4mL4G01GLNv44EGvjC9jagaEyzPf5v
 pNekwpcHXzT695NISwYocGkzI/oO0+FECfsm3Nh13LJdOj7QkClOkf0OUbLOUNc6ExydnLkZDxp
 K5HYrnmcIH/Qa4VSot9eM9EgxVMqyol39oHR8A1lc5iOr/g1M/8v1ML/0XLS+s4EEWbkKzDUOpA
 AoLWNN9q1jGE5jkz5qufv5TV2dR5Laqpb3b55bCMjI3s0btrwmCf0b4cpMIxBPO/F1xQZTg8CI6
 rYURSiP965CkDuaxZyg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX9dyiIClBHf82
 UnfZJzYUD7nNdR2Ehg+Pc9tNHkSXT0QQDx+XkI0qSaeMAI/oVbx3CBiInY+stFW46wLg15gw/Z6
 c7EFcCgzQY9tL5NUSM1jG9NIzBQhZ3A=
X-Proofpoint-GUID: w6fx5G_lPY2TShl7GjCWyYTz3xuF2fuY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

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

The USB PHYs are the only users of L6 and L24, let them set the load on
these rails. Configure the PMIC reset GPIOs the way the vendor kernel
does (push-pull from VPH, medium strength) instead of relying on their
bootloader state. The PM8941 GPIOs cannot be supplied from a 3.3V rail
and a 1.8V level does not reach the high input threshold of the 3.3V
reset inputs, so VPH is the only usable supply here. The pinctrl state
sits in the controller node, as the hub reset line is shared by both
halves of the hub, which would otherwise claim it twice.

The SuperSpeed PHY is required even for the hub's USB 2.0 half to
respond: with the SS PHY left uninitialized the hub connects but never
answers enumeration at any speed.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 172 +++++++++++++++++++++
 1 file changed, 172 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
index d3ae6c6a6f83..96d8f7eb6e86 100644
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
 
@@ -158,6 +217,15 @@ msm_keys_default: pm8941-gpio-keys-state {
 		qcom,drive-strength = <PMIC_GPIO_STRENGTH_NO>;
 		power-source = <PM8941_GPIO_S3>; /* 1.8V */
 	};
+
+	usb3_dev_reset_default: usb3-dev-reset-state {
+		pins = "gpio6", "gpio9", "gpio10";
+		function = "normal";
+		drive-push-pull;
+		bias-disable;
+		qcom,drive-strength = <PMIC_GPIO_STRENGTH_MED>;
+		power-source = <PM8941_GPIO_VPH>;
+	};
 };
 
 &pm8941_lpg {
@@ -288,6 +356,7 @@ pm8941_l5: l5 {
 		pm8941_l6: l6 {
 			regulator-min-microvolt = <1800000>;
 			regulator-max-microvolt = <1800000>;
+			regulator-allow-set-load;
 			regulator-boot-on;
 		};
 
@@ -389,6 +458,7 @@ pm8941_l23: l23 {
 		pm8941_l24: l24 {
 			regulator-min-microvolt = <3075000>;
 			regulator-max-microvolt = <3075000>;
+			regulator-allow-set-load;
 			regulator-boot-on;
 		};
 	};
@@ -477,3 +547,105 @@ &usb_hs2_phy {
 	extcon = <&smbb>;
 	qcom,init-seq = /bits/ 8 <0x1 0x63>;
 };
+
+&usb3 {
+	dr_mode = "host";
+
+	pinctrl-0 = <&usb3_dev_reset_default>;
+	pinctrl-names = "default";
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

