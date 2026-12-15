Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354896;
	b=xmMJvRfd6DknNYwfvPs2lQOkb5+vNdI2zZ1/YKPWX0MFZz4Uq9Xj/zyr4FwnVYw8XJFW
	 /YZBR54gr+BM+dgpVN+Kiy9V+vR/8HNfit11MdSRgNtGt2q/AvMAMZNub91PbAKodTVm1
	 x3gSl8ihKDfqTpB15seMwkkrxiHCzhcJvXjON9kXjVmvhJm4n6KRK3pMTiqP+3Vz6FjLT
	 hxhOmGAumBjF1wIBhVwxs6Au0KdQMOtfG85YgxZOP7HCvtSIf+fte3LK/zud43WTEKEAO
	 oZNg6Lv3wnhjUkeSqJySWM/8RXstzlzyKfHu4mXh5d0l3otNs9tIUU5BPRWGDAgVquw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dN+H5eI3sKYkTu+gpdtBX3kz4i/sF9udC5NG7E6USZ0=;
	b=RQR0/PZoKvBl7ZOgNxdefduagztI+S3kWW+Vid6/9hjwhx+EojKw7JsfEfvhq3k6kC6q
	 LEyqYldObFLsOLtDdBBeKliHzqm3N5g06QmKzS7Zq2OwWBXtN0MbpdgmZCU89vaPksJiX
	 oe8AA4dD3uIGvBXW9rGSmJBjFogjvthPgkI1T3AieZRnuozL3W717f3D01NHx7KFH+aoE
	 JmtRDurm4RAVA9u6sa7O7Rdan8FF3XUTtDGfenjDIbgpQ6dhWBEBTMzq8Awp9aFd8ub9g
	 KTEE+rX5jbnLzCbFJSlPsjd0Kq3FkswmeWDmAIkxWNP0rw1evoQ7hX9m8T2Ni3oCenA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UWtFHNSw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="a/7claoA";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D2F606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1D2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UWtFHNSw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a/7claoA
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwxCX3110068
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:14:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dN+H5eI3sKYkTu+gpdtBX3kz4i/sF9udC5NG7E6USZ0=; b=UWtFHNSwjTlMZGfi
	y9lUqOFXpgkNup24Upo/UTz0onWUYwN7feqtr/pyqnNTMco/QCDz+3lFE5/XaRco
	PFqCxdEfTzBEwUYxmzcKvO1LLLLSPHtDWVsT1tNPTYHsdKsdR5e4TwXNSfn2z3TO
	40yvNhjT4ofbR1wD4q39S82qLHrXyKLmbsKRDROsrGVBsDt76aLIL95ahna9ieCB
	oFScVWSKF45j3CPFUZqXKcf7zGN3mEjt1iBuGDKB9WRF6kTWDgRBVOulvLRMpRwH
	af7CaHZNnsuZSyIcna6JbGpCHOIfXD9whWLxMh2SdQLGtwJO3fHAKAWUIAEZZnKq
	xgnZ1A==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy434u7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:14:55 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d8f1605f88so122400137.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354894; x=1797959694; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dN+H5eI3sKYkTu+gpdtBX3kz4i/sF9udC5NG7E6USZ0=;
        b=a/7claoAyr5Z8i5nGutitbpN3ub0Kn8eTdRiSYNAc1ki7EN2intwVsVRZ1evHqrIlt
         Y2x3IczHwX33olryaorDgeyYdRCzpfzEtCjggqcKL0QITGy1E/YQ2605OUNqpOjFuyhI
         TtEJRqAL4zD4qyWgq5x6BNIXYqwM0NyWr8SN0SEQeyBQB+NsyraSxov8WIUWe50VozX+
         g4w8Qgk7N2rICOtb6ewQVF63g2WqJcmRDSUxwCfEiUI5E5Vk44tK7Tb4KPcVa/LBXp+G
         baXb1s7E9M2voIkGb7hE+t2JNUXEXC/cj7TfKmqn6WeHfxbw+HrO+YjWMT279ZNlB4bL
         Qjog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354894; x=1797959694;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dN+H5eI3sKYkTu+gpdtBX3kz4i/sF9udC5NG7E6USZ0=;
        b=dcIjjwBNcOskskeV6lG/Bzew9JD/hNDqItq5J2UotYGHGeFFisxzwbIVmJJO65eqDO
         lJigTvEoAd9aPWca84ixOAJil/4vhcUIule9V9kGhICEnGWJQTEA9f0GH3HskzzHWj+F
         NUchUMPjvzXZB6dn8ZVtYBnDKMAzkYi+Aphuc/2e8hu71mameVY4+I8A+TAxvvODvQ6L
         FrQDoVAdpjV83/B8gse+vHPBlma6E2DTicFdgHNFAb8OoWMrw0z+tNx+7AtsAsh7ZVE2
         pDFW+cqGDNtMCzvRJxuNBBKWuI1EuycCTMbHw4/M06eLMVZhV4Vz3nujRFL+Wv2pNsgL
         fp4g==
X-Gm-Message-State: AB4q+uHoRXgTRYfVyzaA5J3BG88xEE1e9r6Jt+WCzjLsbZ4jCf41aUFb
	vMR8/kAdzppMQQ26jppxkbwD8XDIu1hhoJE2BSlABh+f3VHy8CjedEfvkwh27uGPz3mQS/gfZMT
	mjTMGue+0XM+0BBuWS46FPoWN9/8beJDVzkahT/Z0+ai2I/gCeb1mTHFq6cpFn6QNMSnC
X-Gm-Gg: AZFdTZfg/arOKNS7PP+eRvNOwPHT3y24qYTt7dBuWq6WxboBHt/q8PcKNyf/Xup2+f4
	AcclB+0ony8WXgjMVNzoW+wPPpoEEmrXSyAK+MxK1pR2Q4Vvo76Js9KDADl9VSwqBGi43XAGSJC
	1ZDsW5rbvXYrkO+2DFnJ2hujjNldR1x/oXXKNudyD1pkU3h4E4iKaiV64sdJcSrYFdp4H9JOCv2
	dNtnnAsmby4cdB3KflDQ0Vc2PcagNprES6lp2NnvzVlayOSzL9PiEIco4f/2QpBJfuVYyDx5gSL
	Wsy5Jm+sWJbd4c2XWdAf9YVMdpjKoHCcKWHOhdVkyxi+UNuttosSfO4XrGLD5qHESr2J01LfYvl
	YPqt88UMSAL1hDcsD2wdLszpmX9BLfgVU8L313kfsNx/jLfo87imEnQ4zrK5P37oVlY4w+hKUy/
	s8VnBo+E+eXOQoJA+uSLftneOBj7MPkUSkkAJrkfXm7SKYXC56LDom1BhCbxec5oIB5vbok6MC
X-Received: by 2002:a05:6102:1495:b0:7db:24f3:1d11 with SMTP id ada2fe7eead31-7dbd0262c85mr101794137.16.1797354894069;
        Tue, 15 Dec 2026 09:14:54 -0800 (PST)
X-Received: by 2002:a05:6102:1495:b0:7db:24f3:1d11 with SMTP id ada2fe7eead31-7dbd0262c85mr101754137.16.1797354893505;
        Tue, 15 Dec 2026 09:14:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:14:52 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:39 +0200
Subject: [PATCH v2 01/14] dt-bindings: phy: qcom,ipq806x-usb-phy-hs:
 document the MSM8974 HS PHY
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
Message-Id: <20261215-msm8974-usb3-v2-1-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1467;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xoEVpfg9KpiXL4YBTeqRJKu5Qc3zvr/QAN8cmzDzBV4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWC9mp7THg3w8JiZljdv6Svs0jn3zLHMRffm
 2mUhT1TC8CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1ggAKCRCLPIo+Aiko
 1Tr/B/9V51KkA4udThS2GdNOOk0F9tU/Ad1ozp2YZQSsgk/JCzYrIbYlioL9Lneh71zTgVQbW6W
 KL7mpXMxunvEEdW8JkKClZHEeL7DtB98Es7Baot85YL5/Vxj9hCnklyFMLGcSO/6X2yCYAOop8u
 Z8yYcVCZ3fej8Cejr5QgfwfclCh7Tr9NLqKlmM3VI8rvwnRuASTom3gIS/oePs4OItIJXEow9ph
 rGvPwawATA8RLcITC+eQA0VDrgrZPhpl4O4d8KGPLdBwBmx8BT9Q1HqO+yMWOE92P6O4/Tsggfq
 1CxExiTAaNr+YxawolhVrf+AtYc4ME0HwMPzx38yFupTo7vo
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b21758f cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=l4NzwngxL-zSgT35z_IA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: lU1dBT2OzVQYDvRnROP2l8DPCjIjIJ2d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX2zmDjbBzZ2WM
 zy3CZpecE7GpQFBypr8mDn+axkMIipyV3dDau7y/dbvOTkI6a4+nC/VV0P8X/oPwTO33lLeyFxF
 pJnnVZ3aqEt3TsfgChqJaa5gA3/7MEbrwyFRWQzsDKIvgq0blk8h48rqUn8cLMuR+s8WcT6OKKC
 jLhtGw10Tr9wUUjQPLCzcIzu+kwY+cmiLrvhGCla6EWLCq1fKP558azzQszGLvWBiZ6IdA5z+e2
 RXJHk/1ffxVqPCB/x1C8fUsp6zfq1VFNSY8U/8+omngIQaXkr9caFoLawQNGjuWrc4ckRXvZPRm
 j0t3SYyz1/1yhZ/4KYuWUmDrTDw6L76t8tRK2aTU1CZABR9WItAar+Y7xWEPiX11N2hZLLt4+x+
 BoUOaWqPy7Oq/rz1hnbxuiFsnEbM+4ngpJVSUfVhfr5QPqPOip02woP+CD/9YwcJFGlLniB4zvR
 pnVGcRZWozjOlK/1oaw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXzRocLNU8qNHN
 dsMCmXoEcjOhcivOh1dwcJK0LCk91orQXpCG2xHDBZ5vodQ8fqVMWohH/110/gsg4Jy+zXB9xSx
 rjRjy6lV32V8Ep8yPLndH/2Vu5xeW8I=
X-Proofpoint-GUID: lU1dBT2OzVQYDvRnROP2l8DPCjIjIJ2d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068

The MSM8974 DWC3 wrapper contains the same generation of Synopsys 28nm
HS PHY as IPQ806x, controlled through the QSCRATCH registers, but the
binding only covers IPQ806x, leaving the MSM8974 controller to run on
bootloader-configured PHY state.

Add the qcom,msm8974-usb-phy-hs compatible.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
index 35296c588e78..de6f94997d5e 100644
--- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/phy/qcom,ipq806x-usb-phy-hs.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Qualcomm ipq806x usb DWC3 HS PHY CONTROLLER
+title: Qualcomm ipq806x/msm8974 usb DWC3 HS PHY CONTROLLER
 
 maintainers:
   - Ansuel Smith <ansuelsmth@gmail.com>
@@ -16,7 +16,9 @@ description:
 
 properties:
   compatible:
-    const: qcom,ipq806x-usb-phy-hs
+    enum:
+      - qcom,ipq806x-usb-phy-hs
+      - qcom,msm8974-usb-phy-hs
 
   "#phy-cells":
     const: 0

-- 
2.47.3

