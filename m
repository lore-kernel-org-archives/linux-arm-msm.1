Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725474;
	b=MGYQ0pPj2ck5evjODsq9v8ABSx4Zz1MsS0XWQicIn8ppaeN6GZ4LwuB2ewd3PsW/13WU
	 QVwd1Xpjy5ahm/KkWA1+XtkdawK318WcietAFZuD2PlMV5lu7or90ly1YlrIAbkVUc+aC
	 MUF4ay94EUXYOBb0Fl0l5pe60zzOSZX/CRwa52VE/QTZHxZmkAQpey+c4iIm/JsgJL3nr
	 CEQJkMSM2j5SP2AmsmXl13+QsjlmY6hPbBPrYKF/2wimZDac8qrNGGAKyHDLr6Lu/fhrt
	 sQGM5hWr7+MtK1Hl7gmtn6BlvwhAPXxilFRbGLyICPH0vlmXoU2Lgt+h5oYogyyn0oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725474;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D2dxhEzbzU+tDHdI34IMNRn1aGoJxQtThd9nXJhmP/w=;
	b=NUxqKv7ZYpsGpK0ZieaV/Lwu1l57+pYIqPoKDoHp4ss2B8T+Bdgh1NJ3Jan8ZX/stcuz
	 3xYKzeSUyPbY0ojSXMvoDKSfiKld/E+Cb5KeSSB91vLHyOAdXSud8jgLSVDygBaj3eDPe
	 Ku3qTdB+2cdNQ6frQO3Uj99U5tswnzZhE6HHIkonFys2jLmmoUjklHZj6X+j7ycPzfo/r
	 enBSVfsMVbGobxQ4oa3oPaaDg492j1cLhJ2LDwgclS5C4ajm9fTnZJNkmhp40zB0l/IH+
	 lNGlceq5Osm03KDkQB/VcbmhXngFxW8A6p2ZLD665m8ig5uJD0s0GMcyZTx4+ER/khA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AwM63NhQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FI97cExW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0967C606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 10:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0967C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AwM63NhQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FI97cExW
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B867Hps958704
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 10:24:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D2dxhEzbzU+tDHdI34IMNRn1aGoJxQtThd9nXJhmP/w=; b=AwM63NhQ2QVk1v/y
	ctxQ+GMXOT0NWi+o9UF0uCEsWl6yhU1gW0suiBG17Ns137yI3nwgCbpDvSht2//U
	/2hMjCyzWvnC0adZtUJBr0hG5yon/ObcbqLjebd3CuavD+Z0mKPysqJhw0Pf/X9S
	JLQk72vihMgMFZwHQRjUeMm3C6U2hruny7WYAEZJ3WZ8OdGZu0wzYE5DAp2cmKrT
	pd3jNnmfzXFhkF7jD72+L32m1lEZDOgtmRabjqiUuEdWeMbOc0jWZd8qAp+gCrue
	Kojh3VJ+vF1xQz9nQfceaqSnQgAMKheGcqOO+9XblUD4yXB/vQUYAw1AbL6FbECa
	e3rUZQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hctnp7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:24:32 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d414ff1e9so79779401cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 02:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725472; x=1797330272; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D2dxhEzbzU+tDHdI34IMNRn1aGoJxQtThd9nXJhmP/w=;
        b=FI97cExWJ8lROeHR8opl8opK9tgd2dJ+smDru+JeWw+Y9QnzzH3Wrkt7xbca5fncP+
         qxtyVGQBt7mKPYBy3mrOvXGVMEwSwrSbggNlHSiQ4cj2DiqJsjrDIdqmzfWXGYX78Xh/
         tIFip0jTNmYGAasLXLhA34Fs/P7LXIilR+EI9rU6fRcPIH+rKS2064GYZ+knYb/DJ/BE
         F9A0fcL4NSO376+fYSnK3TlzyCQ0tYSFMiLlillGpdVbm/aUIoyIFpqBVTsE57Wy6uYk
         vg3V8lJCJqhCxuS036yjEFj5z00HK33jtWAuYkCME03u6/YsbwLV1KAxdji+073tjtYS
         7fVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725472; x=1797330272;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D2dxhEzbzU+tDHdI34IMNRn1aGoJxQtThd9nXJhmP/w=;
        b=23uNeXVSO1ljinXbQeg3jBk9NEixelC31OvEJAB7oAG56ZrB9KD32iTk9Crz/tUhsn
         JbrD78AAtkz58NG2l5vczqAhJfYs5gUmq9kE1BfE7Lhk14/vhlti/aHM7t/7CphtZQAu
         FeFs0l0nc1TyUXeYeXRg7JpbRWpaRxw0YlzQaNc3s24OodFnKOgDZ17MWQQvOHgG0uVb
         DJJ226cs4W8Jh/8zMY1so4QGJJ5rggr4c67sic0k69g7oX1EZsWuTKZ73Yr3Tsw7NdNy
         YjRRbp2juG2t6huUzX0Ri5YggKoSthU2Kg/TpT+vymb4TNh0xMiIhVjXsOYWzmRHXOGO
         3F7w==
X-Gm-Message-State: APuU4Z8jci9XJrTMGGCvZWlWy6tKBCYL45YgZ6310Qs0MsQVXo1emEw0
	nxH+b71X0Sjq4Uh4sWwECorM5ABdmjFR/fW+5HgA+tOYpvJn2bb1BhJc2DKqxlIWpzFz79XQGZj
	kTMNIANDZivuaWx2unpQU3jBYzSteFzXUa5xqk1C5NmDTEy6rNlbGDS86L2JFYCYJZAJw
X-Gm-Gg: AZFdTZfEggGE+lWuh1Z30ZfL3B042GaChOGYhBRBB55F14AtW2DjMgbkLrJ5U/41Wgl
	7ohN+8VHX7nL/Xcdfr2fU6dlZSl7PblJHy68rOeBJdfwVOtF7ezwXfFhBAmlnO9NpsrBQ1UnuBy
	BzVoeTXJrlED+rkPmsK2ys+M7NzufV3aRsZlCV+Wxyf4gJvGVU3vK2mTXglJGGMoH27yZ20C75d
	vjvVfMZgA+KXtCr1ImWLXw07MCrJW82N6yodrSP7RC3GARbwPNKxy/z3DwrCZNR2DPQg+c0+wqJ
	79DiJzKiS3nK0wNmUh8E7F6Mzlaq2Kbgp5D9SkwXJZqUvK6/IbWFDn1oixovcM95fl2cK9wnj2d
	MHF36eF8E2djrQmj7ftYe+zWNLAD5LPOWG0AbLjw7vgXiFYMvmaDeYlPlJaQYi0/LOilM0jHaBE
	74ENikdGzmXndSAZMS9tWd3ejuNSPPBcN2cUVrs54a0Q==
X-Received: by 2002:a05:622a:4208:b0:535:70b4:3f83 with SMTP id d75a77b69052e-55e38d82d42mr185228431cf.73.1796725472335;
        Tue, 08 Dec 2026 02:24:32 -0800 (PST)
X-Received: by 2002:a05:622a:4208:b0:535:70b4:3f83 with SMTP id d75a77b69052e-55e38d82d42mr185228321cf.73.1796725471919;
        Tue, 08 Dec 2026 02:24:31 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:31 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:23:53 +0800
Subject: [PATCH v4 03/10] arm64: dts: qcom: x1e80100: Add camera MCLK
 pinctrl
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
Message-Id: <20261208-hamoa_evk-v4-3-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=1649;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=O9hYJcoXxRWSNXG9ozqMhO5JvPaOhKd/bxrEW3u2X4M=;
 b=Zx3IelzLARCO2lYKSX2TWzdi3Ac93Qicrqjii8Qlqoi8yYb3AG1yHIHg4RrJ4GjSWC5oKISDN
 6+J7y1a1v4hActO4pozEFeK7IE6PFecM0GicapIJIiJBPAqjAhQzg2p
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b17dae0 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=CJxunnG-4Gw_g_nGjhgA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: wG5rOYpoFRhRrm-w78Db2MHuIEpJ8-aM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX8qPNZnJlne2h
 DiPRJ1TXo6HsEfjAOTXDZKAui0v104SCmiytD13bT2jCu3i6R+l66qiMu1GGbsJW/6V0bdyovjU
 Hf5oNAJIbAbVRMMzpLJ3yZZ7Diz/pR0wtrFPK7K9fzA0ihh/kc88wV+jhDYta/BWEq/LHzj3TUQ
 +9Zf8waX7oCuF+fWuPZ4fAGcdZjZk9+S0od5qdsmTB1XxmAWcxG+V04zSh/w0aJKdnKXsSvv2oq
 UGITwamKa2HBTGprqq8PEzaf+/YcYfWE3QZndgKHWOjJtJTQVg7O9A1XxWr7GGswvO3IV3B16QT
 duB5Xb2+gD+r57LONP0vEgKJwbSELh81ek4diHoYfue5zwqANgbkamflOiU7if/CljP64KSb9yE
 x3TpesBLaz08/YPk6zH1rPT+v0fhpE8y5czCiX26o+oRZTs38epLMnwkfXNrdRxcrozqwV+FdSD
 dpUEkyz6c0m4vsBt6mw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX6abfh+muCbyM
 /VwUKAZCtahfbmUieL21XmsO0OF+mUr7MZ8llnErP4hYa9FzLOPx2WSM3Jauq1gXI65yvNphEf5
 cc5W/0SmdN8qB8TbjaUdaM8eHwTFIAk=
X-Proofpoint-GUID: wG5rOYpoFRhRrm-w78Db2MHuIEpJ8-aM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

Add TLMM pinctrl states for the camera master clock GPIOs so camera
sensor nodes can select the proper MCLK pin functions.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index d941c1086c47b209dd87da1c16a61f0e676c2ea6..b8028318a7479df4fbe4f797cced9f7a63fd8d89 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -6790,6 +6790,41 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 239>;
 			wakeup-parent = <&pdc>;
 
+			cam_mclk0_default: cam-mclk0-default-state {
+				pins = "gpio96";
+				function = "cam_mclk";
+				drive-strength = <16>;
+				bias-disable;
+			};
+
+			cam_mclk1_default: cam-mclk1-default-state {
+				pins = "gpio97";
+				function = "cam_mclk";
+				drive-strength = <16>;
+				bias-disable;
+			};
+
+			cam_mclk2_default: cam-mclk2-default-state {
+				pins = "gpio98";
+				function = "cam_mclk";
+				drive-strength = <16>;
+				bias-disable;
+			};
+
+			cam_mclk3_default: cam-mclk3-default-state {
+				pins = "gpio99";
+				function = "cam_mclk";
+				drive-strength = <16>;
+				bias-disable;
+			};
+
+			cam_mclk4_default: cam-mclk4-default-state {
+				pins = "gpio100";
+				function = "cam_aon";
+				drive-strength = <16>;
+				bias-disable;
+			};
+
 			cci0_default: cci0-default-state {
 				cci0_i2c0_default: cci0-i2c0-default-pins {
 					/* cci_i2c_sda0, cci_i2c_scl0 */

-- 
2.34.1

